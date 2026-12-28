dofile(LockOn_Options.script_path.."UFCP/Indicator/definitions.lua")
local FONT_GREEN   = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"},{0, 255, 0, 255})

local UFCP_SCREEN		        = CreateElement "ceSimple"
UFCP_SCREEN.name			        = create_guid_string()
UFCP_SCREEN.init_pos		        = {-0.95, 0.22}
AddElement(UFCP_SCREEN)

AddText		(0.06,(-0.08), "LINE1", "LINE1", "%s", "SM", UFCP_SCREEN)
AddText		(0.06,(-0.24), "LINE2", "LINE2", "%s", "SM", UFCP_SCREEN)
AddText		(0.06,(-0.39), "LINE3", "LINE3", "%s", "SM", UFCP_SCREEN)
 


