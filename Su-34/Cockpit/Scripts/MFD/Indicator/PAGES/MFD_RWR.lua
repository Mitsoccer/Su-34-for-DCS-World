dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/TSD-Compass.lua")
 
TYPEPlane = 1
TYPESearchRadar = 2
TYPEEWR = 3
TYPESEA = 4
TYPEMissile = 5
MaxThreats          = 20

local RS = 0.01
local contact_scale = 0.05
 
MFD_RWR_OFF 			= CreateElement "ceSimple"
MFD_RWR_OFF.init_pos	= {0.06,-0.05}
MFD_RWR_OFF.name		= create_guid_string()
MFD_RWR_OFF.element_params = {"SU30MFD"..SU30MFDID.."MODE", "RWRPOWER_STATE"}
MFD_RWR_OFF.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.RWR}, {"parameter_compare_with_number",1, 0}}
AddElement(MFD_RWR_OFF)

AddElement(add_text( getLocale("RWR Standby")  , 0,0 , MFD_RWR_OFF))

MFD_RWR 			= CreateElement "ceSimple"
MFD_RWR.init_pos	= {0.06,-0.05}
MFD_RWR.name		= create_guid_string()
MFD_RWR.element_params = {"SU30MFD"..SU30MFDID.."MODE", "RWRPOWER_STATE"}
MFD_RWR.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.RWR}, {"parameter_compare_with_number",1, 1}}
AddElement(MFD_RWR)

mfd_RWR_compass_map 				= CreateElement "ceSimple"
mfd_RWR_compass_map.name			= create_guid_string()
mfd_RWR_compass_map.parent_element	= MFD_RWR.name
mfd_RWR_compass_map.init_pos		= {0,0}
AddElement(mfd_RWR_compass_map)	

local mfd_RWR_compass_base = AddCompass(mfd_RWR_compass_map, "MAGNATICHEADINGCOMPASS", 1)
AddCircleClip2(0, 0, 1.0/3.15, 9, mfd_RWR_compass_base.name, false, "DGREEN" )

----------------------------------------------------------------------------

local x_size = 0.1
local y_size = 0.1
local wmul = 0.88 

