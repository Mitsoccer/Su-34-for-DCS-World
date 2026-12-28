dofile(LockOn_Options.script_path.."HUD/Indicator_sm/HUD_definitions.lua")

tex_scale = 0.35
pitch_K = 0.1062
bird_position 				  = {0,-pitch_K * math.rad(10)/GetScale(),0}

HUD_DEBUG_BLACK	= MakeMaterial(nil,{0,0,0,110})
---------------------------------------------------
local y_size = 1.1
local x_size = 1.05

local 	total_field_of_view 				= CreateElement "ceMeshPoly"
		total_field_of_view.name 			= "total_field_of_view"
		total_field_of_view.primitivetype 	= "triangles"
		total_field_of_view.vertices		= {	{-x_size*1.13, -0.17},
												{ x_size*1.12, -0.17},
												{ x_size*1.15, -y_size * 1.53},
												{-x_size*1.2 , -y_size * 1.53},
												
												{-x_size * 0.77, y_size * 0.35},	--4
												{-x_size * 0.2, -0.17},	
												{ x_size * 0.755, y_size * 0.35},	--6
												{ x_size * 0.2, -0.17},	
												
												{-x_size * 0.9, y_size * 0.35},	--8
												{0,y_size * 0.35},
												}
		total_field_of_view.init_pos	  	= {0.165, 1.57, -1.9}
		total_field_of_view.indices		 	= {0, 1, 2, 	0, 2, 3,	0,4,5,	1,6,7,	4,5,6,	6,7,5,	4,8,9,	6,8,9} 
		total_field_of_view.init_rot	  	= {0.0, 0.0, -20}
		total_field_of_view.material		= HUD_DEBUG_BLACK
		total_field_of_view.h_clip_relation = h_clip_relations.REWRITE_LEVEL
		total_field_of_view.level			= HUD_FOV_LEVEL
		
		total_field_of_view.isdraw			= true
		total_field_of_view.change_opacity	= true
		total_field_of_view.isvisible		= false
		
		total_field_of_view.collimated 		= false
		total_field_of_view.additive_alpha	= true
		total_field_of_view.use_mipfilter	= use_mipfilter
	
	Add(total_field_of_view)

 ---------------------------------

local init_pos_p_x =  0.585423350 /GetScale() 
local init_pos_p_y = -0.0499138832/GetScale() 

local hardware_glass_base  			  =  CreateElement "ceSimple"
      hardware_glass_base.name		  = "hardware_glass_base"
	  hardware_glass_base.init_pos	  = {0.17, 1.6,init_pos_p_x}
      hardware_glass_base.collimated  = false
	  hardware_glass_base.controllers = {{"set_origin_to_cockpit_shape"}}
	  Add(hardware_glass_base)

local y_size =	1.1
local x_size = 1.1

local 	total_field_of_view 				= CreateElement "ceMeshPoly"
		total_field_of_view.name 			= "total_field_of_view"
		total_field_of_view.primitivetype 	= "triangles"
		total_field_of_view.vertices		= {	{-x_size, 0},
												{ x_size, 0},
												{ x_size,-y_size * 3.2},
												{-x_size,-y_size * 3.2},
												
												{-x_size * 0.7, y_size * 0.5},	--4
												{-x_size * 0.6, 0},	
												{ x_size * 0.7, y_size * 0.5},	--6
												{ x_size * 0.6, 0},	
												
												{-x_size * 0.7, y_size * 0.5},	--8
												{0,y_size * 0.5},
												}
		total_field_of_view.init_pos	  	= {0,0}
		total_field_of_view.indices		 	= {0, 1, 2, 	0, 2, 3,	0,4,5,	1,6,7,	4,5,6,	6,7,5,	4,8,9,	6,8,9} 
		total_field_of_view.material		= HUD_DEBUG_BLACK
		total_field_of_view.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL
		total_field_of_view.level			= HUD_FOV_LEVEL
		
		total_field_of_view.parent_element = "hardware_glass_base"
		total_field_of_view.isdraw			= true
		total_field_of_view.change_opacity	= false
		total_field_of_view.isvisible		= false
		
		total_field_of_view.collimated 		= false
		total_field_of_view.additive_alpha	= true
		total_field_of_view.use_mipfilter	= use_mipfilter
	
	Add(total_field_of_view)



-----------------------------------------------------------------------
-----------------------------------------------------------------------
	
	