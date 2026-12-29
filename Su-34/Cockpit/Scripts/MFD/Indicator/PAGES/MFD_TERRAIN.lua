dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
  
 
MFD_TERRAIN_OFF 			= CreateElement "ceSimple"
MFD_TERRAIN_OFF.init_pos	= {0.06,-0.05}
MFD_TERRAIN_OFF.name		= create_guid_string()
MFD_TERRAIN_OFF.element_params = {"SU30MFD"..SU30MFDID.."MODE", "TRDRPOWER_STATE"}
-- MFD_TERRAIN_OFF.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.RWR}, {"parameter_compare_with_number",1, 0}}
-- AddElement(MFD_TERRAIN_OFF)

-- AddElement(add_text( getLocale("Terrain Radar\n Standby")  , 0,0 , MFD_TERRAIN_OFF))

MFD_TERRAIN 			= CreateElement "ceSimple"
MFD_TERRAIN.init_pos	= {0.06,-0.05}
MFD_TERRAIN.name		= create_guid_string()
MFD_TERRAIN.element_params = {"SU30MFD"..SU30MFDID.."MODE", "TRDRPOWER_STATE"}
-- MFD_TERRAIN.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.RWR}, {"parameter_compare_with_number",1, 1}}
AddElement(MFD_TERRAIN)

mfd_TERRAIN_terrain_map 				= CreateElement "ceSimple"
mfd_TERRAIN_terrain_map.name			= create_guid_string()
mfd_TERRAIN_terrain_map.parent_element	= MFD_TERRAIN.name
mfd_TERRAIN_terrain_map.init_pos		= {0,0}
AddElement(mfd_TERRAIN_terrain_map)	
----------------------------------------------------------------------------

local x_size = 0.1
local y_size = 0.1
local wmul = 0.88 

-- Initial Conditions
local x_resolution = 5/1024  
local z_resolution = 5/1024  
local x_scale = 1024/1000      
local z_scale = 1024/1000    

for trdr_ptn_y=0,y_resolution do
    for trdr_ptn_x=0,x_resolution do
        local radar_cursor			 = create_mfd_tex1(TRDR_POINT, 0, 0, 5, 5)
        radar_cursor.name			 = create_guid_string()
        radar_cursor.init_pos		 = {trdr_ptn_x, trdr_ptn_y} 
        radar_cursor.parent_element  = mfd_TERRAIN_terrain_map.name
        radar_cursor.controllers     = {
                                        {"move_up_down_using_parameter"		,0, ud_scale},
                                        {"move_left_right_using_parameter"	,1, lr_scale},
                                        {"opacity_using_parameter"          ,2}	
                                    } 
        radar_cursor.element_params  = {	
                                        "TRDR_X"..i,
                                        "TRDR_Y"..i,
                                        "SU30MFD"..(SU30MFDID).."BRIGHT",
                                    }
        AddElementClip2(radar_cursor)
    end	
end

----------------------------------------------------------------------------
AddMenuOption(0, SUB_PAGE_NAME[SUB_PAGE_ID.VSD] , MFD_TERRAIN, SUB_PAGE_ID.VSD)
AddMenuOption(1, SUB_PAGE_NAME[SUB_PAGE_ID.TSD] , MFD_TERRAIN, SUB_PAGE_ID.TSD)
AddMenuOption(2, SUB_PAGE_NAME[SUB_PAGE_ID.RWR] , MFD_TERRAIN, SUB_PAGE_ID.RWR)
AddMenuOption(3, SUB_PAGE_NAME[SUB_PAGE_ID.MFWS], MFD_TERRAIN, SUB_PAGE_ID.MFWS)
AddMenuOption(4, SUB_PAGE_NAME[SUB_PAGE_ID.MASD], MFD_TERRAIN, SUB_PAGE_ID.MASD)
AddMenuOption(22, SUB_PAGE_NAME[SUB_PAGE_ID.HUD] , MFD_TERRAIN, SUB_PAGE_ID.HUD)
 
