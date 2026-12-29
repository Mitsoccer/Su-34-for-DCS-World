dofile(LockOn_Options.script_path.."HUD/Indicator_mk/HUD_definitions.lua")

sdef5 = {0.0035, 0.0008, 0.0, 0}
sdef6 = {0.0050, 0.0010, 0.0, 0}   
sdef2 = {0.0060, 0.0015, 0.0, 0}
sdef4 = {0.0070, 0.0015, 0.0, 0}
sdef3 = {0.0098, 0.0020, 0.0, 0}
sdef1 = {0.0098, 0.0030, 0.0, 0}

local HUDCOMMONPAGE = CreateElement "ceSimple"
HUDCOMMONPAGE.name  = create_guid_string()
HUDCOMMONPAGE.init_pos			= {-0.1, 0}  
HUDCOMMONPAGE.element_params 	= {"VVMODE"}
HUDCOMMONPAGE.controllers    	= {{"parameter_in_range",0,1}}
AddElementHUD(HUDCOMMONPAGE)

local HUDCNAVPAGE = CreateElement "ceSimple"
HUDCNAVPAGE.name  = create_guid_string()
HUDCNAVPAGE.init_pos			= hud_init_pos 
HUDCNAVPAGE.element_params 	= {"VVMODE", "CURMODE"}
HUDCNAVPAGE.controllers    	= {{"parameter_in_range",0,1}, {"parameter_in_range",1,1}}
AddElementHUD(HUDCNAVPAGE)

local hud_danger_alt = add_text(getLocale("D A N G E R"),0, -0.8, nil, HUD_strdefs_text1)
hud_danger_alt.element_params = {"UFC1HUDBRT", "ALTWARNTXT", "CONTROL_FBW_TXT"}
hud_danger_alt.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range" ,1,0.5,1.1}, {"parameter_in_range", 2, 0}}
AddElementHUD(hud_danger_alt)

local hud_takeoff_prohibited 		  = add_text(getLocale("T A K E  O F F    P R O H I B I T E D"), 0, -0.8, nil, HUD_strdefs_text1)		--OVEL
hud_takeoff_prohibited.element_params = {"UFC1HUDBRT", "TAKEOFF_PROHIBITED_TXT"}
hud_takeoff_prohibited.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.5, 1.1}}
AddElementHUD(hud_takeoff_prohibited)
 
 local HUDCOMMONPAGE1 = CreateElement "ceSimple"
HUDCOMMONPAGE1.name  = create_guid_string()
HUDCOMMONPAGE1.init_pos			= {0, 0}  
HUDCOMMONPAGE1.element_params 	= {"VVMODE"}
HUDCOMMONPAGE1.controllers    	= {{"parameter_in_range",0,2}}
AddElementHUD(HUDCOMMONPAGE1)

local lineSize = aspect + 0.8
local HorizLine			= CreateElement "ceSimpleLineObject"
HorizLine.name			= create_guid_string()
HorizLine.parent_element = HUDCOMMONPAGE1.name
HorizLine.material		= materials["DGREEN"]
HorizLine.width			= 0.004
HorizLine.init_pos 		= {0, -0.0} 
HorizLine.vertices		= {{-lineSize, 0}, {lineSize, 0}}
HorizLine.element_params = {"UFC1HUDBRT", "HUD_ROLL", "HUD_PITCH"}
HorizLine.controllers    = {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, 1 }, {"move_up_down_using_parameter",2,  -0.91},}
AddElementHUD(HorizLine) -- no available photos of MKs with HUD horizon line

local clamb_rate_inc	= create_mfd_tex( HUDELEMENT, 476, 4, 680, 370, 667, 185)
clamb_rate_inc.name	= create_guid_string()
clamb_rate_inc.init_pos = { 1.3, -0.3}  
clamb_rate_inc.parent_element = HUDCOMMONPAGE.name
clamb_rate_inc.element_params 	= {"UFC1HUDBRT"}
clamb_rate_inc.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(clamb_rate_inc)

local clamb_rate_inc_arrow	= create_mfd_tex( HUDELEMENT, 119, 415, 320, 452, 320, 436, 3) 
clamb_rate_inc_arrow.name	= create_guid_string()
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
clamb_rate_inc_arrow.init_pos = { 0.0, -0.0}  
clamb_rate_inc_arrow.element_params 	= {"UFC1HUDBRT", "HUD_VCR"}
clamb_rate_inc_arrow.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(180)/90 }}
AddElementHUD(clamb_rate_inc_arrow)

local clamb_rate_inc_txt 			= CreateElement "ceSimple"
clamb_rate_inc_txt.name  			= create_guid_string()
clamb_rate_inc_txt.init_pos			= {-0.33, 0}  
clamb_rate_inc_txt.element_params 	= {"UFC1HUDBRT", "HUD_VCR"}
clamb_rate_inc_txt.controllers    	= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, math.rad(180)/90 }}
clamb_rate_inc_txt.parent_element 	= clamb_rate_inc_arrow.name
AddElementHUD(clamb_rate_inc_txt)

AddElementHUD(add_text_param(0, 0, "HUD_VCR_TXT", "%0.0f", clamb_rate_inc_txt, HUD_strdefs_text ))

 
local hud_RECOVER_WARN = add_text(getLocale("RECOV\nLVLNG"),0.1, -0.66	, HUDCOMMONPAGE,nil,'CenterCenter')
hud_RECOVER_WARN.element_params = { "UFC1HUDBRT", "PARAM_RECOVER_WARN" }
hud_RECOVER_WARN.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_RECOVER_WARN)

local hud_ESC_WARN = add_text(getLocale("ESC OFF"), 1.15, -1.45	, HUDCOMMONPAGE,nil,'CenterCenter')
hud_ESC_WARN.element_params = { "UFC1HUDBRT", "PARAM_ESC_WARN" }
hud_ESC_WARN.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_ESC_WARN)

local hud_RECOVER_WARN_arrow = create_mfd_tex( HUDELEMENT, 119, 415, 220, 452, 320, 436) 
hud_RECOVER_WARN_arrow.name	= create_guid_string()
hud_RECOVER_WARN_arrow.init_pos = { 0, 0.01}  
hud_RECOVER_WARN_arrow.init_rot = {-90, 0} 
hud_RECOVER_WARN_arrow.parent_element = hud_RECOVER_WARN.name
hud_RECOVER_WARN_arrow.element_params 	= {"UFC1HUDBRT" }
hud_RECOVER_WARN_arrow.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(hud_RECOVER_WARN_arrow)

