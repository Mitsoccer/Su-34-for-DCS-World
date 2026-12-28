dofile(LockOn_Options.script_path.."locale.lua")
dofile(LockOn_Options.script_path.."HUD/Indicator_sm/HUD_definitions.lua")

local HUDCOMMONPAGE = CreateElement "ceSimple"
HUDCOMMONPAGE.name  = create_guid_string()
HUDCOMMONPAGE.init_pos			= {-0.1, 0}  
HUDCOMMONPAGE.element_params 	= {"UFC1HUDSWPSM"}
HUDCOMMONPAGE.controllers    	= {{"parameter_in_range",0,-1}, }
AddElementHUD(HUDCOMMONPAGE)

local HUDCNAVPAGE = CreateElement "ceSimple"
HUDCNAVPAGE.name  = create_guid_string()
HUDCNAVPAGE.init_pos			= hud_init_pos 
HUDCNAVPAGE.element_params 	= {"UFC1HUDSWPSM", "CURMODE"}
HUDCNAVPAGE.controllers    	= {{"parameter_in_range",0,-1}, {"parameter_in_range",1,1}}
AddElementHUD(HUDCNAVPAGE)


local hud_RECOVER_WARN = add_text(getLocale("RECOV\nLVLNG"),0.1, -0.66, HUDCOMMONPAGE)
hud_RECOVER_WARN.element_params = { "UFC1HUDBRT", "PARAM_RECOVER_WARN" }
hud_RECOVER_WARN.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_RECOVER_WARN)

local hud_ESC_WARN = add_text(getLocale("ESC OFF"),1.15, -1.55, HUDCOMMONPAGE,nil,'CenterCenter')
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

local hud_NWS = add_text(getLocale("NWS"),-0.9, -0.3, HUDCOMMONPAGE, HUD_strdefs_text1)
hud_NWS.element_params 	= { "UFC1HUDBRT", "NOSEWS_STATE" }
hud_NWS.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_NWS) 
 
 AddElementHUD(add_text_param(0,-1.5,"CURRENTDESTTEXT", "%s", HUDCOMMONPAGE, HUD_strdefs_1))

local hud_RFM_BG = CreateElement "ceSimple"
hud_RFM_BG.name  = create_guid_string()
hud_RFM_BG.init_pos			= {-0.9, -0.48}  
hud_RFM_BG.parent_element = HUDCOMMONPAGE.name
hud_RFM_BG.element_params 	= {"RFMODE"}
hud_RFM_BG.controllers    	= {{"parameter_in_range",0,1}, }
AddElementHUD(hud_RFM_BG)

