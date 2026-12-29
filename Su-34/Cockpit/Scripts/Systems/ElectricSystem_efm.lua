dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."functions.lua")
dofile(LockOn_Options.script_path.."systems/core_systems_api.lua")
dofile(LockOn_Options.script_path.."systems/SoundSystem.lua") 
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."inspect.lua")

dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/device/func.lua")

debug_mode = false

local IS_SU34 = (aircraft == "Su-30MKM")

local electric_system = GetSelf()
local update_time_step = 0.02  
 
make_default_activity(update_time_step)
local sensor_data = get_base_data()

electric_system:listen_command(device_systems.PlaneLightsMode) 

electric_system:listen_command(device_systems.AirbrakeExtend) 
electric_system:listen_command(device_systems.AirbrakeRetract) 

electric_system:listen_command(device_systems.GearUpDn) 
electric_system:listen_command(device_systems.NoseWheelSteeringOnOff) 
electric_system:listen_command(device_systems.FuelProbOnOff)

electric_system:listen_command(Keys.PlaneAirRefuel)
electric_system:listen_command(device_systems.FuelProbLightOnOff) 

electric_system:listen_command(Keys.Plane_P_51_WarEmergencyPower) 

electric_system:listen_command(device_systems.CanopyOnOff) 

electric_system:listen_command(device_systems.refuel_mode) 

electric_system:listen_command(device_systems.deploychute) 
electric_system:listen_command(device_systems.resetchute) 

electric_system:listen_command(Keys.PlaneWheelParkingBrake )
electric_system:listen_command(Keys.PlaneWheelBrakeOn )
electric_system:listen_command(Keys.PlaneWheelBrakeOff )

electric_system:listen_command(Keys.PlaneWheelBrakeLeftOn )
electric_system:listen_command(Keys.PlaneWheelBrakeLeftOff )

electric_system:listen_command(Keys.PlaneWheelBrakeRightOn )
electric_system:listen_command(Keys.PlaneWheelBrakeRightOff )

electric_system:listen_command(Keys.PlaneFormationLightsIncrease)
electric_system:listen_command(Keys.PlaneFormationLightsDecrease)

electric_system:listen_command(Keys.PlaneLGPLandLight)
electric_system:listen_command(Keys.PlaneLGPTaxiLight)
electric_system:listen_command(Keys.PlaneLGPLightsOff)
electric_system:listen_command(Keys.Plane_SpotLight_left)

electric_system:listen_command(device_systems.PlaneLightNAVMode)
 
electric_system:listen_command(device_auto_pilot.ap_reset)
electric_system:listen_command(3070) --fcs refuelling mode 3-pos switch
electric_system:listen_command(6673)  
if Keys ~= nil and Keys.PowerOnOff ~= nil then
	electric_system:listen_command(Keys.PowerOnOff)
end

local GUNFUZ1_X = get_param_handle("GUNFUZ1_X")
local GUNFUZ1_Y = get_param_handle("GUNFUZ1_Y")
local GUNFUZ2_X = get_param_handle("GUNFUZ2_X")
local GUNFUZ2_Y = get_param_handle("GUNFUZ2_Y")
GUNFUZ1_X:set(0.1)
GUNFUZ1_Y:set(-0.12)
GUNFUZ2_X:set(0.45)
GUNFUZ2_Y:set(0.7)

local DC1_BUS = get_param_handle("DC1_BUS")
local DC2_BUS = get_param_handle("DC2_BUS")
local AC1_BUS = get_param_handle("AC1_BUS")
local AC2_BUS = get_param_handle("AC2_BUS")
local DC_ONOFF = get_param_handle("DC_ONOFF")
local AC_ONOFF = get_param_handle("AC_ONOFF")
local AVIONICJUNCTION = get_param_handle("AVIONICJUNCTION")

local CURMODE 	= get_param_handle("CURMODE") 

local SOUNDEVENTSTR = get_param_handle("SOUNDEVENTSTR")
local SOUNDEVENT = get_param_handle("SOUNDEVENT")
local ELECSYS_STATE = get_param_handle("ELECSYS_STATE")
local BIRTHPLACE = get_param_handle("BIRTHPLACE_lua")
SOUNDEVENT:set(-1)