--*****************
local aoa_indicator				= create_mfd_tex( HUDELEMENT, 334, 4, 450, 286)
aoa_indicator.name				= create_guid_string()
aoa_indicator.init_pos			= {-1, -1.3}  
aoa_indicator.parent_element  	= HUDCOMMONPAGE.name
aoa_indicator.element_params 	= {"UFC1HUDBRT", "TVC_STATE", "aoa_blink"}
aoa_indicator.controllers    	= {{"opacity_using_parameter" ,0}, {'parameter_in_range', 1, 0}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(aoa_indicator)

local aoa_aicraft				= create_mfd_tex( HUDELEMENT, 5, 213, 280, 286, 700, 286)
aoa_aicraft.name				= create_guid_string()
aoa_aicraft.init_pos			= {0.82, -0.093}  
aoa_aicraft.parent_element  	= aoa_indicator.name
aoa_aicraft.element_params 		= {"UFC1HUDBRT", "HUD_AOA", "TVC_STATE", "aoa_blink"}
aoa_aicraft.controllers    		= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(45)/90 }, {'parameter_in_range', 2, 0}, {'parameter_compare_with_number', 3, 1}}
AddElementHUD(aoa_aicraft)

local aoa_indicator_360				= create_mfd_tex( HUDELEMENT, 4, 1092, 291, 1379)
aoa_indicator_360.name				= create_guid_string()
aoa_indicator_360.init_pos			= {-0.88, -1.38}  
aoa_indicator_360.parent_element  	= HUDCOMMONPAGE.name
aoa_indicator_360.element_params 	= {"UFC1HUDBRT", "TVC_STATE"}
aoa_indicator_360.controllers    	= {{"opacity_using_parameter" ,0},
										{"parameter_in_range", 1, 1}
										}
AddElementHUD(aoa_indicator_360)

local aoa_aicraft_360				= create_mfd_tex( HUDELEMENT, 5, 213, 280, 286, 157, 276)
aoa_aicraft_360.name				= create_guid_string()
aoa_aicraft_360.init_pos			= {0.0, -0.0}  
aoa_aicraft_360.parent_element  	= aoa_indicator_360.name
aoa_aicraft_360.element_params 		= {"UFC1HUDBRT", "HUD_AOA360", "TVC_STATE"}
aoa_aicraft_360.controllers    		= {{"opacity_using_parameter" ,0},
										{"rotate_using_parameter",1, -math.rad(180)/180 }, 
										{"parameter_in_range", 2, 1}}
AddElementHUD(aoa_aicraft_360)

local BNK_V = create_mfd_tex( HUDELEMENT, 722, 309, 825, 362, 773, 650)
BNK_V.name = create_guid_string()
BNK_V.init_pos = {0.1, -0.265}
BNK_V.parent_element = HUDCOMMONPAGE.name
BNK_V.element_params = {'UFC1HUDBRT', 'HUD_ROLL', 'GUNMODE'}
BNK_V.controllers = {{'opacity_using_parameter', 0}, {'rotate_using_parameter', 1, -1}, {'parameter_compare_with_number', 2, 0}}
AddElementHUD(BNK_V)
 
local PS5TIMERBG = CreateElement "ceSimple"
PS5TIMERBG.name  = create_guid_string()
PS5TIMERBG.init_pos			= {-0.9,-0.4} 
PS5TIMERBG.parent_element  	= HUDCOMMONPAGE.name
PS5TIMERBG.element_params 	= {"PS5TIMERSTATE"}
PS5TIMERBG.controllers    	= {{"parameter_in_range",0,0.5,1.1}}
AddElementHUD(PS5TIMERBG)
AddElementHUD(add_text_param(0, 0, "PS5TIMER", "%s", PS5TIMERBG, HUD_strdefs_text1,nil,'LeftCenter' ))

local PS5TIMERDWNBG = CreateElement "ceSimple"
PS5TIMERDWNBG.name  = create_guid_string()
PS5TIMERDWNBG.init_pos			= {-0.9,-0.5} 
PS5TIMERDWNBG.element_params 	= {"PS5TIMEDWNSTATE"}
PS5TIMERDWNBG.controllers    	= {{"parameter_in_range",0,0.5,1.1}}
PS5TIMERDWNBG.parent_element  	= HUDCOMMONPAGE.name
AddElementHUD(PS5TIMERDWNBG)
AddElementHUD(add_text_param(0, 0, "PS5TIMEDWN", "%s", PS5TIMERDWNBG, HUD_strdefs_text1,nil,'LeftCenter' ))

--**************************
gforce_indi = AddCircle_b(-0.75, 0.35, 0.1, 12, false)
gforce_indi.parent_element = HUDCOMMONPAGE.name
gforce_indi.element_params = {"UFC1HUDBRT"  }
gforce_indi.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(gforce_indi)	

AddElementHUD(add_text_param(0,0,"HUD_VAC", "%0.1f", gforce_indi, HUD_strdefs_text))

--******************
local pth_indicator_circle				= create_mfd_tex( HUDELEMENT, 242, 3, 313, 74, 277, 38)
pth_indicator_circle.name				= create_guid_string()
pth_indicator_circle.init_pos			= {0, 0.0255}
pth_indicator_circle.parent_element = HUDCOMMONPAGE.name
pth_indicator_circle.element_params 	= {"HUD_FPM_SLIDE", "HUD_FPM_VERT", "HUD_DRIFT_CO", "UFC1HUDBRT", 'GUNMODE'}
pth_indicator_circle.controllers 	 	= {{"move_left_right_using_parameter", 0, 0.01}, 
								{"move_up_down_using_parameter", 1, 0.01}, 
								{"parameter_compare_with_number",2,0}, 
								{"opacity_using_parameter", 3},
								{'parameter_compare_with_number', 4, 0}
							   }
AddElementHUD(pth_indicator_circle)

local pth_indicator_cross				= create_mfd_tex( HUDELEMENT, 6, 6, 236, 75, 119, 71)
pth_indicator_cross.name				= create_guid_string()
pth_indicator_cross.init_pos			= {0, 0.0}
pth_indicator_cross.parent_element 		= pth_indicator_circle.name
pth_indicator_cross.element_params 		= {"FPM_cross", "UFC1HUDBRT"}
pth_indicator_cross.controllers 		= {{"parameter_compare_with_number", 0, 1}, {"opacity_using_parameter", 1}}
AddElementHUD(pth_indicator_cross)

local hacc_indicator_base 			= CreateElement "ceSimple"
hacc_indicator_base.name  			= create_guid_string()
hacc_indicator_base.init_pos		= {0.0, -0.0}   
hacc_indicator_base.parent_element 	= pth_indicator_circle.name
hacc_indicator_base.element_params 	= {"acc_on_v"}
hacc_indicator_base.controllers    	= {{"move_up_down_using_parameter", 0, 0.01}}
AddElementHUD(hacc_indicator_base)

local hacc_indicator_l				= create_mfd_tex( HUDELEMENT, 16, 360, 106, 460)
hacc_indicator_l.name				= create_guid_string()
hacc_indicator_l.init_pos			= {-0.6, 0}  
hacc_indicator_l.parent_element  	= hacc_indicator_base.name
hacc_indicator_l.element_params 	= {"UFC1HUDBRT", "acc_blink"}
hacc_indicator_l.controllers    	= {{"opacity_using_parameter" ,0},{'parameter_compare_with_number', 1, 1}}
AddElementHUD(hacc_indicator_l)

