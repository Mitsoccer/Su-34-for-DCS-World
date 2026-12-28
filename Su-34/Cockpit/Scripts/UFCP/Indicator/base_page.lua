dofile(LockOn_Options.script_path.."UFCP/Indicator/definitions.lua")

local aspect     = 1
local xpos       = 0
local ypos       = 0

local TST  		 = MakeMaterial(nil,{0,10,0,10})
local SHOW_MASKS = false		 

nav_total_field_of_view 				= CreateElement "ceMeshPoly"
nav_total_field_of_view.name 			= create_guid_string()
nav_total_field_of_view.primitivetype 	= "triangles"
nav_total_field_of_view.vertices	    = { {-aspect - 0.3 , aspect - 0.7 }, { aspect,aspect-0.7}, { aspect,-aspect}, {-aspect- 0.3,-aspect}, }
nav_total_field_of_view.indices			= {0, 1, 2, 0, 2, 3}
nav_total_field_of_view.init_pos		= {0, 0, 0}
nav_total_field_of_view.material		= TST
nav_total_field_of_view.h_clip_relation = h_clip_relations.REWRITE_LEVEL
nav_total_field_of_view.level			= UFCP_DEFAULT_LEVEL   - 1
nav_total_field_of_view.change_opacity	= true
nav_total_field_of_view.collimated 		= false
nav_total_field_of_view.isvisible		= true
nav_total_field_of_view.element_params  = {"UFC1BRT", "UFCP1POWER_STATE"}
nav_total_field_of_view.controllers     = {{"opacity_using_parameter",0}, {"parameter_in_range" ,1,0.9,1.1}} 
Add(nav_total_field_of_view)

hud_base_clip 					= CreateElement "ceMeshPoly"
hud_base_clip.name 				=  create_guid_string()
hud_base_clip.primitivetype 	= "triangles"
hud_base_clip.vertices	   	 	= { {-aspect - 0.3, aspect }, { aspect + 0.3,aspect}, { aspect + 0.3,-aspect}, {-aspect - 0.3,-aspect}, }
hud_base_clip.indices			= {0, 1, 2, 0, 2, 3}
hud_base_clip.init_pos			= {0, 0, 0}
hud_base_clip.material			= TST
hud_base_clip.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
hud_base_clip.level  		 	= UFCP_DEFAULT_LEVEL  - 1
hud_base_clip.change_opacity	= false
hud_base_clip.collimated 		= false
hud_base_clip.isvisible			= false
Add(hud_base_clip)
 