function RWR_SYMBOL(pparent, TYPE_OBJ, vController)

	OBJ_BASE 			= CreateElement "ceSimple"
	OBJ_BASE.init_pos	= {0.06,-0.05}
	OBJ_BASE.name		= create_guid_string()
	OBJ_BASE.parent_element = pparent.name
	OBJ_BASE.element_params  	= {"RWR_CONTACT" .. i .. "AZIMUTH", "RWR" .. i .."SHOWN", }
	OBJ_BASE.controllers     	= {{"rotate_using_parameter" ,0,-1}, {"parameter_in_range" 	   		,1,0.1,1.1},}
	AddElement(OBJ_BASE)

	local 	RWR_OBJ_STR	 					= CreateElement "ceStringPoly"
			RWR_OBJ_STR.name			  	= create_guid_string()
			RWR_OBJ_STR.material        	= fonts["FONT_GREEN"]
			RWR_OBJ_STR.stringdefs      	= mfd_strdefs_text
			RWR_OBJ_STR.alignment       	= "CenterCenter"
			RWR_OBJ_STR.formats		  		= {"%s"}
			RWR_OBJ_STR.element_params  	= { "RWR_CONTACT" .. i .. "UNIT_TYPE_SYM",
												"RWR_CONTACT" .. i .. "AZIMUTH",
												"RWR" .. i .."ISNUM",
												"RWR" .. i .."SHOWN",
												"SU30MFD"..(SU30MFDID).."BRIGHT"
											  }
			RWR_OBJ_STR.controllers     	= {	
												{"text_using_parameter"    		,0,0},
												-- {"rotate_using_parameter"  		,1,-1},
												{"parameter_in_range" 	   		,2,0.1,0.5},
												{"parameter_in_range" 	   		,3,0.9,1.1},
												{"opacity_using_parameter"		, 4}
											  }		
			RWR_OBJ_STR.parent_element 		= OBJ_BASE.name
			AddElement(RWR_OBJ_STR)
				
			local 	RWR_OBJ_NUM	 		= Copy(RWR_OBJ_STR)
			RWR_OBJ_NUM.formats		  	= {"%.0f"}
			RWR_OBJ_NUM.element_params  = { "RWR_CONTACT" .. i .. "UNIT_TYPE_SYN",
											"RWR_CONTACT" .. i .. "AZIMUTH",
											"RWR" .. i .."ISNUM",
											"RWR" .. i .."SHOWN",
											"SU30MFD"..(SU30MFDID).."BRIGHT"
										  }
			RWR_OBJ_NUM.controllers     = {	
											{"text_using_parameter"    ,0,0},
											-- {"rotate_using_parameter"  ,1,-1},
											{"parameter_in_range" 	   ,2,0.9,1.1},
											{"parameter_in_range" 	   ,3,0.6,1.1},
											{"opacity_using_parameter" , 4}
										  }		
			AddElement(RWR_OBJ_NUM)	
			
	local 	RWR_priority	 				= CreateElement "ceStringPoly"
			RWR_priority.name			  	= create_guid_string()
			RWR_priority.init_pos		  	= {0.0,0.0,0} 
			RWR_priority.init_rot		  	= {0.0,0.0,0.0}
			RWR_priority.material    		= materials["DGREEN"]	
			RWR_priority.vertices	   		= {	{-x_size 		,0				},
												{0 				, y_size 		},
												{0				, y_size * wmul	},
												{-x_size * wmul	,0				},	
												
												{ x_size 		,0				},
												{0 				, y_size 		},
												{0				, y_size * wmul	},
												{ x_size * wmul	,0				},	
												
												{-x_size 		,0				},
												{0 				, -y_size 		},
												{0				, -y_size * wmul},
												{-x_size * wmul	,0				},	
												
												{ x_size 		,0				},
												{0 				, -y_size 		},
												{0				, -y_size * wmul},
												{ x_size * wmul	,0				},	
											}		
			RWR_priority.indices	   		= 	{ 	0,1,2,	0,2,3,
												4,5,6,	4,6,7,
												8,9,10,	8,10,11,
												12,13,14,	12,14,15,}--{0, 1, 2, 0, 2, 3} 
			RWR_priority.element_params  	= {	"RWR_CONTACT" .. i .. "CURPRIORITY",
												"SU30MFD"..(SU30MFDID).."BRIGHT"
												}
			RWR_priority.controllers     	= {	
												{"parameter_in_range",0,0.9,1.1},
												{"opacity_using_parameter", 1}
											  } 
			RWR_priority.parent_element 	=  OBJ_BASE.name
			AddElement(RWR_priority)

		RWR_lock 				= CreateElement "ceSimple"
		RWR_lock.init_pos		= {0,0}
		RWR_lock.name			= create_guid_string()
		RWR_lock.parent_element	= OBJ_BASE.name
		RWR_lock.element_params = {	"RWR_CONTACT" .. i .. "LOCK",
									"SU30MFD"..(SU30MFDID).."BRIGHT"
								  }
		RWR_lock.controllers    = {	
								  {"parameter_in_range"	    , 0,0.9,1.1},
								  {"opacity_using_parameter", 1}
								 } 
		AddElement(RWR_lock)
		---------		
		AddCircle(0, 0, 0.11, 8, RWR_lock.name, false, "DGREEN" )
		
end
	