local hacc_indicator_r		= Copy(hacc_indicator_l)
hacc_indicator_r.init_rot 	= {180, 0} 
hacc_indicator_r.init_pos	= {0.57, 0}  
AddElementHUD(hacc_indicator_r)
--
local hacc_indicator_l_burn 			= Copy(hacc_indicator_l)
hacc_indicator_l_burn.init_pos 			= {-0.66, 0}
hacc_indicator_l_burn.element_params 	= {"UFC1HUDBRT", "acc_blink", "leftBurnerState"}
hacc_indicator_l_burn.controllers 		= {{"opacity_using_parameter" ,0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(hacc_indicator_l_burn)

local hacc_indicator_r_burn 			= Copy(hacc_indicator_l_burn)
hacc_indicator_r_burn.init_rot 			= {180, 0}
hacc_indicator_r_burn.init_pos 			= {0.63, 0}
hacc_indicator_r_burn.element_params 	= {"UFC1HUDBRT", "acc_blink", "rightBurnerState"}
hacc_indicator_r_burn.controllers 		= {{"opacity_using_parameter" ,0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(hacc_indicator_r_burn)

local FGEARPOS			= CreateElement "ceSimpleLineObject"
FGEARPOS.name			= create_guid_string()
FGEARPOS.material		= materials["DGREEN"]
FGEARPOS.width			= 0.007
FGEARPOS.init_pos 		= {0,-0.05} 
FGEARPOS.vertices		= {{0, 0}, {0,-0.04}}
FGEARPOS.parent_element = pth_indicator_circle.name
FGEARPOS.element_params = {"UFC1HUDBRT", "HNoseLandingGear" }
FGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,1},}
AddElementHUD(FGEARPOS)

local LGEARPOS = Copy(FGEARPOS)
LGEARPOS.init_pos 		= {-0.12, 0} 
LGEARPOS.element_params = {"UFC1HUDBRT", "HLeftMainLandingGear" }
LGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,1},}
AddElementHUD(LGEARPOS)

local RGEARPOS = Copy(FGEARPOS)
RGEARPOS.init_pos 		= {0.12, 0} 
RGEARPOS.element_params = {"UFC1HUDBRT", "HRightMainLandingGear" }
RGEARPOS.controllers    = {{"opacity_using_parameter" ,0}, {"parameter_in_range",1,1},}
AddElementHUD(RGEARPOS)

-- ************************
local HUDSMSPAGE = CreateElement "ceSimple"
HUDSMSPAGE.name  = create_guid_string()
HUDSMSPAGE.init_pos			= hud_init_pos 
HUDSMSPAGE.element_params 	= {"CURMODE"}
HUDSMSPAGE.controllers    	= {{"parameter_in_range",0,1.5,3.5}}
AddElementHUD(HUDSMSPAGE)
--AddElementHUD(add_text_param(0.8,-1.2,"CURRENTWEAPONTXT", "%s", HUDSMSPAGE,HUD_strdefs_text1,nil,'RightCenter'))

