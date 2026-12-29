dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")

MFD_VSD_B 			= CreateElement "ceSimple"
MFD_VSD_B.init_pos	= {0.06,-0.05}
MFD_VSD_B.name		= create_guid_string()
MFD_VSD_B.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
MFD_VSD_B.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.VSD}}
AddElement(MFD_VSD_B)

MFD_ALIGN 			= CreateElement "ceSimple"
MFD_ALIGN.init_pos	= {0,0}
MFD_ALIGN.name		= create_guid_string()
MFD_ALIGN.element_params  = { "SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.ALN}
MFD_ALIGN.controllers	  = {  {"parameter_in_range"			 ,0,1} }
MFD_ALIGN.parent_element = MFD_VSD_B.name
AddElement(MFD_ALIGN)

sdef5 = {0.0035, 0.0008, 0.0, 0}
sdef6 = {0.0050, 0.0010, 0.0, 0}      --OVEL
sdef2 = {0.0060, 0.0015, 0.0, 0}
sdef4 = {0.0070, 0.0015, 0.0, 0}
sdef3 = {0.0098, 0.0020, 0.0, 0}
sdef1 = {0.0098, 0.0030, 0.0, 0}

--************** ALIGNEMEN Page
AddElement(add_text(getLocale("ALIGNEMENT"), -0.1,0.8, MFD_ALIGN, mfd_strdefs_text))

local ready_txt = add_text(getLocale("READY"), -0.1,0.6, MFD_ALIGN, mfd_strdefs_text)
ready_txt.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALIGN_READY"}
ready_txt.controllers	  = {{"opacity_using_parameter", 0}, {"parameter_in_range"			 ,1,1} }
AddElement(ready_txt)

local align_timer_txt =  add_text_param(  -0.1,0.6, "ALIGN_TIMER", "%s", MFD_ALIGN, mfd_strdefs_text, "FONT_YELLOW",'LeftCenter')
align_timer_txt.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ALIGN_TIMER", "ALIGN_READY"}
align_timer_txt.controllers	    = {{"opacity_using_parameter", 0}, {"text_using_parameter",1},{"parameter_in_range" ,2,0} }

AddElement(add_text(getLocale("ACCELER"), -0.5,0.3, MFD_ALIGN, mfd_strdefs_text),nil,"RightCenter")
AddElement(add_text(getLocale("NORMAL") , 0.4,0.3, MFD_ALIGN, mfd_strdefs_text) ,nil,"LeftCenter")

AddElement(add_text(getLocale("STORED"), -0.5,-0.2 , MFD_ALIGN, mfd_strdefs_text),nil,"RightCenter")
AddElement(add_text(getLocale("SNS")   , -0.4,-0.45, MFD_ALIGN, mfd_strdefs_text),nil,"RightCenter")

-- AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_ALIGN, SUB_PAGE_ID.VSD)
-- AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_ALIGN, SUB_PAGE_ID.TSD)
-- AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_ALIGN, SUB_PAGE_ID.RWR)
-- AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_ALIGN, SUB_PAGE_ID.MFWS)
-- AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_ALIGN, SUB_PAGE_ID.MASD)
-- AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_ALIGN, SUB_PAGE_ID.HUD)


add_text_param(-0.5,0.16 , "ALIGN_ACCR_TIMER" , "%0.1f min", MFD_ALIGN, mfd_strdefs_text,nil,"CenterCenter")
add_text_param( 0.38,0.16 , "ALIGN_NORM_TIMER" , "%0.1f min", MFD_ALIGN, mfd_strdefs_text,nil,"CenterCenter")

add_text_param( 0.52,-0.2 , "STRD_GPS_CORD_N" , "%s", MFD_ALIGN, mfd_strdefs_text,nil,"RightCenter")
add_text_param( 0.52,-0.3 , "STRD_GPS_CORD_E" , "%s", MFD_ALIGN, mfd_strdefs_text,nil,"RightCenter")

add_text_param( 0.52,-0.45 , "SNS_GPS_CORD_N" , "%s", MFD_ALIGN, mfd_strdefs_text,nil,"RightCenter")
add_text_param( 0.52,-0.55 , "SNS_GPS_CORD_E" , "%s", MFD_ALIGN, mfd_strdefs_text,nil,"RightCenter")

AddMenuOption( 8, getLocale("N\nR\nL") , MFD_ALIGN, SUB_PAGE_ID.ALN, SUB_PAGE_ID.ALN)
AddMenuOption( 9, getLocale("A\nC\nR") , MFD_ALIGN, SUB_PAGE_ID.ALN, SUB_PAGE_ID.ALN)

--**************** NAV Page

