dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."functions.lua")

local hms_system = GetSelf()

local update_time_step = 0.05
debug_mode = false

make_default_activity(update_time_step)

-- ***********************
local SUNGLASS  = get_param_handle("SUNGLASS")
local HELMETRETICAL  = get_param_handle("HELMETRETICAL")
local HELMETRETICAL_BRT  = get_param_handle("HELMETRETICALBRT")
local HMSMOUNT  = get_param_handle("HMSMOUNT")
local NVGMOUNT  = get_param_handle("NVGMOUNT")
local ELECREADY  = get_param_handle("ELECREADY")
local CURMODE  = get_param_handle("CURMODE")
local RDR_ZOOM  = get_param_handle("RDR_ZOOM")		--OVEL


hms_system:listen_command(device_systems.BTNSUNGLASS)
hms_system:listen_command(device_systems.BTNHELMTELRETCAL)
hms_system:listen_command(Keys.PlaneModeHelmet)

sunglass_val = 0
sunglass_cmd = 0
sunglass_step = -0.1

helmetretical_val = 1
helmetretical_cmd = 0
helmetretical_step = 0.1

function post_initialize()
	HelmetMountedDevice 	   = get_aircraft_property("HelmetMountedDevice")
	HMSMOUNT:set(0)
	NVGMOUNT:set(0)
	if HelmetMountedDevice == 1 then
		HMSMOUNT:set(1)
	elseif HelmetMountedDevice == 2 then
		NVGMOUNT:set(1)
	end
	
	hms_system:performClickableAction(3012, 1, true)
end	
	

function SetCommand(command,value)
	msgDebug ("HELMET Cmd="..command.." value="..value)
 
   if command == device_systems.BTNSUNGLASS   then
		sunglass_cmd = 1
		sunglass_step = sunglass_step * -1   
    elseif command == device_systems.BTNHELMTELRETCAL   then
		
		helmetretical_cmd = 1
		helmetretical_step = helmetretical_step * -1
		if helmetretical_step < 0 then
			--dispatch_action(nil, Keys.PlaneModeHelmet, 1)
			dispatch_action(nil, Keys.PlaneModeHelmet, 1)           --OVEL - включение режима "ШЛЕМ"
			RDR_ZOOM:set(2)
		else
			--dispatch_action(nil, Keys.PlaneModeNAV, 1)
			dispatch_action(nil, device_ufcp.ufcp_modeaa, 1)		--OVEL - переход в режим "ДВБ" после повторного включения режима "ШЛЕМ"
			RDR_ZOOM:set(4)
		end
  	end
	  
end

function update()
	-- Sunglass System
	HELMETRETICAL_BRT:set(get_cockpit_draw_argument_value(3012) * ELECREADY:get())
	if sunglass_cmd == 1 then
		sunglass_val = sunglass_val + sunglass_step
		if sunglass_val < 0 or sunglass_val > 1.0 then
			sunglass_cmd = 0
		end
	end
	SUNGLASS:set(sunglass_val - 1.35)	
	set_aircraft_draw_argument_value(98, 1 - sunglass_val ) 		
	
	-- Helmet Retical System
	if helmetretical_cmd == 1 and HMSMOUNT:get() == 1 then
		helmetretical_val = helmetretical_val + helmetretical_step
		if helmetretical_val < 0 or helmetretical_val > 1 then
			helmetretical_cmd = 0
			if helmetretical_val < 0.9 then
				--CURMODE:set(3)		-- OVEL
				CURMODE:set(2)
				dispatch_action(nil, Keys.PlaneModeHelmet, 1)				
			end
		end
	end
	set_aircraft_draw_argument_value(545,  HMSMOUNT:get() ) 		
	set_aircraft_draw_argument_value(546, (1 - helmetretical_val)  ) 		
	HELMETRETICAL:set(helmetretical_val )
end

need_to_be_closed = false