local WEAPON_PYLON_11_TXT 		   = CreateElement "ceSimple"
WEAPON_PYLON_11_TXT.name 		   = create_guid_string()
WEAPON_PYLON_11_TXT.init_pos	   = hud_init_pos 
WEAPON_PYLON_11_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_11_LOAD"}
WEAPON_PYLON_11_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 0}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_11_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_11_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_9_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_9_TXT.name 		  = create_guid_string()
WEAPON_PYLON_9_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_9_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_9_LOAD"}
WEAPON_PYLON_9_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 2}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_9_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_9_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_7_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_7_TXT.name 		  = create_guid_string()
WEAPON_PYLON_7_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_7_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_7_LOAD"}
WEAPON_PYLON_7_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 4}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_7_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_7_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_5_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_5_TXT.name 		  = create_guid_string()
WEAPON_PYLON_5_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_5_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_5_LOAD"}
WEAPON_PYLON_5_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 6}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_5_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_5_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_3_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_3_TXT.name 		  = create_guid_string()
WEAPON_PYLON_3_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_3_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_3_LOAD"}
WEAPON_PYLON_3_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 8}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_3_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_3_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_1_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_1_TXT.name 		  = create_guid_string()
WEAPON_PYLON_1_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_1_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_1_LOAD"}
WEAPON_PYLON_1_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 10}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_1_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_1_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_2_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_2_TXT.name 		  = create_guid_string()
WEAPON_PYLON_2_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_2_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_2_LOAD"}
WEAPON_PYLON_2_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 11}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_2_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_2_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_4_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_4_TXT.name 		  = create_guid_string()
WEAPON_PYLON_4_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_4_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_4_LOAD"}
WEAPON_PYLON_4_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 9}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_4_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_4_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_6_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_6_TXT.name 		  = create_guid_string()
WEAPON_PYLON_6_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_6_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_6_LOAD"}
WEAPON_PYLON_6_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 7}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_6_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_6_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_8_TXT 		  = CreateElement "ceSimple"
WEAPON_PYLON_8_TXT.name 		  = create_guid_string()
WEAPON_PYLON_8_TXT.init_pos		  = hud_init_pos 
WEAPON_PYLON_8_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_8_LOAD"}
WEAPON_PYLON_8_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 5}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_8_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_8_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_10_TXT 		   = CreateElement "ceSimple"
WEAPON_PYLON_10_TXT.name 		   = create_guid_string()
WEAPON_PYLON_10_TXT.init_pos	   = hud_init_pos 
WEAPON_PYLON_10_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_10_LOAD"}
WEAPON_PYLON_10_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 3}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_10_TXT)
AddElementHUD(add_text_param(1.1, -1.2,"CURRENTWEAPONTXT", "%s", WEAPON_PYLON_10_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

local WEAPON_PYLON_12_TXT 		   = CreateElement "ceSimple"
WEAPON_PYLON_12_TXT.name 		   = create_guid_string()
WEAPON_PYLON_12_TXT.init_pos	   = hud_init_pos 
WEAPON_PYLON_12_TXT.element_params = {"CURMODE", "CWS_SELECTED_PYLON", "PYLON_12_LOAD"}
WEAPON_PYLON_12_TXT.controllers    = {{"parameter_in_range", 0, 1.5, 3.5}, {"parameter_in_range", 1, 1}, {"parameter_in_range", 2, 1}}
AddElementHUD(WEAPON_PYLON_12_TXT)
AddElementHUD(add_text_param(1.1, -1.2, "CURRENTWEAPONTXT", "%s", WEAPON_PYLON_12_TXT, HUD_strdefs_text1, nil, 'RightCenter'))

-- ИНДИКАТОР - ВРЕМЯ ВООРУЖЕНИЯ ДО ЦЕЛИ
--*************************************

weapon_time = AddCircle_b(1.3, -1.19, 0.1, 8, false)
weapon_time.parent_element = HUDSMSPAGE.name
weapon_time.element_params = {"UFC1HUDBRT", "WEAPON_TIME_VIS"}
weapon_time.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}
AddElementHUD(weapon_time)	

AddElementHUD(create_line(0, 0.1, 0.3, 0.006, weapon_time, nil, {{0, 0.065},  {0, 0}} ))	--вертикальная линия - индекс отсчета времени
AddElementHUD(add_text_param(0, 0, "WEAPON_TIME", "%0.0f", weapon_time, sdef3))		--цифровой счетчик запущенного оружия до цели

--[[ НУЖНО ДЛЯ ОТЛАДКИ
AddElementHUD(add_text_param(-0.6, -1.75, "P2", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(-0.49, -1.75, "P3", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(-0.38, -1.75, "P4", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(-0.2, -1.75, "P5", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(-0.02, -1.75, "P6", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(0.1, -1.75, "P7", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(0.28, -1.75, "P8", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(0.45, -1.75, "P9", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(0.56, -1.75, "P10", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(0.68, -1.75, "P11", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(1.0, -1.75, "QUANTITY_CHARGED_PYLON", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
--AddElementHUD(add_text_param(1.2, -1.75, "QUANTITY_LAUNCHES", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(1.0, -1.75, "CYCLE", "%0.0f", HUDSMSPAGE, sdef1, nil, "RightCenter"))		--TEST
AddElementHUD(add_text_param(0, -1.75, "CWS_TARGET_DISTANCE", "CWS_TARGET_DISTANCE = %0.1f", HUDSMSPAGE, sdef1, nil, "CenterCenter"))		--TEST
AddElementHUD(add_text_param(1.1, -1.75, "cws_target_1_track_type", "%0.1f", HUDSMSPAGE, sdef1, nil, "CenterCenter"))		--TEST
]]


weapon_time_mask_0_180			       = CreateElement "ceSimpleLineObject"
weapon_time_mask_0_180.name			   = create_guid_string()
weapon_time_mask_0_180.material		   = materials["MWHITE1"]
weapon_time_mask_0_180.width		   = 0.09
weapon_time_mask_0_180.vertices	 	   = {{0, 0.35}, {0,0}}
weapon_time_mask_0_180.init_pos        = {0.09, -0.17}
weapon_time_mask_0_180.element_params  = {"UFC1HUDBRT"}
weapon_time_mask_0_180.controllers     = {{"opacity_using_parameter", 0}}
weapon_time_mask_0_180.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
weapon_time_mask_0_180.level		   = HUD_DEFAULT_LEVEL
weapon_time_mask_0_180.isvisible	   = false
weapon_time_mask_0_180.parent_element  = weapon_time.name
AddElementHUD2(weapon_time_mask_0_180)

weapon_time_mask_180_360		         = CreateElement "ceSimpleLineObject"
weapon_time_mask_180_360.name			 = create_guid_string()
weapon_time_mask_180_360.material		 = materials["MWHITE1"]
weapon_time_mask_180_360.width		     = 0.09
weapon_time_mask_180_360.vertices	 	 = {{0, 0.35}, {0,0}}
weapon_time_mask_180_360.init_pos        = {-0.087, -0.17}
weapon_time_mask_180_360.element_params  = {"UFC1HUDBRT", "WEAPON_TIME_MASK_180_360"}
weapon_time_mask_180_360.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
weapon_time_mask_180_360.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
weapon_time_mask_180_360.level		     = HUD_DEFAULT_LEVEL
weapon_time_mask_180_360.isvisible	     = false
weapon_time_mask_180_360.parent_element  = weapon_time.name
AddElementHUD2(weapon_time_mask_180_360)

weapon_time_circle_0_180				 = create_mfd_tex(HUDELEMENT, 721, 1109, 834, 1366, 725, 1238)
weapon_time_circle_0_180.name		     = create_guid_string()
weapon_time_circle_0_180.init_pos 	     = {0, -0.002}  
weapon_time_circle_0_180.element_params  = {"UFC1HUDBRT", "WEAPON_TIME_CIRCLE_0_180"}
weapon_time_circle_0_180.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
weapon_time_circle_0_180.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
weapon_time_circle_0_180.level           = HUD_DEFAULT_LEVEL + 1
weapon_time_circle_0_180.parent_element  = weapon_time.name
AddElementHUD2(weapon_time_circle_0_180)

weapon_time_circle_360 				   = AddCircle_b(0, 0, 0.127, 12, false)
weapon_time_circle_360.element_params  = {"UFC1HUDBRT", "WEAPON_TIME_CIRCLE_360"}
weapon_time_circle_360.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
weapon_time_circle_360.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
weapon_time_circle_360.level           = HUD_DEFAULT_LEVEL + 1
weapon_time_circle_360.parent_element  = weapon_time.name
AddElementHUD2(weapon_time_circle_360)	

weapon_time_circle 				   = create_mfd_tex(HUDELEMENT, 334, 1109, 467, 1366, 463, 1238)
weapon_time_circle.name		       = create_guid_string()
weapon_time_circle.init_pos 	   = {0, 0}  
weapon_time_circle.element_params  = {"UFC1HUDBRT", "WEAPON_TIME", "WEAPON_TIME_START"}
weapon_time_circle.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360/210)}, {"parameter_compare_with_number", 2, 1}}
weapon_time_circle.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
weapon_time_circle.level           = HUD_DEFAULT_LEVEL + 1
weapon_time_circle.parent_element  = weapon_time.name
AddElementHUD2(weapon_time_circle)

--***************************

--local payload_indicator			 = create_mfd_tex( HUDELEMENT,  10, 756, 964, 849,nil,nil,4.5 )
local payload_indicator			 = create_mfd_tex( HUDELEMENT,  1, 710, 996, 849,nil,nil,4.5 )
payload_indicator.name			 = create_guid_string()
payload_indicator.init_pos		 = {0.0, -1.5, 0.0}
payload_indicator.parent_element = HUDSMSPAGE.name
payload_indicator.element_params = {"UFC1HUDBRT" }
payload_indicator.controllers    = {{"opacity_using_parameter",0}, {"parameter_in_range",1,1.5,3.5}} 
AddElementHUD(payload_indicator)

setpx = 0.111
xoffset = 0
setpy = 0

local Pylons_enumeration = {}
 Pylons_enumeration = {11, 9, 7, 5, 3, 1, 2, 4, 6, 8, 10, 12}

for payload_i=1, 12 do
	setpx = payload_i * 0.12
	setpy = 0
	if payload_i == 5 or payload_i == 8 then
		setpx = (payload_i * 0.12)  + 0.05 
		setpy = -0.11		
	elseif payload_i == 6 then
		xoffset = 0.106
	elseif payload_i == 9 then
		xoffset = 0.19
	end
	-- **************
	local payload_loaded		  = create_mfd_tex( HUDELEMENT,  705, 222, 755, 299 )
	payload_loaded.name			  = create_guid_string()
	--payload_loaded.init_pos		  = {-(0.995 - 0.12) + setpx + xoffset, -0.02 + setpy}
	payload_loaded.init_pos		  = {-(0.995 - 0.11) + setpx + xoffset, -0.05 + setpy}
	payload_loaded.parent_element = payload_indicator.name
	payload_loaded.element_params = {"PYLON"..tostring(payload_i).."LOAD", "UFC1HUDBRT" }
	payload_loaded.controllers	  = {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }	
	AddElementHUD(payload_loaded)
	-- **************
	local payload_selected			= create_mfd_tex( HUDELEMENT,  756, 222, 808, 299 )
	payload_selected.name			= create_guid_string()
	--payload_selected.init_pos		= {-(0.995 - 0.12) + setpx + xoffset, -0.02 + setpy}
	payload_selected.init_pos		= {-(0.995 - 0.11) + setpx + xoffset, -0.05 + setpy}
	payload_selected.parent_element = payload_indicator.name
	payload_selected.element_params = {"PYLON"..tostring(payload_i).."SELECT", "UFC1HUDBRT" }
	payload_selected.controllers	= {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }	
	AddElementHUD(payload_selected)
	-- **************	
	--create_rect(0, 0.14, 0.05, 0.06, 0.007, payload_selected, "DGREEN")
	-- ***************
	--AddElementHUD(add_text(string.format("%d", Pylons_enumeration[payload_i]), 0, 0.14, payload_loaded))		--нумерация пилонов (цифры)
end

-- ИНДЕКС ТЕКУЩЕГО ПИЛОНА НА ИЛС
--********************************
index_pylon_11				  = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_11.name			  = create_guid_string()
	index_pylon_11.init_pos		  = {-0.76, 0.17}
	index_pylon_11.parent_element = payload_indicator.name
	index_pylon_11.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT"}
	index_pylon_11.controllers	  = {{"parameter_in_range", 0, 0}, {"opacity_using_parameter", 1}}
	AddElementHUD(index_pylon_11)

	index_pylon_9				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_9.name			 = create_guid_string()
	index_pylon_9.init_pos		 = {-0.635, 0.17}
	index_pylon_9.parent_element = payload_indicator.name
	index_pylon_9.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_9.controllers	 = {{"parameter_in_range", 0, 2} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_9)

	index_pylon_7				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_7.name			 = create_guid_string()
	index_pylon_7.init_pos		 = {-0.510, 0.17}
	index_pylon_7.parent_element = payload_indicator.name
	index_pylon_7.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_7.controllers	 = {{"parameter_in_range", 0, 4} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_7)	

	index_pylon_5				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_5.name			 = create_guid_string()
	index_pylon_5.init_pos		 = {-0.39, 0.17}
	index_pylon_5.parent_element = payload_indicator.name
	index_pylon_5.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_5.controllers	 = {{"parameter_in_range", 0, 6} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_5)

	index_pylon_3				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_3.name			 = create_guid_string()
	index_pylon_3.init_pos		 = {-0.21, 0.17}
	index_pylon_3.parent_element = payload_indicator.name
	index_pylon_3.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_3.controllers	 = {{"parameter_in_range", 0, 8} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_3)

	index_pylon_1				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_1.name			 = create_guid_string()
	index_pylon_1.init_pos		 = {-0.06, 0.17}
	index_pylon_1.parent_element = payload_indicator.name
	index_pylon_1.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_1.controllers	 = {{"parameter_in_range", 0, 10} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_1)

	index_pylon_2				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_2.name			 = create_guid_string()
	index_pylon_2.init_pos		 = {0.06, 0.17}
	index_pylon_2.parent_element = payload_indicator.name
	index_pylon_2.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_2.controllers	 = {{"parameter_in_range", 0, 11} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_2)
	
	index_pylon_4				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_4.name			 = create_guid_string()
	index_pylon_4.init_pos		 = {0.225, 0.17}
	index_pylon_4.parent_element = payload_indicator.name
	index_pylon_4.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_4.controllers	 = {{"parameter_in_range", 0, 9} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_4)
	
	index_pylon_6				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_6.name			 = create_guid_string()
	index_pylon_6.init_pos		 = {0.385, 0.17}
	index_pylon_6.parent_element = payload_indicator.name
	index_pylon_6.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_6.controllers	 = {{"parameter_in_range", 0, 7} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_6)	
	
	index_pylon_8				 = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_8.name			 = create_guid_string()
	index_pylon_8.init_pos		 = {0.505, 0.17}
	index_pylon_8.parent_element = payload_indicator.name
	index_pylon_8.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_8.controllers	 = {{"parameter_in_range", 0, 5} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_8)			
	
	index_pylon_10				  = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_10.name			  = create_guid_string()
	index_pylon_10.init_pos		  = {0.63, 0.17}
	index_pylon_10.parent_element = payload_indicator.name
	index_pylon_10.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_10.controllers	  = {{"parameter_in_range", 0, 3} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_10)

	index_pylon_12				  = create_mfd_tex(HUDELEMENT, 586, 886, 684, 916)
	index_pylon_12.name			  = create_guid_string()
	index_pylon_12.init_pos		  = {0.755, 0.17}
	index_pylon_12.parent_element = payload_indicator.name
	index_pylon_12.element_params = {"CWS_SELECTED_PYLON", "UFC1HUDBRT" }
	index_pylon_12.controllers	  = {{"parameter_in_range", 0, 1} , {"opacity_using_parameter", 1} }
	AddElementHUD(index_pylon_12)

--********************************
i = "_01_"
RWR_circle = AddCircle_b(1.0, 0.8, 0.08, 12, HUDCOMMONPAGE)
RWR_circle.parent_element = HUDCOMMONPAGE.name
RWR_circle.element_params = {"UFC1HUDBRT", "RWR_CONTACT" .. i .. "LOCK",  }
RWR_circle.controllers    = {{"opacity_using_parameter" ,0}, 
							 {"parameter_in_range"	    ,1,0.9,1.1}}
AddElementHUD(RWR_circle)	

local RWR_hdg_indicator			 = create_mfd_tex( HUDELEMENT,  327, 296, 389, 390, 327 + ((389-327)/2), 420 + ((390-296)/2), 3  )
RWR_hdg_indicator.name			 = create_guid_string()
RWR_hdg_indicator.init_pos		 = {0, 0}	
RWR_hdg_indicator.parent_element = RWR_circle.name
RWR_hdg_indicator.element_params = {	"UFC1HUDBRT",
										"RWR_CONTACT" .. i .. "AZIMUTH",
									}
RWR_hdg_indicator.controllers    = {	
									{"opacity_using_parameter"  ,0},
									{"rotate_using_parameter"   ,1,1},
								  } 
AddElementHUD(RWR_hdg_indicator)

--************ Waypoint indicator
local WP_POINT_BG = CreateElement "ceSimple"
WP_POINT_BG.name  = create_guid_string()
WP_POINT_BG.parent_element = HUDCOMMONPAGE.name
WP_POINT_BG.init_pos			= { 0.1, 0}  
WP_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE", "CURMODE"}
WP_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,1},
									{'parameter_in_range'	,3,1}
								  } 
AddElementHUD(WP_POINT_BG)

--**** waypoint marquer
wp_position = AddCircle_b(0,0, 0.03, 10, false, WP_POINT_BG)
wp_position.collimated			= false
wp_position.element_params  	= {"UFC1HUDBRT", "CURRENTMODE_ID"}
wp_position.controllers     	= { {"opacity_using_parameter" ,0},
									{"parameter_in_range"	   ,1,2}
								  } 
AddElementHUD(wp_position)	

wp_position_line =  create_line(0, 0, 0, 0.006, wp_position, nil , {{0, 0.03}, { 0 , 0.15}})
wp_position_line.element_params = {	"UFC1HUDBRT", "HUD_ROLL", }
wp_position_line.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"rotate_using_parameter"   ,1,1},
								  } 
AddElementHUD( wp_position_line)
AddElementHUD(add_text_param(0, 0, "CURRENT-WP", "%0.0f", wp_position_line, HUD_strdefs_indc1 ))

wp_cross_line1 =  create_line(0, 0, 0, 0.006, wp_position_line, nil , {{0, -0.08}, { 0 , 0.08}})
wp_cross_line1.element_params = {	"UFC1HUDBRT", "HUD_POINT_OF", }
wp_cross_line1.init_rot = {45, 0} 
wp_cross_line1.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"parameter_in_range"       ,1,1 },
								  } 
AddElementHUD( wp_cross_line1)

wp_cross_line2 =  Copy(wp_cross_line1)
wp_cross_line2.init_rot = {-45, 0} 
AddElementHUD( wp_cross_line2)

--**** Mark Point marquer 
local MARK_POINT_BG = CreateElement "ceSimple"
MARK_POINT_BG.name  = create_guid_string()
MARK_POINT_BG.parent_element = HUDCOMMONPAGE.name
MARK_POINT_BG.init_pos			= { 0.1, 0}  
MARK_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE"}
MARK_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,2},
								  } 
AddElementHUD(MARK_POINT_BG)

local mkr_hud_symbole			= create_mfd_tex( HUDELEMENT, 458, 364, 520, 457)
mkr_hud_symbole.name			= create_guid_string()
mkr_hud_symbole.init_pos		= {0,0} 
mkr_hud_symbole.parent_element  	= MARK_POINT_BG.name
mkr_hud_symbole.element_params  	= {"UFC1HUDBRT", "CURRENTMODE_ID", "HUD_ROLL"}
mkr_hud_symbole.controllers     	= { {"opacity_using_parameter" ,0},
										{"parameter_in_range"	   ,1,2},
										{"rotate_using_parameter"  ,2,1},
									  } 
AddElementHUD(mkr_hud_symbole)

AddElementHUD(add_text_param(0.05, 0.08, "MRKCURRENT-NAME", "%s", mkr_hud_symbole, HUD_strdefs_indc1,nil,"LeftCenter" ))

wp_cross_line1 =  create_line(0, 0, 0, 0.006, mkr_hud_symbole, nil , {{0, -0.08}, { 0 , 0.08}})
wp_cross_line1.element_params = {	"UFC1HUDBRT", "HUD_POINT_OF", }
wp_cross_line1.init_rot = {45, 0} 
wp_cross_line1.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"parameter_in_range"       ,1,1 },
								  } 
AddElementHUD( wp_cross_line1)

wp_cross_line2 =  Copy(wp_cross_line1)
wp_cross_line2.init_rot = {-45, 0} 
AddElementHUD( wp_cross_line2)

--**** ILS Point marquer 
local ILS_POINT_BG = CreateElement "ceSimple"
ILS_POINT_BG.name  = create_guid_string()
ILS_POINT_BG.parent_element = HUDCOMMONPAGE.name
ILS_POINT_BG.init_pos			= { 0.1, 0}  
ILS_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE"}
ILS_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,3},
								  } 
