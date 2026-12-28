dofile(LockOn_Options.script_path.."HMD/Indicator/HMD_def.lua")
dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path .. "elements_defs.lua")
 
local aspect     = 3
local xpos       = 0
local ypos       = 0

local TST  		 = MakeMaterial(nil,{0,0,0,255})
local TST_G		 = MakeMaterial(nil,{0,0,0,5})
local SHOW_MASKS = false		 
			 
local aspect       = 10

local hud_offset_x = 0.4
local hud_offset_y = 0.1

nav_total_field_of_view 				= CreateElement "ceMeshPoly"
nav_total_field_of_view.name 			= create_guid_string()
nav_total_field_of_view.primitivetype 	= "triangles"
nav_total_field_of_view.vertices	    = { {-aspect - hud_offset_x, aspect + hud_offset_y}, { aspect + hud_offset_x, aspect+ hud_offset_y}, { aspect + hud_offset_x,-aspect - hud_offset_y}, {-aspect - hud_offset_x,-aspect - hud_offset_y}, }
nav_total_field_of_view.indices			= {0, 1, 2, 0, 2, 3}
nav_total_field_of_view.init_pos		= {0, 0, 0}
nav_total_field_of_view.material		= TST
nav_total_field_of_view.h_clip_relation = h_clip_relations.REWRITE_LEVEL
nav_total_field_of_view.level			= HMD_DEFAULT_LEVEL   - 1
nav_total_field_of_view.change_opacity	= false
nav_total_field_of_view.collimated 		= false
nav_total_field_of_view.isvisible		= SHOW_MASKS
Add(nav_total_field_of_view)

hud_base_clip 					= CreateElement "ceMeshPoly"
hud_base_clip.name 				=  create_guid_string()
hud_base_clip.primitivetype 	= "triangles"
hud_base_clip.vertices	   	 	= { {-aspect - hud_offset_x, aspect + hud_offset_y}, { aspect + hud_offset_x, aspect+ hud_offset_y}, { aspect + hud_offset_x,-aspect - hud_offset_y}, {-aspect - hud_offset_x,-aspect - hud_offset_y}, }
hud_base_clip.indices			= {0, 1, 2, 0, 2, 3}
hud_base_clip.init_pos			= {0, 0, 0}
hud_base_clip.material			= TST_G
hud_base_clip.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
hud_base_clip.level  		 	= HMD_DEFAULT_LEVEL  - 1
hud_base_clip.change_opacity	= false
hud_base_clip.collimated 		= false
hud_base_clip.isvisible			= SHOW_MASKS
Add(hud_base_clip)
 
 