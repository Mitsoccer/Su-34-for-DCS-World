dofile(LockOn_Options.script_path.."../../config.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."tools.lua")
dofile(LockOn_Options.script_path.."locale.lua")
dofile(LockOn_Options.script_path.."functions.lua")

dofile(LockOn_Options.script_path.."MFD/device/func.lua")
dofile(LockOn_Options.script_path.."MFD/device/smsdata.lua")

local WeaponSystem = GetSelf()

aircraft = ""
if get_aircraft_type ~= nil then
	aircraft = get_aircraft_type()
end
FLANKER_Cfg = FLANKERS[aircraft]

debug_mode = true

local update_time_step = 0.02   
make_default_activity(update_time_step)

local sensor_data = get_base_data()

MFDPylons = {}

local MODETXT_LST = {"NAV", "AA", "AG", "GUN"}
local CURMODE = get_param_handle("CURMODE")

local MFD1SCREEN = get_param_handle("MFD1SCREEN")

local CURRENTWEAPONTXT = get_param_handle("CURRENTWEAPONTXT")
local FC3WEAPON = get_param_handle("FC3WEAPON")
local WEAPON_TYPE_INDC = get_param_handle("WEAPON_TYPE_INDC")
WEAPON_TYPE_INDC:set(0)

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

local FLIRATTACHED  = get_param_handle("FLIRATTACHED")
local ELINTATTACHED = get_param_handle("ELINTATTACHED")

local WEAPONINTEGRITY = get_param_handle("WEAPONINTEGRITY")
local GUNCOUNT = get_param_handle("GUNCOUNT")
local WEAPONCATEG = get_param_handle("WEAPONCATEG")
WEAPONCATEG:set(0)

WEAPONINTEGRITY:set(1)

ELINTATTACHED:set(0)
FLIRATTACHED:set(0)
MASDFLIRMODE:set(0)
MASDTVMODE:set(0)
MASDEXPMODE:set(0)
MASTERARM:set(0)
MODECANNON:set(0)
CURRENTWEAPONTXT:set('')

JAMMERSTATE:set(0)
RADARSTATE:set(0)
GUNCOUNT:set(0)


for vMFDPylons_id=1, 12 do	
	MFDPylons[vMFDPylons_id] = { 
							isLoaded 	= get_param_handle("PYLON"..vMFDPylons_id.."LOAD"),
							isSelected	= get_param_handle("PYLON"..vMFDPylons_id.."SELECT"),
							load_name 	= get_param_handle("PYLON"..vMFDPylons_id.."NAME"),
							abr 	   	= get_param_handle("PYLON"..vMFDPylons_id.."ABR"),
							pType 	   	= get_param_handle("PYLON"..vMFDPylons_id.."TYPE"),
							data 	   	= get_param_handle("PYLON"..vMFDPylons_id.."DATA"),
							station    	= get_param_handle("PYLON"..vMFDPylons_id.."STATION"),
							mode    	= get_param_handle("PYLON"..vMFDPylons_id.."MODE"),
							nbstation  	= get_param_handle("PYLON"..vMFDPylons_id.."NBSTATION"),
							nbstation_count = get_param_handle("PYLON"..vMFDPylons_id.."NBSTATIONCOUNT"),
						  }	
end

function get_weapon_byid(weapon_id)
	for WEAPLIST_id=1, 1010 do
		WEAPLIST[WEAPLIST_id].IDX = WEAPLIST_id
		if WEAPLIST[WEAPLIST_id].ID == weapon_id then
			return WEAPLIST[WEAPLIST_id]
		end
	end
	return nil,nil
end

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

function get_nb_station(vCLSID)
	local vnb_station = 0
	for vMFDPylons_id = 0, 11 do
		local station =  WeaponSystem:get_station_info(vMFDPylons_id)
		if station ~= nil and station["CLSID"] == vCLSID then vnb_station = vnb_station + 1 end
	end
	return vnb_station
end

function get_gun_count(gun_station_id)
	local station =  WeaponSystem:get_station_info(gun_station_id)
	if station["CLSID"] == "{GSh_30_1}" then return station["count"] end
	return 0
end

function get_station_qte(station_id)
	local station =  WeaponSystem:get_station_info(gun_station_id)
	return station["count"]
end

function update_weapon_list(vlog)
	for vMFDPylons_id=1, 12 do
		local pNumber = Pylons_station[vMFDPylons_id]
		-- ********************
		-- msgDebug('update pNumber:'..tostring(pNumber))
		selected_stations = WeaponSystem:get_station_info(pNumber)
		local name_weap = ""
		local weapon_data = get_weapon_byid(selected_stations["CLSID"])
		if weapon_data ~= nil then
			MFDPylons[vMFDPylons_id].data:set(weapon_data.IDX)
			-- msgDebug('NAME:'..tostring(weapon_data.NAME))
			name_weap = weapon_data.NAME
			if weapon_data.ABR == getLocale('FLIR') then 
				FLIRATTACHED:set(1)
			elseif weapon_data.ABR == getLocale('ELINT') or weapon_data.ABR == getLocale("APK9") then 
				ELINTATTACHED:set(1)
			end		
			if weapon_data.MODE ~= "" and selected_stations["count"] > 0 then
				MFDPylons[vMFDPylons_id].isLoaded:set(1)
				if MODETXT_LST[CURMODE:get()] == weapon_data.MODE then
					-- if vlog == false then msgDebug('ID:'..vMFDPylons_id..' /NAME:'..name_weap..'/MODE:'..weapon_data.MODE)end
					MFDPylons[vMFDPylons_id].mode:set(weapon_data.MODE)
					MFDPylons[vMFDPylons_id].load_name:set(weapon_data.NAME)
					MFDPylons[vMFDPylons_id].abr:set(weapon_data.ABR)
					MFDPylons[vMFDPylons_id].pType:set(weapon_data.TYPE)
					MFDPylons[vMFDPylons_id].station:set(pNumber)
					MFDPylons[vMFDPylons_id].nbstation:set(selected_stations["count"])
					MFDPylons[vMFDPylons_id].nbstation_count:set(get_nb_station(selected_stations["CLSID"]))
					--MFDPylons[vMFDPylons_id].isSelected:set(0)
				else
						MFDPylons[vMFDPylons_id].isLoaded:set(0)
						MFDPylons[vMFDPylons_id].data:set(0)
						MFDPylons[vMFDPylons_id].nbstation_count:set(0)
						MFDPylons[vMFDPylons_id].load_name:set("")
						MFDPylons[vMFDPylons_id].abr:set("")
				end
			else
						MFDPylons[vMFDPylons_id].isLoaded:set(0)
						MFDPylons[vMFDPylons_id].data:set(0)
						MFDPylons[vMFDPylons_id].nbstation_count:set(0)
						MFDPylons[vMFDPylons_id].load_name:set("")
						MFDPylons[vMFDPylons_id].abr:set("")
			end
		else
				MFDPylons[vMFDPylons_id].isLoaded:set(0)
				MFDPylons[vMFDPylons_id].data:set(0)
				MFDPylons[vMFDPylons_id].nbstation_count:set(0)
				MFDPylons[vMFDPylons_id].load_name:set("")
				MFDPylons[vMFDPylons_id].abr:set("")
		end
	end
end

------------------------------------------------
----------------  CONSTANTS  -------------------
------------------------------------------------
local iCommandMasterArm = 3001

WeaponSystem:listen_command(  device_weapons.TDCSlewUp )
WeaponSystem:listen_command(  device_weapons.TDCSlewDdown )

WeaponSystem:listen_command(  device_weapons.master_arm )
WeaponSystem:listen_command(  device_weapons.PermissionOverride )

WeaponSystem:listen_command(  device_weapons.PlaneFireOn )
WeaponSystem:listen_command(  device_weapons.PlaneFireOff )

WeaponSystem:listen_command(  device_weapons.JammerOnOff )
WeaponSystem:listen_command(  device_weapons.RadarOnOff )
 
WeaponSystem:listen_command(device_weapons.PlaneChangeLockStart)
WeaponSystem:listen_command(device_weapons.PlaneChangeLockStop)

WeaponSystem:listen_command(device_weapons.NextWeapon)
WeaponSystem:listen_command(device_weapons.PrevWeapon)

WeaponSystem:listen_command(device_weapons.LaserOnOff)
WeaponSystem:listen_command(device_weapons.FLIROnOff)
WeaponSystem:listen_command(device_weapons.TVOnOff)
WeaponSystem:listen_command(device_weapons.ELNITOnOff)

WeaponSystem:listen_command(device_weapons.TV_expend_in)
WeaponSystem:listen_command(device_weapons.TV_expend_out)

WeaponSystem:listen_command(device_weapons.PlaneModeCannon)
WeaponSystem:listen_command(Keys.PlaneModeCannon)

PlaneFireOn_CMD = 0
PlaneFire_delay = 0

FLAPS_COMMAND = 0
HUD_FILTER = 0
FC3WEAPON:set(0)

local cannon_station = 1
CURRENT_PYLON = 1
PREVIOUS_PYLON = 1
PYLON_SEL_DIR = 1
 
function post_initialize()
	for vMFDPylons_id=0, 12 do
		selected_stations = WeaponSystem:get_station_info(vMFDPylons_id)
		if selected_stations["CLSID"] == "{GSh_30_1}" then 
			cannon_station = vMFDPylons_id
			GUNCOUNT:set(selected_stations["count"])
		end
	end
	update_weapon_list()
	--******************
	WeaponSystem:performClickableAction(3008, -1, true)
end

function SetCommand(command, value)

   msgDebug("WEAPON="..command.." TVOnOff="..device_weapons.TVOnOff.." M="..MODETXT_LST[CURMODE:get()])
   if (command ==  5555) then
		CURRENT_PYLON = 1
   elseif command ==  iCommandMasterArm  then
		MASTERARM:set(value)
		msgDebug("MASTERARM="..MASTERARM:get())
   elseif (command ==  device_weapons.PlaneChangeLockStart  and MODECANNON:get() == 0) then
		msgDebug("PlaneChangeLockStart")
		if MODETXT_LST[CURMODE:get()] == 'AA' then 
			dispatch_action(nil,Keys.Plane_LockOn_start)
		elseif MODETXT_LST[CURMODE:get()] == 'AG' then
			dispatch_action(nil,Keys.PlaneChangeLock)
		end		
   elseif (command ==  device_weapons.PlaneChangeLockStop and MODECANNON:get() == 0) then
		msgDebug("PlaneChangeLockStop")
		if MODETXT_LST[CURMODE:get()] == 'AA' then 
			dispatch_action(nil,Keys.Plane_LockOn_finish)
		elseif MODETXT_LST[CURMODE:get()] == 'AG' then
			dispatch_action(nil,Keys.PlaneChangeLockUp)
		end		   
   elseif (command ==  device_weapons.NextWeapon and MODECANNON:get() == 0) then
		if MODETXT_LST[CURMODE:get()] == 'AA' or MODETXT_LST[CURMODE:get()] == 'AG' then
			CURRENT_PYLON = CURRENT_PYLON  + 1
			PYLON_SEL_DIR = 1
		end
   elseif (command ==  device_weapons.PrevWeapon and MODECANNON:get() == 0) then
		if MODETXT_LST[CURMODE:get()] == 'AA' or MODETXT_LST[CURMODE:get()] == 'AG' then
			CURRENT_PYLON = CURRENT_PYLON  - 1
			PYLON_SEL_DIR = -1
		end
   elseif (command == Keys.PlaneModeCannon) then
		msgDebug('MODECANNON='..MODECANNON:get())
		msgDebug('cannon_station='..cannon_station)
		if (MODETXT_LST[CURMODE:get()] == 'AA' or MODETXT_LST[CURMODE:get()] == 'AG') then
			if MODECANNON:get() == 0 then
				MODECANNON:set(1) 
				-- CURRENT_PYLON = cannon_station
				WeaponSystem:select_station(cannon_station)
			else
				MODECANNON:set(0)
			end
			
		end
		
   end
   
   if (command ==  device_weapons.TV_expend_in) then
		dispatch_action(nil, Keys.PlaneZoomIn)
   elseif (command ==  device_weapons.TV_expend_out) then
		dispatch_action(nil, Keys.PlaneZoomOut) 
   elseif (command ==  device_weapons.TVOnOff) and MODETXT_LST[CURMODE:get()] == 'AA' then
		dispatch_action(nil, Keys.PlaneEOSOnOff, 1)
   end
		
   if MODETXT_LST[CURMODE:get()] == 'AG' then
	   if (command ==  device_weapons.LaserOnOff) then
			if MASDLSRMODE:get() == 0 then
				MASDLSRMODE:set(1)
				dispatch_action(nil, Keys.PlaneLaserRangerOnOff)
			else
				MASDLSRMODE:set(0)
				dispatch_action(nil, Keys.PlaneLaserRangerOnOff)
			end		
	   elseif (command ==  device_weapons.TV_expend_in) then
			MASDEXPMODE:set(1)
			-- dispatch_action(nil, Keys.PlaneZoomIn)
	   elseif (command ==  device_weapons.TV_expend_out) then
			MASDEXPMODE:set(0)
			-- dispatch_action(nil, Keys.PlaneZoomOut)
	   elseif (command ==  device_weapons.TVOnOff) then
			if MASDTVMODE:get() == 0 then
				MASDTVMODE:set(1)
				dispatch_action(nil, Keys.PlaneEOSOnOff, 1)
			else
				MASDTVMODE:set(0)
				dispatch_action(nil, Keys.PlaneEOSOnOff, 0)
			end	
	   elseif (command ==  device_weapons.FLIROnOff) then
			if FLIRATTACHED:get() == 1 then
				if MASDFLIRMODE:get() == 0 then
					MASDFLIRMODE:set(1)
					dispatch_action(nil, 6678)
					-- dispatch_action(nil, Keys.PlaneNightTVOnOff)
				else
					MASDFLIRMODE:set(0)
					dispatch_action(nil, 6678)
					-- dispatch_action(nil, Keys.PlaneNightTVOnOff)
				end	
			end	
	   end
   end
   
   if (command == device_commands.Button_8) then
		-- msgDebug("Jammer ="..JAMMERSTATE:get().." value"..value )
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
   end
   
   if (command ==  device_weapons.PlaneFireOn) then

		if MODECANNON:get() == 0 then
			msgDebug("PlaneFire On type="..MFDPylons[pNumber].pType:get())
			if (MODETXT_LST[CURMODE:get()] == 'AA' or MODETXT_LST[CURMODE:get()] == 'AG') then 
				GetDevice(devices.ECM_1):SetCommand(5555, 1)
				PlaneFireOn_CMD = 1
			end
			
			if MFDPylons[pNumber].pType:get() == "BB"then
				PlaneFireOn_CMD = 2
				PlaneFire_delay = 70
			elseif MFDPylons[pNumber].pType:get() == "RK" then
				PlaneFireOn_CMD = 2
				PlaneFire_delay = 5
			end   
		else
			PlaneFireOn_CMD = 1
			PlaneFire_delay = 10
		end   
   elseif (command == device_weapons.PlaneFireOff) then
		msgDebug("PlaneFire Off")
		PlaneFire_delay = 0
		PlaneFireOn_CMD = 0
		dispatch_action(nil,Keys.PlaneFireOff)		
		dispatch_action(nil,iCommandPlanePickleOff)		
		update_weapon_list()
   end   		

   if (command == device_weapons.PermissionOverride) then
		msgDebug("PermissionOverride "..value )
		dispatch_action(nil, Keys.PlaneLaunchPermissionOverride)
 	
   elseif (command == device_weapons.master_arm) then
		msgDebug("Master Arm "..MASTERARM:get() )
		if value == -1 then
			WeaponSystem:performClickableAction(device_commands.Button_1, 1 - MASTERARM:get(), true)
		else
			WeaponSystem:performClickableAction(device_commands.Button_1, value, true)
		end
   elseif (command == device_weapons.JammerOnOff) then
		msgDebug("JammerOnOff RADARSTATE=".. JAMMERSTATE:get())
		if JAMMERSTATE:get() == 0 then
			WeaponSystem:performClickableAction(device_commands.Button_8, 0, true)
		else
			WeaponSystem:performClickableAction(device_commands.Button_8, -1, true)
		end
		   
   elseif (command == device_weapons.RadarOnOff) then
		msgDebug("RadarOnOff RADARSTATE=".. RADARSTATE:get())
		if RADARSTATE:get() == 0 then
			WeaponSystem:performClickableAction(device_commands.Button_9, 0, true)
		else
			WeaponSystem:performClickableAction(device_commands.Button_9, -1, true)
		end
		
	-- elseif (command == device_weapons.PlaneFireOff) then
		-- dispatch_action(nil, Keys.PlaneFireOff)
   -- elseif (command == device_weapons.PlaneFireOn) then
		-- if MASTERARM:get() == 1 then
			-- msgDebug("PlaneFireOn" )
			--dispatch_action(nil, Keys.PlaneFire)
		-- end
	end
	
   if (command == device_commands.Button_8) then
		msgDebug("Jammer ="..JAMMERSTATE:get().." value"..value )
		if value == 0 or value == -1 then
			if JAMMERSTATE:get() == 0 then
				if value == 0 then
					JAMMERSTATE:set(1)
					-- dispatch_action(nil, Keys.ActiveJamming)
				end
			else
				if value == -1 then
					-- dispatch_action(nil, Keys.ActiveJamming)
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
					-- dispatch_action(nil, Keys.PlaneRadarOnOff)
				end
			else
				if value == -1 then
					-- dispatch_action(nil, Keys.PlaneRadarOnOff)
					RADARSTATE:set(0)
				end
			end
		end
   end	   

end

SALVO = get_param_handle("SALVO1")
QNTY = get_param_handle("QNTY1")
 
function update()
	-- SALVO:set(get_cockpit_draw_argument_value(148))
	-- QNTY:set(get_cockpit_draw_argument_value(149))
	
	
	update_weapon_list()
	
	if  (MODETXT_LST[CURMODE:get()] == 'AA' or MODETXT_LST[CURMODE:get()] == 'AG') then
		--**************************
		if MASTERARM:get() == 1 and PlaneFireOn_CMD == 2 then
			if MODECANNON:get() == 0 then
				PlaneFire_delay = PlaneFire_delay + 1
				if PlaneFire_delay >= 10 then
					pNumber = Pylons_enumeration[CURRENT_PYLON]
					WeaponSystem:launch_station(MFDPylons[pNumber].station:get())
					PlaneFire_delay = 0
					
				end
			end
		elseif MASTERARM:get() == 1 and PlaneFireOn_CMD == 1 then
			pNumber = Pylons_enumeration[CURRENT_PYLON]
			msgDebug("pNumber="..pNumber)
			msgDebug("AA launch_station="..MFDPylons[pNumber].station:get())
			if MFDPylons[pNumber].nbstation_count:get() == 0 then
				MFDPylons[pNumber].isLoaded:set(0)
				MFDPylons[pNumber].isSelected:set(0)
			end
			if MODECANNON:get() == 0 and MFDPylons[pNumber].nbstation_count:get() > 0 then
				PlaneFire_delay = PlaneFire_delay + 1
				if PlaneFire_delay >= 50 then
					msgDebug("pNumber="..pNumber)
					CURRENTWEAPONTXT:set(MFDPylons[pNumber].load_name:get())
					if MFDPylons[pNumber].isLoaded:get() == 1 then
						if MODETXT_LST[CURMODE:get()] == 'AA' then 
							WeaponSystem:launch_station(MFDPylons[pNumber].station:get())
							CURRENTWEAPONTXT:set("")
							WEAPON_TYPE_INDC:set("")
						elseif MODETXT_LST[CURMODE:get()] == 'AG' then
							WeaponSystem:select_station(MFDPylons[pNumber].station:get())
							-- WeaponSystem:launch_station(MFDPylons[pNumber].station:get())
							-- MFDPylons[pNumber].isSelected:set(0)
							-- MFDPylons[pNumber].isLoaded:set(0)
							-- dispatch_action(nil,Keys.PlaneFire)
						end
					end		
					PlaneFireOn_CMD = 0
					PlaneFire_delay = 0
					MFDPylons[pNumber].isSelected:set(0)					
				end
			elseif MODECANNON:get() == 1 then
				-- msgDebug("PlaneFire cannon_station="..PlaneFire_delay)
				WeaponSystem:launch_station(cannon_station)
					PlaneFire_delay = PlaneFire_delay + 1
				if PlaneFire_delay <= 50 then
					dispatch_action(nil,Keys.PlaneFire)
				else
					PlaneFireOn_CMD = 0
					dispatch_action(nil,Keys.PlaneFireOff)
				end
				-- GUNCOUNT:set(get_gun_count(cannon_station))
				
			end
		else
			if MODECANNON:get() == 0 then 
				for ipNumber=1,12 do
					-- MFDPylons[ipNumber].isSelected:set(0)
					pNumber = Pylons_enumeration[CURRENT_PYLON]
					if MFDPylons[pNumber] ~= nil and MFDPylons[pNumber].isLoaded:get() == 1 then
						MFDPylons[pNumber].isSelected:set(1)
						WeaponSystem:select_station(MFDPylons[pNumber].station:get())
						CURRENTWEAPONTXT:set(MFDPylons[pNumber].load_name:get())
						WEAPON_TYPE_INDC:set(weapon_type_selected(MFDPylons[pNumber].pType:get()))					
					else
						CURRENT_PYLON = CURRENT_PYLON + (1 * PYLON_SEL_DIR)
					end
				end
				if CURRENT_PYLON > 12 then 
					CURRENT_PYLON = 1 
				elseif CURRENT_PYLON < 1 then 
					CURRENT_PYLON = 12 
				end
			end		
		end
	end
	if MODETXT_LST[CURMODE:get()] == 'NAV' then
		WEAPON_TYPE_INDC:set(0)
	end
	--MASTERARM:set(get_cockpit_draw_argument_value(3000))
	if MASTERARM:get() == 0 then
		local bb = blink_arg(MASTERARM_vis, 0.5)
		MASTERARM_TXT:set(getLocale('M\\ARM'))
	else
		MASTERARM_vis:set(0)
		MASTERARM_TXT:set(' ')
	end
	--***********	
end

need_to_be_closed = false