import os
from huggingface_hub import hf_hub_download

def download_model():
    repo_id = "mys/ggml_llava-v1.5-7b"
    filename = "ggml-model-q4_k.gguf"
    mmproj_filename = "mmproj-model-f16.gguf"
    
    print(f"Downloading {filename} from {repo_id}...")
    model_path = hf_hub_download(
        repo_id=repo_id, 
        filename=filename,
        local_dir="models",
        local_dir_use_symlinks=False
    )
    print(f"Model downloaded to: {model_path}")
    
    print(f"Downloading {mmproj_filename} form {repo_id}...")
    mmproj_path = hf_hub_download(
        repo_id=repo_id,
        filename=mmproj_filename,
        local_dir="models",
        local_dir_use_symlinks=False
    )
    print(f"Projector downloaded to: {mmproj_path}")

if __name__ == "__main__":
    if not os.path.exists("models"):
        os.makedirs("models")
    download_model()