local ShowCurtainParam = get_param_handle("ShowCurtainParam")
ShowCurtainParam:set(0)

local ALARM_VOL  = get_param_handle("ALARM_VOL")

SU34_AVIONICS_POWER = true
local BATT1_SW_STATE    = get_param_handle("BATT1_SW_STATE")	--OVEL
local BATT2_SW_STATE    = get_param_handle("BATT2_SW_STATE")	--OVEL
local INV1_SW_STATE     = get_param_handle("INV1_SW_STATE")	    --OVEL
local INV2_SW_STATE     = get_param_handle("INV2_SW_STATE")	    --OVEL
local GEN1_SW_STATE     = get_param_handle("GEN1_SW_STATE")	    --OVEL
local GEN2_SW_STATE     = get_param_handle("GEN2_SW_STATE")	    --OVEL
local BATT1_27V         = get_param_handle("BATT1_27V")	  		--OVEL
local BATT2_27V         = get_param_handle("BATT2_27V")	  		--OVEL

local GROUND_HOT  = 0
local CURSOUND = 0

local CockpitLanguage_lua = get_param_handle("CockpitLanguage_lua")
if 	LockOn_Options.cockpit_language == 'russian' or 
	LockOn_Options.cockpit_language == 'native' then
		CockpitLanguage_lua:set(2)
	else
		CockpitLanguage_lua:set(1)
end

