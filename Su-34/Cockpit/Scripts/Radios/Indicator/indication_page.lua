dofile(LockOn_Options.script_path.."RADIOS/Indicator/definitions.lua")
dofile(LockOn_Options.script_path.."materials.lua")

local RADIO_SCREEN		         = CreateElement "ceSimple"
RADIO_SCREEN.name			        = create_guid_string()
RADIO_SCREEN.init_pos		        = {-0.08, 0}
RADIO_SCREEN.element_params  		= {"RADIO1BRT", "ELECREADY"}
RADIO_SCREEN.controllers     		= {{"opacity_using_parameter",0}, {"parameter_in_range" ,1,0.9,1.1}} 
AddElement(RADIO_SCREEN)
 
stringdefs = {0.0065, 0.005}
 
function AddTextRadio(Xpos, Ypos, vControllers, Value, vformat)

	RADIO_TXT_BASE 			= CreateElement "ceSimple"
	RADIO_TXT_BASE.init_pos	= {0.1, Ypos}
	RADIO_TXT_BASE.name		= create_guid_string()
	RADIO_TXT_BASE.parent_element  = RADIO_SCREEN.name
	AddElement(RADIO_TXT_BASE)
	
	local RADIO_grid_vline = create_line(0, 0, 1, 0.1, RADIO_TXT_BASE, "CGREEN" )
		  RADIO_grid_vline.element_params = vControllers
		  RADIO_grid_vline.controllers    = {{"opacity_using_parameter" ,0}, 
											{"parameter_in_range"  		,2,0.9,1.1},
											{"parameter_in_range" 		,3,0.5,1.1}
											}
	AddElement(RADIO_grid_vline)
		
	local txt			= CreateElement "ceStringPoly"
	txt.name			= create_guid_string()
	txt.material		= fonts["font_DED_green"]
	txt.stringdefs		= stringdefs
	txt.init_pos		= {Xpos, Ypos, 0.0}
	txt.formats			= {vformat}
	txt.alignment	    = "LeftCenter"
	txt.parent_element 	= RADIO_SCREEN.name
	txt.element_params  = vControllers
	txt.controllers     = {{"opacity_using_parameter",0}, 
						   {"text_using_parameter",1}, 
						   {"parameter_in_range" ,2,0.9,1.1}
						   } 
	if Value ~= nil then
		txt.value		= Value
	end
	AddElement(txt)
 
end

AddTextRadio		(-1.0, 0.13, {"RADIO1BRT", "RADIOLINE1", "VHF1POWER_STATE", "RADIO1EDIT"}, "1", "%s")
AddTextRadio		(-1.0,-0.13, {"RADIO1BRT", "RADIOLINE2", "VHF2POWER_STATE", "RADIO2EDIT"}, "1", "%s")




