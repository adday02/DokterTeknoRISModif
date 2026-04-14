-- DICOM Watermark Lua Script
-- Calls Python script to add watermark to DICOM images

function OnStoredInstance(instanceId, tags, metadata, origin)
    -- Only process if origin is from DICOM network (not from REST API upload)
    -- This prevents infinite loop when uploading watermarked version
    
    if origin["RequestOrigin"] == "DicomProtocol" then
        -- Call Python watermark script asynchronously
        local command = string.format(
            "python3 /etc/orthanc/scripts/watermark.py '%s' 'http://localhost:8042' 'orthanc' 'orthanc' > /tmp/watermark_%s.log 2>&1 &",
            instanceId,
            instanceId
        )
        
        os.execute(command)
        
        -- Log the action
        print(string.format("[Watermark] Triggered for instance: %s", instanceId))
    end
end
