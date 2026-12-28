dofile(LockOn_Options.script_path.."command_defs.lua")

local dev = GetSelf()

GUI = {
}

local update_time_step = 1 
 
function post_initialize()
	str_ptr = string.sub(tostring(dev.link),10)
	get_param_handle("THIS_INTERCOM2_PTR"):set(str_ptr)
end

function SetCommand(command,value)
    
end

need_to_be_closed = false -- close lua state after initialization

