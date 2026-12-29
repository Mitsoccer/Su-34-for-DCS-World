dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.common_script_path.."elements_defs.lua")
dofile(LockOn_Options.script_path.."functions.lua")

local dev = GetSelf()
local update_time_step = 0.02 --update will be called 50 times per second
make_default_activity(update_time_step)
local sensor_data = get_base_data()
local show_debug_info = false

-- ****************************************************
-- Controllers PARAMs for on screen info on MFDs
-- ****************************************************
local ALT_BARO = get_param_handle("ALT_BARO")
local param_Mach = get_param_handle("PARAM_Mach")
local param_TAS = get_param_handle("PARAM_TAS")
local param_IAS = get_param_handle("PARAM_IAS")
local param_SAS = get_param_handle("PARAM_SAS")
local param_SV = get_param_handle("PARAM_SV")
local param_Heading = get_param_handle("PARAM_Heading")
local param_MagHead = get_param_handle("PARAM_MagHead")
local param_SideSlip = get_param_handle("PARAM_SideSlip")
local param_Roll = get_param_handle("PARAM_Roll")
local param_Pitch = get_param_handle("PARAM_Pitch")
local param_Pitch1 = get_param_handle("PARAM_Pitch1")
local param_TotalFuel = get_param_handle("PARAM_TotalFuel")
local param_AOA = get_param_handle("PARAM_AOA")
local param_Takeoff = get_param_handle("PARAM_Takeoff")
local param_Touchdown = get_param_handle("PARAM_Touchdown")
local param_LiftLoad = get_param_handle("PARAM_LiftLoad")
local param_TrolleyAttached = get_param_handle("PARAM_TrolleyAttached")
local param_GroundStop = get_param_handle("PARAM_GroundStop")
local param_Throttle = get_param_handle("PARAM_Throttle")
local param_RALT = get_param_handle("PARAM_RALT")
local param_BALT_KM = get_param_handle("param_BALT_KM")
local param_BALT_M = get_param_handle("param_BALT_M")
local param_Lift = get_param_handle("PARAM_Lift")
local param_Drag = get_param_handle("PARAM_Drag")
local param_VV = get_param_handle("PARAM_VV")

local param_Gs = get_param_handle("PARAM_Gs")
 
--OVEL
local param_EngL_RPM = get_param_handle("RPM_ENG1") 
local param_EngR_RPM = get_param_handle("RPM_ENG2") 
local GEN1_STATE = get_param_handle("GEN1_STATE")    
local GEN2_STATE = get_param_handle("GEN2_STATE")    
local INV1_STATE = get_param_handle("INV1_STATE")    
local INV2_STATE = get_param_handle("INV2_STATE") 
local COMM_STATE = get_param_handle("COMM_STATE") 
local INV1_SW_STATE = get_param_handle("INV1_SW_STATE") 
local INV2_SW_STATE = get_param_handle("INV2_SW_STATE") 
local BATT2_SW_STATE = get_param_handle("BATT2_SW_STATE") 
local BATT1_SW_STATE = get_param_handle("BATT1_SW_STATE") 
local GEN1_SW_STATE = get_param_handle("GEN1_SW_STATE") 
local GEN2_SW_STATE = get_param_handle("GEN2_SW_STATE") 
local VHF1POWER_STATE = get_param_handle("VHF1POWER_STATE") 
local VHF2POWER_STATE = get_param_handle("VHF2POWER_STATE") 
local POWER_SUPPLY_STATE = get_param_handle("POWER_SUPPLY_STATE") 
local DC_27_STATE = get_param_handle("DC_27_STATE") 
local AC_115_200_STATE = get_param_handle("AC_115_200_STATE") 
local HYDRO1STATE = get_param_handle("HYDPUMP1") 
local HYDRO2STATE = get_param_handle("HYDPUMP2") 
local FAILURE_STATE = get_param_handle("FAILURE_STATE") 
local AC1_115V    	    = get_param_handle("AC1_115V")	  		--OVEL
local AC2_115V          = get_param_handle("AC2_115V")	  		--OVEL	

local TURBO_COOL_L = get_param_handle("COOL_STATE_L")
local TURBO_COOL_R = get_param_handle("COOL_STATE_R")
local T4_L = get_param_handle("T4_L")
local T4_R = get_param_handle("T4_R")
local leftThrottle = get_param_handle("LeftThrottle")
local rightThrottle = get_param_handle("RightThrottle")

