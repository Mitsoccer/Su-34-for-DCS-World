dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
 
MFD_ALIGN 			= CreateElement "ceSimple"
MFD_ALIGN.init_pos	= {0.042,-0.05}
MFD_ALIGN.name		= create_guid_string()
MFD_ALIGN.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
MFD_ALIGN.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.ALIGN}}
AddElement(MFD_ALIGN)

mfd_strdefs_sms_s  = {0.0051,0.001, 0, 0}
mfd_strdefs_sms  = {0.0041,0.001, 0, 0}
-------------------------------------

local mfd_ALIGN_aircraft			 = create_mfd_tex1(ALIGN_ELEMENTS, 0, 0, 912, 227,4)
mfd_ALIGN_aircraft.name			 = create_guid_string()
mfd_ALIGN_aircraft.init_pos		 = {-0.2,0.6,0}
mfd_ALIGN_aircraft.parent_element = MFD_ALIGN.name
mfd_ALIGN_aircraft.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.SMS, "SU30MFD"..SU30MFDID.."BRIGHT"}
mfd_ALIGN_aircraft.controllers	 = {{"parameter_in_range" ,0,0.9,1.1}, {"opacity_using_parameter", 1}}
AddElement(mfd_ALIGN_aircraft)

add_text_param(0.55, -0.6 - 0.7 , "CURRENTWEAPONTXT", "%s", mfd_ALIGN_aircraft, mfd_strdefs_sms_s, nil,"RightCenter")

setpx = 0.111
setpy = 0
line_l = 0
for payload_i=1, 12 do

	Pylon 			= CreateElement "ceSimple"
	Pylon.init_pos	= {-0.721 + ( setpx * payload_i), -0.33 - ( setpy),0}
	Pylon.name		= create_guid_string()
	Pylon.parent_element	= mfd_ALIGN_aircraft.name
	AddElement(Pylon)

	local mfd_pyloan_load_missile			= create_mfd_tex1(ALIGN_ELEMENTS, 935, 6, 1019, 103,4)
	mfd_pyloan_load_missile.name			= create_guid_string()
	mfd_pyloan_load_missile.init_pos		= {0,0}
	mfd_pyloan_load_missile.parent_element	= Pylon.name
	mfd_pyloan_load_missile.element_params  = {"PYLON"..tostring(payload_i).."LOAD", "SU30MFD"..SU30MFDID.."BRIGHT" }
	mfd_pyloan_load_missile.controllers	    = {{"parameter_in_range" ,0,0.9,1.1} , {"opacity_using_parameter", 1} }
	AddElement(mfd_pyloan_load_missile)
	
	local mfd_pyloan_sel_missile		= create_mfd_tex1(ALIGN_ELEMENTS, 935, 103, 1019, 103+104,4)
	mfd_pyloan_sel_missile.name			= create_guid_string()
	mfd_pyloan_sel_missile.init_pos		= {0,0}
	mfd_pyloan_sel_missile.parent_element	= Pylon.name
	mfd_pyloan_sel_missile.element_params  = {"PYLON"..tostring(payload_i).."SELECT", "SU30MFD"..SU30MFDID.."BRIGHT"}
	mfd_pyloan_sel_missile.controllers	  = {{"parameter_in_range" ,0,0.9,1.1}, {"opacity_using_parameter", 1}  }
	AddElement(mfd_pyloan_sel_missile)
	
	-- SPEED 
	add_text_param(0,0, "PYLON"..tostring(payload_i).."ABR" , "%s", mfd_pyloan_load_missile, mfd_strdefs_sms,nil,"CenterCenter")

	local mfd_ALIGN_bomb			= create_mfd_tex1(ALIGN_ELEMENTS, 928, 108, 1021, 204,4)
	mfd_ALIGN_bomb.name			= create_guid_string()
	mfd_ALIGN_bomb.init_pos		= {0,0}
	mfd_ALIGN_bomb.parent_element	= Pylon.name
	-- mfd_ALIGN_bomb.element_params = 	{ "RWR_CONTACT_"..tostring(number).."_UT", "SU30MFD"..SU30MFDID.."BRIGHT" }
	-- mfd_ALIGN_bomb.controllers    = 	{ {"text_using_parameter",0,0}, {"opacity_using_parameter", 1}}
	-- AddElement(mfd_ALIGN_bomb)
	
	AddElement(create_line(0,0.057, 0.3, 0.004, mfd_pyloan_load_missile, "DGREEN", {{0, 0}, {0,0.15 + line_l}} ))
	AddElement(create_line(0,0.057, 0.3, 0.004, mfd_pyloan_sel_missile , "DGREEN", {{0, 0}, {0,0.15 + line_l}} ))
	
	if payload_i > 6 then
		setpy = setpy - 0.115
		line_l = line_l - 0.125
	elseif payload_i < 6 then
		setpy = setpy + 0.115
		line_l = line_l + 0.125
	end
	
