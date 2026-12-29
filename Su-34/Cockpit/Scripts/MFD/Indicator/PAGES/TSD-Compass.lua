dofile(LockOn_Options.script_path.."UFCP/Device/functions.lua")

function AddCompass(parent_element, element_params, scale, vypos, map_details)
	local lstringdefs = {0.006 ,0.002}
	local dstringdefs = {0.0042,0.0015}
	if vypos == nil then
		vypos =  0
	end
	
	mfd_tsd_compass_base 				= CreateElement "ceSimple"
	mfd_tsd_compass_base.init_pos		= {0,0}
	mfd_tsd_compass_base.name			= create_guid_string()
	mfd_tsd_compass_base.parent_element	= parent_element.name
	AddElement_a(mfd_tsd_compass_base)	
	
	local ypos       = 0
	mfd_tsd_compass 				= CreateElement "ceSimple"
	mfd_tsd_compass.init_pos		= {0, vypos}
	mfd_tsd_compass.name			= create_guid_string()
	mfd_tsd_compass.parent_element	= mfd_tsd_compass_base.name
	mfd_tsd_compass.element_params 	= {element_params}
	mfd_tsd_compass.controllers		= {{"rotate_using_parameter" ,0, math.rad(1)}} 	
	AddElement_a(mfd_tsd_compass)		

	AddCircleClip2(0, 0, scale/1.57, 9, mfd_tsd_compass.name, false , "DGREEN" )

	compass_txt = {'3','6','9','12','15','18','21','24','27','30','33', 'N'}
	txt_i = 12
	for i = 0,11 do
		CompassLineNS					= CreateElement "ceSimpleLineObject"
		CompassLineNS.name				= create_guid_string()
		CompassLineNS.init_rot			= {(i*30), 0}
		CompassLineNS.init_pos          = {0 , 0}
		CompassLineNS.material			= materials["DGREEN"]
		CompassLineNS.width				= 0.005
		CompassLineNS.parent_element	= mfd_tsd_compass.name
		CompassLineNS.element_params 	= {"SU30MFD"..SU30MFDID.."BRIGHT"}
		CompassLineNS.controllers	  	= {{"opacity_using_parameter", 0}}		
		CompassLineNS.vertices			= {{0, 0.64 *scale}, {0, (0.64 + (0.05 / scale) ) * scale  }}
		AddElement_a(CompassLineNS)
 
		local Compass_N          = CreateElement "ceStringPoly"
		Compass_N.name           = create_guid_string()
		Compass_N.material       = fonts["FONT_GREEN"]
		Compass_N.init_pos       = {0 ,(0.64 + (0.086 / scale) ) * scale }
		Compass_N.parent_element = CompassLineNS.name
		Compass_N.init_rot			= {-(i*30), 0}
		Compass_N.stringdefs     = mfd_strdefs_digit
		Compass_N.alignment		 = "CenterCenter"
		Compass_N.value  		 = compass_txt[txt_i]
		Compass_N.element_params = {element_params, "SU30MFD"..SU30MFDID.."BRIGHT"}
		Compass_N.controllers    = {{"rotate_using_parameter" ,0, -(math.rad(1))}, {"opacity_using_parameter", 1}} 
		AddElement_a(Compass_N)
		txt_i = txt_i  - 1
	end

	for i = 1,36 do
		CompassLineNS					= CreateElement "ceSimpleLineObject"
		CompassLineNS.name				= create_guid_string()
		CompassLineNS.init_rot			= {(i*10), 0}
		CompassLineNS.init_pos          = {0 , 0}
		CompassLineNS.material			= materials["DGREEN"] 
		CompassLineNS.width				= 0.005
		CompassLineNS.parent_element	= mfd_tsd_compass.name
		CompassLineNS.vertices			= {{0, 0.64 * scale}, {0, (0.64 + (0.03 / scale) ) * scale  }}
		CompassLineNS.element_params 	= {"SU30MFD"..SU30MFDID.."BRIGHT"}
		CompassLineNS.controllers	  	= {{"opacity_using_parameter", 0}} 
		AddElement_a(CompassLineNS)
	end
	
 if map_details then
 
	mfd_tsd_map_layers 				= CreateElement "ceSimple"
	mfd_tsd_map_layers.init_pos		= {0, vypos}
	mfd_tsd_map_layers.name			= create_guid_string()
	mfd_tsd_map_layers.parent_element	= mfd_tsd_compass.name
	mfd_tsd_map_layers.element_params 	= {"ALIGN_READY"}
	mfd_tsd_map_layers.controllers		= {{"parameter_in_range" ,0,1} } 	
	AddElement_a(mfd_tsd_map_layers) 
	----------------------------- MAP

	MFD_TSD_VOR_MAP			 = CreateElement "ceSimple"
	MFD_TSD_VOR_MAP.init_pos = {0,0}
	MFD_TSD_VOR_MAP.name	 = create_guid_string()
	MFD_TSD_VOR_MAP.parent_element	= mfd_tsd_map_layers.name
	MFD_TSD_VOR_MAP.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.BOR}
	MFD_TSD_VOR_MAP.controllers		= {{"parameter_in_range" ,0,0.5,1.1}}
	AddElement_a(MFD_TSD_VOR_MAP)

	MFD_TSD_ROUTE_WP_LINE_str			 = CreateElement "ceSimple"
	MFD_TSD_ROUTE_WP_LINE_str.init_pos = {0,0}
	MFD_TSD_ROUTE_WP_LINE_str.name	 = create_guid_string()
	MFD_TSD_ROUTE_WP_LINE_str.parent_element	= MFD_TSD_VOR_MAP.name
	MFD_TSD_ROUTE_WP_LINE_str.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.BOR}
	MFD_TSD_ROUTE_WP_LINE_str.controllers		= {{"parameter_in_range" ,0,0.5,1.1}}
	AddElement_a(MFD_TSD_ROUTE_WP_LINE_str)
	
 	local MFD_TSD_ROUTE_WP_LINE = create_line(0,0, 0, 0.005, MFD_TSD_ROUTE_WP_LINE_str, "DYELLOW", {{0,0}, {0,0}}  )
	MFD_TSD_ROUTE_WP_LINE.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												"MFD"..SU30MFDID.."-CUR-WP-Y", 
												"MFD"..SU30MFDID.."-CUR-WP-X", 
												"DESTTYPE", 
											}	
	MFD_TSD_ROUTE_WP_LINE.controllers    = {{"opacity_using_parameter", 0},
											{"line_object_set_point_using_parameters", 0, 1, 2, 1 * scale, 1 * scale},
											{"parameter_in_range"      , 3, 3}
										  }													
	AddElement_a(MFD_TSD_ROUTE_WP_LINE)	
	
	
	for k=1, 200 do
		local mfd_tsd_airdromes_base 			= CreateElement "ceSimple"
		mfd_tsd_airdromes_base.name				= create_guid_string()
		mfd_tsd_airdromes_base.parent_element	= MFD_TSD_VOR_MAP.name
		mfd_tsd_airdromes_base.element_params  	= { "SU30MFD"..(SU30MFDID).."BRIGHT",
													"MFD"..SU30MFDID.."-Airdrome_"..tostring(k).."YWP", 
													"MFD"..SU30MFDID.."-Airdrome_"..tostring(k).."XWP", 
													"MFD"..SU30MFDID.."-Airdrome_"..tostring(k).."ID", 
													}
		mfd_tsd_airdromes_base.controllers     	= {{"opacity_using_parameter", 0},
												   {"move_left_right_using_parameter"	,1, 1 * scale },
												   {"move_up_down_using_parameter"		,2, 1 * scale },
												   {"parameter_in_range"				,3,0.9,1.1},
												  }
		AddElement_a(mfd_tsd_airdromes_base)	

		local mfd_tsd_airdromes				= create_mfd_tex1( TSD_COMPASS, 751, 2, 796, 39,7)
		mfd_tsd_airdromes.name				= create_guid_string()
		mfd_tsd_airdromes.init_pos          = {0,0}
		mfd_tsd_airdromes.element_params  	= { "SU30MFD"..(SU30MFDID).."BRIGHT",
												"MFD"..SU30MFDID.."-Airdrome_"..tostring(k).."_runway"}
		mfd_tsd_airdromes.controllers     	= {
											   {"opacity_using_parameter", 0},
											   {"rotate_using_parameter" 			,1, -math.rad(360)/360},
											  }
		mfd_tsd_airdromes.parent_element	= mfd_tsd_airdromes_base.name
		AddElement_a(mfd_tsd_airdromes)

		local landing_path = create_line(0,-0.005, 0, 0.005, mfd_tsd_airdromes, "DYELLOW", {{-0.055,0}, {-0.17,0}}  )
		landing_path.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT", "NAVMODE"}	
		landing_path.controllers    = {{"opacity_using_parameter" , 0},
										{"parameter_in_range",1,3}
										}													
		AddElement_a(landing_path)	
		
		local mfd_tsd_Airdrome_name_txt           = CreateElement "ceStringPoly"
		mfd_tsd_Airdrome_name_txt.name            = create_guid_string()
		mfd_tsd_Airdrome_name_txt.material        = fonts["FONT_CYAN"]
		mfd_tsd_Airdrome_name_txt.init_pos        =  {0.03,0.03}
		mfd_tsd_Airdrome_name_txt.stringdefs      =  {0.004,0.001 }
		mfd_tsd_Airdrome_name_txt.alignment	      = "LeftCenter"
		mfd_tsd_Airdrome_name_txt.parent_element  = mfd_tsd_airdromes_base.name
		mfd_tsd_Airdrome_name_txt.element_params  = {  "SU30MFD"..(SU30MFDID).."BRIGHT",
													   "MFD"..SU30MFDID.."-Airdrome_txt_"..tostring(k).."_runway", 
													   element_params,  
													}
		mfd_tsd_Airdrome_name_txt.formats         = {"%02.0f"}
		mfd_tsd_Airdrome_name_txt.controllers     = {{"opacity_using_parameter", 0},
													 {"text_using_parameter"   ,1, 0}, 
													 {"rotate_using_parameter" ,2, - math.rad(1)},
													}
		AddElement_a(mfd_tsd_Airdrome_name_txt)
		
	end

	MFD_TSD_TCT_MAP			= CreateElement "ceSimple"
	MFD_TSD_TCT_MAP.init_pos	= {0,0}
	MFD_TSD_TCT_MAP.name		= create_guid_string()
	MFD_TSD_TCT_MAP.parent_element	= mfd_tsd_compass.name
	MFD_TSD_TCT_MAP.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TCT}
	MFD_TSD_TCT_MAP.controllers	    = {{"parameter_in_range" ,0,0.5,1.1}}
	AddElement_a(MFD_TSD_TCT_MAP)

	MFD_RADAR_ON 			= CreateElement "ceSimple"
	MFD_RADAR_ON.init_pos	= {0,0}
	MFD_RADAR_ON.name		= create_guid_string()
	MFD_RADAR_ON.element_params 	= {element_params}
	MFD_RADAR_ON.controllers		= {{"rotate_using_parameter" ,0, -math.rad(1)}} 		
	-- MFD_RADAR_ON.init_rot	= {90,0}
	MFD_RADAR_ON.parent_element = MFD_TSD_TCT_MAP.name
	-- MFD_RADAR_ON.element_params = {"RADARSTATE"}
	-- MFD_RADAR_ON.controllers    = {{"parameter_in_range" ,0,1}}
	AddElement_a(MFD_RADAR_ON)

	MaxThreats = 20
	local contact_scale = 0.1
	for i = 0,MaxThreats do
		
		dl_contact_pos 					= CreateElement "ceSimple"
		dl_contact_pos.init_pos			= {0, 0}
		dl_contact_pos.name				= create_guid_string()
		dl_contact_pos.parent_element	= MFD_RADAR_ON.name
		dl_contact_pos.controllers     	= {
												{"move_left_right_using_parameter"	,0,-contact_scale},
												{"move_up_down_using_parameter"		,1,-contact_scale},
												{"parameter_in_range"				,2,0.5,999999},
											  }
		dl_contact_pos.element_params  	= {	
												"CWS_DL_TARGET_"..i.."_X",
												"CWS_DL_TARGET_"..i.."_Y",
												"CWS_DL_TARGET_"..i.."_TYPE",
											  }
		AddElement_a(dl_contact_pos)	
		
		radar_DL_contact 					= CreateElement "ceSimple"
		radar_DL_contact.init_pos			= {0, 0}
		radar_DL_contact.name				= create_guid_string()
		radar_DL_contact.parent_element	= dl_contact_pos.name
		radar_DL_contact.controllers     	= {
											{"rotate_using_parameter" 			,0,  1},
										  }
		radar_DL_contact.element_params  	= {	
											"CWS_DL_TARGET_"..tostring(i).."_HEADING"
										  }
		AddElement_a(radar_DL_contact)
				
		unknown_DL_contact					= create_mfd_tex1( TSD_COMPASS, 864, 240, 895, 285)
		unknown_DL_contact.name				= create_guid_string()
		unknown_DL_contact.init_pos			= {0,0}
		unknown_DL_contact.parent_element	= radar_DL_contact.name
		unknown_DL_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CWS_DL_TARGET_"..i.."_TEAM",}
		unknown_DL_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 0},} 
		AddElement_a(unknown_DL_contact)

		hostil_DL_contact		   		   = create_mfd_tex1( TSD_COMPASS, 790, 240, 826, 285)
		hostil_DL_contact.name			   = create_guid_string()
		hostil_DL_contact.init_pos		   = {0,0}
		hostil_DL_contact.parent_element  = radar_DL_contact.name
		hostil_DL_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","CWS_DL_TARGET_"..i.."_TEAM",}
		hostil_DL_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 1},} 
		AddElement_a(hostil_DL_contact)

		friend_DL_contact		   			= create_mfd_tex1( TSD_COMPASS, 827, 240, 863, 285)
		friend_DL_contact.name			   = create_guid_string()
		friend_DL_contact.init_pos		   = {0,0}
		friend_DL_contact.parent_element  = radar_DL_contact.name
		friend_DL_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","CWS_DL_TARGET_"..i.."_TEAM",}
		friend_DL_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 2},} 
		AddElement_a(friend_DL_contact)
		
	end
	


	MaxThreats = 9
	for i = 0,MaxThreats do
		
		radar_contact_pos 					= CreateElement "ceSimple"
		radar_contact_pos.init_pos			= {0, 0}
		radar_contact_pos.name				= create_guid_string()
		radar_contact_pos.parent_element	= MFD_RADAR_ON.name
		radar_contact_pos.controllers     	= {
												{"move_left_right_using_parameter"	,0,-contact_scale},
												{"move_up_down_using_parameter"		,1,-contact_scale},
												{"parameter_in_range"				,2,0.5,999999},
											  }
		radar_contact_pos.element_params  	= {	
												"CWS_TARGET_"..i.."_X",
												"CWS_TARGET_"..i.."_Y",
												"CWS_TARGET_"..i.."_TYPE",
											  }
		AddElement_a(radar_contact_pos)	
		
		radar_contact 					= CreateElement "ceSimple"
		radar_contact.init_pos			= {0, 0}
		radar_contact.name				= create_guid_string()
		radar_contact.parent_element	= radar_contact_pos.name
		radar_contact.controllers     	= {
											{"rotate_using_parameter" 			,0,  1},
										  }
		radar_contact.element_params  	= {	
											"CWS_TARGET_"..tostring(i).."_HEADING"
										  }
		AddElement_a(radar_contact)
				
		unknown_contact					= create_mfd_tex1( TSD_COMPASS, 864, 288, 895, 332)
		unknown_contact.name			= create_guid_string()
		unknown_contact.init_pos		= {0,0}
		unknown_contact.parent_element	= radar_contact.name
		unknown_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT", "CWS_TARGET_"..i.."_TEAM",}
		unknown_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 0},} 
		AddElement_a(unknown_contact)

		hostil_contact		   		   = create_mfd_tex1( TSD_COMPASS, 790, 288, 826, 332)
		hostil_contact.name			   = create_guid_string()
		hostil_contact.init_pos		   = {0,0}
		hostil_contact.parent_element  = radar_contact.name
		hostil_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","CWS_TARGET_"..i.."_TEAM",}
		hostil_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 1},} 
		AddElement_a(hostil_contact)

		friend_contact		   = create_mfd_tex1( TSD_COMPASS, 827, 288, 863, 332)
		friend_contact.name			   = create_guid_string()
		friend_contact.init_pos		   = {0,0}
		friend_contact.parent_element  = radar_contact.name
		friend_contact.element_params  = {"SU30MFD"..(SU30MFDID).."BRIGHT","CWS_TARGET_"..i.."_TEAM",}
		friend_contact.controllers     = {{"opacity_using_parameter", 0},{"parameter_in_range", 1, 2},} 
		AddElement_a(friend_contact)
		
	end

	--********* RWR 
	-- contact_scale = 0.033 * scale
	-- for rwr_i = 1, 20 do
		-- if rwr_i  < 10 then
			-- rwr_id = "_0".. rwr_i .."_"
		-- else
			-- rwr_id = "_".. rwr_i .."_"
		-- end
	
		-- local MFD_TSD_TCT_RWR_BG			=  CreateElement "ceSimple"
		-- MFD_TSD_TCT_RWR_BG.name				= create_guid_string()
		-- MFD_TSD_TCT_RWR_BG.init_pos         = {0, 0}
		-- MFD_TSD_TCT_RWR_BG.parent_element	= MFD_TSD_TCT_MAP.name
		-- MFD_TSD_TCT_RWR_BG.element_params  	= {	
												-- "RWR_CONTACT"..rwr_id.."AZIMUTH",
												-- "RWR_CONTACT"..rwr_id.."POWER_SYN",
											  -- }											
		-- MFD_TSD_TCT_RWR_BG.controllers     	= { {"rotate_using_parameter"			,0,1},
												-- {"move_up_down_using_parameter"		,1,contact_scale},
												-- {"parameter_in_range"				,1,0.1,1.09},
											  -- } 
		-- AddElement_a(MFD_TSD_TCT_RWR_BG)

		-- local MFD_TSD_TCT_RWR				= create_mfd_tex1( TSD_COMPASS, 889, 52, 939, 110,7)
		-- MFD_TSD_TCT_RWR.name				= create_guid_string()
		-- MFD_TSD_TCT_RWR.init_pos            = {0,0}
		-- MFD_TSD_TCT_RWR.element_params  	= { "SU30MFD"..(SU30MFDID).."BRIGHT", element_params, "RWR_CONTACT"..rwr_id.."AZIMUTH" }
		-- MFD_TSD_TCT_RWR.controllers     	= {
											   -- {"opacity_using_parameter", 0},
											   -- {"rotate_using_parameter" , 2, -1},
											  -- }
		-- MFD_TSD_TCT_RWR.parent_element		= MFD_TSD_TCT_RWR_BG.name
		-- AddElement_a(MFD_TSD_TCT_RWR)		
	-- end
 
										  