MFD_VSD 			= CreateElement "ceSimple"
MFD_VSD.init_pos	= {0,0}
MFD_VSD.name		= create_guid_string()
MFD_VSD.element_params  = { "SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.VSP}
MFD_VSD.controllers	  = {  {"parameter_in_range"			 ,0,1} }
MFD_VSD.parent_element = MFD_VSD_B.name
AddElement(MFD_VSD)

-- ADI	
local VSD_MASK_T    = ellipse(0.34, 0.46, math.rad(100), -math.rad(100))
VSD_MASK_T.init_pos	= {-0.005, 0.45}
VSD_MASK_T.init_rot	= {180, 0} 
VSD_MASK_T.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
VSD_MASK_T.level  			  = MFD_DEFAULT_LEVEL  - 1
VSD_MASK_T.isvisible		    = false
VSD_MASK_T.parent_element    = MFD_VSD.name
AddElement(VSD_MASK_T)

local VSD_MASK_B = ellipse(0.34, 0.45, math.rad(90), -math.rad(90))
VSD_MASK_B.init_pos	  		= {-0.005, 0.1}
VSD_MASK_B.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
VSD_MASK_B.level  			  = MFD_DEFAULT_LEVEL  - 1
VSD_MASK_B.isvisible		    = false
VSD_MASK_B.parent_element    = MFD_VSD.name
AddElement(VSD_MASK_B)

mesh_poly                   = CreateElement "ceMeshPoly"
mesh_poly.parent_element    = MFD_VSD.name
mesh_poly.init_pos          = {0, 0.25, 0}
mesh_poly.material          = MakeMaterial(nil,{242, 235, 179,255})
mesh_poly.primitivetype     = "triangles"
mesh_poly.vertices          = { {-0.45, 0.30}, {0.435,0.30}, {0.435,-0.25}, {-0.45, -0.25} }
mesh_poly.indices           = default_box_indices
mesh_poly.isvisible         = false
mesh_poly.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL
mesh_poly.level  			= MFD_DEFAULT_LEVEL  - 1
AddElement(mesh_poly)

--************************
Adi_Ladder_roll 			= CreateElement "ceSimple"
Adi_Ladder_roll.init_pos	= { 0, 0.29}
Adi_Ladder_roll.name		= create_guid_string()
Adi_Ladder_roll.parent_element    = MFD_VSD.name

local Adi_Ladder			= create_mfd_tex1( Adi_Ladder_bg, 0, 0, 644, 1024, 11, 615 / 2, 512)
Adi_Ladder.name				= create_guid_string()
Adi_Ladder.init_pos			= { 0, 0}  
Adi_Ladder.parent_element  	= Adi_Ladder_roll.name
Adi_Ladder.h_clip_relation   = h_clip_relations.DECREASE_IF_LEVEL 
Adi_Ladder.level  		 	 = MFD_DEFAULT_LEVEL + 1	

local mfd_nav_aircaft = nil
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_nav_aircaft = create_mfd_tex1( VSD_ELEMENTS, 399, 0, 841, 155, nil, (399 + ((841-399) / 2)), 108)
else
	mfd_nav_aircaft = create_mfd_tex1( VSD_ELEMENTS, 388, 0, 730, 152,nil, (388 + ((730-388) / 2)), 108)
end
mfd_nav_aircaft.name			= create_guid_string()
mfd_nav_aircaft.init_rot		= {0, 0} 
mfd_nav_aircaft.init_pos		= { 0, 0.29}  
mfd_nav_aircaft.parent_element  = MFD_VSD.name

if FLANKER_Cfg.UFC_TYPE == "SM" then
	Adi_Ladder.init_pos			= { -0.065, 0} 
	Adi_Ladder.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "ADI_PITCH"}
	Adi_Ladder.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter",1, 0.0602*2 },}
	mfd_nav_aircaft.init_pos		= { -0.007, 0.275}  
	mfd_nav_aircaft.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ADI_ROT"}
	mfd_nav_aircaft.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, math.rad(55) }}
else	
	Adi_Ladder.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "ADI_PITCH"}
	Adi_Ladder.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter",1, 0.0602*2 },}
	Adi_Ladder_roll.element_params    = {"ADI_ROT"}
	Adi_Ladder_roll.controllers       = {{"rotate_using_parameter",0, -1 }}
	mfd_nav_aircaft.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT" }
	mfd_nav_aircaft.controllers     = {{"opacity_using_parameter", 0}}
end

AddElement(Adi_Ladder)
AddElement(Adi_Ladder_roll)
AddElement(mfd_nav_aircaft)

if FLANKER_Cfg.UFC_TYPE == "MK" then
	local mfd_bnk_ind			= create_mfd_tex1( VSD_ELEMENTS, 213, 923, 261, 965,nil, nil, 923-245)
	mfd_bnk_ind.name			= create_guid_string()
	mfd_bnk_ind.init_pos		= {0, 0}  
	mfd_bnk_ind.parent_element  = Adi_Ladder_roll.name
	mfd_bnk_ind.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ADI_ROT" }
	mfd_bnk_ind.controllers		= {{"opacity_using_parameter", 0}, {"parameter_in_range" ,1,-1.06,1.06} }	
	AddElement(mfd_bnk_ind)
end

MFD_VSD_DANGER = CreateElement "ceSimple"
--MFD_VSD_DANGER.init_pos	= {0.0,0.45}
MFD_VSD_DANGER.init_pos	= {0, 0.19}
MFD_VSD_DANGER.name = create_guid_string()
MFD_VSD_DANGER.parent_element  = MFD_VSD.name
MFD_VSD_DANGER.element_params = {"SU30MFD"..tostring(SU30MFDID).."BRIGHT", "ALTWARNTXT", "CONTROL_FBW_TXT"}
MFD_VSD_DANGER.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.5, 1.1}, {"parameter_in_range", 2, 0}}
AddElement(MFD_VSD_DANGER)
AddElement(add_text(getLocale("D A N G E R"), 0, 0, MFD_VSD_DANGER, nil, "FONT_YELLOW"))

--************************

local mesh_poly
mesh_poly = nil
mesh_poly                   = CreateElement "ceTexPoly"
mesh_poly.name              = create_guid_string()
mesh_poly.parent_element    = MFD_VSD.name
mesh_poly.init_pos          = {0, 0}
mesh_poly.material          = VSD_BG
mesh_poly.primitivetype     = "triangles"
mesh_poly.vertices          = { {-1, aspect}, {1,aspect}, {1,-aspect}, {-1, -aspect }}
mesh_poly.indices        	= default_box_indices
mesh_poly.isvisible         = true
mesh_poly.tex_coords 		= {{0,0},{1,0},{1,1},{0,1}}
mesh_poly.element_params 	= {"SU30MFD"..tostring(SU30MFDID).."BRIGHT"}
mesh_poly.controllers 		= {{"opacity_using_parameter", 0}}
AddElement(mesh_poly)

-- ИНДИКАТОР БОКОВОГО СКОЛЬЖЕНИЯ
--*******************************

local mfd_nav_roll		    = create_mfd_tex1(VSD_ELEMENTS, 56, 935, 104, 964,6.3)
mfd_nav_roll.name			= create_guid_string()

if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_nav_roll.init_pos		 = {0, -0.30}
else
	mfd_nav_roll.init_pos		 = {0, -0.33}
end

mfd_nav_roll.parent_element = MFD_VSD.name
mfd_nav_roll.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_SideSlip" }
mfd_nav_roll.controllers     = {{"opacity_using_parameter", 0},  {"move_left_right_using_parameter", 1, 0.000050 },}
AddElement(mfd_nav_roll)

