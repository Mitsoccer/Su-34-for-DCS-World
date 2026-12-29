
function run_action(val,command,value)
	-- if not  track_is_reading() then
	   dispatch_action(nil, command,value)
	-- end
end

function update_ref(arg, connector_name)
    local arg_obj=get_cockpit_draw_argument_value(arg)
    if arg_obj ~= nil then
        local lights_clickable_ref = get_clickable_element_reference(connector_name)
        lights_clickable_ref:update() -- ensure the connector moves too
    end
end

function startup_print(msg)
   print_message_to_user(msg)
end

function debug_msg(msg)
   if debug_mode then
		print_message_to_user(msg)
   end
end

function round_to(value, roundto)
    value = value + roundto/2
    return value - value % roundto
end

function spairs(t, order)
    -- collect the keys
    local keys = {}
    for k in pairs(t) do keys[#keys+1] = k end

    -- if order function given, sort by it by passing the table and keys a, b,
    -- otherwise just sort the keys 
    if order then
        table.sort(keys, function(a,b) return order(t, a, b) end)
    else
        table.sort(keys)
    end

    -- return the iterator function
    local i = 0
    return function()
        i = i + 1
        if keys[i] then
            return keys[i], t[keys[i]]
        end
    end
end

function split(s, delimiter)
    result = {};
	 -- log.alert("#----- s="..tostring(s))
	 -- log.alert("# d="..tostring(delimiter))
	if s ~= nil and  delimiter ~= nil then
		for match in (s..delimiter):gmatch("(.-)"..delimiter) do
			table.insert(result, match);
		end
    end
    return result;
end
