
if((operating_mode == 0) or (operating_mode == 1)) then

    --Start Record ADC data
    ar1.CaptureCardConfig_StartRecord(adc_data_path, 1)
    RSTD.Sleep(2000)
    WriteToLog("mod1")
    --Trigger frame
    ar1.StartFrame()
    RSTD.Sleep(50*500)
    
    --Post process the Capture RAW ADC data

    
else --Continuous streaming 

    if(ar1.ContStrConfig(77, 9000, 94, 0, 0, 0, 0, 0, 0, 0, 0) == 0) then
        WriteToLog("ContStrConfig Success\n", "green")
    else
        WriteToLog("ContStrConfig failure\n", "red")
    end
    WriteToLog("mod2")
    -- Start Continuous streaming of AWR device
    ar1.ContStrModEnable()

    -- Number of samples to capture
    ar1.BasicConfigurationForAnalysis(16384, 16384, 1, 0, 0, 0, 1)
    
    --Start Record continuous data
    ar1.CaptureCardConfig_StartRecord_ContinuousStreamData(adc_data_path, 0)
    RSTD.Sleep(5000)
    
    -- Stop Continuous streaming of AWR device
    ar1.ContStrModDisable()
    
    --Post process the Capture data
    ar1.ProcessContStreamADCData(adc_data_path)
    WriteToLog("Please wait for a few seconds for matlab post processing .....!!!! \n", "green")
    RSTD.Sleep(10000)
end