-- КУРСО-ГЛИССАДНАЯ СИСТЕМА ПОСАДКИ
--************************************
local LndPath = 0.17
local VLndPath = create_line(-0.012, -0.632, -0.3, 0.01, MFD_VSD, "MWHITE", {{0, LndPath}, {0,-LndPath}} )		--OVEL
VLndPath.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "MFD_GPATH_H"}
VLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_left_right_using_parameter",1, 0.0105 },}
AddElement(VLndPath)

local HLndPath = create_line(0, -0.632, -0.3, 0.01, MFD_VSD, "MWHITE", {{-LndPath, 0}, {LndPath,0}} )
if FLANKER_Cfg.UFC_TYPE == "SM" then
	HLndPath.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "MFD_GPATH_V", "NAVMODE"}
	HLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter", 1, 0.0105 }, {"parameter_in_range", 2, 3}, }
else
	HLndPath.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "MFD_GPATH_V"}
	HLndPath.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter",1, 0.0105 },}
end
AddElement(HLndPath)

--- GForce Indicator
if FLANKER_Cfg.UFC_TYPE == "MK" then
	local GforceLine_mask = create_line(-0.88, -0.2, -0.3, 0.01, MFD_VSD, "MWHITE", {{0, 0}, {0,0.9}} )
	GforceLine_mask.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL 
	GforceLine_mask.level  			  = MFD_DEFAULT_LEVEL  - 1
	GforceLine_mask.isvisible		    = false
	AddElement(GforceLine_mask)	
		
	local GforceLine = create_line(-0.88, -0.947, -0.3, 0.007, MFD_VSD, "MWHITE", {{0, 0}, {0,0.9}} )
	GforceLine.h_clip_relation   = h_clip_relations.DECREASE_IF_LEVEL 
	GforceLine.level  			 = MFD_DEFAULT_LEVEL  + 1
	GforceLine.element_params 	 = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "MFD_VAI"}
	GforceLine.controllers    	 = {{"opacity_using_parameter", 0},  {"move_up_down_using_parameter",1, 0.00481 },}
	AddElement(GforceLine)	
end

--OVEL - индекс указателя перегрузки
--*************************************
local Gforce_Shevron			= create_mfd_tex1( VSD_ELEMENTS, 269, 932, 295, 965)
Gforce_Shevron.name				= create_guid_string()
Gforce_Shevron.init_pos			= { -0.895, -0.05}  
Gforce_Shevron.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_VAI"}
Gforce_Shevron.controllers      = {{"opacity_using_parameter", 0},{"move_up_down_using_parameter" , 1, 0.00481},}
Gforce_Shevron.parent_element  = MFD_VSD.name
AddElement(Gforce_Shevron)

-- AOA Indicator (УКАЗАТЕЛЬ УГЛА АТАКИ)
--***************************************
local mfd_nav_aoa_aircaft			= create_mfd_tex1( VSD_ELEMENTS, 2, 211, 38, 325, nil, nil, 211 + 655 )
mfd_nav_aoa_aircaft.name			= create_guid_string()
mfd_nav_aoa_aircaft.init_rot		= {89, 0} 
mfd_nav_aoa_aircaft.init_pos		= { 0.35, 0.062}     
mfd_nav_aoa_aircaft.element_params 	= {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_AOA",}
mfd_nav_aoa_aircaft.controllers		= {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(45)/65}, } 
mfd_nav_aoa_aircaft.parent_element  = MFD_VSD.name
AddElement(mfd_nav_aoa_aircaft)

--**************

local mfd_acc_chevron_base = CreateElement "ceSimple"
mfd_acc_chevron_base.name   = create_guid_string()
mfd_acc_chevron_base.init_pos	   = {0, 0.28}   
mfd_acc_chevron_base.parent_element = MFD_VSD.name
mfd_acc_chevron_base.element_params 	= {"acc_on_v"}
mfd_acc_chevron_base.controllers    	= {{"move_up_down_using_parameter", 0, 0.0019}}
AddElement(mfd_acc_chevron_base)

local mfd_acc_chevron_l			= create_mfd_tex1( VSD_ELEMENTS, 39, 720, 80, 763, nil,80 )
mfd_acc_chevron_l.name			= create_guid_string()
mfd_acc_chevron_l.init_pos		= { -0.46,0}  
mfd_acc_chevron_l.parent_element  = mfd_acc_chevron_base.name
mfd_acc_chevron_l.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_blink" }
mfd_acc_chevron_l.controllers     = {{"opacity_using_parameter", 0}, {'parameter_compare_with_number', 1, 1}}
AddElement(mfd_acc_chevron_l)

local mfd_acc_chevron_l_ab		= Copy(mfd_acc_chevron_l)
mfd_acc_chevron_l_ab.init_pos	= {-0.49,0}  
mfd_acc_chevron_l_ab.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_blink", "leftBurnerState" }
mfd_acc_chevron_l_ab.controllers     = {{"opacity_using_parameter", 0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
AddElement(mfd_acc_chevron_l_ab)

local mfd_acc_chevron_r		= Copy(mfd_acc_chevron_l)
mfd_acc_chevron_r.init_rot 	= {180, 0} 
mfd_acc_chevron_r.init_pos	= {0.44,0}  
AddElement(mfd_acc_chevron_r)

local mfd_acc_chevron_r_ab		= Copy(mfd_acc_chevron_r)
mfd_acc_chevron_r_ab.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "acc_blink", "leftBurnerState" }
mfd_acc_chevron_r_ab.controllers     = {{"opacity_using_parameter", 0}, {'parameter_compare_with_number', 1, 1}, {'parameter_compare_with_number', 2, 1}}
mfd_acc_chevron_r_ab.init_pos	= {0.47,0} 
AddElement(mfd_acc_chevron_r_ab)

local mfd_nav_airbreak		    = create_mfd_tex1(VSD_ELEMENTS, 177, 927, 209, 973)
mfd_nav_airbreak.name			= create_guid_string()
mfd_nav_airbreak.init_pos		= {0, 0.05}
mfd_nav_airbreak.parent_element = mfd_nav_aircaft.name
mfd_nav_airbreak.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "AIR_BRAK"}
mfd_nav_airbreak.controllers	= {{"opacity_using_parameter", 0}, {"parameter_in_range" ,1,0.1,1.1} }
AddElement(mfd_nav_airbreak)