AddElementHUD(ILS_POINT_BG)

local ils_hud_symbole			= create_mfd_tex( HUDELEMENT, 526, 384, 583, 443)
ils_hud_symbole.name			= create_guid_string()
ils_hud_symbole.init_pos		= {0,0} 
ils_hud_symbole.parent_element  	= ILS_POINT_BG.name
ils_hud_symbole.element_params  	= {"UFC1HUDBRT", "CURRENTMODE_ID", "HUD_ROLL"}
ils_hud_symbole.controllers     	= { {"opacity_using_parameter" ,0},
										{"parameter_in_range"	   ,1,2},
										{"rotate_using_parameter"  ,2,1},
									  } 
AddElementHUD(ils_hud_symbole)

ils_position_line =  create_line(0, 0, 0, 0.006, ils_hud_symbole, nil , {{0, 0.03}, { 0 , 0.15}})
ils_position_line.element_params = {"UFC1HUDBRT", }
ils_position_line.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									
								  } 
AddElementHUD( ils_position_line)
AddElementHUD(add_text_param(0, 0, "CURRENT-ILS", "%0.0f", ils_position_line, HUD_strdefs_indc1 ))


ils_cross_line1 =  create_line(0, 0, 0, 0.006, ils_hud_symbole, nil , {{0, -0.08}, { 0 , 0.08}})
ils_cross_line1.element_params = {	"UFC1HUDBRT", "HUD_POINT_OF", }
ils_cross_line1.init_rot = {45, 0} 
ils_cross_line1.controllers    = {	
									{"opacity_using_parameter"  ,0   },
									{"parameter_in_range"       ,1,1 },
								  } 