local TURBO_COOL_L_GROUND = get_param_handle("TURBO_COOL_L_GROUND")		--OVEL
local TURBO_COOL_R_GROUND = get_param_handle("TURBO_COOL_R_GROUND")		--OVEL
local STARTER_LEFT = get_param_handle("STARTER_LEFT")	--OVEL
local STARTER_RIGHT = get_param_handle("STARTER_RIGHT")		--OVEL
local ENGINE_LEFT_STOP = get_param_handle("ENGINE_LEFT_STOP")		--OVEL
local ENGINE_RIGHT_STOP = get_param_handle("ENGINE_RIGHT_STOP")		--OVEL
local ENGINE_LEFT_RPM_VISIBLE = get_param_handle("ENGINE_LEFT_RPM_VISIBLE")		--OVEL
local ENGINE_RIGHT_RPM_VISIBLE = get_param_handle("ENGINE_RIGHT_RPM_VISIBLE")		--OVEL
local ENGINE_LEFT_TEMP_VISIBLE = get_param_handle("ENGINE_LEFT_TEMP_VISIBLE")		--OVEL
local ENGINE_RIGHT_TEMP_VISIBLE = get_param_handle("ENGINE_RIGHT_TEMP_VISIBLE")		--OVEL
local FBW_READY = get_param_handle("FBW_READY")		--OVEL
local PMT_LEFT_ON = get_param_handle("PMT_LEFT_ON")		--индикация лампы ПМТ на МФД-КИСС при запуске левого двигателя - OVEL
local PMT_RIGHT_ON = get_param_handle("PMT_RIGHT_ON")		--индикация лампы ПМТ на МФД-КИСС при запуске правого двигателя - OVEL

-- **************************************************** 
-- Keys to watch
-- **************************************************** 
 

function post_initialize()

end

function SetCommand(command,value)
	-- print_message_to_user("command="..command)
end

function updateMFDParams() 

        local mach = sensor_data.getTrueAirSpeed() / 310

        if (mach < 0.1) then
                mach = 0
        end	

        param_Mach:set(mach)
        param_TAS:set(sensor_data.getTrueAirSpeed()*3.6)
        param_IAS:set(sensor_data.getIndicatedAirSpeed()*3.6)
        param_SAS:set(sensor_data.getSelfAirspeed()*3.6)
        param_SV:set(sensor_data.getSelfVelocity()*3.6)
        param_Heading:set(sensor_data.getHeading())
        param_MagHead:set(sensor_data.getMagneticHeading())
	--[[
		aos_p = sensor_data.getAngleOfSlide()
		if aos_p<=-6 then
			aos_p = -6
		elseif aos_p>=6 then
			aos_p = 6
		end		
        param_SideSlip:set(aos_p)
		]]

		-- ВЫЧИСЛЕНИЕ УГЛА ОТКЛОНЕНИЯ ИНДИКАТОРА БОКОВОГО СКОЛЬЖЕНИЯ на ИЛС - OVEL
		--***************************************************************************
    	local AoS = math.deg(sensor_data.getAngleOfSlide())
		--if param_IAS:get() < 100 then AoS = 0 end 
		if AoS < -250 then AoS = -250 end		--OVEL
    	if AoS > 250 then AoS = 250 end			--OVEL
		param_SideSlip:set(AoS)
    
        
		-- param_Pitch1:set(-sensor_data.getPitch())
        param_Roll:set(-sensor_data.getRoll())
        param_Pitch:set((sensor_data.getPitch() * 180) / 3.14)
		
        -- param_TotalFuel:set(sensor_data.getTotalFuelWeight())
		local aoa_p = sensor_data.getAngleOfAttack() * 180/3.14
        if aoa_p <=-16 then
			aoa_p = -16
		elseif aoa_p >=41 then
			aoa_p = 41
		end
        param_AOA:set(aoa_p)
        param_Gs:set(sensor_data.getVerticalAcceleration())
        param_VV:set(sensor_data.getVerticalVelocity())
		param_RALT:set(sensor_data.getRadarAltitude())
        -- param_RALTFeet:set(sensor_data.getRadarAltitude()*3.281)
        -- param_IASKts:set(sensor_data.getIndicatedAirSpeed()*1.94)
		
		local bALt = ALT_BARO:get()
        param_BALT_M:set(mod(bALt,1000))
        param_BALT_KM:set(bALt / 1000)
		                       
end     


function update()
	-- ***********************************************************************************************
	-- Update PARAMs data for MFDs
	-- ***********************************************************************************************        
	updateMFDParams()

	------- cool
	local EngL_temp = sensor_data.getEngineLeftTemperatureBeforeTurbine() - 273
	local EngR_temp = sensor_data.getEngineRightTemperatureBeforeTurbine() - 273
	if EngL_temp < 100 then EngL_temp = 0 end
	if EngR_temp < 100 then EngR_temp = 0 end
	T4_L:set(EngL_temp)
	T4_R:set(EngR_temp)
	--T4_L:set(sensor_data.getEngineLeftTemperatureBeforeTurbine() -273)
	--T4_R:set(sensor_data.getEngineRightTemperatureBeforeTurbine() -273)
	leftThrottle:set(get_cockpit_draw_argument_value(2044))
	rightThrottle:set(get_cockpit_draw_argument_value(2043))