local mfd_nav_lgleft		= create_mfd_tex1(VSD_ELEMENTS, 177, 927, 177+10, 927+30)
mfd_nav_lgleft.name			= create_guid_string()
mfd_nav_lgleft.init_pos		   = {-0.128, -0.11}
mfd_nav_lgleft.parent_element  = mfd_nav_aircaft.name
mfd_nav_lgleft.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","LeftMainLandingGear"}
mfd_nav_lgleft.controllers	   = {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(mfd_nav_lgleft)

local mfd_nav_lgright			= Copy(mfd_nav_lgleft)
mfd_nav_lgright.init_pos		= {0.128, -0.11}
mfd_nav_lgright.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","RightMainLandingGear"}
mfd_nav_lgright.controllers	 	= {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(mfd_nav_lgright)

local mfd_nav_lgm			= Copy(mfd_nav_lgleft)
mfd_nav_lgm.init_pos		= {-0.001, -0.042}
mfd_nav_lgm.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","NoseLandingGear"}
mfd_nav_lgm.controllers	 	= {{"opacity_using_parameter", 0},{"parameter_in_range" ,1,0.1,1.1} }
AddElement(mfd_nav_lgm)

if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_nav_lgleft.init_pos	 = {-0.155, -0.12}
	mfd_nav_lgright.init_pos = {0.155, -0.12}
	mfd_nav_lgm.init_pos	 = {-0.001, -0.055}
end

-- РЕЖИМ НАВИГАЦИИ "НАВ-МРШ" - OVEL
--***********************************
local MFD_NAV_MARSH            = CreateElement "ceSimple"
MFD_NAV_MARSH.name             = create_guid_string()
MFD_NAV_MARSH.init_pos		   = {0, 0}
MFD_NAV_MARSH.parent_element   = MFD_VSD.name
MFD_NAV_MARSH.element_params   = {"SU30MFD"..(SU30MFDID).."BRIGHT", "NAVMODE"}
MFD_NAV_MARSH.controllers      = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}}		--режима навигации "МАРШ" - OVEL
AddElement(MFD_NAV_MARSH)

if FLANKER_Cfg.UFC_TYPE == "SM" then
	add_text_param(-0.85, 0.895, "SSPEED", "%0.0f", MFD_NAV_MARSH, mfd_strdefs_menu, "FONT_GREEN", "CenterCenter")
	create_rect(-0.85, 0.895, 0.13, 0.045, 0.003, MFD_NAV_MARSH, "DGREEN", 'CenterCenter')

	add_text_param(0.77, 0.895, "SALT_BARO", "%0.0f", MFD_NAV_MARSH, mfd_strdefs_menu, "FONT_GREEN", "CenterCenter")
	create_rect(0.77, 0.895, 0.13, 0.045, 0.003, MFD_NAV_MARSH, "DGREEN", 'CenterCenter')
else
	add_text_param(-0.85, 0.895, "SSPEED", "%0.0f", MFD_NAV_MARSH, mfd_strdefs_menu, "FONT_GREEN2", "CenterCenter")
	create_rect(-0.85, 0.895, 0.13, 0.045, 0.003, MFD_NAV_MARSH, "DGREEN2", 'CenterCenter')

	add_text_param(0.77, 0.895, "SALT_BARO", "%0.0f", MFD_NAV_MARSH, mfd_strdefs_menu, "FONT_GREEN2", "CenterCenter")
	create_rect(0.77, 0.895, 0.13, 0.045, 0.003, MFD_NAV_MARSH, "DGREEN2", 'CenterCenter')
end

-- ALT 
--add_text_param(0.915, 0.78, "ALT_BARO", "%0.0f", MFD_VSD, nil, nil, "RightCenter")
--add_text_param(0.915, 0.78, "ALT_BARO_FC3_10", "%0.0f", MFD_VSD, nil, nil, "RightCenter")
add_text_param(0.915, 0.78, "baro_alt", "%0.0f", MFD_VSD, nil, nil, "RightCenter")

-- SPEED 
add_text_param(-0.97, 0.78  , "CUR_IAS" , "%0.0f", MFD_VSD,nil,nil,"LeftCenter")
add_text_param(-0.36, 0.9  , "CUR_MACH", "%0.2f".."M", MFD_VSD,nil,nil,"RightCenter")
add_text_param(-0.70,-0.9, "CUR_TAS", "%0.0f", MFD_VSD,nil,nil,"RightCenter")
AddElement(add_text(getLocale("Ts"), -0.67,-0.9 , MFD_VSD, mfd_strdefs_menu))

if FLANKER_Cfg.UFC_TYPE == "SM" then
	AddElement(add_text(getLocale("Днт"), -0.3, -0.88, MFD_VSD, nil))
end
add_text_param(0.475, -0.447, "ALT_THOUSANDS_BARO", "%0.0f", MFD_VSD, nil, "FONT_WHITE", "CenterCenter")		--OVEL
add_text_param(0.1, -0.88, "DEST_TEXT", "%0.1f", MFD_VSD, nil, nil, "RightCenter")	--OVEL - дальность до ППМ
add_text_param(0.85, -0.88, "ALT_RDR", "%0.0f", MFD_VSD, nil, "FONT_YELLOW", "RightCenter")	
AddElement(add_text(getLocale("aR"), 0.88, -0.88, MFD_VSD, nil, "FONT_YELLOW"))

local show_qfe 			= CreateElement "ceSimple"
show_qfe.name   		= create_guid_string()
show_qfe.init_pos	    = {0.73, 0.67}   
show_qfe.parent_element = MFD_VSD.name
show_qfe.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_QFE_MODE"}
show_qfe.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1}, }
AddElement(show_qfe)
AddElement(add_text(getLocale("QFE"), -0.09, 0, show_qfe, sdef4, nil, "RightCenter"))