local hud_RFM1 = add_text(getLocale("RFM\nOFF"),0,0, hud_RFM_BG, HUD_strdefs_text1)
hud_RFM1.element_params = { "UFC1HUDBRT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,0}}
AddElementHUD(hud_RFM1) 

local hud_RFM1 = add_text(getLocale("RFM\nON"),0,0, hud_RFM_BG, HUD_strdefs_text1)
hud_RFM1.element_params = { "UFC1HUDBRT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,1}}
AddElementHUD(hud_RFM1) 

local hud_RFM1 = add_text(getLocale("RFM\nON"),0,0, hud_RFM_BG, HUD_strdefs_text1)
hud_RFM1.element_params = { "UFC1HUDBRT", "FCS_Refuel_Mode" }
hud_RFM1.controllers = {{"opacity_using_parameter" ,0},{"parameter_in_range",1,2}}
AddElementHUD(hud_RFM1) 
 
 
local clamb_rate_inc	= create_mfd_tex( HUDELEMENT, 476, 4, 680, 370, 667, 185)
clamb_rate_inc.name	= create_guid_string()
clamb_rate_inc.init_pos = { 1.4, -0.26}  
clamb_rate_inc.parent_element = HUDCOMMONPAGE.name
clamb_rate_inc.element_params 	= {"UFC1HUDBRT"}
clamb_rate_inc.controllers    	= {{"opacity_using_parameter" ,0}}
AddElementHUD(clamb_rate_inc)

local clamb_rate_inc_arrow	= create_mfd_tex( HUDELEMENT, 119, 415, 320, 452, 320, 436, 3) 
clamb_rate_inc_arrow.name	= create_guid_string()
clamb_rate_inc_arrow.init_pos = { 0, 0}  
clamb_rate_inc_arrow.parent_element = clamb_rate_inc.name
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

 --*****************

local aoa_indicator				= create_mfd_tex( HUDELEMENT, 332, 4, 450, 286)
aoa_indicator.name				= create_guid_string()
aoa_indicator.init_pos			= {-1.02, -1.22}  
aoa_indicator.parent_element  	= HUDCOMMONPAGE.name
aoa_indicator.element_params 	= {"UFC1HUDBRT", "TVC_STATE", "aoa_blink"}
aoa_indicator.controllers    	= {{"opacity_using_parameter" ,0}, {'parameter_in_range', 1, 0}, {'parameter_compare_with_number', 2, 1}}
AddElementHUD(aoa_indicator)

local aoa_aicraft				= create_mfd_tex( HUDELEMENT, 242, 864, 488, 929, 900, 923)
aoa_aicraft.name				= create_guid_string()
aoa_aicraft.init_pos			= {0.82, -0.081}  
aoa_aicraft.parent_element  	= aoa_indicator.name
aoa_aicraft.element_params 		= {"UFC1HUDBRT", "HUD_AOA", "TVC_STATE", "aoa_blink"}
aoa_aicraft.controllers    		= {{"opacity_using_parameter" ,0}, {"rotate_using_parameter",1, -math.rad(45)/90 }, {'parameter_in_range', 2, 0}, {'parameter_compare_with_number', 3, 1}}
AddElementHUD(aoa_aicraft)

local aoa_indicator_360				= create_mfd_tex( HUDELEMENT, 4, 1092, 291, 1379)
aoa_indicator_360.name				= create_guid_string()
aoa_indicator_360.init_pos			= {-0.9, -1.3}  
aoa_indicator_360.parent_element  	= HUDCOMMONPAGE.name
aoa_indicator_360.element_params 	= {"UFC1HUDBRT", "TVC_STATE"}
aoa_indicator_360.controllers    	= {{"opacity_using_parameter" ,0},
										{"parameter_in_range", 1, 1}
										}
AddElementHUD(aoa_indicator_360)

local aoa_aicraft_360				= create_mfd_tex( HUDELEMENT, 242, 864, 488, 929, 365, 924)
aoa_aicraft_360.name				= create_guid_string()
aoa_aicraft_360.init_pos			= {0.0, -0.0}  
aoa_aicraft_360.parent_element  	= aoa_indicator_360.name
aoa_aicraft_360.element_params 		= {"UFC1HUDBRT", "HUD_AOA360", "TVC_STATE"}
aoa_aicraft_360.controllers    		= {{"opacity_using_parameter" ,0}, 
										{"rotate_using_parameter",1, -math.rad(180)/180 }, 
										{"parameter_in_range", 2, 1}}
AddElementHUD(aoa_aicraft_360)

local wp_indicator			= create_mfd_tex( HUDELEMENT, 327, 298, 389, 390, 359, 298)
wp_indicator.name			= create_guid_string()
wp_indicator.init_pos		= {0,0.3} 
wp_indicator.parent_element  	= HUDCOMMONPAGE.name
wp_indicator.element_params 	= { "UFC1HUDBRT", "CURRENT-WP-DECAL", "CURRENT-WP-DECAL-VIS", "COMBAT_MODE" }
wp_indicator.controllers        = {{"opacity_using_parameter" ,0}, {"move_left_right_using_parameter",1, -0.00234 }, {"parameter_in_range",2,1}, {"parameter_in_range", 3, 0}}
AddElementHUD(wp_indicator)

local wp_indicator_offset = CreateElement "ceSimple"
wp_indicator_offset.name  = create_guid_string()
wp_indicator_offset.init_pos	   = {0, 0.0}   
wp_indicator_offset.parent_element = wp_indicator.name
AddElementHUD(wp_indicator_offset)

create_rect(0, -0.21, 0.13, 0.07, 0.007, wp_indicator_offset, "DGREEN")
AddElementHUD(add_text_param(0.0,-0.215,"CURRENT-WP-HDG", "%0.0f", wp_indicator_offset,nil,nil,'CenterCenter'))


--**************************
gforce_indi = AddCircle_b(-0.95, 0.35, 0.1, 12, false)
gforce_indi.parent_element = HUDCOMMONPAGE.name
gforce_indi.element_params = {"UFC1HUDBRT"  }
gforce_indi.controllers    = {{"opacity_using_parameter" ,0} }
AddElementHUD(gforce_indi)	

AddElementHUD(add_text_param(0,0,"HUD_VAC", "%0.1f", gforce_indi, HUD_strdefs_text))

--****************
local hacc_indicator_base 			= CreateElement "ceSimple"
hacc_indicator_base.name  			= create_guid_string()
hacc_indicator_base.init_pos		= {0.12, -0.27}   
hacc_indicator_base.parent_element 	= HUDCOMMONPAGE.name
hacc_indicator_base.element_params 	= {'UFC1HUDBRT', "acc_on_v", 'GUNMODE'}
hacc_indicator_base.controllers    	= {{'opacity_using_parameter', 0},
										{"move_up_down_using_parameter", 1, 0.01},
										{'parameter_compare_with_number', 2, 0}
									}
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

--******************
local pth_indicator_circle				= create_mfd_tex( HUDELEMENT, 242, 3, 313, 74, 277, 38)
pth_indicator_circle.name				= create_guid_string()
pth_indicator_circle.parent_element 	= HUDCOMMONPAGE.name
pth_indicator_circle.init_pos			= {0, 0.0255}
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
pth_indicator_cross.controllers 		= {--[[{"parameter_compare_with_number", 0, 1}, ]]{"opacity_using_parameter", 1}}
AddElementHUD(pth_indicator_cross)

local FGEARPOS			= CreateElement "ceSimpleLineObject"
FGEARPOS.name			= create_guid_string()
FGEARPOS.material		= materials["DGREEN"]
FGEARPOS.width			= 0.007
FGEARPOS.init_pos 		= {0,-0.05} 
FGEARPOS.vertices		= {{0, 0}, {0,-0.04}}
FGEARPOS.parent_element = pth_indicator_cross.name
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

local PS5TIMERBG = CreateElement "ceSimple"
PS5TIMERBG.name  = create_guid_string()
PS5TIMERBG.init_pos			= {-0.9,-0.4} 
PS5TIMERBG.element_params 	= {"PS5TIMERSTATE"}
PS5TIMERBG.controllers    	= {{"parameter_in_range",0,0.5,1.1}}
PS5TIMERBG.parent_element 	= HUDCOMMONPAGE.name
AddElementHUD(PS5TIMERBG)
AddElementHUD(add_text_param(0, 0, "PS5TIMER", "%s", PS5TIMERBG, HUD_strdefs_text1,nil,'LeftCenter' ))

local PS5TIMERDWNBG = CreateElement "ceSimple"
PS5TIMERDWNBG.name  = create_guid_string()
PS5TIMERDWNBG.init_pos			= {-0.9,-0.5} 
PS5TIMERDWNBG.element_params 	= {"PS5TIMEDWNSTATE"}
PS5TIMERDWNBG.controllers    	= {{"parameter_in_range",0,0.5,1.1}}
PS5TIMERDWNBG.parent_element 	= HUDCOMMONPAGE.name
AddElementHUD(PS5TIMERDWNBG)
AddElementHUD(add_text_param(0, 0, "PS5TIMEDWN", "%s", PS5TIMERDWNBG, HUD_strdefs_text1,nil,'LeftCenter' ))

-- ************************
local HUDSMSPAGE = CreateElement "ceSimple"
HUDSMSPAGE.name  = create_guid_string()
HUDSMSPAGE.init_pos			= hud_init_pos 
HUDSMSPAGE.element_params 	= {"CURMODE"}
HUDSMSPAGE.controllers    	= {{"parameter_in_range",0,1.5,3.5}}
AddElementHUD(HUDSMSPAGE)

AddElementHUD(add_text_param(0.8,-1.2,"CURRENTWEAPONTXT", "%s", HUDSMSPAGE,HUD_strdefs_text1,nil,'RightCenter'))

local payload_indicator			 = create_mfd_tex( HUDELEMENT,  10, 756, 964, 849,nil,nil,4.5 )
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
	payload_loaded.init_pos		  = {-(0.995 - 0.12) + setpx + xoffset, -0.02 + setpy}
	payload_loaded.parent_element = payload_indicator.name
	payload_loaded.element_params = {"PYLON"..tostring(payload_i).."LOAD", "UFC1HUDBRT" }
	payload_loaded.controllers	  = {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }	
	AddElementHUD(payload_loaded)
	-- **************
	local payload_selected			= create_mfd_tex( HUDELEMENT,  756, 222, 808, 299 )
	payload_selected.name			= create_guid_string()
	payload_selected.init_pos		= {-(0.995 - 0.12) + setpx + xoffset, -0.02 + setpy}
	payload_selected.parent_element = payload_indicator.name
	payload_selected.element_params = {"PYLON"..tostring(payload_i).."SELECT", "UFC1HUDBRT" }
	payload_selected.controllers	= {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }	
	AddElementHUD(payload_selected)
	-- **************	
	create_rect(0, 0.14, 0.05, 0.06, 0.007, payload_selected, "DGREEN")
	-- ***************
	AddElementHUD(add_text(string.format("%d", Pylons_enumeration[payload_i]), 0, 0.14, payload_loaded))
end

--********************************
--************ Waypoint indicator
local WP_POINT_BG = CreateElement "ceSimple"
WP_POINT_BG.name  = create_guid_string()
WP_POINT_BG.parent_element = HUDCOMMONPAGE.name
WP_POINT_BG.init_pos			= { 0.1, 0}  
WP_POINT_BG.element_params  	= { "HUD_POINT_UD","HUD_POINT_LR", "DESTTYPE", "COMBAT_MODE"}
WP_POINT_BG.controllers     	= { 
									{"move_up_down_using_parameter"		,0,0.0136},
									{"move_left_right_using_parameter"	,1,0.0136},
									{"parameter_in_range" 				,2,1},
									{"parameter_in_range" 				,3,0},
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

local mkr_hud_symbole			= create_mfd_tex( HUDELEMENT, 654, 368, 722, 472)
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
 
local hud_danger_alt = add_text(getLocale("D A N G E R"), 0, -0.8, nil, HUD_strdefs_text1)		--OVEL
hud_danger_alt.element_params = {"UFC1HUDBRT", "ALTWARNTXT"}
hud_danger_alt.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range" ,1,0.5,1.1}}
AddElementHUD(hud_danger_alt)

AddElementHUD(add_text_param(0.8,-1.0,"MODETXT"   , "%s", HUDCOMMONPAGE, HUD_strdefs_text1))

local MASTERARMTXT = add_text_param(0, -1.12,"MASTERARMTXT", "%s", HUDSMSPAGE, HUD_strdefs_text1)
MASTERARMTXT.element_params = {	"UFC1HUDBRT", "MASTERARMVIS", "MASTERARMTXT"}
MASTERARMTXT.controllers    = {	
								{"opacity_using_parameter"  ,0   },
								{"parameter_in_range"       ,1,0 },
								{"text_using_parameter"     ,2},
							  } 
AddElementHUD(MASTERARMTXT)