function post_initialize()
	str_ptr = string.sub(tostring(electric_system.link),10)
	get_param_handle("SU30_ELEC_PTR"):set(str_ptr)
	ALARM_VOL:set(1)
	ShowCurtain = get_aircraft_property("ShowCurtain")
	if ShowCurtain == 1 then
		ShowCurtainParam:set(1)
	end	
	--**********
	InitializeSoundSystem()
	--*********************************
	electric_system:performClickableAction(3070, -1.0, true)
	--*********************************
	
	local abstime = get_absolute_model_time()
	timenow_val = get_model_time()
    local hours24 = abstime/3600.0
	
	if hours24 >= 18.0 then
		electric_system:performClickableAction(get_cmd_ID("LAMPSBRT_knob"), 0.7, true)
		electric_system:performClickableAction(get_cmd_ID("LAMPSBRTR_knob"), 0.3, true)
	else
		electric_system:performClickableAction(get_cmd_ID("LAMPSBRT_knob"), 1.0, true)
		electric_system:performClickableAction(get_cmd_ID("LAMPSBRTR_knob"), 1.0, true)
	end
	
    local birth = LockOn_Options.init_conditions.birth_place
    SU34_AVIONICS_POWER = (birth ~= "GROUND_COLD")

	-- electric_system:performClickableAction(get_cmd_ID("LAMPSBRT_knob"), 1.0, true)
	-- electric_system:performClickableAction(get_cmd_ID("LAMPSBRTR_knob"), 1.0, true)
    if birth=="AIR_HOT" then
		electric_system:performClickableAction(get_cmd_ID("GEARLEV"), 1, true)
	end
	if birth=="GROUND_HOT" or (IS_SU34 and birth=="GROUND_COLD") then
		electric_system:performClickableAction(get_cmd_ID("NOSEWS-SW"), 1, true)
	end

	SU34_NEED_GEAR_DOWN = IS_SU34 and birth ~= "AIR_HOT"
	if SU34_NEED_GEAR_DOWN then
		electric_system:performClickableAction(get_cmd_ID("GEARLEV"), 0, true)
		run_action(nil, Keys.PlaneGearDown)
	end

    if birth=="GROUND_HOT" or birth=="AIR_HOT" or (IS_SU34 and birth=="GROUND_COLD") then
		BIRTHPLACE:set(1)
		electric_system:performClickableAction(get_cmd_ID("BATTERY1"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("BATTERY2"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("GENRATOR1"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("GENRATOR2"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("INVERTER1"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("INVERTER2"), 1, true)
	   
    	electric_system:performClickableAction(get_cmd_ID("SW-POWER-I-1"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("SW-POWER-II-1"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("SW-AVIONIC-I-1"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("SW-AVIONIC-II-1"), 1, true)
    	electric_system:performClickableAction(get_cmd_ID("SW-WEAPON-I-1"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("SW-WEAPON-II-1"), 1, true)
	   
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS001"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS002"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS003"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS004"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS005"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS006"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS007"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS008"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS009"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS010"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("PANELAVIONICS011"), 1, true)
	   
		electric_system:performClickableAction(get_cmd_ID("NAVLIGHT_SW"), 0.1, true)
		electric_system:performClickableAction(get_cmd_ID("LANDINGLIGHT"), -1, true)
		electric_system:performClickableAction(get_cmd_ID("FLIGHTID"), 0.1, true)
		electric_system:performClickableAction(get_cmd_ID("REFULE-MODE"), -1.0, true)
		electric_system:performClickableAction(get_cmd_ID("FLAPS-MODE"), -1.0, true)
		
		electric_system:performClickableAction(get_cmd_ID("MASTERWARN"), 1, true)

	if hours24 >= 18.0 then
		electric_system:performClickableAction(get_cmd_ID("INSTLIGHT_knob"), 1, true)
		electric_system:performClickableAction(get_cmd_ID("INSTLIGHTR_knob"), 1, true)
	else
		electric_system:performClickableAction(get_cmd_ID("INSTLIGHT_knob"), 0, true)
		electric_system:performClickableAction(get_cmd_ID("INSTLIGHTR_knob"), 0, true)
	end
	
	   dispatch_action(nil, 280)

	   GROUND_HOT = 1
	   -- run_action(nil, Keys.PowerOnOff)

	end
	
		run_action(nil, Keys.PlaneResetMasterWarning)
	
-- show_FC3_UHD(GROUND_HOT)
end

vPowerOnOff_cmd = 0
local tmp_timeer_scan = 0
 
function SetCommand(command,value)
	if IS_SU34 and command == Keys.PowerOnOff then
		SU34_AVIONICS_POWER = not SU34_AVIONICS_POWER
		print_message_to_user(SU34_AVIONICS_POWER and "Avionics power ON" or "Avionics power OFF")
		return
	end
	msgDebug ("Electrical command"..command.." Val="..value)
   -- Keys  
	if command == device_systems.PlaneLightsMode then	
		electric_system:performClickableAction(get_cmd_ID("NAVLIGHT_SW"), get_carg_val(get_cmd_ID("NAVLIGHT_SW")), true)
    elseif command == device_systems.AirbrakeExtend then
		msgDebug ("BRAKE".. get_carg_val(get_cmd_ID("SPEED-BRAKE")))
		if value == 1 then
			electric_system:performClickableAction(get_cmd_ID("SPEED-BRAKE"), 1, true)
		elseif value == -1 then
			if get_carg_val(get_cmd_ID("SPEED-BRAKE")) == 1 then
				electric_system:performClickableAction(get_cmd_ID("SPEED-BRAKE"), 0, true)
				run_action(true, device_systems.AirbrakeRetract)
			else
				electric_system:performClickableAction(get_cmd_ID("SPEED-BRAKE"), 1, true)
				run_action(true, device_systems.AirbrakeExtend)
			end
		end
	elseif command == device_systems.AirbrakeRetract then	
		electric_system:performClickableAction(get_cmd_ID("SPEED-BRAKE"), 0, true)
	elseif command == device_systems.FuelProbLightOnOff then	
		electric_system:performClickableAction(get_cmd_ID("FUELPROBLIGHT"), 1 - get_carg_val(get_cmd_ID("FUELPROBLIGHT")), true)
	elseif command == device_systems.NoseWheelSteeringOnOff then	 
		electric_system:performClickableAction(get_cmd_ID("NOSEWS-SW"),  1 - get_carg_val(get_cmd_ID("NOSEWS-SW")), true)
		
	elseif command == device_systems.deploychute then	
		msgDebug ("deploychute"..value)
		local tmp_value = value
		if get_carg_val(get_cmd_ID("CHUTE-DEPLOY")) == 1 then
			tmp_value = 0
		else
			tmp_value = 1
		end		
		electric_system:performClickableAction(get_cmd_ID("CHUTE-DEPLOY"),  tmp_value, true)			
	elseif command == device_systems.resetchute then	 
		msgDebug ("deploychute"..value)
		local tmp_value = value
		if get_carg_val(get_cmd_ID("CHUTE-RESET")) == 1 then
			tmp_value = 0
		else
			tmp_value = 1
		end			
		electric_system:performClickableAction(get_cmd_ID("CHUTE-RESET"),  tmp_value, true)	
	elseif command == 3070 then	
		if	get_carg_val(3070) == -1 then
			get_param_handle('FCS_Refuel_Mode'):set(2)
		elseif	get_carg_val(3070) == 0 then
			get_param_handle('FCS_Refuel_Mode'):set(0)
		elseif	get_carg_val(3070) == 1 then
			get_param_handle('FCS_Refuel_Mode'):set(1)
		end
	elseif command == device_systems.refuel_mode then	
		
		local tmp_value = value
		if get_carg_val(3070) == 1 then
			tmp_value = -1
		elseif get_carg_val(3070) == -1 then
			tmp_value = 0
		else
			tmp_value = 1
		end
		electric_system:performClickableAction(3070, tmp_value, true)
		
		-- electric_system:performClickableAction(get_carg_val(3070), true)
		if	get_carg_val(3070) == -1 then
			get_param_handle('FCS_Refuel_Mode'):set(2)
		elseif	get_carg_val(3070) == 0 then
			get_param_handle('FCS_Refuel_Mode'):set(0)
		elseif	get_carg_val(3070) == 1 then
			get_param_handle('FCS_Refuel_Mode'):set(1)
		end
		
	elseif command == device_systems.FuelProbOnOff then	 
	
		electric_system:performClickableAction(get_cmd_ID("FUELPROBEXTEND"), 1 - get_carg_val(get_cmd_ID("FUELPROBEXTEND")), true)
		get_param_handle("FUELPROBEXTEND"):set(1- get_param_handle("FUELPROBEXTEND"):get())
		if AC_ONOFF:get() == 1 or IS_SU34 then
			run_action(nil, Keys.PlaneAirRefuel, get_param_handle("FUELPROBEXTEND"):get())
		end
		--***********************
 		get_param_handle("MFD1SCREEN"):set(0)
		get_param_handle("MFD1SCREEN"):set(0)
		
		if get_param_handle("FUELPROBEXTEND"):get() == 1 then
			prev_mfd3_mode = get_param_handle("SU30MFD3MODE"):get()
			get_param_handle("SU30MFD3MODE"):set(SUB_PAGE_ID.MFWS)
			toggleSubModes(3, SUB_PAGE_ID.MFWS, SUB_PAGE_ID.RFL)
		else
			get_param_handle("SU30MFD3MODE"):set(prev_mfd3_mode)
			if get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RFL):get() == 1 then
				get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RFL):set(0)	
				get_param_handle("SU30MFD3S".. SUB_PAGE_ID.ENG):set(1)
			end
		end
		
	elseif command == 6673 then
		if value == -1 then 
			get_param_handle("A2GRADAR"):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAA):set(1)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAS):set(0)
		else
			get_param_handle("A2GRADAR"):set(1)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAA):set(0)
			get_param_handle("SU30MFD3S".. SUB_PAGE_ID.RDRAS):set(1)			
		end
	elseif command == Keys.PlaneWheelBrakeOn then	
		R_WHEELRAKE_C = 1
		L_WHEELRAKE_C = 1	
	elseif command == Keys.PlaneWheelBrakeOff then	
		R_WHEELRAKE_C = 0
		L_WHEELRAKE_C = 0
	elseif command == Keys.PlaneWheelBrakeLeftOn then	
		L_WHEELRAKE_C = 1
	elseif command == Keys.PlaneWheelBrakeLeftOff then	
		L_WHEELRAKE_C = 0		
	elseif command == Keys.PlaneWheelBrakeRightOn then	
		R_WHEELRAKE_C = 1
	elseif command == Keys.PlaneWheelBrakeRightOff then	
		R_WHEELRAKE_C = 0			
	elseif command == Keys.PlaneWheelParkingBrake then	
		msgDebug ("Parking Brake On/Off")
		local tmp_value = value
		if get_carg_val(get_cmd_ID("BRAKE-LEV")) == 1 then
				tmp_value = 0
			else
				tmp_value = 1
			end
		electric_system:performClickableAction(get_cmd_ID("BRAKE-LEV"), tmp_value, true)		

	elseif command == Keys.Plane_P_51_WarEmergencyPower   then	
		msgDebug ("COMBAT-MODE "..value)
		local tmp_value = value
		if get_carg_val(get_cmd_ID("COMBAT-MODE")) == 1 then
				tmp_value = 0
			else
				tmp_value = 1
			end
		electric_system:performClickableAction(get_cmd_ID("COMBAT-MODE"), tmp_value, true)
		
	elseif command == device_systems.CanopyOnOff   then	
		local tmp_value = value
		if value == -1 then
			if get_carg_val(get_cmd_ID("CANOPYLEV")) == 1 then
				tmp_value = 0
			else
				tmp_value = 1
			end
		end
		electric_system:performClickableAction(get_cmd_ID("CANOPYLEV"), tmp_value, true)
		
	elseif  command == device_systems.GearUpDn then 
		local tmp_value = value

		if value == -1 then
			if get_carg_val(3025) == 1 then
				tmp_value = 0
			else
				tmp_value = 1
			end
		end		
		electric_system:performClickableAction(get_cmd_ID("GEARLEV"), tmp_value, true)
		run_action(nil, 3025, tmp_value)
	elseif  command == Keys.PlaneFormationLightsDecrease then 
        msgDebug ("PlaneFormationLightsDecrease "..tostring(get_carg_val(3116)))
		if value >= 0 and get_carg_val(3116)>0 then
			electric_system:performClickableAction( 3116, get_carg_val(3116)-0.1, true)
		end
	elseif  command == Keys.PlaneFormationLightsIncrease then 
        msgDebug ("PlaneFormationLightsDecrease "..tostring(get_carg_val(3116)))
		if value >= 0 and get_carg_val(3116) <1.0 then
			electric_system:performClickableAction( 3116, get_carg_val(3116)+0.1, true)
		end
	elseif  command == Keys.PlaneLGPLandLight then 
        msgDebug ("PlaneLGPLandLight "..tostring(get_carg_val(3007)))
		if value >= 0  then
			electric_system:performClickableAction( 3007, 1, true)
		end		
	elseif  command == Keys.PlaneLGPTaxiLight then 
        msgDebug ("PlaneLGPTaxiLight "..tostring(get_carg_val(3007)))
		if value >= 0  then
			electric_system:performClickableAction( 3007, -1, true)
		end		
	elseif  command == device_systems.PlaneLightNAVMode then 
        msgDebug ("PlaneLightNAVMode "..tostring(get_carg_val(3119)))
		if value > 0 then
			if get_carg_val(3119) >= 0.4 then
				electric_system:performClickableAction( 3119, 0, true)
			else
				electric_system:performClickableAction( 3119, get_carg_val(3119)+0.1, true)
			end
		end
		
	elseif  command == Keys.PlaneLGPLightsOff then 
		electric_system:performClickableAction( 3007, 0, true)
	elseif  command == Keys.Plane_SpotLight_left then 
        msgDebug ("PlaneHeadLightOnOff "..tostring(value))
		if value > 0  then
			if get_carg_val(3007) == 1 then 
				electric_system:performClickableAction( 3007, -1, true)
			elseif get_carg_val(3007) == 0 then 
				electric_system:performClickableAction( 3007, 1, true)
			elseif get_carg_val(3007) == -1 then 
				electric_system:performClickableAction( 3007, 0, true)
			end
		end				
	end
	
	if (command == get_cmd_ID("ALTIPRESSURE-KNOB")) then
        msgDebug ("ALTIPRESSURE-KNOB "..tostring(value))
        if (value == 1) then
            run_action(nil, Keys.AltimeterPressureIncrease)
        elseif (value == -1) then
            run_action(nil, Keys.AltimeterPressureDecrease)
        end
    elseif (command == get_cmd_ID("ADI-LEVEL")) then
        ADILEVELVAL:set(value * math.rad(90))
    end
	
	if command == get_cmd_ID("CANOPYLEV")  then	
		run_action(false, Keys.PlaneFonar)
		
	elseif command == get_cmd_ID("MIRRORLEV")  then	
		run_action(false, Keys.ToggleMirrors)		
	end

	--------OVEL
	if (command == get_cmd_ID("GENRATOR1")) then
        msgDebug ("GENRATOR1"..tostring(value))
        if (value == 1) then
            GEN1_SW_STATE:set(1) 
        elseif (value == 0) then
            GEN1_SW_STATE:set(0) 
        end
    end

	if (command == get_cmd_ID("GENRATOR2")) then
        msgDebug ("GENRATOR2"..tostring(value))
        if (value == 1) then
            GEN2_SW_STATE:set(1) 
        elseif (value == 0) then
            GEN2_SW_STATE:set(0) 
        end
    end

	if (command == get_cmd_ID("INVERTER1")) then
        msgDebug ("INVERTER1"..tostring(value))
        if (value == 1) then
            INV1_SW_STATE:set(1) 
        elseif (value == 0) then
            INV1_SW_STATE:set(0) 
        end
    end

	if (command == get_cmd_ID("INVERTER2")) then
        msgDebug ("INVERTER2"..tostring(value))
        if (value == 1) then
            INV2_SW_STATE:set(1) 
        elseif (value == 0) then
            INV2_SW_STATE:set(0) 
        end
    end

	if (command == get_cmd_ID("BATTERY1")) then
        msgDebug ("BATTERY1"..tostring(value))
        if (value == 1) then
            BATT1_SW_STATE:set(1) 
			BATT1_27V:set(100) 
        elseif (value == 0) then
            BATT1_SW_STATE:set(0)
			BATT1_27V:set(0) 
        end
    end

	if (command == get_cmd_ID("BATTERY2")) then
        msgDebug ("BATTERY2"..tostring(value))
        if (value == 1) then
            BATT2_SW_STATE:set(1)
			BATT2_27V:set(100)  
        elseif (value == 0) then
            BATT2_SW_STATE:set(0) 
			BATT2_27V:set(0) 
        end
    end
		
end

local msg_id = 1
local tmp_timeer_step = 1

get_param_handle('REARMING'):set(0)
local elec_tajmer = 0

function update()
	if IS_SU34 then
		DC_ONOFF:set(1)
		AC_ONOFF:set(1)
		RFPOWER_STATE_SU34 = RFPOWER_STATE_SU34 or get_param_handle("RFPOWER_STATE")
		RFPOWER_STATE_SU34:set(SU34_AVIONICS_POWER and 1 or 0)
		RADARPOWER_STATE_SU34 = RADARPOWER_STATE_SU34 or get_param_handle("RADARPOWER_STATE")
		RADARPOWER_STATE_SU34:set(1)
	end
	if IS_SU34 and not SU34_DEFAULTS_DONE then
		SU34_DEF_TICK = (SU34_DEF_TICK or 0) + 1
		if SU34_DEF_TICK == 100 then
			for i = 1, 100 do run_action(nil, Keys.PlaneThreatWarnSoundVolumeUp) end
		end
		if SU34_DEF_TICK >= 100 and SU34_DEF_TICK < 160 then
			run_action(nil, Keys.HUDBrightnessUp, 1)
		elseif SU34_DEF_TICK == 160 then
			run_action(nil, Keys.HUDBrightnessUp, 0)
			SU34_DEFAULTS_DONE = true
		end
	end
	if SU34_NEED_GEAR_DOWN then
		SU34_GEAR_TICK = (SU34_GEAR_TICK or 0) + 1
		if SU34_GEAR_TICK <= 750 then
			if SU34_GEAR_TICK % 25 == 0 then run_action(nil, Keys.PlaneGearDown) end
		else
			SU34_NEED_GEAR_DOWN = false
		end
	end

	local CANOPYLEV_Ref = get_clickable_element_reference("CANOPY-LEV")
	CANOPYLEV_Ref:update()
	local GEARLEV_Ref = get_clickable_element_reference("GEAR-LEV")
	GEARLEV_Ref:update()
	local SPEED_BRAKE = get_clickable_element_reference("SPEED-BRAKE")
	SPEED_BRAKE:update()
	local THV_SW = get_clickable_element_reference("THV-SW")
	THV_SW:update()
  
	-- Battery Status
	electric_system:DC_Battery_on( DC_ONOFF:get() == 1  )
	electric_system:AC_Generator_1_on( AC_ONOFF:get() == 1)
	electric_system:AC_Generator_2_on( AC_ONOFF:get() == 1)

	DC1_BUS:set(electric_system:get_DC_Bus_1_voltage() * DC_ONOFF:get())
	DC2_BUS:set(electric_system:get_DC_Bus_2_voltage() * DC_ONOFF:get())
	
	AC1_BUS:set(electric_system:get_AC_Bus_1_voltage() * AC_ONOFF:get())
	AC2_BUS:set(electric_system:get_AC_Bus_2_voltage() * AC_ONOFF:get())

	-- AC1_BUS:set(118 * AC_ONOFF:get())
	-- AC2_BUS:set(118 * AC_ONOFF:get())
	
	if vPowerOnOff_cmd == 0 and AVIONICJUNCTION:get() == 1 then
		if GROUND_HOT == 0 then
			run_action(nil, 315)
			show_FC3_UHD(false)
		end
		-- show_FC3_UHD(GROUND_HOT)
		vPowerOnOff_cmd = 1
	end	
	
	if SOUNDEVENT:get() == 1 then
		local msg_tab = split(SOUNDEVENTSTR:get(), "+")
			if #msg_tab > 0 then
				tmp_timeer_scan = tmp_timeer_scan + 1
				if tmp_timeer_scan == (tmp_timeer_step) then
					local msg_name = split(msg_tab[msg_id],":")
					if #msg_name >= 2 then
						CURSOUND = Alertes_Sounds[msg_name[1]]
						Alertes_Sounds[msg_name[1]]:play_once()
						tmp_timeer_step = tonumber(msg_name[2])
						msg_id = msg_id + 1
						tmp_timeer_scan = 0
					end
				end
			end
		if msg_id > #msg_tab and tmp_timeer_scan >= (tmp_timeer_step) then
			tmp_timeer_scan = 0
			SOUNDEVENT:set(0)
			msg_id = 1
		end
	elseif SOUNDEVENT:get() == 0 then
		SOUNDEVENT:set(-1)
		if SOUNDEVENTSTR:get() ~= nil then
			local msg_name = split(SOUNDEVENTSTR:get(),":") 
			Alertes_Sounds[msg_name[1]]:stop()
		end
	elseif SOUNDEVENT:get() == -1 then
		tmp_timeer_scan = 0
		tmp_timeer_step = 1
	end
	-- if elec_tajmer >= 500 and CURSOUND ~= 0 then
		-- if CURSOUND:is_playing() then
			-- CURSOUND:stop()
		-- end
	-- end
	
end

if ELECSYS_STATE:get() == 0 then 
	elec_tajmer = elec_tajmer + 1
else
	elec_tajmer = 0
end

electric_system:listen_event("GroundPowerOn")
electric_system:listen_event("GroundPowerOff")	
electric_system:listen_event("WheelChocksOn")
electric_system:listen_event("WheelChocksOff")
electric_system:listen_event("WeaponRearmSingleStepComplete")
electric_system:listen_event("WeaponRearmFirstStep")
electric_system:listen_event("WeaponRearmComplete")

electric_system:listen_event("RefuelDone")
electric_system:listen_event("OnNewNetPlane")
electric_system:listen_event("LinkNOPtoNet")
electric_system:listen_event("UnlinkNOPfromNet")
electric_system:listen_event("CanopyOpen")
electric_system:listen_event("CanopyClose")
electric_system:listen_event("switch_datalink")

electric_system:listen_event("refuel")
electric_system:listen_event("refuelcomplete")
electric_system:listen_event("refueldone")

electric_system:listen_event("HMSDone")
electric_system:listen_event("NVGDone")
electric_system:listen_event("CrewHMSDone")
electric_system:listen_event("CrewNVGDone")

function CockpitEvent(event, val)
	-- print_message_to_user("Event:"..event.." / val="..tostring(val))
 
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

need_to_be_closed = false -- close lua state after initialization
