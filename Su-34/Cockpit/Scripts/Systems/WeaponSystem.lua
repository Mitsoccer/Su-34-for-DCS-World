dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."../../config.lua")
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."devices.lua")
SU30_Pylons = {}
dofile(LockOn_Options.script_path.."MFD/device/func.lua")
dofile(LockOn_Options.script_path.."MFD/device/smsdata.lua")

aircraft = ""
if get_aircraft_type ~= nil then
	aircraft = get_aircraft_type()
end
FLANKER_Cfg = FLANKERS[aircraft]

weapon_system = GetSelf()
local gettext = require("i_18n")
_ = gettext.translate

update_time_step = 0.00001 --update will be called 50 times per second
make_default_activity(update_time_step)

sensor_data = get_base_data()

debug_mode = false
mfd_nbr = 7 

 function weapon_type_selected(weapon_id)
	if weapon_id == 'AA' then
		return 0.1
	elseif weapon_id == 'AG' or weapon_id == 'GB' then
		return 0.2
	elseif weapon_id == 'RK' then
		return 0.3
	elseif weapon_id == 'BB' then
		return 0.4
	end
	return 0
end

local Pylons_nbr = 12
for Pylons_id=1,Pylons_nbr do
	SU30_Pylons[Pylons_id] = { 
								isLoaded 	= get_param_handle("PYLON"..Pylons_id.."LOAD"),
								isSelected	= get_param_handle("PYLON"..Pylons_id.."SELECT"),
								pType 	   	= get_param_handle("PYLON"..Pylons_id.."TYPE"),
								ABR 	   	= get_param_handle("PYLON"..Pylons_id.."ABR"),
								name 	   	= get_param_handle("PYLON"..Pylons_id.."NAME"),
								data 	   	= get_param_handle("PYLON"..Pylons_id.."DATA"),
							  }			  
end 

--**********

local MODETXT_LST = {"NAV", "AA", "AG"}
local CURMODE = get_param_handle("CURMODE")

local CURRENTWEAPONTXT = get_param_handle("CURRENTWEAPONTXT")
local CURRENTWEAPONTXT_ABR = get_param_handle("CURRENTWEAPONTXT_ABR")		--OVEL

local FC3WEAPON = get_param_handle("FC3WEAPON")
local WEAPON_TYPE_INDC = get_param_handle("WEAPON_TYPE_INDC")

local MASTERARM = get_param_handle("MASTERARM")
local MASTERARM_TXT = get_param_handle("MASTERARMTXT")
local MASTERARM_vis = get_param_handle("MASTERARMVIS")
local PERMISSIONARM = get_param_handle("PERMISSIONARM")
local MODECANNON = get_param_handle("MODECANNON")

local JAMMERSTATE = get_param_handle("JAMMERSTATE")
local RADARSTATE  = get_param_handle("RADARSTATE")

local MASDEXPMODE   = get_param_handle("MASDEXPMODE")
local MASDTVMODE    = get_param_handle("MASDTVMODE")
local MASDFLIRMODE  = get_param_handle("MASDFLIRMODE")
local MASDLSRMODE   = get_param_handle("MASDLSRMODE")

local FLIRATTACHED  = get_param_handle("FLIRATTACHED")
local ELINTATTACHED = get_param_handle("ELINTATTACHED")

local WEAPONINTEGRITY = get_param_handle("WEAPONINTEGRITY")
local GUNCOUNT = get_param_handle("GUNCOUNT")

--[[ НУЖНО ДЛЯ ОТЛАДКИ
local PR = get_param_handle("PR") 	--TEST
P2 = get_param_handle("P2")		--TEST
P3 = get_param_handle("P3")		--TEST
P4 = get_param_handle("P4")		--TEST
P5 = get_param_handle("P5")		--TEST
P6 = get_param_handle("P6")		--TEST
P7 = get_param_handle("P7")		--TEST
P8 = get_param_handle("P8")		--TEST
P9 = get_param_handle("P9")		--TEST
P10 = get_param_handle("P10")		--TEST
P11 = get_param_handle("P11")		--TEST
QUANTITY_CHARGED_PYLON = get_param_handle("QUANTITY_CHARGED_PYLON")		--TEST
--QUANTITY_LAUNCHES = get_param_handle("QUANTITY_LAUNCHES")		--TEST
CYCLE = get_param_handle("CYCLE")		--TEST
KC = get_param_handle("KC")		--TEST
CWS_TARGET_1_EMITION_TYPE = get_param_handle("CWS_TARGET_1_EMITION_TYPE")		--TEST
]]

