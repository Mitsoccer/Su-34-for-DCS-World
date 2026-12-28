dofile(LockOn_Options.script_path.."CMDS/Indicator/definitions.lua")

SU30CMDS_ID = get_param_handle("SU30CMDSID")
SU30CMDS_ID:set(SU30CMDS_ID:get() + 1)

local aspect     = 1
local xpos       = 0
local ypos       = 0

local TST  		 = MakeMaterial(nil,{0,0,0,255})
local SHOW_MASKS = false		 
			 
local aspect       = 1

nav_total_field_of_view 				= CreateElement "ceMeshPoly"
nav_total_field_of_view.name 			= create_guid_string()
nav_total_field_of_view.primitivetype 	= "triangles"
nav_total_field_of_view.vertices	    = { {-aspect , aspect }, { aspect,aspect}, { aspect,-aspect}, {-aspect,-aspect}, }
nav_total_field_of_view.indices			= {0, 1, 2, 0, 2, 3}
nav_total_field_of_view.init_pos		= {0, 0, 0}
nav_total_field_of_view.material		= TST
nav_total_field_of_view.h_clip_relation = h_clip_relations.REWRITE_LEVEL
nav_total_field_of_view.level			= ECM_DEFAULT_LEVEL   - 1
nav_total_field_of_view.change_opacity	= false
nav_total_field_of_view.collimated 		= false
nav_total_field_of_view.isvisible		= SHOW_MASKS
Add(nav_total_field_of_view)

ecm_base_clip 					= CreateElement "ceMeshPoly"
ecm_base_clip.name 				=  create_guid_string()
ecm_base_clip.primitivetype 	= "triangles"
ecm_base_clip.vertices	   	 	= { {-aspect - 0.3, aspect }, { aspect + 0.3,aspect}, { aspect + 0.3,-aspect}, {-aspect - 0.3,-aspect}, }
ecm_base_clip.indices			= {0, 1, 2, 0, 2, 3}
ecm_base_clip.init_pos			= {0, 0, 0}
ecm_base_clip.material			= TST
ecm_base_clip.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
ecm_base_clip.level  		 	= ECM_DEFAULT_LEVEL  - 1
ecm_base_clip.change_opacity	= false
ecm_base_clip.collimated 		= false
ecm_base_clip.isvisible			= false
Add(ecm_base_clip)
 
