dofile(LockOn_Options.script_path.."HUD/Indicator_sm/HUD_definitions.lua")

local HUDAGPAGE = CreateElement "ceSimple"
HUDAGPAGE.name  = create_guid_string()
HUDAGPAGE.init_pos			= hud_init_pos 
HUDAGPAGE.element_params 	= {"UFC1HUDSWPSM", "CURMODE"}
HUDAGPAGE.controllers    	= {{"parameter_in_range",0,1}, {"parameter_in_range",1,3}}
AddElementHUD(HUDAGPAGE)

-- ИНДИКАЦИЯ КУРСА НА ППМ
--**************************
local wp_indicator			= create_mfd_tex(HUDELEMENT, 327, 298, 389, 360, 359, 298, 3.8) 	-- индекс курса на ППМ
wp_indicator.name			= create_guid_string()
wp_indicator.init_pos		= {0, 0.33} 
--wp_indicator.parent_element = HUDNAVPAGECOMN.name
wp_indicator.parent_element = HUDAGPAGE.name
wp_indicator.element_params = { "UFC1HUDBRT", "CURRENT-WP-DECAL" }
--wp_indicator.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.00234}}
wp_indicator.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter", 1, -0.0016}}
AddElementHUD(wp_indicator)

local wp_indicator_offset          = CreateElement "ceSimple"
wp_indicator_offset.name           = create_guid_string()
wp_indicator_offset.init_pos	   = {0, -0.145}   
wp_indicator_offset.parent_element = wp_indicator.name
wp_indicator_offset.element_params = {"CURRENT-WP-DECAL-VIS" }
wp_indicator_offset.controllers    = {{"parameter_in_range", 0, 1}}
AddElementHUD(wp_indicator_offset)

create_rect(0, 0, 0.09, 0.05, 0.007, wp_indicator_offset, "DGREEN")
AddElementHUD(add_text_param(0.0, -0.005, "CURRENT-WP-HDG", "%0.0f", wp_indicator_offset, HUD_strdefs_text2, nil, 'CenterCenter'))		-- индикация цифрового курса на ППМ (в прямоугольнике)

--**************

-- ИНДИКАТОР ВЕРТИКАЛЬНОЙ СКОРОСТИ
--************************************

local clamb_rate_inc		  = create_mfd_tex(HUDELEMENT, 464, 1, 672, 369)		-- шкала вертикальной скорости
clamb_rate_inc.name			  = create_guid_string()
clamb_rate_inc.init_pos 	  = { 1.2, -0.28}  
clamb_rate_inc.parent_element = HUDAGPAGE.name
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

--***************************

AddElementHUD(add_text_param(-0.3, 0.5, "CUR_TAS", "%0.0f"..getLocale("Ts"), HUDAGPAGE, HUD_strdefs_text, nil, 'RightCenter')) -- текущая истинная скорость

--AddElementHUD(add_text_param(-0.3, 0.3, "MFD_TV_ON", "%0.0f", HUDAGPAGE, HUD_strdefs_text, nil, 'RightCenter')) --TEST
--AddElementHUD(add_text_param(-0.3, 0.1, "MASDFLIRMODE", "%0.0f", HUDAGPAGE, HUD_strdefs_text, nil, 'RightCenter')) --TEST

--***************************

local target_cross_bg 			= CreateElement "ceSimple"
target_cross_bg.name  			= create_guid_string()
target_cross_bg.init_pos		= {0, 0}  
target_cross_bg.parent_element	= HUDAGPAGE.name
target_cross_bg.element_params 	= {"UFC1HUDBRT","CWS_TV_ANGLE_X", "CWS_TV_ANGLE_Y", "MFD_TV_ON"}
target_cross_bg.controllers    	= {{"opacity_using_parameter" ,0},
								   {"move_left_right_using_parameter", 1, 0.782}, 
								   {"move_up_down_using_parameter"	 , 2, 0.782}, 
								   {"parameter_in_range"			 , 3, 1}
								  }
AddElementHUD(target_cross_bg)

local target_cross_rbg 			= CreateElement "ceSimple"
target_cross_rbg.name  			= create_guid_string()
target_cross_rbg.init_pos		= {0, 0}  
target_cross_rbg.parent_element	= HUDAGPAGE.name
target_cross_rbg.element_params 	= {"UFC1HUDBRT", "ADI_ROT"}
target_cross_rbg.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -1 }}
AddElementHUD(target_cross_rbg)


local target_cross				= create_mfd_tex(HUDELEMENT, 710, 12, 905, 207)
target_cross.name				= create_guid_string()
target_cross.init_pos			= {0, 0}  
target_cross.parent_element  	= target_cross_bg.name
target_cross.element_params 	= {"UFC1HUDBRT", "ADI_ROT"}
target_cross.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -1 }}
AddElementHUD(target_cross)

-- local hud_radar_scale_left	 = create_mfd_tex( HUDELEMENT, 1734, 1115, 1816, 2040)
-- hud_radar_scale_left.name	 = create_guid_string()
-- hud_radar_scale_left.init_pos = {-0.8, -0.1}  
-- hud_radar_scale_left.init_rot = {0, 0} 
-- hud_radar_scale_left.parent_element = HUDAGPAGE.name
-- hud_radar_scale_left.element_params = {"UFC1HUDBRT" }
-- hud_radar_scale_left.controllers    = {{"opacity_using_parameter" ,0} }
-- AddElementHUD(hud_radar_scale_left)

-- local hud_radar_scale_right	 = create_mfd_tex( HUDELEMENT, 1836, 1135, 1860, 2033)
-- hud_radar_scale_right.name	 = create_guid_string()
-- hud_radar_scale_right.init_pos = {0.8, -0.1}  
-- hud_radar_scale_right.init_rot = {0, 0} 
-- hud_radar_scale_right.parent_element = HUDAGPAGE.name
-- hud_radar_scale_right.element_params = {"UFC1HUDBRT" }
-- hud_radar_scale_right.controllers    = {{"opacity_using_parameter" ,0} }
-- AddElementHUD(hud_radar_scale_right)

-- local hud_radar_scale_bottom	= create_mfd_tex( HUDELEMENT, 1836, 1135, 1860, 2033)
-- hud_radar_scale_bottom.name		= create_guid_string()
-- hud_radar_scale_bottom.init_pos = { 0, -0.83}  
-- hud_radar_scale_bottom.init_rot = {-90, 0} 
-- hud_radar_scale_bottom.parent_element = HUDAGPAGE.name
-- hud_radar_scale_bottom.element_params = {"UFC1HUDBRT" }
-- hud_radar_scale_bottom.controllers    = {{"opacity_using_parameter" ,0} }
-- AddElementHUD(hud_radar_scale_bottom)