for ia = 1,MaxThreats do
	if ia  < 10 then
		i = "_0".. ia .."_"
	else
		i = "_".. ia .."_"
	end
	i = "_0".. ia .."_"
	
	local	RWR_contact			   			= CreateElement "ceSimple"
			RWR_contact.name		   		= "RWR_contact_" .. i .. "_name"
			RWR_contact.primitivetype		= "triangles"
			RWR_contact.init_pos			= {-0.06,0}
			RWR_contact.controllers     	= { {"rotate_using_parameter"			,0,1},
												{"move_up_down_using_parameter"		,1,contact_scale},
												{"parameter_in_range"				,1,0.1,1.09},
											  } 
			RWR_contact.element_params  	= {	
												"RWR_CONTACT"..i.."AZIMUTH",
												"RWR_CONTACT"..i.."POWER_SYN",
											  }
			RWR_contact.parent_element 		= MFD_RWR.name
			AddElement(RWR_contact)
	----	
	RWR_SYMBOL(RWR_contact, TYPEPlane		, "RWRAIR")
	RWR_SYMBOL(RWR_contact, TYPESearchRadar	, "RWRSAM")
	RWR_SYMBOL(RWR_contact, TYPEEWR, "RWRSAM")
	RWR_SYMBOL(RWR_contact, TYPEEWR, "RWREWR")
	RWR_SYMBOL(RWR_contact, TYPESEA, "RWRSEA")
	RWR_SYMBOL(RWR_contact, TYPEMissile)
		
end


--- ************************************************************************************
T_P1 				= CreateElement "ceSimple"
T_P1.init_pos		= {0.06,-0.05}
T_P1.name			= create_guid_string()
T_P1.parent_element = MFD_RWR.name
T_P1.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.P1 }
T_P1.controllers    = {{"parameter_in_range" ,0,-0.1,0.1},}
AddElement(T_P1)

T_P2 				= CreateElement "ceSimple"
T_P2.init_pos		= {0.06,-0.05}
T_P2.name			= create_guid_string()
T_P2.parent_element = MFD_RWR.name
T_P2.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.P1 }
T_P2.controllers    = {{"parameter_in_range" ,0,0.9,1.1},}
AddElement(T_P2)

rwr_pos = 1
for number=1,16 do
	local RWR_threats	 			= CreateElement "ceStringPoly"
	RWR_threats.name			  	= create_guid_string()
	RWR_threats.material        	= fonts["FONT_GREEN"]
	RWR_threats.init_pos		  	= {-1.05,(0.9 + 0.3) - (rwr_pos * 0.3),0} 
	RWR_threats.stringdefs      	= mfd_strdefs_menu
	RWR_threats.alignment       	= "LeftTop"
	RWR_threats.formats		  		= {"%s"}
	if number <= 6 then
		RWR_threats.parent_element 	=	T_P1.name
	else
		RWR_threats.parent_element 	=	T_P2.name
	end
	RWR_threats.element_params  	= 	{ "RWR_CONTACT_"..tostring(number).."_UT", "SU30MFD"..SU30MFDID.."BRIGHT" }
	RWR_threats.controllers     	= 	{ {"text_using_parameter",0,0}, {"opacity_using_parameter", 1}}
	AddElement(RWR_threats)
	----------------------
	rwr_pos = rwr_pos + 1
	if rwr_pos > 6 then
		rwr_pos = 1
	end
end		


----------------------------------------------------------------------------
AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_RWR, SUB_PAGE_ID.VSD)
AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_RWR, SUB_PAGE_ID.TSD)
AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_RWR, SUB_PAGE_ID.RWR)
AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_RWR, SUB_PAGE_ID.MFWS)
AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_RWR, SUB_PAGE_ID.MASD)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_RWR, SUB_PAGE_ID.HUD)

AddMenuOption(9, getLocale("P\n1") , MFD_RWR, SUB_PAGE_ID.RWR, SUB_PAGE_ID.P1)

AddMenuOption(11, getLocale("EWR") , MFD_RWR, SUB_PAGE_ID.RWR, SUB_PAGE_ID.EWR)
AddMenuOption(12, getLocale("SAM") , MFD_RWR, SUB_PAGE_ID.RWR, SUB_PAGE_ID.SAM)
AddMenuOption(13, getLocale("SEA") , MFD_RWR, SUB_PAGE_ID.RWR, SUB_PAGE_ID.SEA)
AddMenuOption(14, getLocale("AIR") , MFD_RWR, SUB_PAGE_ID.RWR, SUB_PAGE_ID.AIR)