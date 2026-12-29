dofile(LockOn_Options.script_path.."PS5/Indicator/definitions.lua")

local TST  		 = MakeMaterial(nil,{0,0,0,0})
local SHOW_MASKS = true

local sizeX = 1
local sizeY = 3

local totalSizeX = sizeX
local totalSizeY = sizeY

ufc_total_field_of_view 				= CreateElement "ceMeshPoly"
ufc_total_field_of_view.name 			= "ufc_total_field_of_view"
ufc_total_field_of_view.primitivetype 	= "triangles"
ufc_total_field_of_view.vertices		= {{-totalSizeX,	-totalSizeY},
										   {-totalSizeX,	totalSizeY}, 
										   { totalSizeX, 	totalSizeY},
										   { totalSizeX, 	-totalSizeY}} 
ufc_total_field_of_view.indices			= {0,1,2,0,2,3}
ufc_total_field_of_view.init_pos		= {0, 0, 0}
ufc_total_field_of_view.material		= TST
ufc_total_field_of_view.h_clip_relation = h_clip_relations.REWRITE_LEVEL
ufc_total_field_of_view.level			= PS5_DEFAULT_LEVEL
ufc_total_field_of_view.change_opacity	= false
ufc_total_field_of_view.collimated 		= false
ufc_total_field_of_view.isvisible		= SHOW_MASKS
Add(ufc_total_field_of_view)