ESCORT_CONTROL = get_param_handle("ESCORT_CONTROL") 	--OVEL
QUANTITY_CHARGED_PYLON = get_param_handle("QUANTITY_CHARGED_PYLON")		--нужно для отладки
WEAPON_TIME = get_param_handle("WEAPON_TIME")
WEAPON_TIME_START = get_param_handle("WEAPON_TIME_START")	
WEAPON_TIME_CIRCLE_0_180 = get_param_handle("WEAPON_TIME_CIRCLE_0_180")		
WEAPON_TIME_CIRCLE_360 = get_param_handle("WEAPON_TIME_CIRCLE_360")		
WEAPON_TIME_MASK_0_180 = get_param_handle("WEAPON_TIME_MASK_0_180")		
WEAPON_TIME_MASK_180_360 = get_param_handle("WEAPON_TIME_MASK_180_360")		
WEAPON_TIME_VIS = get_param_handle("WEAPON_TIME_VIS")		
DEST_TEXT = get_param_handle("DEST_TEXT")		
CUR_TAS = get_param_handle("CUR_TAS")	
ON_COOL_73 = get_param_handle("ON_COOL_73")
COOL_73_PYLON_1 = get_param_handle("COOL_73_PYLON_1")
COOL_73_PYLON_2 = get_param_handle("COOL_73_PYLON_2")
COOL_73_PYLON_3 = get_param_handle("COOL_73_PYLON_3")
COOL_73_PYLON_10 = get_param_handle("COOL_73_PYLON_10")
COOL_73_PYLON_11 = get_param_handle("COOL_73_PYLON_11")
COOL_73_PYLON_12 = get_param_handle("COOL_73_PYLON_12")
MIN_DISTANCE_WEAPON = get_param_handle("MIN_DISTANCE_WEAPON")
MAX_DISTANCE_WEAPON = get_param_handle("MAX_DISTANCE_WEAPON")
LAUNCH = get_param_handle("LAUNCH")		-- тектовое сообщение ПР при выполнении условий дальности вооружения
ATK_TXT = get_param_handle("ATK_TXT")		--текстовое сообщение "АТК" на МФД-ТВ когда Главный ВКЛ
LAUNCH_STATE = get_param_handle("LAUNCH_STATE")		--проверка для отображения индекса "ПР"
PYLON_1_LOAD = get_param_handle("PYLON_1_LOAD")
PYLON_2_LOAD = get_param_handle("PYLON_2_LOAD")
PYLON_3_LOAD = get_param_handle("PYLON_3_LOAD")
PYLON_4_LOAD = get_param_handle("PYLON_4_LOAD")
PYLON_5_LOAD = get_param_handle("PYLON_5_LOAD")
PYLON_6_LOAD = get_param_handle("PYLON_6_LOAD")
PYLON_7_LOAD = get_param_handle("PYLON_7_LOAD")
PYLON_8_LOAD = get_param_handle("PYLON_8_LOAD")
PYLON_9_LOAD = get_param_handle("PYLON_9_LOAD")
PYLON_10_LOAD = get_param_handle("PYLON_10_LOAD")
PYLON_11_LOAD = get_param_handle("PYLON_11_LOAD")
PYLON_12_LOAD = get_param_handle("PYLON_12_LOAD")

--CWS
CWS_LA = get_param_handle("CWS_LA")  --условия для разрешения на пуск "ПР"
CWS_LO = get_param_handle("CWS_LO")  --захват цели (точки)
CWS_SELECTED_PYLON = get_param_handle("CWS_SELECTED_PYLON")
CWS_CURRENT_WEAPON = get_param_handle("CWS_CURRENT_WEAPON")
CWS_TIME_OF_IMPACT = get_param_handle("CWS_TIME_OF_IMPACT")


WEAPONINTEGRITY:set(1)
ELINTATTACHED:set(0)
FLIRATTACHED:set(0)
MASDTVMODE:set(0)
MASDEXPMODE:set(0)
 
weapon_system:listen_command(  device_weapons.TDCSlewUp )
weapon_system:listen_command(  device_weapons.TDCSlewDdown )

weapon_system:listen_command(  device_weapons.master_arm )
weapon_system:listen_command(  device_weapons.PermissionOverride )

weapon_system:listen_command(  device_weapons.PlaneFireOn )
weapon_system:listen_command(  device_weapons.PlaneFireOff )

weapon_system:listen_command(  device_weapons.JammerOnOff )
weapon_system:listen_command(  device_weapons.RadarOnOff )

