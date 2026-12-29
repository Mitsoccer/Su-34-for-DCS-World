local debug_log = false
function get_cmd_ID(SwitchName)
	if debug_log == true then
		log.alert("get_cmd_ID: "..tostring(SwitchName) )
	end
	return vCOMMANDS[SwitchName]
end

function get_parm(vparm)
	if debug_log == true then
		log.alert("get_parm: "..tostring(vparm) )
	end
	return PARAMS[vparm]:get()
end

function set_parm(vparm, value)
	if debug_log == true then
		log.alert("set_parm: "..tostring(vparm) )
	end
	if PARAMS[vparm] ~= nil then 
		return PARAMS[vparm]:set(value)
	else
		log.alert("set_parm: "..tostring(vparm) )
		return nil
	end
end

function get_digit(vparm)
	if vparm == true then
		return 1
	end
	return 0
end

function get_carg_val(varg)
	return get_cockpit_draw_argument_value(varg)
end

function get_arg_val(varg)
	return get_aircraft_draw_argument_value(varg)
end
 