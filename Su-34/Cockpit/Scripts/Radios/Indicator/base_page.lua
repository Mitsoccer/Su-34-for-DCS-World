dofile(LockOn_Options.script_path.."RADIOS/Indicator/definitions.lua")

local TST  		 = MakeMaterial(nil,{10,10,255,0})
local SHOW_MASKS = true

local sizeX = 1
local sizeY = 0.5

local totalSizeX = sizeX
local totalSizeY = sizeY

radio_total_field_of_view 				= CreateElement "ceMeshPoly"
radio_total_field_of_view.name 			= "radio_total_field_of_view"
radio_total_field_of_view.primitivetype = "triangles"
radio_total_field_of_view.vertices		= {{-totalSizeX,	-totalSizeY},
									   {-totalSizeX,	totalSizeY}, 
									   { totalSizeX, 	totalSizeY},
									   { totalSizeX, 	-totalSizeY}} 
radio_total_field_of_view.indices			= {0,1,2,0,2,3}
radio_total_field_of_view.init_pos		= {0, 0, 0}
radio_total_field_of_view.material		= TST
radio_total_field_of_view.h_clip_relation = h_clip_relations.REWRITE_LEVEL
radio_total_field_of_view.level			= RADIO_DEFAULT_LEVEL
radio_total_field_of_view.change_opacity	= false
radio_total_field_of_view.collimated 		= false
radio_total_field_of_view.isvisible		= SHOW_MASKS
Add(radio_total_field_of_view)