end

-------------------------------------

MFD_ALIGN_AG 			= CreateElement "ceSimple"
MFD_ALIGN_AG.init_pos	= {0,0}
MFD_ALIGN_AG.name		= create_guid_string()
MFD_ALIGN_AG.parent_element = MFD_ALIGN.name
MFD_ALIGN_AG.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AG}
MFD_ALIGN_AG.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
AddElement(MFD_ALIGN_AG)

MFD_ALIGN_TV 			= CreateElement "ceSimple"
MFD_ALIGN_TV.init_pos	= {0,0}
MFD_ALIGN_TV.name		= create_guid_string()
MFD_ALIGN_TV.parent_element = MFD_ALIGN_AG.name
MFD_ALIGN_TV.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FLIR}
MFD_ALIGN_TV.controllers	   = {{"parameter_in_range" ,0,0}}
AddElement(MFD_ALIGN_TV)

MFD_ALIGN_TV_ON 			= CreateElement "ceSimple"
MFD_ALIGN_TV_ON.init_pos	= {0,0}
MFD_ALIGN_TV_ON.name		= create_guid_string()
MFD_ALIGN_TV_ON.parent_element = MFD_ALIGN_AG.name
MFD_ALIGN_TV_ON.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TV}
MFD_ALIGN_TV_ON.controllers	   = {{"parameter_in_range" ,0,1}}
AddElement(MFD_ALIGN_TV_ON)

AddElement(create_line(-0.011, 0.05, 0.3, 0.004, MFD_ALIGN_TV_ON , "MWHITE", {{0, 0}, {0, 0.85}} ))
AddElement(create_line(-0.011,-0.01, 0.3, 0.004, MFD_ALIGN_TV_ON , "MWHITE", {{0, 0}, {0,-0.85}} ))
AddElement(create_line(-0.04, 0.032, 0.3, 0.004, MFD_ALIGN_TV_ON , "MWHITE", {{0, 0}, {-0.85,0}} ))
AddElement(create_line( 0.014,0.032, 0.3, 0.004, MFD_ALIGN_TV_ON , "MWHITE", {{0, 0}, { 0.85,0}} ))

local target_exp_box = create_rect(-0.011, 0.035, 0.35, 0.35, 0.004, MFD_ALIGN_TV_ON, "MWHITE")
target_exp_box.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.EXP}
target_exp_box.controllers	   = {{"parameter_in_range" ,0,0}}

add_text_param(0.6, -0.7 , "CURRENTWEAPONTXT", "%s", MFD_ALIGN_TV, mfd_strdefs_sms_s, nil,"RightCenter")

MFD_ALIGN_FLIR 			= CreateElement "ceSimple"
MFD_ALIGN_FLIR.init_pos	= {0,0}
MFD_ALIGN_FLIR.name		= create_guid_string()
MFD_ALIGN_FLIR.parent_element = MFD_ALIGN_AG.name
MFD_ALIGN_FLIR.element_params = {"FLIRATTACHED"}
MFD_ALIGN_FLIR.controllers    = {{"parameter_in_range" ,0,1}}
AddElement(MFD_ALIGN_FLIR)

MFD_ALIGN_ELINT 			= CreateElement "ceSimple"
MFD_ALIGN_ELINT.init_pos	= {0,0}
MFD_ALIGN_ELINT.name		= create_guid_string()
MFD_ALIGN_ELINT.parent_element = MFD_ALIGN_AG.name
MFD_ALIGN_ELINT.element_params = {"ELINTATTACHED"}
MFD_ALIGN_ELINT.controllers    = {{"parameter_in_range" ,0,1}}
AddElement(MFD_ALIGN_ELINT)

AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_ALIGN, SUB_PAGE_ID.VSD)
AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_ALIGN, SUB_PAGE_ID.TSD)
AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_ALIGN, SUB_PAGE_ID.RWR)
AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_ALIGN, SUB_PAGE_ID.MFWS)
AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.ALIGN], MFD_ALIGN, SUB_PAGE_ID.ALIGN)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_ALIGN, SUB_PAGE_ID.HUD)

AddMenuOption(5, getLocale("S\nM\nS") , MFD_ALIGN, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.SMS)
AddMenuOption(7, getLocale("D\nT\nL") , MFD_ALIGN, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.DTLK)
AddMenuOption(8, getLocale("T\nG\nP") , MFD_ALIGN, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.AG)
-- AddMenuOption(9, getLocale("R\nD\nR") , MFD_ALIGN, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.AA)

--*************** AA Sub Page

MFD_ALIGN_AA 			= CreateElement "ceSimple"
MFD_ALIGN_AA.init_pos	= {0,0}
MFD_ALIGN_AA.name		= create_guid_string()
MFD_ALIGN_AA.parent_element = MFD_ALIGN.name
MFD_ALIGN_AA.element_params 	= {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.AA}
MFD_ALIGN_AA.controllers	 	= {{"parameter_in_range" ,0,0.9,1.1}}
AddElement(MFD_ALIGN_AA)

MFD_RADAR_OFF 			= CreateElement "ceSimple"
MFD_RADAR_OFF.init_pos	= {0.06,-0.05}
MFD_RADAR_OFF.name		= create_guid_string()
MFD_RADAR_OFF.parent_element = MFD_ALIGN_AA.name
MFD_RADAR_OFF.element_params = {"RADARPOWER_STATE"}
MFD_RADAR_OFF.controllers    = {{"parameter_in_range" ,0,0}}
AddElement(MFD_RADAR_OFF)

AddElement(add_text(getLocale("RADAR Off")  , 0,0 , MFD_RADAR_OFF))

MFD_RADAR_ON 			= CreateElement "ceSimple"
MFD_RADAR_ON.init_pos	= {0,0}
MFD_RADAR_ON.name		= create_guid_string()
MFD_RADAR_ON.parent_element = MFD_ALIGN_AA.name
MFD_RADAR_ON.element_params = {"RADARPOWER_STATE"}
MFD_RADAR_ON.controllers    = {{"parameter_in_range" ,0,1}}
MFD_RADAR_ON.h_clip_relation = h_clip_relations.REWRITE_LEVEL 
MFD_RADAR_ON.level  		 = MFD_DEFAULT_LEVEL + 1	
AddElement(MFD_RADAR_ON)

MFD_RADAR_BG                   = CreateElement "ceMeshPoly"
MFD_RADAR_BG.parent_element    = MFD_RADAR_ON.name
MFD_RADAR_BG.init_pos          = {0, 0, 0}
MFD_RADAR_BG.material          = MakeMaterial(nil,{242, 235, 179,255})
MFD_RADAR_BG.primitivetype     = "triangles"
MFD_RADAR_BG.vertices          = { {-1, 1}, {1,1}, {1,-1}, {-1, -1} }
MFD_RADAR_BG.indices           = default_box_indices
MFD_RADAR_BG.isvisible         = false
MFD_RADAR_BG.h_clip_relation   = h_clip_relations.INCREASE_IF_LEVEL
MFD_RADAR_BG.level  			= MFD_DEFAULT_LEVEL  - 1
AddElement(MFD_RADAR_BG)

--******************* SubMenus
AddMenuOption(7, getLocale("D\nT\nL")  , MFD_ALIGN, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.DTLK)
-- AddMenuOption(9, getLocale("R\nD\nR")  , MFD_ALIGN_AG, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.AA)

AddMenuOption(10, getLocale("TV") 	   , MFD_ALIGN_TV   , SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.TV)
AddMenuOption(11, getLocale("FLIR")    , MFD_ALIGN_FLIR , SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.FLIR)
AddMenuOption(12, getLocale("ELINT")   , MFD_ALIGN_ELINT, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.ELINT)

AddMenuOption(18, getLocale("L\nS\nR") , MFD_ALIGN_AG, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.LASER)
AddMenuOption(19, getLocale("E\nX\nP") , MFD_ALIGN_AG, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.EXP)

AddMenuOption(15, getLocale("I\nF\nF") , MFD_ALIGN_AA, SUB_PAGE_ID.ALIGN, SUB_PAGE_ID.EXP)