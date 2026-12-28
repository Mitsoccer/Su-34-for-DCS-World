dofile(LockOn_Options.script_path.."Su34/su34_carg_guard.lua")
dofile(LockOn_Options.script_path.."command_defs.lua")
dofile(LockOn_Options.script_path.."devices.lua")
dofile(LockOn_Options.script_path.."systems/core_systems_api.lua")
dofile(LockOn_Options.script_path.."functions.lua")
 
local FCS_SYSTEM = GetSelf()
 
local update_time_step = 0.01  
make_default_activity(update_time_step)
debug_mode = false

FCS_SYSTEM:listen_command(device_fcs.TVC_active) 
FCS_SYSTEM:listen_command(device_fcs.TVC_CTRL) 
FCS_SYSTEM:listen_command(device_fcs.AFCS_ESCAPE) 

local sensor_data = get_base_data()

function post_initialize()
end
 
function update()
end

function SetCommand(command,value)
 if track_is_reading() then
        return
    end
 	if command == device_fcs.TVC_CTRL then	
		FCS_SYSTEM:performClickableAction(get_cmd_ID("THV-CTRL"), 1 - get_carg_val(get_cmd_ID("THV-CTRL")))
		
 	elseif command == device_fcs.AFCS_RESET then	
		FCS_SYSTEM:performClickableAction(get_cmd_ID("AFCS-RESET"), 1 - get_carg_val(get_cmd_ID("AFCS-RESET")))
				
 	elseif command == device_fcs.TVC_active then	
		FCS_SYSTEM:performClickableAction(get_cmd_ID("THV-SW"), 1 - get_carg_val(get_cmd_ID("THV-SW")))
		
 	elseif command == device_fcs.AFCS_ESCAPE then	
		FCS_SYSTEM:performClickableAction(get_cmd_ID("AFCS-ESCAPE-COVER"), 1 - get_carg_val(get_cmd_ID("AFCS-ESCAPE-COVER")))
		FCS_SYSTEM:performClickableAction(get_cmd_ID("AFCS-ESCAPE"), 1 - get_carg_val(get_cmd_ID("AFCS-ESCAPE")))		
	end
	 			
	
end

need_to_be_closed = false -- close lua state after initialization