--TURBO COOL - in AIR
		if param_EngL_RPM:get() > 91.5 or T4_L:get() > 615 or leftThrottle:get()> 0.935 then 
	TURBO_COOL_L:set(1)
	elseif param_EngL_RPM:get() < 91.5 and T4_L:get() < 606 and leftThrottle:get()< 0.9 then
	TURBO_COOL_L:set(0)
	end
		if param_EngR_RPM:get() > 91.5 or T4_R:get() > 615 or rightThrottle:get()> 0.935 then 
	TURBO_COOL_R:set(1)
	elseif param_EngR_RPM:get() < 91.5 and T4_R:get() < 606 and rightThrottle:get()< 0.9 then
	TURBO_COOL_R:set(0)
	end

--ПАРАМЕТР РАБОТЫ СТАРТЕРА - OVEL	
	if STARTER_LEFT:get() == 1 and param_EngL_RPM:get() > 53 then 		
		STARTER_LEFT:set(0) 		--индикатор на МФД "ЗАПУСК"			
	end

	if STARTER_RIGHT:get() == 1 and param_EngR_RPM:get() > 53 then 	
		STARTER_RIGHT:set(0) 		--индикатор на МФД "ЗАПУСК"
	end	
	
--TURBO COOL - on the GROUND - индикатор ОХЛ при запуске двигателя на земле - OVEL
	if T4_L:get() > 500 and param_TAS:get() < 200 then 
		TURBO_COOL_L_GROUND:set(1)
	elseif T4_L:get() < 480 or ENGINE_LEFT_STOP:get() == 1 then
		TURBO_COOL_L_GROUND:set(0)			
	end

	if T4_R:get() > 510 and param_TAS:get() < 200 then 
		TURBO_COOL_R_GROUND:set(1)
	elseif T4_R:get() < 490 or ENGINE_RIGHT_STOP:get() == 1 then
		TURBO_COOL_R_GROUND:set(0)			
	end

--ПАРАМЕТР ОТОБРАЖЕНИЯ ОБОРОТОВ ДВИГАТЕЛЕЙ после значение оборотов свыше 9% - OVEL
	if param_EngL_RPM:get() > 10 then 
			ENGINE_LEFT_RPM_VISIBLE:set(1)
		elseif param_EngL_RPM:get() < 10 then
			ENGINE_LEFT_RPM_VISIBLE:set(0)
		end
			
	if param_EngR_RPM:get() > 10 then 
			ENGINE_RIGHT_RPM_VISIBLE:set(1)
		elseif param_EngR_RPM:get() < 10 then
			ENGINE_RIGHT_RPM_VISIBLE:set(0)
		end

--ПАРАМЕТР ОТОБРАЖЕНИЯ ШКАЛЫ ТЕМПЕРАТУРЫ ДВИГАТЕЛЕЙ ДО/ПОСЛЕ ЗАПУСКА - OVEL
	if param_EngL_RPM:get() > 55 then 
		ENGINE_LEFT_TEMP_VISIBLE:set(1)
	elseif param_EngL_RPM:get() < 55 then
		ENGINE_LEFT_TEMP_VISIBLE:set(0)
	end
		
	if param_EngR_RPM:get() > 55 then 
		ENGINE_RIGHT_TEMP_VISIBLE:set(1)
	elseif param_EngR_RPM:get() < 55 then
		ENGINE_RIGHT_TEMP_VISIBLE:set(0)
	end

--ПРОВЕРКА - ДВИГАТЕЛИ ЗАПУЩЕНЫ для КОНТРОЛЬ СДУ - OVEL
	if param_EngL_RPM:get() > 69 and param_EngR_RPM:get() > 69 and param_EngL_RPM:get() < 71 and param_EngR_RPM:get() < 71 then 
		FBW_READY:set(1)
	else 
		FBW_READY:set(0)
	end

--ПРОВЕРКА - включение индикатора ПМТ на МФД-КИСС при запуске левого двигателя - OVEL
	if param_EngL_RPM:get() > 5 and param_EngL_RPM:get() < 44 and STARTER_LEFT:get() == 1 then 
		PMT_LEFT_ON:set(1)
	else 
		PMT_LEFT_ON:set(0)
	end

