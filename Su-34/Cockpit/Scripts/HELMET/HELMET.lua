local nvgdev = GetSelf()

nvgdev:listen_event("HMSDone")
nvgdev:listen_event("NVGDone")
nvgdev:listen_event("CrewHMSDone")
nvgdev:listen_event("CrewNVGDone")

function CockpitEvent(event, val)
	-- print_message_to_user("NVG Event:"..event.." / val="..tostring(val))
 
    if event == "WeaponRearmFirstStep" then
		get_param_handle('REARMING'):set(1)
    elseif event == "WeaponRearmComplete" then
		get_param_handle('REARMING'):set(2)
	end
	
    if event == "GroundPowerOn" then
		get_param_handle('GroundPowerOnOff'):set(1)
    elseif event == "GroundPowerOff" then
		get_param_handle('GroundPowerOnOff'):set(0)
    end

    if event == "WheelChocksOn" then
        get_param_handle('WheelChocksState'):set(1)
    elseif event == "WheelChocksOff" then
        get_param_handle('WheelChocksState'):set(0)
    end
	
end

brightness = 0.7
need_to_be_closed = false -- close lua state after initialization 