AddElementHUD( ils_cross_line1)

ils_cross_line2 =  Copy(ils_cross_line1)
ils_cross_line2.init_rot = {-45, 0} 
AddElementHUD( ils_cross_line2)
 
--***********************

AddElementHUD(add_text_param(0.8,-1.0,"MODETXT"   , "%s", HUDCOMMONPAGE, HUD_strdefs_text1))

local MASTERARMTXT = add_text_param(0, -1.1,"MASTERARMTXT", "%s", HUDSMSPAGE, HUD_strdefs_text1)
MASTERARMTXT.element_params = {	"UFC1HUDBRT", "MASTERARMVIS", "MASTERARMTXT"}
MASTERARMTXT.controllers    = {	
								{"opacity_using_parameter"  ,0   },
								{"parameter_in_range"       ,1,0 },
								{"text_using_parameter"     ,2},
							  } 
AddElementHUD(MASTERARMTXT)

--Pitch ladder
local offset_pitch_ladder = 0.7


local Pitch_Ladder_mid			= CreateElement "ceSimple"
Pitch_Ladder_mid.name			= create_guid_string()
Pitch_Ladder_mid.init_pos		= {0, 0}
Pitch_Ladder_mid.parent_element = HorizLine.name
Pitch_Ladder_mid.element_params 	= {"UFC1HUDBRT", "HUD_ROLL", "HUD_PITCH", "FPM_hor_projection_vert", "FPM_hor_projection_slide", "GUNMODE"}
Pitch_Ladder_mid.controllers		= {{"opacity_using_parameter",0},
										-- {"rotate_using_parameter" ,1, 1},
										-- {"move_up_down_using_parameter", 2, -0.8 },
										-- {'move_left_right_using_parameter', 3, 0.01},
							  			-- {'move_left_right_using_parameter', 4, 0.01},
										{'parameter_compare_with_number', 5, 0}
									}
AddElementHUD(Pitch_Ladder_mid)

local ladder_0 = create_mfd_tex( PITCHLADDER, 95, 832, 954, 838)
ladder_0.name = create_guid_string()
ladder_0.init_pos = {0, offset_pitch_ladder * 0}
ladder_0.element_params  	= {"UFC1HUDBRT"}
ladder_0.controllers = {{'opacity_using_parameter', 0}}
ladder_0.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_0)

