dofile(LockOn_Options.script_path.."command_defs.lua")

render_debug_info 		= true

cws = GetCWS() -- new getter function to access more internal CWS functions for future configurations

update_time_step = 0.02 --update will be called 50 times per second
make_default_activity(update_time_step)

function post_initialize()
	cws:execute_test() -- empty function, just exemple
end