if FLANKER_Cfg.UFC_TYPE == "SM" then
	--add_text_param(0.18, 0, "PARAM_QFE", "%0.1f", show_qfe, sdef4, nil, "RightCenter")	
	add_text_param(0.18, 0, "QFE_mmGh", "%0.1f", show_qfe, sdef4, nil, "RightCenter")		
else
	add_text_param(0.18, 0, "PARAM_QFE", "%0.1f", show_qfe, sdef4, "FONT_CYAN", "RightCenter")	
end

local show_qnh 			= CreateElement "ceSimple"
show_qnh.name   		= create_guid_string()
show_qnh.init_pos	    = {0.73, 0.67}   
show_qnh.parent_element = MFD_VSD.name
show_qnh.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "PARAM_QFE_MODE"}
show_qnh.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 2}, }
AddElement(show_qnh)
	
AddElement(add_text(getLocale("QNH"), -0.09, 0, show_qnh, sdef4, nil,"RightCenter"))

if FLANKER_Cfg.UFC_TYPE == "SM" then
	add_text_param(0.18,0, "QFE_mmGh", "%0.1f", show_qnh, sdef4, nil, "RightCenter")	
else
	add_text_param(0.18,0, "PARAM_QNH", "%0.1f", show_qnh, sdef4, nil, "RightCenter")	
end	

-- FPA Gauges
local mfd_vsd_fpa_0				= create_mfd_tex1( VSD_ELEMENTS,385, 154, 733, 499)
mfd_vsd_fpa_0.name				= create_guid_string()
mfd_vsd_fpa_0.init_pos			= {0.57, -0.5}
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_fpa_0.init_pos		= {0.556, -0.483}
end
mfd_vsd_fpa_0.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FPA}
mfd_vsd_fpa_0.controllers	 = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, -0.5, 0.5}}
mfd_vsd_fpa_0.parent_element = MFD_VSD.name
AddElement(mfd_vsd_fpa_0)

--устанАвливает значение ОПАСНОЙ ВЫСОТЫ с блока PS5 на барометрическом высотомере на МФД-ПИЛ - OVEL
local mfd_vsd_fpa_0_ALTBAOWARN_bar	= create_line(-0.2, -0.39, 0.6, 0.05, mfd_vsd_fpa_0, "DYELLOW", {{-0.13, 0}, {0.13,0}} )
AddElement(mfd_vsd_fpa_0_ALTBAOWARN_bar)
add_text_param(0,0, "ALTWARN", "%0.0f", mfd_vsd_fpa_0_ALTBAOWARN_bar, mfd_strdefs_menu1, "FONT_BLACK", "CenterCenter")
add_text_param(0,-0.001, "ALTWARN", "%0.0f", mfd_vsd_fpa_0_ALTBAOWARN_bar, mfd_strdefs_menu1, "FONT_BLACK", "CenterCenter")
add_text_param(0,-0.002, "ALTWARN", "%0.0f", mfd_vsd_fpa_0_ALTBAOWARN_bar, mfd_strdefs_menu1, "FONT_BLACK", "CenterCenter")

local mfd_vsd_fpa_0_ALTBAOWARN_indc			 = create_mfd_tex1( VSD_ELEMENTS, 0, 725, 19, 764, nil, 5, 725+190)
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_fpa_0_ALTBAOWARN_indc = create_mfd_tex1( VSD_ELEMENTS, 0, 697, 19, 738, nil, 2, 697+190)
end
mfd_vsd_fpa_0_ALTBAOWARN_indc.name			 = create_guid_string()
mfd_vsd_fpa_0_ALTBAOWARN_indc.init_pos		 = {0,0}
mfd_vsd_fpa_0_ALTBAOWARN_indc.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "ALTWARN"}
mfd_vsd_fpa_0_ALTBAOWARN_indc.controllers	 = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/10000}} 
mfd_vsd_fpa_0_ALTBAOWARN_indc.parent_element = mfd_vsd_fpa_0.name
AddElement(mfd_vsd_fpa_0_ALTBAOWARN_indc)

if FLANKER_Cfg.UFC_TYPE == "MK" then
local mfd_vsd_fpa_0_ALTBAOWARN_up 		   = create_mfd_tex1( VSD_ELEMENTS,26, 925, 50, 950)
mfd_vsd_fpa_0_ALTBAOWARN_up.name 		   = create_guid_string()
mfd_vsd_fpa_0_ALTBAOWARN_up.init_pos 	   = {0.16,-0.03}
mfd_vsd_fpa_0_ALTBAOWARN_up.parent_element = mfd_vsd_fpa_0_ALTBAOWARN_bar.name
AddElement(mfd_vsd_fpa_0_ALTBAOWARN_up)

local mfd_vsd_fpa_0_ALTBAOWARN_dn 	 	   = create_mfd_tex1( VSD_ELEMENTS,27, 951, 50, 976)
mfd_vsd_fpa_0_ALTBAOWARN_dn.name 	 	   = create_guid_string()
mfd_vsd_fpa_0_ALTBAOWARN_dn.init_pos 	   = {-0.16,-0.03}
mfd_vsd_fpa_0_ALTBAOWARN_dn.parent_element = mfd_vsd_fpa_0_ALTBAOWARN_bar.name
AddElement(mfd_vsd_fpa_0_ALTBAOWARN_dn)
end

local mfd_nav_alti_arrow_100		  = create_mfd_tex1( VSD_ELEMENTS, 1, 1, 23, 132, nil, 12, 130)
mfd_nav_alti_arrow_100.name			  = create_guid_string()
mfd_nav_alti_arrow_100.init_pos		  = {0, 0}
mfd_nav_alti_arrow_100.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "baro_alt100"}
mfd_nav_alti_arrow_100.controllers	  = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/1000}} 
mfd_nav_alti_arrow_100.parent_element = mfd_vsd_fpa_0.name
AddElement(mfd_nav_alti_arrow_100)

