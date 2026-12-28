dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."functions.lua")
dofile(LockOn_Options.script_path.."systems/core_systems_api.lua")

local engine_system = GetSelf()
debug_mode = false

local update_time_step = 0.2 --update will be called 50 times per second
make_default_activity(update_time_step)

local sensor_data = get_base_data()
  
engine_system:listen_command(device_systems.LeftEngineStart )
engine_system:listen_command(device_systems.RightEngineStart )
engine_system:listen_command(device_systems.LeftThrottleIDEL )
engine_system:listen_command(device_systems.RightThrottleIDEL )
engine_system:listen_command(3059)
engine_system:listen_command(3121)
engine_system:listen_command(3122)
engine_system:listen_command(3158)

local STARTER_LEFT      = get_param_handle("STARTER_LEFT")	  		--OVEL
local STARTER_RIGHT     = get_param_handle("STARTER_RIGHT")	  		--OVEL
local ENGINE_LEFT_STOP  = get_param_handle("ENGINE_LEFT_STOP")	  	--OVEL
local ENGINE_RIGHT_STOP = get_param_handle("ENGINE_RIGHT_STOP")	  	--OVEL


function post_initialize()
 
end


function update()
	 	
end


function SetCommand(command, value)
	if track_is_reading() then
		   return
	   end
	
	   msgDebug("command="..tostring(command).." value="..tostring(value)  )
		if command == device_systems.LeftEngineStart or command == device_commands.Button_121 then
		   engine_system:performClickableAction(get_cmd_ID("LENGINESTART"), value, true)				
		   STARTER_LEFT:set(1)		--индикатор на МФД "ЗАПУСК"	- OVEL				   

		elseif command == device_systems.RightEngineStart or command == device_commands.Button_122 then
		   engine_system:performClickableAction(get_cmd_ID("RENGINESTART"), value, true)			
		   STARTER_RIGHT:set(1)	--индикатор на МФД "ЗАПУСК"	- OVEL

		elseif command == device_commands.Button_158 then
			engine_system:performClickableAction(get_cmd_ID("LENGINESTART"), value, true)				
			engine_system:performClickableAction(get_cmd_ID("RENGINESTART"), value, true)			
			STARTER_LEFT:set(1)		--индикатор на МФД "ЗАПУСК"	- OVEL				   
			STARTER_RIGHT:set(1)	--индикатор на МФД "ЗАПУСК"	- OVEL
		end 
   
		if command == device_systems.LeftThrottleIDEL then
		   engine_system:performClickableAction(get_cmd_ID("LENGINESTOP"), value, true)				
		   ENGINE_LEFT_STOP:set(1)		--OVEL	
   
		elseif command == device_systems.RightThrottleIDEL then
		   engine_system:performClickableAction(get_cmd_ID("RENGINESTOP"), value, true)			
		   ENGINE_RIGHT_STOP:set(1)	--OVEL		
		end 
   end
   
need_to_be_closed = false -- close lua state after initialization