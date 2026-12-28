dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")

MFD_OFF 			= CreateElement "ceSimple"
MFD_OFF.init_pos	= {0,0}
MFD_OFF.name		= create_guid_string()
MFD_OFF.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
MFD_OFF.controllers    = {{"parameter_compare_with_number",0, SUB_PAGE_ID.OFF}}
AddElement(MFD_OFF)

local mfd_test_page			 = create_mfd_tex1(MFD_TEST, 0, 0, 1024, 1024,5.1)
mfd_test_page.name			 = create_guid_string()
mfd_test_page.init_pos		 = {0,0}
mfd_test_page.parent_element = MFD_OFF.name
mfd_test_page.element_params = {"SU30MFD"..SU30MFDID.."BRIGHT"}
mfd_test_page.controllers	 = {{"opacity_using_parameter", 0}}
AddElement(mfd_test_page)

 