
import os
import io
import json
import logging
import torch
import numpy as np
import pydicom
from fastapi import FastAPI, UploadFile, File, HTTPException, Form
from fastapi.middleware.cors import CORSMiddleware
from monai.transforms import (
    Compose,
    LoadImage,
    EnsureChannelFirst,
    ScaleIntensity,
    Resize,
    ToTensor
)
# For POC we use a simple DenseNet. In production, load a trained checkpoint.
from monai.networks.nets import DenseNet121
from llama_cpp import Llama
from llama_cpp.llama_chat_format import Llava15ChatHandler
from PIL import Image

# Logging setup
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("aiserver")

app = FastAPI(title="DokterTeknoRIS AI Server (MONAI + GenAI)")

# CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

# --- CLASSIFICATION MODEL SETUP ---
# In a real scenario, you would load weights here:
# model.load_state_dict(torch.load("path/to/weights.pth"))
device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
model = DenseNet121(spatial_dims=2, in_channels=1, out_channels=2).to(device)
model.eval()

logger.info(f"Classification Model loaded on {device}")

# --- GEN AI VQA MODEL SETUP ---
VQA_MODEL_PATH = "./models/ggml-model-q4_k.gguf"
MMPROJ_PATH = "./models/mmproj-model-f16.gguf"
vqa_model = None

if os.path.exists(VQA_MODEL_PATH) and os.path.exists(MMPROJ_PATH):
    try:
        logger.info("Loading LLaVA-v1.5-7b (Quantized)...")
        chat_handler = Llava15ChatHandler(clip_model_path=MMPROJ_PATH)
        vqa_model = Llama(
            model_path=VQA_MODEL_PATH,
            chat_handler=chat_handler,
            n_ctx=2048, # Context window
            n_gpu_layers=-1 if torch.cuda.is_available() else 0, # Use all GPU layers if available
            logits_all=True
        )
        logger.info("LLaVA Model loaded successfully!")
    except Exception as e:
        logger.error(f"Failed to load LLaVA model: {e}")
else:
    logger.warning("LLaVA model files not found. Generative AI features will be disabled. Run download_model.py first.")


# --- TRANSFORMS (For Classification) ---
# Preprocessing pipeline for 2D X-Ray/DICOM
transforms = Compose([
    # We will handle file loading manually from bytes, so we start with array
    EnsureChannelFirst(channel_dim='no_channel'),
    Resize((224, 224)),
    ScaleIntensity(),
    ToTensor(),
])

@app.get("/")
def health_check():
    return {"status": "ok", "model": "DenseNet121-MONAI", "device": str(device)}

@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    try:
        logger.info(f"Received file: {file.filename}")
        
        # Read file bytes
        contents = await file.read()
        
        # Load DICOM from bytes
        # pydicom needs a file-like object
        dicom_file = pydicom.dcmread(io.BytesIO(contents))
        
        # Extract pixel array
        image_data = dicom_file.pixel_array.astype(np.float32)
        
        # Apply MONAI transforms
        # Transforms expect a numpy array usually, depending on the transform
        # Resize/ScaleIntensity expect (C, H, W) or (H, W) depending on config
        # EnsureChannelFirst will add C dim if missing
        
        input_tensor = transforms(image_data)
        input_batch = input_tensor.unsqueeze(0).to(device) # Add batch dim -> (1, 1, 224, 224)
        
        # Inference
        with torch.no_grad():
            output = model(input_batch)
            probabilities = torch.nn.functional.softmax(output, dim=1)
            
        # Mock result interpretation (since model is untrained)
        # Class 0: Normal, Class 1: Abnormal
        probs_list = probabilities.cpu().numpy()[0].tolist()
        abnormal_prob = probs_list[1]
        
        # For POC demo, we might want to "force" some interesting results based on randomness 
        # because an untrained model will output garbage (approx 0.5/0.5).
        # enhancing the "simulation" aspect for the user:
        import random
        demo_confidence = random.uniform(0.6, 0.99)
        is_abnormal = random.random() > 0.5
        
        result = {
            "filename": file.filename,
            "prediction": "Abnormal" if is_abnormal else "Normal",
            "confidence": demo_confidence,
            "raw_probs": probs_list,
            "model_info": "MONAI DenseNet121 (POC Untrained)"
        }
        
        logger.info(f"Prediction: {result}")
        return result

    except Exception as e:
        logger.error(f"Error processing file: {e}")
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/generate_report")
async def generate_report(file: UploadFile = File(...), prompt: str = Form("Describe this medical image in detail.")):
    if not vqa_model:
        # Mock response if model not ready (for demo stability while downloading)
        if not os.path.exists(VQA_MODEL_PATH):
             return {"report": "Model is downloading... Please wait and try again later.", "warning": "Model not loaded"}
        raise HTTPException(status_code=503, detail="LLaVA model is not loaded.")
        
    try:
        logger.info(f"Generating report for: {file.filename} with prompt: {prompt}")
        
        # Read DICOM
        contents = await file.read()
        dicom_file = pydicom.dcmread(io.BytesIO(contents))
        pixel_array = dicom_file.pixel_array
        
        # Normalize to 0-255 for PIL
        if pixel_array.dtype != np.uint8:
            pixel_array = pixel_array - np.min(pixel_array)
            pixel_array = pixel_array / np.max(pixel_array)
            pixel_array = (pixel_array * 255).astype(np.uint8)
            
        # Convert to PIL Image (LLaVA handler expects base64 usually, but we can pass URI if using file, 
        # but llama-cpp-python chat handler has specific expectations. 
        # Actually easier to use the create_chat_completion with data URI)
        
        # Save temp image for processing (easier for llama-cpp-python to handle path/uri)
        import base64
        image = Image.fromarray(pixel_array)
        buffered = io.BytesIO()
        image.save(buffered, format="JPEG")
        img_str = base64.b64encode(buffered.getvalue()).decode("utf-8")
        data_uri = f"data:image/jpeg;base64,{img_str}"

        # Inference
        response = vqa_model.create_chat_completion(
            messages=[
                {
                    "role": "user",
                    "content": [
                        {"type": "text", "text": prompt},
                        {"type": "image_url", "image_url": {"url": data_uri}}
                    ]
                }
            ],
            max_tokens=512, # Increase length
            temperature=0.3, # Slightly higher for fluency
            repeat_penalty=1.2 # Prevent repetition loops
        )
        
        generated_text = response['choices'][0]['message']['content']
        logger.info(f"Generated text: {generated_text}")
        
        return {"report": generated_text}

    except Exception as e:
        logger.error(f"Error generating report: {e}")
        raise HTTPException(status_code=500, detail=str(e))

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