--*************************

	MFD_TSD_ROUTE_MAP			= CreateElement "ceSimple"
	MFD_TSD_ROUTE_MAP.init_pos	= {0,0}
	MFD_TSD_ROUTE_MAP.name		= create_guid_string()
	MFD_TSD_ROUTE_MAP.parent_element= mfd_tsd_map_layers.name
	MFD_TSD_ROUTE_MAP.element_params  = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.FPL}
	MFD_TSD_ROUTE_MAP.controllers	  = {{"parameter_in_range" ,0,0.5,1.1}}
	AddElement_a(MFD_TSD_ROUTE_MAP)

 	local MFD_TSD_ROUTE_WP_LINE = create_line(0,0, 0, 0.005, MFD_TSD_ROUTE_MAP, "DYELLOW", {{0,0}, {0,0}}  )
	MFD_TSD_ROUTE_WP_LINE.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												"MFD"..SU30MFDID.."-CUR-WP-Y", 
												"MFD"..SU30MFDID.."-CUR-WP-X", 
												"DESTTYPE", 
											}	
	MFD_TSD_ROUTE_WP_LINE.controllers    = {{"opacity_using_parameter", 0},
											{"line_object_set_point_using_parameters", 0, 1, 2, 1 * scale, 1 * scale},
											{"parameter_in_range"      ,3, 1}
										  }													
	AddElement_a(MFD_TSD_ROUTE_WP_LINE)	
	
	for wp_i = 2, 100 do
		local MFD_TSD_ROUTE_WP_LINE = create_line(0,0, 0.3, 0.005, MFD_TSD_ROUTE_MAP, "MWHITE", {{0, 0.041}, {0,2}} )
		MFD_TSD_ROUTE_WP_LINE.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												  "MFD"..SU30MFDID.."-WP-"..tostring(wp_i).."YWP", 
												  "MFD"..SU30MFDID.."-WP-"..tostring(wp_i).."XWP", 
												  "MFD"..SU30MFDID.."-WP-"..tostring(wp_i - 1).."YWP", 
												  "MFD"..SU30MFDID.."-WP-"..tostring(wp_i - 1).."XWP", 												
												}	
		MFD_TSD_ROUTE_WP_LINE.controllers    = {{"opacity_using_parameter", 0},
												{"line_object_set_point_using_parameters", 0, 1, 2, 1* scale, 1* scale},
												{"line_object_set_point_using_parameters", 1, 3, 4, 1* scale, 1* scale}
											  }													
		AddElement_a(MFD_TSD_ROUTE_WP_LINE)	
	end


		
	for wp_i = 1, 100 do
		local MFD_TSD_ROUTE_WP_BG			 =  CreateElement "ceSimple"
		MFD_TSD_ROUTE_WP_BG.name			 = create_guid_string()
		MFD_TSD_ROUTE_WP_BG.init_pos         = {0, 0}
		MFD_TSD_ROUTE_WP_BG.parent_element	 = MFD_TSD_ROUTE_MAP.name
		MFD_TSD_ROUTE_WP_BG.element_params   = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												 "MFD"..SU30MFDID.."-WP-"..tostring(wp_i).."YWP", 
												 "MFD"..SU30MFDID.."-WP-"..tostring(wp_i).."XWP", 
												 "MFD"..SU30MFDID.."-WP-"..tostring(wp_i).."ID", 
												}
		MFD_TSD_ROUTE_WP_BG.controllers    = {{"opacity_using_parameter", 0},
											   {"move_left_right_using_parameter"	,1,  1 * scale},
											   {"move_up_down_using_parameter"		,2,  1 * scale},
											   {"parameter_in_range" 			    ,3,  0.5,100},
											}			
		AddElement_a(MFD_TSD_ROUTE_WP_BG)

		local MFD_TSD_ROUTE_WP			 = create_mfd_tex1( TSD_COMPASS, 951, 2, 1003, 54, 5)
		MFD_TSD_ROUTE_WP.name			 = create_guid_string()
		MFD_TSD_ROUTE_WP.init_pos        = {0, 0}
		MFD_TSD_ROUTE_WP.parent_element	 = MFD_TSD_ROUTE_WP_BG.name
		MFD_TSD_ROUTE_WP.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
											}
		MFD_TSD_ROUTE_WP.controllers    = {{"opacity_using_parameter", 0},
										  }			
		AddElement_a(MFD_TSD_ROUTE_WP)
		
		local MFD_TSD_ROUTE_WP_SEL			 = create_mfd_tex1( TSD_COMPASS, 789, 184, 839, 235, 5)
		MFD_TSD_ROUTE_WP_SEL.name			 = create_guid_string()
		MFD_TSD_ROUTE_WP_SEL.init_pos        = {0, 0}
		MFD_TSD_ROUTE_WP_SEL.parent_element	 = MFD_TSD_ROUTE_WP_BG.name
		MFD_TSD_ROUTE_WP_SEL.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												 "CURRENT-WP"
												}
		MFD_TSD_ROUTE_WP_SEL.controllers    = {{"opacity_using_parameter", 0},
												{"parameter_in_range"    ,1, wp_i}
											  }			
		AddElement_a(MFD_TSD_ROUTE_WP_SEL)	

		local MFD_TSD_ROUTE_WP_ID           = CreateElement "ceStringPoly"
		MFD_TSD_ROUTE_WP_ID.name            = create_guid_string()
		MFD_TSD_ROUTE_WP_ID.material        = fonts["FONT_CYAN"]
		MFD_TSD_ROUTE_WP_ID.init_pos        =  {0,0}
		MFD_TSD_ROUTE_WP_ID.stringdefs      =  {0.004,0.001 }
		MFD_TSD_ROUTE_WP_ID.alignment	     = "CenterCenter"
		MFD_TSD_ROUTE_WP_ID.parent_element  = MFD_TSD_ROUTE_WP_BG.name
		MFD_TSD_ROUTE_WP_ID.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												"MFD"..SU30MFDID.."-WP-"..tostring(wp_i).."ID", 
												element_params,  
											  }
		MFD_TSD_ROUTE_WP_ID.formats         = {"%01.0f"}
		MFD_TSD_ROUTE_WP_ID.controllers     = {{"opacity_using_parameter",0},
												 {"text_using_parameter"   ,1}, 
												 {"rotate_using_parameter" ,2, - math.rad(1)},
												}
		AddElement_a(MFD_TSD_ROUTE_WP_ID)
		
		local MFD_TSD_ROUTE_WP_SEL_ID           = Copy(MFD_TSD_ROUTE_WP_ID)
		MFD_TSD_ROUTE_WP_SEL_ID.material        = fonts["FONT_BLACK"]
		MFD_TSD_ROUTE_WP_SEL_ID.parent_element	= MFD_TSD_ROUTE_WP_SEL.name
		AddElement_a(MFD_TSD_ROUTE_WP_SEL_ID)

		local MFD_TSD_ROUTE_WP_SEL_FUEL           = Copy(MFD_TSD_ROUTE_WP_ID)
		MFD_TSD_ROUTE_WP_SEL_FUEL.material        = fonts["FONT_CYAN"]
		MFD_TSD_ROUTE_WP_SEL_FUEL.formats         = {"%01.1fT"}
		MFD_TSD_ROUTE_WP_SEL_FUEL.init_pos        = {-0.05, 0}
		MFD_TSD_ROUTE_WP_SEL_FUEL.alignment	      = "RightCenter"
		MFD_TSD_ROUTE_WP_SEL_FUEL.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT", "CURRENT-WP-FUEL",  "CURRENT-WP" }
		MFD_TSD_ROUTE_WP_SEL_FUEL.controllers     = {{"opacity_using_parameter" , 0},
													{"text_using_parameter"    ,1 },
													{"parameter_in_range"      ,2, wp_i}
												  }			
		MFD_TSD_ROUTE_WP_SEL_FUEL.parent_element	= MFD_TSD_ROUTE_WP_ID.name
		AddElement_a(MFD_TSD_ROUTE_WP_SEL_FUEL)
		
	end

	--*************** Mark MAP points
	MFD_TSD_MRK_MAP				= CreateElement "ceSimple"
	MFD_TSD_MRK_MAP.init_pos	= {0,0}
	MFD_TSD_MRK_MAP.name		= create_guid_string()
	MFD_TSD_MRK_MAP.parent_element = mfd_tsd_map_layers.name
	MFD_TSD_MRK_MAP.element_params = {"SU30MFD"..SU30MFDID.."S"..SUB_PAGE_ID.TCT}
	MFD_TSD_MRK_MAP.controllers	   = {{"parameter_in_range" ,0,0.5,1.1}}
	AddElement_a(MFD_TSD_MRK_MAP)

 	local MFD_TSD_ROUTE_WP_LINE = create_line(0,0, 0, 0.005, MFD_TSD_MRK_MAP, "DYELLOW", {{0,0}, {0,0}}  )
	MFD_TSD_ROUTE_WP_LINE.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
												"MFD"..SU30MFDID.."-CUR-WP-Y", 
												"MFD"..SU30MFDID.."-CUR-WP-X", 
												"DESTTYPE", 
											}	
	MFD_TSD_ROUTE_WP_LINE.controllers    = {{"opacity_using_parameter", 0},
											{"line_object_set_point_using_parameters", 0, 1, 2, 1 * scale, 1 * scale},
											{"parameter_in_range"      ,3, 2}
										  }													
	AddElement_a(MFD_TSD_ROUTE_WP_LINE)	
	
	for mrk_i = 1, 99 do
		local MFD_TSD_MRK_BG			= CreateElement "ceSimple"
		MFD_TSD_MRK_BG.name			 	= create_guid_string()
		MFD_TSD_MRK_BG.init_pos         = {0, 0}
		MFD_TSD_MRK_BG.parent_element	= MFD_TSD_MRK_MAP.name
		MFD_TSD_MRK_BG.element_params   = { "SU30MFD"..(SU30MFDID).."BRIGHT",
											"MFD"..SU30MFDID.."-MRKY"..tostring(mrk_i), 
											"MFD"..SU30MFDID.."-MRKX"..tostring(mrk_i)
											}
		MFD_TSD_MRK_BG.controllers    = {{"opacity_using_parameter", 0},
										   {"move_left_right_using_parameter"	,1,  1 * scale},
										   {"move_up_down_using_parameter"		,2,  1 * scale},
										   {"rotate_using_parameter" 			,3,  -1},
										}			
		AddElement_a(MFD_TSD_MRK_BG)
	 
		local MFD_TSD_MRK_PNT			 = create_mfd_tex1( TSD_COMPASS, 836, 2, 874, 36, 8)
		MFD_TSD_MRK_PNT.name			 = create_guid_string()
		MFD_TSD_MRK_PNT.init_pos        = {0, 0}
		MFD_TSD_MRK_PNT.parent_element	 = MFD_TSD_MRK_BG.name
		MFD_TSD_MRK_PNT.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT", element_params,"MFD"..SU30MFDID.."-VISMKR"..tostring(mrk_i) }
		MFD_TSD_MRK_PNT.controllers    = {{"opacity_using_parameter",0},
										  {"rotate_using_parameter" ,1, -math.rad(1)},
										  {"parameter_in_range" 	,2,0.5,1.1}
										  }			
		AddElement_a(MFD_TSD_MRK_PNT)

		local MFD_TSD_MRK_ID           = CreateElement "ceStringPoly"
		MFD_TSD_MRK_ID.name            = create_guid_string()
		MFD_TSD_MRK_ID.material        = fonts["FONT_CYAN"]
		MFD_TSD_MRK_ID.init_pos        =  {0.05,0}
		MFD_TSD_MRK_ID.stringdefs      =  {0.004,0.001 }
		MFD_TSD_MRK_ID.alignment	     = "LeftCenter"
		MFD_TSD_MRK_ID.parent_element  = MFD_TSD_MRK_PNT.name
		MFD_TSD_MRK_ID.element_params  = { "SU30MFD"..(SU30MFDID).."BRIGHT",
											"MFD"..SU30MFDID.."-IDMKR"..tostring(mrk_i), 
										  }
		MFD_TSD_MRK_ID.formats         = {"%01.0f"}
		MFD_TSD_MRK_ID.controllers     = {{"opacity_using_parameter",0},
										 {"text_using_parameter"    ,1}, 
										}
		AddElement_a(MFD_TSD_MRK_ID)
		
	end
	
  --***********************************************************
end

	return mfd_tsd_compass
end