local ladder_5_up = create_mfd_tex( PITCHLADDER, 112, 868, 939, 923 )
ladder_5_up.name = create_guid_string()
ladder_5_up.init_pos = {0, offset_pitch_ladder * 1}
ladder_5_up.element_params  	= {"UFC1HUDBRT"}
ladder_5_up.controllers = {{'opacity_using_parameter', 0}}
ladder_5_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_5_up)

local ladder_10_up = create_mfd_tex( PITCHLADDER, 112, 924, 939, 983 )
ladder_10_up.name = create_guid_string()
ladder_10_up.init_pos = {0, (offset_pitch_ladder * 2)}
ladder_10_up.element_params  	= {"UFC1HUDBRT"}
ladder_10_up.controllers = {{'opacity_using_parameter', 0}}
ladder_10_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_10_up)

local ladder_15_up = create_mfd_tex( PITCHLADDER, 112, 984, 939, 1044 )
ladder_15_up.name = create_guid_string()
ladder_15_up.init_pos = {0, (offset_pitch_ladder * 3)}
ladder_15_up.element_params  	= {"UFC1HUDBRT"}
ladder_15_up.controllers = {{'opacity_using_parameter', 0}}
ladder_15_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_15_up)

local ladder_20_up = create_mfd_tex( PITCHLADDER, 112, 1045, 939, 1104 )
ladder_20_up.name = create_guid_string()
ladder_20_up.init_pos = {0, (offset_pitch_ladder * 4)}
ladder_20_up.element_params  	= {"UFC1HUDBRT"}
ladder_20_up.controllers = {{'opacity_using_parameter', 0}}
ladder_20_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_20_up)

local ladder_25_up = create_mfd_tex( PITCHLADDER, 112, 1105, 939, 1164 )
ladder_25_up.name = create_guid_string()
ladder_25_up.init_pos = {0, (offset_pitch_ladder * 5)}
ladder_25_up.element_params  	= {"UFC1HUDBRT"}
ladder_25_up.controllers = {{'opacity_using_parameter', 0}}
ladder_25_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_25_up)

local ladder_30_up = create_mfd_tex( PITCHLADDER, 112, 1165, 939, 1225 )
ladder_30_up.name = create_guid_string()
ladder_30_up.init_pos = {0, (offset_pitch_ladder * 6)}
ladder_30_up.element_params  	= {"UFC1HUDBRT"}
ladder_30_up.controllers = {{'opacity_using_parameter', 0}}
ladder_30_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_30_up)

local ladder_35_up = create_mfd_tex( PITCHLADDER, 112, 1226, 939, 1284 )
ladder_35_up.name = create_guid_string()
ladder_35_up.init_pos = {0, (offset_pitch_ladder * 7)}
ladder_35_up.element_params  	= {"UFC1HUDBRT"}
ladder_35_up.controllers = {{'opacity_using_parameter', 0}}
ladder_35_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_35_up)

local ladder_40_up = create_mfd_tex( PITCHLADDER, 112, 1285, 939, 1344 )
ladder_40_up.name = create_guid_string()
ladder_40_up.init_pos = {0, (offset_pitch_ladder * 8)}
ladder_40_up.element_params  	= {"UFC1HUDBRT"}
ladder_40_up.controllers = {{'opacity_using_parameter', 0}}
ladder_40_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_40_up)

local ladder_45_up = create_mfd_tex( PITCHLADDER, 112, 1345, 939, 1405 )
ladder_45_up.name = create_guid_string()
ladder_45_up.init_pos = {0, (offset_pitch_ladder * 9)}
ladder_45_up.element_params  	= {"UFC1HUDBRT"}
ladder_45_up.controllers = {{'opacity_using_parameter', 0}}
ladder_45_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_45_up)

local ladder_50_up = create_mfd_tex( PITCHLADDER, 112, 1406, 939, 1466 )
ladder_50_up.name = create_guid_string()
ladder_50_up.init_pos = {0, (offset_pitch_ladder * 10)}
ladder_50_up.element_params  	= {"UFC1HUDBRT"}
ladder_50_up.controllers = {{'opacity_using_parameter', 0}}
ladder_50_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_50_up)

local ladder_55_up = create_mfd_tex( PITCHLADDER, 112, 1467, 939, 1526 )
ladder_55_up.name = create_guid_string()
ladder_55_up.init_pos = {0, (offset_pitch_ladder * 11)}
ladder_55_up.element_params  	= {"UFC1HUDBRT"}
ladder_55_up.controllers = {{'opacity_using_parameter', 0}}
ladder_55_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_55_up)

local ladder_60_up = create_mfd_tex( PITCHLADDER, 112, 1527, 939, 1587 )
ladder_60_up.name = create_guid_string()
ladder_60_up.init_pos = {0, (offset_pitch_ladder * 12)}
ladder_60_up.element_params  	= {"UFC1HUDBRT"}
ladder_60_up.controllers = {{'opacity_using_parameter', 0}}
ladder_60_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_60_up)

local ladder_65_up = create_mfd_tex( PITCHLADDER, 112, 1588, 939, 1647 )
ladder_65_up.name = create_guid_string()
ladder_65_up.init_pos = {0, (offset_pitch_ladder * 13)}
ladder_65_up.element_params  	= {"UFC1HUDBRT"}
ladder_65_up.controllers = {{'opacity_using_parameter', 0}}
ladder_65_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_65_up)

local ladder_70_up = create_mfd_tex( PITCHLADDER, 112, 1648, 939, 1707 )
ladder_70_up.name = create_guid_string()
ladder_70_up.init_pos = {0, (offset_pitch_ladder * 14)}
ladder_70_up.element_params  	= {"UFC1HUDBRT"}
ladder_70_up.controllers = {{'opacity_using_parameter', 0}}
ladder_70_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_70_up)

local ladder_75_up = create_mfd_tex( PITCHLADDER, 112, 1708, 939, 1758 )
ladder_75_up.name = create_guid_string()
ladder_75_up.init_pos = {0, (offset_pitch_ladder * 15)}
ladder_75_up.element_params  	= {"UFC1HUDBRT"}
ladder_75_up.controllers = {{'opacity_using_parameter', 0}}
ladder_75_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_75_up)

local ladder_80_up = create_mfd_tex( PITCHLADDER, 112, 1769, 939, 1827 )
ladder_80_up.name = create_guid_string()
ladder_80_up.init_pos = {0, (offset_pitch_ladder * 16)}
ladder_80_up.element_params  	= {"UFC1HUDBRT"}
ladder_80_up.controllers = {{'opacity_using_parameter', 0}}
ladder_80_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_80_up)

local ladder_85_up = create_mfd_tex( PITCHLADDER, 112, 1828, 939, 1887 )
ladder_85_up.name = create_guid_string()
ladder_85_up.init_pos = {0, (offset_pitch_ladder * 17)}
ladder_85_up.element_params  	= {"UFC1HUDBRT"}
ladder_85_up.controllers = {{'opacity_using_parameter', 0}}
ladder_85_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_85_up)