local mfd_nav_alti_arrow_1000		   = create_mfd_tex1( VSD_ELEMENTS,  1, 1, 23, 92, nil, 12, 90)
mfd_nav_alti_arrow_1000.name		   = create_guid_string()
mfd_nav_alti_arrow_1000.init_pos	   = {0, 0}
mfd_nav_alti_arrow_1000.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "baro_alt1000"}
mfd_nav_alti_arrow_1000.controllers	   = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/10000}} 
mfd_nav_alti_arrow_1000.parent_element = mfd_vsd_fpa_0.name
AddElement(mfd_nav_alti_arrow_1000)

local mfd_vsd_fpa_1		   = create_mfd_tex1( VSD_ELEMENTS,38, 332, 380, 678)
mfd_vsd_fpa_1.name		   = create_guid_string()
mfd_vsd_fpa_1.init_pos	   = {0.575, -0.5}
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_fpa_1		   = create_mfd_tex1( VSD_ELEMENTS, 33, 332, 382, 681)
	mfd_vsd_fpa_1.init_pos = {0.559, -0.49}
end
mfd_vsd_fpa_1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT","SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FPA}
mfd_vsd_fpa_1.controllers	 = {{"opacity_using_parameter", 0}, {"parameter_in_range"			 ,1,0.5,1.4}}
mfd_vsd_fpa_1.parent_element = MFD_VSD.name
AddElement(mfd_vsd_fpa_1)

local fap_1_alti_arrow_100			= create_mfd_tex1( VSD_ELEMENTS, 1, 1, 23, 132, nil, 12, 130)
fap_1_alti_arrow_100.name			= create_guid_string()
fap_1_alti_arrow_100.init_pos		= {0, 0.006}
fap_1_alti_arrow_100.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "radar_alt100"}
fap_1_alti_arrow_100.controllers	= {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/1000}} 
fap_1_alti_arrow_100.parent_element	= mfd_vsd_fpa_1.name
AddElement(fap_1_alti_arrow_100)

local fap_1_alti_arrow_1000			 = create_mfd_tex1( VSD_ELEMENTS,  1, 1, 23, 92,  nil, 12, 90)
fap_1_alti_arrow_1000.name			 = create_guid_string()
fap_1_alti_arrow_1000.init_pos		 = {-0.004, 0.008}
fap_1_alti_arrow_1000.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "radar_alt1000"}
fap_1_alti_arrow_1000.controllers	 = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/10000}} 
fap_1_alti_arrow_1000.parent_element = mfd_vsd_fpa_1.name
AddElement(fap_1_alti_arrow_1000)

local mfd_vsd_fpa_1_ALTBAOWARN_bar	= create_line(-0.2, -0.383, 0.6, 0.05, mfd_vsd_fpa_1, "RED", {{-0.13, 0}, {0.13,0}} )
AddElement(mfd_vsd_fpa_1_ALTBAOWARN_bar)
add_text_param(0,0, "ALTRDRWARN", "%0.0f", mfd_vsd_fpa_1_ALTBAOWARN_bar, mfd_strdefs_menu1, "FONT_BLACK", "CenterCenter")
add_text_param(0,-0.001, "ALTRDRWARN", "%0.0f", mfd_vsd_fpa_1_ALTBAOWARN_bar, mfd_strdefs_menu1, "FONT_BLACK", "CenterCenter")
add_text_param(0,-0.002, "ALTRDRWARN", "%0.0f", mfd_vsd_fpa_1_ALTBAOWARN_bar, mfd_strdefs_menu1, "FONT_BLACK", "CenterCenter")

local mfd_vsd_fpa_1_ALTBAOWARN_indc			 = create_mfd_tex1( VSD_ELEMENTS, 22, 725, 22+15, 764, nil, 22+2.5, 725+190)
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_fpa_1_ALTBAOWARN_indc			 = create_mfd_tex1( VSD_ELEMENTS, 1, 641, 20, 682, nil, 6, 641+180)
end
mfd_vsd_fpa_1_ALTBAOWARN_indc.name			 = create_guid_string()
mfd_vsd_fpa_1_ALTBAOWARN_indc.init_pos		 = {0,0}
mfd_vsd_fpa_1_ALTBAOWARN_indc.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "ALTRDRWARN"}
mfd_vsd_fpa_1_ALTBAOWARN_indc.controllers	 = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/1000}} 
mfd_vsd_fpa_1_ALTBAOWARN_indc.parent_element = mfd_vsd_fpa_1.name
AddElement(mfd_vsd_fpa_1_ALTBAOWARN_indc)

if FLANKER_Cfg.UFC_TYPE == "MK" then
local mfd_vsd_fpa_1_ALTBAOWARN_up 	       = create_mfd_tex1( VSD_ELEMENTS,26, 925, 50, 950)
mfd_vsd_fpa_1_ALTBAOWARN_up.name 		   = create_guid_string()
mfd_vsd_fpa_1_ALTBAOWARN_up.init_pos 	   = {0.157,-0.03}
mfd_vsd_fpa_1_ALTBAOWARN_up.parent_element = mfd_vsd_fpa_1_ALTBAOWARN_bar.name
AddElement(mfd_vsd_fpa_1_ALTBAOWARN_up)

local mfd_vsd_fpa_1_ALTBAOWARN_dn 		   = create_mfd_tex1( VSD_ELEMENTS,27, 951, 50, 976)
mfd_vsd_fpa_1_ALTBAOWARN_dn.name 		   = create_guid_string()
mfd_vsd_fpa_1_ALTBAOWARN_dn.init_pos 	   = {-0.163,-0.03}
mfd_vsd_fpa_1_ALTBAOWARN_dn.parent_element = mfd_vsd_fpa_1_ALTBAOWARN_bar.name
AddElement(mfd_vsd_fpa_1_ALTBAOWARN_dn)
end

-- ISA Gauges
local mfd_vsd_isa_0		   = create_mfd_tex1(VSD_ELEMENTS, 45, 1, 375, 331)
mfd_vsd_isa_0.name		   = create_guid_string()
mfd_vsd_isa_0.init_pos	   = {-0.58,-0.5}
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_isa_0 		   = create_mfd_tex1(VSD_ELEMENTS, 48, 1, 379, 330)
	mfd_vsd_isa_0.init_pos = {-0.54,-0.52}
