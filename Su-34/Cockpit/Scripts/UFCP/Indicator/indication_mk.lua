dofile(LockOn_Options.script_path.."UFCP/Indicator/definitions.lua")

local UFCP_SCREEN		        = CreateElement "ceSimple"
UFCP_SCREEN.name			        = create_guid_string()
UFCP_SCREEN.init_pos		        = {-0.975, 0.22}
AddElement(UFCP_SCREEN)

AddText		(0,(-0.095  * 0) - 0.02, "LINE1", "LINE1", "%s", "MK",UFCP_SCREEN)
AddText		(0,(-0.095  * 1) - 0.02, "LINE2", "LINE2", "%s", "MK",UFCP_SCREEN)
AddText		(0,(-0.095  * 2) - 0.02, "LINE3", "LINE3", "%s", "MK",UFCP_SCREEN)
AddText		(0,(-0.095  * 3) - 0.02, "LINE4", "LINE4", "%s", "MK",UFCP_SCREEN)
AddText		(0,(-0.095  * 4) - 0.02, "LINE5", "LINE5", "%s", "MK",UFCP_SCREEN)

 