local ladder_90_up = create_mfd_tex( PITCHLADDER, 112, 1888, 939, 1948 )
ladder_90_up.name = create_guid_string()
ladder_90_up.init_pos = {0, (offset_pitch_ladder * 18)}
ladder_90_up.element_params  	= {"UFC1HUDBRT"}
ladder_90_up.controllers = {{'opacity_using_parameter', 0}}
ladder_90_up.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_90_up)

--negative pitch ladder steps

local ladder_5_dn = create_mfd_tex( PITCHLADDER, 974, 868, 1799, 923 )
ladder_5_dn.name = create_guid_string()
ladder_5_dn.init_pos = {0, -offset_pitch_ladder * 1}
ladder_5_dn.element_params  	= {"UFC1HUDBRT"}
ladder_5_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_5_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_5_dn)

local ladder_10_dn = create_mfd_tex( PITCHLADDER, 974, 924, 1799, 983 )
ladder_10_dn.name = create_guid_string()
ladder_10_dn.init_pos = {0, (-offset_pitch_ladder * 2)}
ladder_10_dn.element_params  	= {"UFC1HUDBRT"}
ladder_10_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_10_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_10_dn)

local ladder_15_dn = create_mfd_tex( PITCHLADDER, 974, 984, 1799, 1044 )
ladder_15_dn.name = create_guid_string()
ladder_15_dn.init_pos = {0, (-offset_pitch_ladder * 3)}
ladder_15_dn.element_params  	= {"UFC1HUDBRT"}
ladder_15_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_15_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_15_dn)

local ladder_20_dn = create_mfd_tex( PITCHLADDER, 974, 1045, 1799, 1104 )
ladder_20_dn.name = create_guid_string()
ladder_20_dn.init_pos = {0, (-offset_pitch_ladder * 4)}
ladder_20_dn.element_params  	= {"UFC1HUDBRT"}
ladder_20_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_20_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_20_dn)

local ladder_25_dn = create_mfd_tex( PITCHLADDER, 974, 1105, 1799, 1164 )
ladder_25_dn.name = create_guid_string()
ladder_25_dn.init_pos = {0, (-offset_pitch_ladder * 5)}
ladder_25_dn.element_params  	= {"UFC1HUDBRT"}
ladder_25_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_25_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_25_dn)

local ladder_30_dn = create_mfd_tex( PITCHLADDER, 974, 1165, 1799, 1225 )
ladder_30_dn.name = create_guid_string()
ladder_30_dn.init_pos = {0, (-offset_pitch_ladder * 6)}
ladder_30_dn.element_params  	= {"UFC1HUDBRT"}
ladder_30_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_30_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_30_dn)

local ladder_35_dn = create_mfd_tex( PITCHLADDER, 974, 1226, 1799, 1284 )
ladder_35_dn.name = create_guid_string()
ladder_35_dn.init_pos = {0, (-offset_pitch_ladder * 7)}
ladder_35_dn.element_params  	= {"UFC1HUDBRT"}
ladder_35_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_35_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_35_dn)

local ladder_40_dn = create_mfd_tex( PITCHLADDER, 974, 1285, 1799, 1344 )
ladder_40_dn.name = create_guid_string()
ladder_40_dn.init_pos = {0, (-offset_pitch_ladder * 8)}
ladder_40_dn.element_params  	= {"UFC1HUDBRT"}
ladder_40_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_40_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_40_dn)

local ladder_45_dn = create_mfd_tex( PITCHLADDER, 974, 1345, 1799, 1405 )
ladder_45_dn.name = create_guid_string()
ladder_45_dn.init_pos = {0, (-offset_pitch_ladder * 9)}
ladder_45_dn.element_params  	= {"UFC1HUDBRT"}
ladder_45_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_45_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_45_dn)

local ladder_50_dn = create_mfd_tex( PITCHLADDER, 974, 1406, 1799, 1466 )
ladder_50_dn.name = create_guid_string()
ladder_50_dn.init_pos = {0, (-offset_pitch_ladder * 10)}
ladder_50_dn.element_params  	= {"UFC1HUDBRT"}
ladder_50_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_50_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_50_dn)

local ladder_55_dn = create_mfd_tex( PITCHLADDER, 974, 1467, 1799, 1526 )
ladder_55_dn.name = create_guid_string()
ladder_55_dn.init_pos = {0, (-offset_pitch_ladder * 11)}
ladder_55_dn.element_params  	= {"UFC1HUDBRT"}
ladder_55_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_55_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_55_dn)

local ladder_60_dn = create_mfd_tex( PITCHLADDER, 974, 1527, 1799, 1587 )
ladder_60_dn.name = create_guid_string()
ladder_60_dn.init_pos = {0, (-offset_pitch_ladder * 12)}
ladder_60_dn.element_params  	= {"UFC1HUDBRT"}
ladder_60_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_60_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_60_dn)

local ladder_65_dn = create_mfd_tex( PITCHLADDER, 974, 1588, 1799, 1647 )
ladder_65_dn.name = create_guid_string()
ladder_65_dn.init_pos = {0, (-offset_pitch_ladder * 13)}
ladder_65_dn.element_params  	= {"UFC1HUDBRT"}
ladder_65_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_65_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_65_dn)

local ladder_70_dn = create_mfd_tex( PITCHLADDER, 974, 1648, 1799, 1707 )
ladder_70_dn.name = create_guid_string()
ladder_70_dn.init_pos = {0, (-offset_pitch_ladder * 14)}
ladder_70_dn.element_params  	= {"UFC1HUDBRT"}
ladder_70_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_70_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_70_dn)

local ladder_75_dn = create_mfd_tex( PITCHLADDER, 974, 1708, 1799, 1658 )
ladder_75_dn.name = create_guid_string()
ladder_75_dn.init_pos = {0, (-offset_pitch_ladder * 15)}
ladder_75_dn.element_params  	= {"UFC1HUDBRT"}
ladder_75_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_75_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_75_dn)

local ladder_80_dn = create_mfd_tex( PITCHLADDER, 974, 1769, 1799, 1827 )
ladder_80_dn.name = create_guid_string()
ladder_80_dn.init_pos = {0, (-offset_pitch_ladder * 16)}
ladder_80_dn.element_params  	= {"UFC1HUDBRT"}
ladder_80_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_80_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_80_dn)

local ladder_85_dn = create_mfd_tex( PITCHLADDER, 974, 1828, 1799, 1887 )
ladder_85_dn.name = create_guid_string()
ladder_85_dn.init_pos = {0, (-offset_pitch_ladder * 17)}
ladder_85_dn.element_params  	= {"UFC1HUDBRT"}
ladder_85_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_85_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_85_dn)

local ladder_90_dn = create_mfd_tex( PITCHLADDER, 974, 1888, 1799, 1948 )
ladder_90_dn.name = create_guid_string()
ladder_90_dn.init_pos = {0, (-offset_pitch_ladder * 18)}
ladder_90_dn.element_params  	= {"UFC1HUDBRT"}
ladder_90_dn.controllers = {{'opacity_using_parameter', 0}}
ladder_90_dn.parent_element = Pitch_Ladder_mid.name
AddElementHUD(ladder_90_dn)