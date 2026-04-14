function OnStableStudy(studyId, tags, metadata)
    print('OnStableStudy: processing study ' .. studyId)
    
    -- Extract tags relevant for matching
    local accessionNumber = tags['AccessionNumber'] or ''
    local patientId = tags['PatientID'] or ''
    local studyInstanceUid = tags['StudyInstanceUID'] or ''
    
    print('  AccessionNumber: ' .. accessionNumber)
    print('  PatientID: ' .. patientId)


    -- 2. Webhook to Dashboard (Always send, even if no AccessionNumber)
    -- Construct Payload
    local payload = {}
    payload['accession_number'] = accessionNumber
    payload['patient_id'] = patientId
    payload['study_instance_uid'] = studyInstanceUid
    payload['orthanc_id'] = studyId

    -- Serialize to JSON
    local jsonBody = DumpJson(payload, true)
    
    -- Send Webhook to Python App
    -- Use service name from docker-compose
    local url = 'http://app:5001/api/v1/orthanc/webhook'
    
    print('  Sending webhook to: ' .. url)
    
    local response = HttpPost(url, jsonBody, {
        ['Content-Type'] = 'application/json'
    })
    
    print('  Webhook response: ' .. response)
end

function OnStoredInstance(instanceId, tags, metadata, origin)
    print('OnStoredInstance: processing instance ' .. instanceId)
    
    -- 1. Automatic WhatsApp Notification on new instance
    local payload = {}
    payload['ID'] = instanceId
    
    local jsonBody = DumpJson(payload, true)
    -- Use service name from docker-compose
    local url = 'http://app:5001/api/v1/internal/orthanc/on-stored'
    
    -- We use a simple call, the Flask app handles whether auto-notify is enabled
    local status, response = pcall(HttpPost, url, jsonBody, {
        ['Content-Type'] = 'application/json'
    })
    
    if not status then
        print('  Error sending WhatsApp webhook: ' .. response)
    end

    -- 2. Watermark Logic
    -- Only process if origin is from DICOM network (not from REST API upload)
    -- This prevents infinite loop when uploading watermarked version
    if origin and origin["RequestOrigin"] == "DicomProtocol" then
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