end
mfd_vsd_isa_0.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT","SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.ISA}
mfd_vsd_isa_0.controllers	 = { {"opacity_using_parameter", 0}, {"parameter_in_range"			 ,1,-0.5,0.5}}
mfd_vsd_isa_0.parent_element = MFD_VSD.name
AddElement(mfd_vsd_isa_0)

local mfd_vsd_isa_0_arrow = create_line(0, 0, 0.3, 0.006, mfd_vsd_isa_0, "MWHITE", {{0, 0}, {0,0.28}} )
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_isa_0_arrow   = create_line(-0.005, 0, 0.3, 0.006, mfd_vsd_isa_0, "MWHITE", {{0, 0}, {0,0.26}} )
end
mfd_vsd_isa_0_arrow.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CUR_TAS"}
mfd_vsd_isa_0_arrow.controllers	   = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/3000}} 
AddElement(mfd_vsd_isa_0_arrow)

local mfd_vsd_mach_arrow		= create_mfd_tex1( VSD_ELEMENTS, 1, 1, 23, 132, nil, 12, 130)
mfd_vsd_mach_arrow.name			= create_guid_string()
mfd_vsd_mach_arrow.init_pos		= {0,0}
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_mach_arrow.init_pos	= {-0.005,0}
end
mfd_vsd_mach_arrow.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "CUR_MACH"}
mfd_vsd_mach_arrow.controllers	  = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/3}} 
mfd_vsd_mach_arrow.parent_element = mfd_vsd_isa_0.name
AddElement(mfd_vsd_mach_arrow)


local mfd_vsd_isa_1		   = create_mfd_tex1( VSD_ELEMENTS, 382, 501, 732, 832)
mfd_vsd_isa_1.name		   = create_guid_string()
mfd_vsd_isa_1.init_pos	   = {-0.56,-0.5}
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_isa_1		   = create_mfd_tex1( VSD_ELEMENTS, 405, 520, 770, 901)
	mfd_vsd_isa_1.init_pos = {-0.57,-0.5}
end
mfd_vsd_isa_1.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.ISA}
mfd_vsd_isa_1.controllers	 = {{"opacity_using_parameter", 0}, {"parameter_in_range"			 ,1,0.5,1.1}}
mfd_vsd_isa_1.parent_element = MFD_VSD.name
AddElement(mfd_vsd_isa_1)

local mfd_vsd_isa_1_arrow = create_line(-0.02, 0, 0.3, 0.006, mfd_vsd_isa_1, "MWHITE", {{0, 0}, {0,0.28}} )
if FLANKER_Cfg.UFC_TYPE == "SM" then
	mfd_vsd_isa_1_arrow = create_line(0.027, -0.026, 0.3, 0.006, mfd_vsd_isa_1, "MWHITE", {{0, 0}, {0,0.28}} )
end
mfd_vsd_isa_1_arrow.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CUR_IAS"}
mfd_vsd_isa_1_arrow.controllers	   = {{"opacity_using_parameter", 0}, {"rotate_using_parameter" ,1, -math.rad(360)/1200}} 
AddElement(mfd_vsd_isa_1_arrow)

-- Анимация окружности барометрического высотомера, основанная на данных радиовысотомера - OVEL
--***********************************************************************************************
local CircleAltRDR_MASK           = create_mfd_tex1(VSD_ELEMENTS1, 203, 4, 397, 397, nil, 201, 201)
CircleAltRDR_MASK.name			  = create_guid_string()
CircleAltRDR_MASK.init_pos		  = {-0.007, -0.001}
CircleAltRDR_MASK.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
CircleAltRDR_MASK.level  		  = MFD_DEFAULT_LEVEL  - 1
CircleAltRDR_MASK.isvisible		  = false
CircleAltRDR_MASK.parent_element  = mfd_vsd_fpa_0.name
CircleAltRDR_MASK.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ControlAltRDR_0_500"}
CircleAltRDR_MASK.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
AddElement(CircleAltRDR_MASK)

local CircleAltRDR_MASK1           = create_mfd_tex1(VSD_ELEMENTS1, 4, 4, 201, 397, nil, 201, 201)
CircleAltRDR_MASK1.name			   = create_guid_string()
CircleAltRDR_MASK1.init_pos		   = {0.005, -0.001}
CircleAltRDR_MASK1.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
CircleAltRDR_MASK1.level  		   = MFD_DEFAULT_LEVEL  - 1
CircleAltRDR_MASK1.isvisible	   = false
CircleAltRDR_MASK1.parent_element  = mfd_vsd_fpa_0.name
CircleAltRDR_MASK1.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ControlAltRDR_500_1000"}
CircleAltRDR_MASK1.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
AddElement(CircleAltRDR_MASK1)

local CircleAltRDR_MASK2           = create_mfd_tex1(VSD_ELEMENTS1, 4, 4, 397, 397, nil, 201, 201)
CircleAltRDR_MASK2.name			   = create_guid_string()
CircleAltRDR_MASK2.init_pos		   = {0.005, -0.001}
CircleAltRDR_MASK2.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL 
CircleAltRDR_MASK2.level  		   = MFD_DEFAULT_LEVEL  - 1
CircleAltRDR_MASK2.isvisible	   = false
CircleAltRDR_MASK2.parent_element  = mfd_vsd_fpa_0.name
CircleAltRDR_MASK2.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ControlAltRDR_1000"}
CircleAltRDR_MASK2.controllers     = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
AddElement(CircleAltRDR_MASK2)

local CircleAltRDR           = create_mfd_tex1(VSD_ELEMENTS1, 4, 4, 201, 397, nil, 201, 201)
CircleAltRDR.name			 = create_guid_string()
CircleAltRDR.init_pos		 = {0, -0.007}
CircleAltRDR.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL 
CircleAltRDR.level  		 = MFD_DEFAULT_LEVEL + 1
CircleAltRDR.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "radar_alt100"}
CircleAltRDR.controllers     = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(360)/1000}, }
CircleAltRDR.parent_element  = mfd_vsd_fpa_0.name
AddElement(CircleAltRDR)

