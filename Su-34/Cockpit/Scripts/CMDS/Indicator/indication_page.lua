dofile(LockOn_Options.script_path.."locale.lua")
dofile(LockOn_Options.script_path.."CMDS/Indicator/definitions.lua")
dofile(LockOn_Options.script_path.."materials.lua")
dofile(LockOn_Options.script_path.."../../config.lua")

 
SU30CMDS_ID = get_param_handle("SU30CMDSID")
SU30CMDSID = SU30CMDS_ID:get()
SU30CMDSID = 1

function use_mipfilter(object)
	if mip_filter_used then
		object.use_mipfilter = true
	end
end

-- local ecm_stringdefs =  {0.009, 0.0045,0.00001}
local ecm_stringdefs =  {0.0063, 0.0035,0.00001}

function add_ecm_line(posx, posy, value, formats, align_t, NBRLine)
	local object           = CreateElement "ceStringPoly"
	object.name            = create_guid_string()
	object.material        = fonts["font_green"]
	object.init_pos        = {posx, posy}
	object.element_params  = { "CMDS"..SU30CMDSID.."LINE"..NBRLine, "CMDS"..SU30CMDSID.."BRT", "ECM1POWER_STATE", "cmds_blink_line"..NBRLine}
	object.alignment	   = align_t
	if value ~= nil then
		object.value     	   = value
	else
		object.controllers     = {{"text_using_parameter",0}, 
								  {"opacity_using_parameter",1}, 
								  {"parameter_in_range" ,2,0.9,1.1},
								  {'parameter_compare_with_number', 3, 1}
								  }
		object.formats         = {formats} 
	end
	object.stringdefs      = ecm_stringdefs
	AddElement(object)
end
 
add_ecm_line(-0.831,  0.12 , nil, "%s", "LeftCenter", 1)
add_ecm_line(-0.831, -0.14 , nil, "%s", "LeftCenter", 2)
add_ecm_line( 0.105,  0.12 , nil, "%s", "LeftCenter", 3)
add_ecm_line( 0.105, -0.14 , nil, "%s", "LeftCenter", 4)