weapon_system:listen_command(  device_weapons.LaserOnOff )
weapon_system:listen_command(  device_weapons.FLIROnOff )
weapon_system:listen_command(  device_weapons.TVOnOff )

weapon_system:listen_command(  device_weapons.TV_expend_in )
weapon_system:listen_command(  device_weapons.TV_expend_out )

weapon_system:listen_command(device_weapons.PlaneChangeLockStart)
weapon_system:listen_command(device_weapons.PlaneChangeLockStop)

--********************************
local PlaneRadarDown = 0
local PlaneRadarUp = 0

function post_initialize()
	msgDebug("Weapon System")
	weapon_system:performClickableAction(3008, -1, true)
	weapon_system:performClickableAction(3009, -1, true)

end

function SetCommand(command,value)
	CURRENTWEAPONTXT:set('')
	-- msgDebug("command="..command)
   if command ==  device_weapons.TDCSlewUp  then
	  msgDebug("TDCSlewUp value="..value)
	  if value == 1 then
		-- PlaneRadarUp = PlaneRadarUp - 0.0001
		dispatch_action(nil, Keys.PlaneRadarUp)	
	  else
		PlaneRadarUp = 0
	  end
   elseif command ==  device_weapons.TDCSlewDdown  then
	  msgDebug("PlaneRadarDown value="..value)
	 if value == 1 then
		-- PlaneRadarDown = PlaneRadarDown + 0.0001
		-- dispatch_action(nil, Keys.PlaneRadarDown, PlaneRadarDown)	
	  else
		PlaneRadarDown = 0
	  end	  
   end    
   if (command == device_weapons.PermissionOverride) then
		msgDebug("PermissionOverride ="..value )
		if value == 0 then
			weapon_system:performClickableAction(device_commands.Button_46, 1 - PERMISSIONARM:get(), true)
		else
			weapon_system:performClickableAction(device_commands.Button_46, value, true)
		end
   elseif (command == device_weapons.LaserOnOff) then
		for mfd_id_i=1,mfd_nbr do
			get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.LASER):set(1 - get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.LASER):get() )
		end
		dispatch_action(nil, Keys.PlaneLaserRangerOnOff)   
		
   elseif (command == device_weapons.TV_expend_out) then
		msgDebug("TV_expend_out "..value )
			if FLANKER_Cfg.ROLE == "AG" or (FLANKER_Cfg.multirole == true and CURMODE:get() == 3) then
				for mfd_id_i=1,mfd_nbr do
					if get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.FLIR):get() == 1 or get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.TV):get() == 1 or get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.DTLK):get() == 1 then 
						get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.EXP):set(0)
					end
				end
			end
			dispatch_action(nil, Keys.PlaneZoomOut)   
		
   elseif (command == device_weapons.TV_expend_in) then
		msgDebug("TV_expend_in "..value )
		if FLANKER_Cfg.ROLE == "AG" or (FLANKER_Cfg.multirole == true and CURMODE:get() == 3) then
			for mfd_id_i=1,mfd_nbr do
				if get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.FLIR):get() == 1 or get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.TV):get() == 1 or get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.DTLK):get() == 1 then  
					get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.EXP):set(1)
				end
			end
		end
		dispatch_action(nil, Keys.PlaneZoomIn)   	

	elseif (command == device_weapons.TVOnOff) then
		if FLANKER_Cfg.ROLE == "AG" or (FLANKER_Cfg.multirole == true and CURMODE:get() == 3) then
			for mfd_id_i=1,mfd_nbr do
				get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.TV):set(1 - get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.TV):get() )
			end
			if MASDTVMODE:get() == 0 then
				MASDTVMODE:set(1)
			else
				MASDTVMODE:set(0)
			end	
		end	
		dispatch_action(nil, Keys.PlaneEOSOnOff)				

	elseif (command == device_weapons.FLIROnOff) then				
		if FLANKER_Cfg.ROLE == "AG" or (FLANKER_Cfg.multirole == true and CURMODE:get() == 3) then
			for mfd_id_i=1,mfd_nbr do
				get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.FLIR):set(1 - get_param_handle("SU30MFD"..mfd_id_i.."S".. SUB_PAGE_ID.FLIR):get() )
			end
		
			if MASDFLIRMODE:get() == 0 then			
				MASDFLIRMODE:set(1)								
			else
				MASDFLIRMODE:set(0)						
			end		
		end			
		--dispatch_action(nil, Keys.PlaneNightTVOnOff)
		dispatch_action(nil, 6678)						
		
	elseif (command == device_weapons.master_arm) then
		msgDebug("Master Arm "..MASTERARM:get() )
		if value == -1 then
			weapon_system:performClickableAction(device_commands.Button_1, 1 - MASTERARM:get(), true)
		else
			weapon_system:performClickableAction(device_commands.Button_1, value, true)
		end
   --elseif command ==  device_weapons.PlaneChangeLockStart and ESCORT_CONTROL:get() == 0 then
   elseif command ==  device_weapons.PlaneChangeLockStart then
		-- if MODETXT_LST[CURMODE:get()] == 'AA' then 
			-- dispatch_action(nil,Keys.Plane_LockOn_start)
		-- elseif MODETXT_LST[CURMODE:get()] == 'AG' then			
			--ESCORT_CONTROL:set(1)		--отображение индикации на МФД-ПКЦ "КС" (контроль сопровождения) - OVEL						
			dispatch_action(nil,Keys.PlaneChangeLock)			
		-- end				
	--elseif command == device_weapons.PlaneChangeLockStart and ESCORT_CONTROL:get() == 1 then					
	elseif command == device_weapons.PlaneChangeLockStart then					
			--ESCORT_CONTROL:set(0)		--отображение индикации на МФД-ПКЦ "КС" (контроль сопровождения) - OVEL											
			dispatch_action(nil,Keys.PlaneChangeLock)	
				
   elseif (command == device_weapons.JammerOnOff) then
		msgDebug("JammerOnOff RADARSTATE=".. JAMMERSTATE:get())
		if JAMMERSTATE:get() == 0 then
			weapon_system:performClickableAction(device_commands.Button_8, 0, true)
		else
			weapon_system:performClickableAction(device_commands.Button_8, -1, true)
		end
		   
   elseif (command == device_weapons.RadarOnOff) then
		msgDebug("RadarOnOff RADARSTATE=".. RADARSTATE:get())
		if RADARSTATE:get() == 0 then
			weapon_system:performClickableAction(device_commands.Button_9, 0, true)
		else
			weapon_system:performClickableAction(device_commands.Button_9, -1, true)
		end
		
	elseif (command == device_weapons.PlaneFireOff) then
		dispatch_action(nil, Keys.PlaneFireOff)
   elseif (command == device_weapons.PlaneFireOn) then 
		if MASTERARM:get() * WEAPONINTEGRITY:get() == 1 then
			if CURMODE:get() == 2 or CURMODE:get() == 3 then	
				msgDebug("PlaneFireOn" )
				dispatch_action(nil, Keys.PlaneFire)				
				GetDevice(devices.ECM_1):SetCommand(5555, 1)		
			end		
		end
	end
	
	   if (command == device_commands.Button_8) then
		msgDebug("Jammer ="..JAMMERSTATE:get().." value"..value )
		if value == 0 or value == -1 then
			if JAMMERSTATE:get() == 0 then
				if value == 0 then
					JAMMERSTATE:set(1)
					dispatch_action(nil, Keys.ActiveJamming)
				end
			else
				if value == -1 then
					dispatch_action(nil, Keys.ActiveJamming)
					JAMMERSTATE:set(0)
				end
			end
		end
	elseif (command == device_commands.Button_9) then
		msgDebug("Radar ="..RADARSTATE:get().." value"..value )
		if value == 0 or value == -1 then
			if RADARSTATE:get() == 0 then
				if value == 0 then
					RADARSTATE:set(1)
					dispatch_action(nil, Keys.PlaneRadarOnOff)
				end
			else
				if value == -1 then
					dispatch_action(nil, Keys.PlaneRadarOnOff)
					RADARSTATE:set(0)
				end
			end
		end		
	elseif (command == device_commands.Button_46) then
		msgDebug("Button_46 ="..PERMISSIONARM:get().." value="..value )
		if value == 1 then
			PERMISSIONARM:set(1)
		else
			PERMISSIONARM:set(0)
		end
		dispatch_action(nil, Keys.PlaneLaunchPermissionOverride)
   end
   
