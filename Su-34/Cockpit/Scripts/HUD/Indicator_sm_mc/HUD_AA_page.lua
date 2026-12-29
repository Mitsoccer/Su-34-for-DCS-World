dofile(LockOn_Options.script_path.."HUD/Indicator_sm/HUD_definitions.lua")

local HUDAAPAGE = CreateElement "ceSimple"
HUDAAPAGE.name  = create_guid_string()
HUDAAPAGE.init_pos			= hud_init_pos 
HUDAAPAGE.element_params 	= {"UFC1HUDSWPSM", "CURMODE"}
HUDAAPAGE.controllers    	= {{"parameter_in_range",0,1}, {"parameter_in_range",1,2}}
AddElementHUD(HUDAAPAGE)

local hud_nav	        = create_mfd_tex(HUDELEMENT, 929, 25, 1695, 407, nil, nil, 3.2)			-- указатели углов крена из линий
hud_nav.name			= create_guid_string()
hud_nav.element_params 	= {"UFC1HUDBRT"}
hud_nav.controllers    	= {{"opacity_using_parameter", 0}}
hud_nav.init_pos		= { 0, -0.485} 
hud_nav.parent_element  = HUDAAPAGE.name
AddElementHUD(hud_nav)

--************************************

local clamb_rate_inc		  = create_mfd_tex(HUDELEMENT, 464, 1, 672, 369)		-- шкала вертикальной скорости
clamb_rate_inc.name			  = create_guid_string()
clamb_rate_inc.init_pos 	  = { 1.2, -0.28}  
clamb_rate_inc.parent_element = HUDAAPAGE.name
clamb_rate_inc.element_params = {"UFC1HUDBRT"}
clamb_rate_inc.controllers    = {{"opacity_using_parameter", 0}}
AddElementHUD(clamb_rate_inc)

local clamb_rate_inc_arrow			= create_mfd_tex(HUDELEMENT, 122, 420, 284, 451, 284, 436) 		-- стрелка вертикальной скорости
clamb_rate_inc_arrow.name			= create_guid_string()
clamb_rate_inc_arrow.init_pos	 	= {0.13, 0.002}  
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
clamb_rate_inc_arrow.element_params = {"UFC1HUDBRT", "HUD_VCR"}
clamb_rate_inc_arrow.controllers    = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(90)/30}}
AddElementHUD(clamb_rate_inc_arrow)

local clamb_rate_inc_txt 			= CreateElement "ceSimple"
clamb_rate_inc_txt.name  			= create_guid_string()
clamb_rate_inc_txt.init_pos			= {-0.35, 0}  
clamb_rate_inc_txt.element_params 	= {"UFC1HUDBRT", "HUD_VCR", "HUD_VCR_VISIBLE"}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, math.rad(90)/30}, {"parameter_in_range", 2, 1}}
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
AddElementHUD(clamb_rate_inc_txt)

AddElementHUD(add_text_param(0, 0, "HUD_VCR_TXT", "%0.0f", clamb_rate_inc_txt, HUD_strdefs_text ))		-- цифровой индикатор вертикальной скорости

--**************
local hud_radar_scale 			= CreateElement "ceSimple"
hud_radar_scale.name  			= create_guid_string()
hud_radar_scale.init_pos		= {0, -0.2}  
hud_radar_scale.parent_element = HUDAAPAGE.name
AddElementHUD(hud_radar_scale)

local hud_radar_scale_left	 = create_mfd_tex( HUDELEMENT, 1095, 505, 1133, 1403)
hud_radar_scale_left.name	 = create_guid_string()
hud_radar_scale_left.init_pos = {-0.8, -0.1}  
hud_radar_scale_left.init_rot = {0, 0} 
hud_radar_scale_left.parent_element = hud_radar_scale.name
hud_radar_scale_left.element_params = {"UFC1HUDBRT" }
hud_radar_scale_left.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(hud_radar_scale_left)

local hud_radar_scale_right	 = create_mfd_tex( HUDELEMENT, 1153, 505, 1187, 1403)
hud_radar_scale_right.name	 = create_guid_string()
hud_radar_scale_right.init_pos = {0.8, -0.1}  
hud_radar_scale_right.init_rot = {0, 0} 
hud_radar_scale_right.parent_element = hud_radar_scale.name
hud_radar_scale_right.element_params = {"UFC1HUDBRT" }
hud_radar_scale_right.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(hud_radar_scale_right)

local hud_radar_scale_bottom	= create_mfd_tex( HUDELEMENT, 1153, 505, 1187, 1403)
hud_radar_scale_bottom.name		= create_guid_string()
hud_radar_scale_bottom.init_pos = { 0, -0.83}  
hud_radar_scale_bottom.init_rot = {-90, 0} 
hud_radar_scale_bottom.parent_element = hud_radar_scale.name
hud_radar_scale_bottom.element_params = {"UFC1HUDBRT" }
hud_radar_scale_bottom.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(hud_radar_scale_bottom)