--ПРОВЕРКА - включение индикатора ПМТ на МФД-КИСС при запуске правого двигателя - OVEL
	if param_EngR_RPM:get() > 5 and param_EngR_RPM:get() < 44 and STARTER_RIGHT:get() == 1 then 
		PMT_RIGHT_ON:set(1)
	else 
		PMT_RIGHT_ON:set(0)
	end

	------OVEL
	if param_EngL_RPM:get() > 32 and GEN1_SW_STATE:get() == 1 then 
		GEN1_STATE:set(1) 
	else 
		GEN1_STATE:set(0) 
	end 

	if param_EngR_RPM:get() > 32 and GEN2_SW_STATE:get() == 1 then 
		GEN2_STATE:set(1) 
	else 
		GEN2_STATE:set(0) 
	end 

	if BATT1_SW_STATE:get() == 1 and INV1_SW_STATE:get() == 1 and GEN1_STATE:get() == 1 then 
			INV1_STATE:set(1) 
	elseif BATT1_SW_STATE:get() == 1 and INV1_SW_STATE:get() == 1 and GEN1_STATE:get() == 0 then 
				INV1_STATE:set(2) 
		else
				INV1_STATE:set(0) 
	end

	if BATT2_SW_STATE:get() == 1 and INV2_SW_STATE:get() == 1 and GEN2_STATE:get() == 1 then 
			INV2_STATE:set(1) 
	elseif BATT2_SW_STATE:get() == 1 and INV2_SW_STATE:get() == 1 and GEN2_STATE:get() == 0 then 
			INV2_STATE:set(2) 
		else
			INV2_STATE:set(0) 
	end 

	if GEN1_STATE:get() == 1 or INV1_STATE:get() == 2 then 
		AC1_115V:set(100) 
	else 
		AC1_115V:set(0) 
	end

	if GEN2_STATE:get() == 1 or INV2_STATE:get() == 2 then 
		AC2_115V:set(100) 
	else 
		AC2_115V:set(0) 
	end
	
	
	if BATT1_SW_STATE:get() == 1 or BATT2_SW_STATE:get() == 1 then 
		DC_27_STATE:set(1) 
	else 
		DC_27_STATE:set(0) 
	end

	if INV1_STATE:get() == 2 or INV2_STATE:get() == 2 or GEN1_STATE:get() == 1 or GEN2_STATE:get() == 1 then 
		AC_115_200_STATE:set(1) 
	else 
		AC_115_200_STATE:set(0) 
	end

	if DC_27_STATE:get() == 1 and AC_115_200_STATE:get() == 1 then 
		POWER_SUPPLY_STATE:set(1) 
	else 
		POWER_SUPPLY_STATE:set(0) 
	end 

	if VHF1POWER_STATE:get() == 1 and VHF2POWER_STATE:get() == 1 then 
		COMM_STATE:set(1) 
	else 
		COMM_STATE:set(0) 
	end

	if VHF1POWER_STATE:get() == 0 or VHF2POWER_STATE:get() == 0 or POWER_SUPPLY_STATE:get() == 0 or GEN1_STATE:get() == 0 or 
	   GEN2_STATE:get() == 0      or BATT1_SW_STATE:get() == 0  or BATT2_SW_STATE:get() == 0     or INV1_STATE:get() == 0 or 
	   INV2_STATE:get() == 0      or HYDRO1STATE:get() == 0     or HYDRO2STATE:get() == 0 then 
		FAILURE_STATE:set(1) 
	else 
		FAILURE_STATE:set(0) 
	end
end
    

function mod(a, b)
        return a - (math.floor(a/b)*b)
end

function round(number)
	if (number - (number % 0.1)) - (number - (number % 1)) < 0.5 then
	  number = number - (number % 1)
	else
	  number = (number - (number % 1)) + 1
	end
   return number
end

need_to_be_closed = false -- close lua state after initialization


--[[

Functions Reference

getAngleOfAttack
getAngleOfSlide
getBarometricAltitude
getCanopyPos
getCanopyState
getEngineLeftFuelConsumption
getEngineLeftRPM
getEngineLeftTemperatureBeforeTurbine
getEngineRightFuelConsumption
getEngineRightRPM
getEngineRightTemperatureBeforeTurbine
getFlapsPos
getFlapsRetracted
getHeading
getHelicopterCollective
getHelicopterCorrection
getHorizontalAcceleration
getIndicatedAirSpeed
getLandingGearHandlePos
getLateralAcceleration
getLeftMainLandingGearDown
getLeftMainLandingGearUp
getMachNumber
getMagneticHeading
getNoseLandingGearDown
getNoseLandingGearUp
getPitch
getRadarAltitude
getRateOfPitch
getRateOfRoll
getRateOfYaw
getRightMainLandingGearDown
getRightMainLandingGearUp
getRoll
getRudderPosition
getSelfAirspeed
getSelfCoordinates
getSelfVelocity
getSpeedBrakePos
getStickPitchPosition
getStickRollPosition
getThrottleLeftPosition
getThrottleRightPosition
getTotalFuelWeight
getTrueAirSpeed
getVerticalAcceleration
getVerticalVelocity
getWOW_LeftMainLandingGear
getWOW_NoseLandingGear
getWOW_RightMainLandingGear

--]]