local ControlAltRDR_500_1000          = create_mfd_tex1(VSD_ELEMENTS1, 589, 19, 770, 382, nil, 588, 201)
ControlAltRDR_500_1000.name		 	  = create_guid_string()
ControlAltRDR_500_1000.init_pos  	  = {0, -0.009}
ControlAltRDR_500_1000.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ControlAltRDR_500_1000"}
ControlAltRDR_500_1000.controllers    = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
ControlAltRDR_500_1000.parent_element = mfd_vsd_fpa_0.name
AddElement(ControlAltRDR_500_1000)

local CircleAltRDR_1000          = create_mfd_tex1(VSD_ELEMENTS1, 407, 19, 770, 382, nil, 588, 201)
CircleAltRDR_1000.name		 	 = create_guid_string()
CircleAltRDR_1000.init_pos  	 = {0, -0.006}
CircleAltRDR_1000.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "ControlAltRDR_1000"}
CircleAltRDR_1000.controllers    = {{"opacity_using_parameter", 0}, {"parameter_compare_with_number", 1, 1}}
CircleAltRDR_1000.parent_element = mfd_vsd_fpa_0.name
AddElement(CircleAltRDR_1000)

--********************

local headingtape_bg_clicp		     = CreateElement "ceSimpleLineObject"
headingtape_bg_clicp.name		     = create_guid_string()
headingtape_bg_clicp.material	     = materials["DGREEN"]
headingtape_bg_clicp.width		     = 0.062
headingtape_bg_clicp.init_pos 	     = { 0, 0.905} 
headingtape_bg_clicp.vertices		 = {{-0.27, 0}, {0.27, 0}}
headingtape_bg_clicp.parent_element  = MFD_VSD.name
headingtape_bg_clicp.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL  
headingtape_bg_clicp.level			 = MFD_DEFAULT_LEVEL  
headingtape_bg_clicp.isvisible		 = false
AddElement(headingtape_bg_clicp)

local headingtape_bg 		   = create_hdg_textr_box(HEADINGTAPE, 2, 0, 2870, 64, 8, 142.5)
headingtape_bg.name			   = create_guid_string()
headingtape_bg.init_pos		   = {0, 0.905}
headingtape_bg.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT",  "HUD_HDG",}
headingtape_bg.controllers	   = {{"opacity_using_parameter" ,0}, 
								  {"move_left_right_using_parameter" ,1,   -0.00088 },
								  }
headingtape_bg.h_clip_relation = h_clip_relations.DECREASE_IF_LEVEL  
headingtape_bg.level           = MFD_DEFAULT_LEVEL + 1
headingtape_bg.parent_element  = MFD_VSD.name
AddElement(headingtape_bg)	

local mfd_nav_wp_arrow		    = create_mfd_tex1(VSD_ELEMENTS, 155, 949, 175, 973,7.5)
mfd_nav_wp_arrow.name			= create_guid_string()
mfd_nav_wp_arrow.init_pos		= {0, 0.83}
mfd_nav_wp_arrow.parent_element = MFD_VSD.name
mfd_nav_wp_arrow.element_params = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-DECAL"}
mfd_nav_wp_arrow.controllers    = {{"opacity_using_parameter", 0}, {"move_left_right_using_parameter"	 ,1, -0.000653}}
AddElement(mfd_nav_wp_arrow)

local heading_txt           = add_text_param(0,-0.08  , "CURRENT-WP-HDG", "%03.0f", mfd_nav_wp_arrow, mfd_strdefs_menu, "FONT_WHITE","CenterCenter")
heading_txt.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-HDG", "CURRENT-WP-DECAL-VIS"}
heading_txt.controllers     = {{"opacity_using_parameter", 0},{"text_using_parameter",1,0}, {"parameter_in_range" ,2,1}}  
create_rect(0,0.005, 0.065, 0.04, 0.005, heading_txt, "MWHITE")

-- Стрелка прибора вертикальной скорости - режим МФД-ПИЛ
--************************************************************
local mfd_nav_VAC_arrow			 = create_mfd_tex1( VSD_ELEMENTS, 1, 1, 23, 132, nil, 12, 130)
mfd_nav_VAC_arrow.name			 = create_guid_string()
mfd_nav_VAC_arrow.init_pos		 = {0.9 ,0.28}
mfd_nav_VAC_arrow.init_rot		 = {90, 0} 
mfd_nav_VAC_arrow.element_params = { "SU30MFD"..(SU30MFDID).."BRIGHT", "MFD_VAC"}
mfd_nav_VAC_arrow.controllers	 = {{"opacity_using_parameter", 0}, {"rotate_using_parameter", 1, -math.rad(90)/30 }}   --OVEL
mfd_nav_VAC_arrow.parent_element = MFD_VSD.name
AddElement(mfd_nav_VAC_arrow)

add_text_param(0.92 ,0.19  , "MFD_VAC_TXT", "%0.0f", MFD_VSD, nil, "FONT_WHITE", "RightCenter")																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																			  
 
AddMenuOption(15, getLocale("I\nS\nA") , MFD_VSD, SUB_PAGE_ID.VSD, SUB_PAGE_ID.ISA)

if FLANKER_Cfg.UFC_TYPE == "MK" then
	AddMenuOption( 9, getLocale("F\nP\nA") , MFD_VSD, SUB_PAGE_ID.VSD, SUB_PAGE_ID.FPA)	
end

--Control FBW (контроль СДУ) - OVEL
--************************************
mfd_CONTROL_FBW 			   = CreateElement "ceSimple"
mfd_CONTROL_FBW.init_pos	   = {0, 0.19}
mfd_CONTROL_FBW.name 		   = create_guid_string()
mfd_CONTROL_FBW.parent_element = MFD_VSD.name
mfd_CONTROL_FBW.element_params = {"SU30MFD"..tostring(SU30MFDID).."BRIGHT", "TAKEOFF_PROHIBITED_TXT"}
mfd_CONTROL_FBW.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.5, 1.1}}
AddElement(mfd_CONTROL_FBW)
AddElement(add_text(getLocale("TAKEOFF PROHIBITED"), 0, 0, mfd_CONTROL_FBW, nil, "FONT_YELLOW"))
