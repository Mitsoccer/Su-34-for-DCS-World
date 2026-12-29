dofile(LockOn_Options.script_path.."HUD/Indicator_sm/HUD_definitions.lua")

local HUDGUN_PAGE = CreateElement "ceSimple"
HUDGUN_PAGE.name  = create_guid_string()
HUDGUN_PAGE.init_pos			= hud_init_pos 
HUDGUN_PAGE.element_params 	= {"UFC1HUDSWPSM", "MODECANNON"}
HUDGUN_PAGE.controllers    	= {{"parameter_in_range",0,1}, {"parameter_in_range",1,1}}
AddElementHUD(HUDGUN_PAGE)

--************************************

local clamb_rate_inc		  = create_mfd_tex(HUDELEMENT, 464, 1, 672, 369)		-- шкала вертикальной скорости
clamb_rate_inc.name			  = create_guid_string()
clamb_rate_inc.init_pos 	  = { 1.2, -0.28}  
clamb_rate_inc.parent_element = HUDGUN_PAGE.name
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
AddElementHUD(add_text_param(-0.3, 0.5, "CUR_TAS", "%0.0f"..getLocale("Ts"), HUDGUN_PAGE, HUD_strdefs_text, nil, 'RightCenter')) -- текущая истинная скорость

--***************************
 
local MFD_TSD_ROUTE_WP_LINE = create_line(-0.1,0, 0.3, 0.008, HUDCOMMONPAGE, "DGREEN", {{0, 0}, {0,0}} )
MFD_TSD_ROUTE_WP_LINE.element_params  = {  "UFC1HUDBRT",
										  "GUNFUZ1_X", 
										  "GUNFUZ1_Y", 								
										}	
MFD_TSD_ROUTE_WP_LINE.controllers    = {{"opacity_using_parameter", 0},
										{"line_object_set_point_using_parameters", 0, 1, 2, 0.1, 0.1},
									  }													
-- AddElementHUD(MFD_TSD_ROUTE_WP_LINE)	

local MFD_TSD_ROUTE_WP_LINE = create_line(-0.1,0, 0.3, 0.008, HUDCOMMONPAGE, "DGREEN", {{0, 0}, {0,0}} )
MFD_TSD_ROUTE_WP_LINE.element_params  = {  "UFC1HUDBRT",
										  "GUNFUZ1_X", 
										  "GUNFUZ1_Y", 	
										  "GUNFUZ2_X", 
										  "GUNFUZ2_Y", 								
										}	
MFD_TSD_ROUTE_WP_LINE.controllers    = {{"opacity_using_parameter", 0},
										{"line_object_set_point_using_parameters", 0, 1, 2, 0.1, 0.1},
										{"line_object_set_point_using_parameters", 1, 2, 3, 0.1, 0.1},
									  }													
AddElementHUD(MFD_TSD_ROUTE_WP_LINE)	
		