end

Pylon_1 = 0
Pylon_2 = 0
Pylon_3 = 0
Pylon_4 = 0
Pylon_5 = 0
Pylon_6 = 0
Pylon_7 = 0
Pylon_8 = 0
Pylon_9 = 0
Pylon_10 = 0
Pylon_11 = 0
Pylon_12 = 0
QuantityChargedPylon = 0
PylonLaunches = 0
ELINT_Check = 0
FLIR_Check = 0

function update()
	--*******************************************
	for Pylons_id = 1, Pylons_nbr do
		local pylonL, pylonS = 0, 0
		if PAYLOADS_POS_ARG[Pylons_id] < 4000 then
			pylonL = get_cockpit_draw_argument_value(PAYLOADS_POS_ARG[Pylons_id])
			pylonS = get_cockpit_draw_argument_value(PAYLOADS_POS_ARG[Pylons_id] + 1)
		end
		SU30_Pylons[Pylons_id].isLoaded:set(pylonL)  		
		SU30_Pylons[Pylons_id].isSelected:set(pylonS)		
				

		local EpylonL = getPayload(307 + Pylons_id)
		if EpylonL ~= 0 then		
			if WEAPLIST[EpylonL] ~= nil then
				SU30_Pylons[Pylons_id].pType:set(WEAPLIST[EpylonL].TYPE)
				SU30_Pylons[Pylons_id].ABR:set(WEAPLIST[EpylonL].ABR)
				SU30_Pylons[Pylons_id].data:set(EpylonL)								
				--*****************

				if pylonS == 1 then 
					CURRENTWEAPONTXT:set(WEAPLIST[EpylonL].NAME)
					CURRENTWEAPONTXT_ABR:set(WEAPLIST[EpylonL].ABR)
					WEAPON_TYPE_INDC:set(weapon_type_selected(WEAPLIST[EpylonL].TYPE))			
				end				

				--проверка наличия на пилонах ПЦК (прицельного контейнера)
				if WEAPLIST[EpylonL].ABR == getLocale('FLIR') and FLIR_Check == 0 then 
					FLIRATTACHED:set(1)
					QuantityChargedPylon = QuantityChargedPylon - 1				
					FLIR_Check = 1		
				end				
				
				--проверка наличия на пилонах АРК9 или ELIT
				if ELINT_Check == 0 then
					if WEAPLIST[EpylonL].ABR == getLocale('ELINT') or WEAPLIST[EpylonL].ABR == getLocale("APK9") then 					
					ELINTATTACHED:set(1)					
					QuantityChargedPylon = QuantityChargedPylon - 1				
					ELINT_Check = 1		
					end
				end			
				
			end
			
		else
			SU30_Pylons[Pylons_id].ABR:set('')						
			--ON_COOL_73:set(0)						
		end
		
	end	


		if CURRENTWEAPONTXT_ABR:get() == getLocale('R73L') or CURRENTWEAPONTXT_ABR:get() == getLocale('R73A') or CURRENTWEAPONTXT_ABR:get() == getLocale('R73M') then
			ON_COOL_73:set(1) 	--включает сообщение "ВКЛЮЧИ ОХЛ 73" на ИЛС - OVEL									
		else 
			ON_COOL_73:set(0)	--выключает сообщение "ВКЛЮЧИ ОХЛ 73" на ИЛС - OVEL									
		end	
						
		if COOL_73_PYLON_2:get() == 0 and COOL_73_PYLON_3:get() == 0 and COOL_73_PYLON_10:get() == 0 and COOL_73_PYLON_11:get() == 0 then 	--выключает сообщение "ВКЛЮЧИ ОХЛ 73" на ИЛС, после отстрела всех ракет - OVEL				
			ON_COOL_73:set(0) 
		end 
		 
		if CURRENTWEAPONTXT_ABR:get() == getLocale(' ') then LAUNCH_STATE:set(0) end       --проверка на наличие текущего вооружения		
		 
		if MASTERARM:get() == 1 then ATK_TXT:set(1) else ATK_TXT:set(0) end				


		if SU30_Pylons[1].ABR:get() ~= getLocale('') or CWS_CURRENT_WEAPON:get() ~= 255 then
			if SU30_Pylons[1].ABR:get() == getLocale('R73L') or SU30_Pylons[1].ABR:get() == getLocale('R73A') or SU30_Pylons[1].ABR:get() == getLocale('R73M') then  COOL_73_PYLON_1:set(1) end 	--проверяет наличие ракет Р-73 на пилоне №2					
		else 
			COOL_73_PYLON_1:set(0) 
		end		

		if SU30_Pylons[2].isLoaded:get() > 0 then
			if SU30_Pylons[2].ABR:get() == getLocale('R73L') or SU30_Pylons[2].ABR:get() == getLocale('R73A') or SU30_Pylons[2].ABR:get() == getLocale('R73M') then  COOL_73_PYLON_2:set(1) end 	--проверяет наличие ракет Р-73 на пилоне №2					
		else 
			COOL_73_PYLON_2:set(0) 
		end		

		if SU30_Pylons[3].isLoaded:get() > 0 then
			if SU30_Pylons[3].ABR:get() == getLocale('R73L') or SU30_Pylons[3].ABR:get() == getLocale('R73A')  or SU30_Pylons[3].ABR:get() == getLocale('R73M') then COOL_73_PYLON_3:set(1) end 		--проверяет наличие ракет Р-73 на пилоне №3					
		else
			COOL_73_PYLON_3:set(0) 
		end

		if SU30_Pylons[10].isLoaded:get() > 0 then
			if SU30_Pylons[10].ABR:get() == getLocale('R73L') or SU30_Pylons[10].ABR:get() == getLocale('R73A') or SU30_Pylons[10].ABR:get() == getLocale('R73M') then COOL_73_PYLON_10:set(1) end		--проверяет наличие ракет Р-73 на пилоне №10					
		else
			COOL_73_PYLON_10:set(0) 
		end
		
		if SU30_Pylons[11].isLoaded:get() > 0 then
			if SU30_Pylons[11].ABR:get() == getLocale('R73L') or SU30_Pylons[11].ABR:get() == getLocale('R73A') or SU30_Pylons[11].ABR:get() == getLocale('R73M') then COOL_73_PYLON_11:set(1) end 		--проверяет наличие ракет Р-73 на пилоне №11					
		else
			COOL_73_PYLON_11:set(0) 
		end		

		if SU30_Pylons[12].ABR:get() ~= getLocale('') or CWS_CURRENT_WEAPON:get() ~= 255 then				
			if SU30_Pylons[12].ABR:get() == getLocale('R73L') or SU30_Pylons[12].ABR:get() == getLocale('R73A') or SU30_Pylons[12].ABR:get() == getLocale('R73M') then COOL_73_PYLON_12:set(1) end 		--проверяет наличие ракет Р-73 на пилоне №11					
		else
			COOL_73_PYLON_12:set(0) 
		end	
				
		-- Проверка на загруженность пилонов - OVEL		
		--******************************************
		
		if SU30_Pylons[1].ABR:get() ~= getLocale('') then PYLON_11_LOAD:set(1) else PYLON_11_LOAD:set(0) end
		--if CWS_SELECTED_PYLON:get() == 0 then 
			--PYLON_11_LOAD:set(1)
		if SU30_Pylons[2].isLoaded:get() > 0 and Pylon_2 == 0 then 			
			PylonLaunches = 1
			--P2:set(1)			--для отладки
			Pylon_2 = 1 		
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_9_LOAD:set(1)
		elseif SU30_Pylons[3].isLoaded:get() > 0 and Pylon_3 == 0 then 
			PylonLaunches = 1
			--P3:set(1) 		--для отладки
			Pylon_3 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_7_LOAD:set(1)
		elseif SU30_Pylons[4].isLoaded:get() > 0 and Pylon_4 == 0 then 
			PylonLaunches = 1
			--P4:set(1) 		--для отладки
			Pylon_4 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_5_LOAD:set(1)
		elseif SU30_Pylons[5].isLoaded:get() > 0 and Pylon_5 == 0 then 
			PylonLaunches = 1
			--P5:set(1) 		--для отладки
			Pylon_5 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_3_LOAD:set(1)
		elseif SU30_Pylons[6].isLoaded:get() > 0 and Pylon_6 == 0 then 
			PylonLaunches = 1
			--P6:set(1) 		--для отладки
			Pylon_6 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_1_LOAD:set(1)
		elseif SU30_Pylons[7].isLoaded:get() > 0 and Pylon_7 == 0 then 
			PylonLaunches = 1
			--P7:set(1) 		--для отладки
			Pylon_7 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_2_LOAD:set(1)
		elseif SU30_Pylons[8].isLoaded:get() > 0 and Pylon_8 == 0 then 
			PylonLaunches = 1
			--P8:set(1) 		--для отладки
			Pylon_8 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_4_LOAD:set(1)
		elseif SU30_Pylons[9].isLoaded:get() > 0 and Pylon_9 == 0 then 
			PylonLaunches = 1
			--P9:set(1) 		--для отладки
			Pylon_9 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1
			PYLON_6_LOAD:set(1)
		elseif SU30_Pylons[10].isLoaded:get() > 0 and Pylon_10 == 0 then 
			PylonLaunches = 1
			--P10:set(1) 		--для отладки
			Pylon_10 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1	
			PYLON_8_LOAD:set(1)
		elseif SU30_Pylons[11].isLoaded:get() > 0 and Pylon_11 == 0 then 
			PylonLaunches = 1	
			--P11:set(1) 		--для отладки
			Pylon_11 = 1 
			QuantityChargedPylon = QuantityChargedPylon + 1	
			PYLON_10_LOAD:set(1)			
		--elseif CWS_SELECTED_PYLON:get() == 1 then 
		--	PYLON_12_LOAD:set(1)		
		end
		if SU30_Pylons[12].ABR:get() ~= getLocale('') then PYLON_12_LOAD:set(1) else PYLON_12_LOAD:set(0) end

		-- Проверка на выстрел - OVEL
		--*****************************
		if SU30_Pylons[2].isLoaded:get() == 0 and Pylon_2 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)	
			Pylon_2 = 2
			--P2:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1
			PYLON_9_LOAD:set(0)
		elseif SU30_Pylons[3].isLoaded:get() == 0 and Pylon_3 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)			
			Pylon_3 = 2
			--P3:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1
			PYLON_7_LOAD:set(0)		
		elseif SU30_Pylons[4].isLoaded:get() == 0 and Pylon_4 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)
			Pylon_4 = 2
			--P4:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1
			PYLON_5_LOAD:set(0)
		elseif SU30_Pylons[5].isLoaded:get() == 0 and Pylon_5 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)			
			Pylon_5 = 2
			--P5:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1
			PYLON_3_LOAD:set(0)
		elseif SU30_Pylons[6].isLoaded:get() == 0 and Pylon_6 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)			
			Pylon_6 = 2
			--P6:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1
			PYLON_1_LOAD:set(0)
		elseif SU30_Pylons[7].isLoaded:get() == 0 and Pylon_7 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)			
			Pylon_7 = 2
			--P7:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1
			PYLON_2_LOAD:set(0)
		elseif SU30_Pylons[8].isLoaded:get() == 0 and Pylon_8 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)			
			Pylon_8 = 2
			--P8:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1	
			PYLON_4_LOAD:set(0)
		elseif SU30_Pylons[9].isLoaded:get() == 0 and Pylon_9 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)			
			Pylon_9 = 2
			--P9:set(0)		--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1	
			PYLON_6_LOAD:set(0)
		elseif SU30_Pylons[10].isLoaded:get() == 0 and Pylon_10 == 1 then
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)						
			Pylon_10 = 2
			--P10:set(0)	--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1	
			PYLON_8_LOAD:set(0)
		elseif SU30_Pylons[11].isLoaded:get() == 0 and Pylon_11 == 1 then			
			PylonLaunches = 2
			WEAPON_TIME_START:set(0)						
			Pylon_11 = 2
			--P11:set(0)	--для отладки
			QuantityChargedPylon = QuantityChargedPylon - 1	
			PYLON_10_LOAD:set(0)
		end		
				
		--*****************					

	--***********
	
	MASTERARM:set(get_cockpit_draw_argument_value(3000))
	if MASTERARM:get() == 0 then
		local bb = blink_arg(MASTERARM_vis, 0.5)
		MASTERARM_TXT:set(getLocale('M\\ARM'))
	else
		MASTERARM_vis:set(0)
		MASTERARM_TXT:set(' ')
	end

	--***********


	
	-- Механизм графического отображения времени до цели на ИЛС - OVEL
	--*******************************************************************

	WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			

	if WEAPON_TIME:get() > 210 then				
		WEAPON_TIME_CIRCLE_360:set(1)		-- отображение круга 360 градусов
		WEAPON_TIME_MASK_180_360:set(1)		-- включение маски 180-360 градусов						
		WEAPON_TIME_MASK_0_180:set(1)		-- включение маски 0-180 градусов				
	elseif WEAPON_TIME:get() > 105 then				
		WEAPON_TIME_CIRCLE_360:set(0)		-- отображение круга 360 градусов			
		WEAPON_TIME_CIRCLE_0_180:set(1)		-- отображение полукруга 0-180 градусов
		WEAPON_TIME_MASK_180_360:set(1)		-- включение маски 180-360 градусов				
		WEAPON_TIME_MASK_0_180:set(1)		-- включение маски 0-180 градусов				
	elseif WEAPON_TIME:get() > 0.5 and WEAPON_TIME:get() < 105 then				
		WEAPON_TIME_CIRCLE_360:set(0)		-- отображение круга 360 градусов	
		WEAPON_TIME_CIRCLE_0_180:set(0)		-- отключение отображение полукруга 0-180 градусов
		WEAPON_TIME_MASK_180_360:set(0)		-- отключение маски 180-360 градусов				
		WEAPON_TIME_MASK_0_180:set(1)		-- включение маски 0-180 градусов				
	elseif WEAPON_TIME:get() == 0 then						
		WEAPON_TIME_MASK_0_180:set(0)		-- отключение маски 0-180 градусов
		WEAPON_TIME_MASK_180_360:set(0)		-- отключение маски 180-360 градусов				
	end	
	

	--QUANTITY_CHARGED_PYLON:set(QuantityChargedPylon)		--количество пилонов с вооружением - для отладки
	
	--[[
	if QuantityChargedPylon > 0 and PylonLaunches == 1 and CUR_TAS:get() > 100 then			
		--WEAPON_TIME_VIS:set(1)				-- команда на отображения графического отсчета времени		
		if ESCORT_CONTROL:get() == 0 then
	    --WEAPON_TIME:set((DEST_TEXT:get() / CUR_TAS:get()) * 3600)						
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
		else
		--WEAPON_TIME:set((get_param_handle("DEST_GROUND_TARGET"):get() / CUR_TAS:get()) * 3600)						
		--WEAPON_TIME:set((get_param_handle("DEST_GROUND_TARGET"):get() / 1500) * 3600)						
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
		end
	end
	]]
			
	--[[
	if PylonLaunches == 2 and WEAPON_TIME_START:get() == 0 then			
		--WEAPON_TIME_VIS:set(1)				-- команда на отображения графического отсчета времени		
		WEAPON_TIME_START:set(1)		
		if ESCORT_CONTROL:get() == 0 then
			--WEAPON_TIME:set((DEST_TEXT:get() / CUR_TAS:get()) * 3600)			
			WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
		else
			--WEAPON_TIME:set((get_param_handle("DEST_GROUND_TARGET"):get() / CUR_TAS:get()) * 3600)			
			--WEAPON_TIME:set((get_param_handle("DEST_GROUND_TARGET"):get() / 1500) * 3600)		
			WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())										
		end		
	elseif PylonLaunches == 2 and WEAPON_TIME_START:get() == 1 and WEAPON_TIME:get() > 210 then				
		WEAPON_TIME_CIRCLE_360:set(1)		-- отображение круга 360 градусов
		WEAPON_TIME_MASK_180_360:set(1)		-- включение маски 180-360 градусов
		--WEAPON_TIME:set(WEAPON_TIME:get() - 0.001)		
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
	elseif PylonLaunches == 2 and WEAPON_TIME_START:get() == 1 and WEAPON_TIME:get() > 105 then				
		WEAPON_TIME_CIRCLE_360:set(0)		-- отображение круга 360 градусов			
		WEAPON_TIME_CIRCLE_0_180:set(1)		-- отображение полукруга 0-180 градусов
		WEAPON_TIME_MASK_180_360:set(1)		-- включение маски 180-360 градусов
		--WEAPON_TIME:set(WEAPON_TIME:get() - 0.001)		
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
	elseif PylonLaunches == 2 and WEAPON_TIME_START:get() == 1 and WEAPON_TIME:get() > 0.5 and WEAPON_TIME:get() < 105 then				
		WEAPON_TIME_CIRCLE_360:set(0)		-- отображение круга 360 градусов	
		WEAPON_TIME_CIRCLE_0_180:set(0)		-- отключение отображение полукруга 0-180 градусов
		WEAPON_TIME_MASK_180_360:set(0)		-- отключение отображения маски 180-360 градусов
		--WEAPON_TIME:set(WEAPON_TIME:get() - 0.001)				
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
	elseif PylonLaunches == 2 and WEAPON_TIME_START:get() == 1 and WEAPON_TIME:get() < 0.5 then		
		--WEAPON_TIME:set(0)
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
		WEAPON_TIME_START:set(0)			-- останавливает отсчет времени		
		PylonLaunches = 1		
	elseif QuantityChargedPylon == 0 and WEAPON_TIME:get() < 1 then
		PylonLaunches = 0
		--WEAPON_TIME_VIS:set(0)				-- команда на отображения графического отсчета времени		
		WEAPON_TIME_START:set(0)			-- останавливает отсчет времени		
		--WEAPON_TIME:set(0)						
		WEAPON_TIME:set(CWS_TIME_OF_IMPACT:get())			
	end	
	]]
		
	--******************************************************************************

	if MODETXT_LST[CURMODE:get()] == 'NAV' then
		WEAPON_TYPE_INDC:set(0)
	end	
	
end
 
need_to_be_closed = false -- close lua state after initialization