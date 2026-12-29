
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_hsi_frame.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34HSI)
local rose, RR = su34_hsi_frame(ROOT, "HSI")
su34_page_mark(ROOT, 4)
local dct = su34_node(0, 0, ROOT, {"SU34_K_DCT"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_ptext("SU34_K_DCT_NAME", "DCT %s", 0.00, -0.845, dct, "SU34_F_CYAN", SU34_T_SMALL, "LeftCenter")

su34_text("WPT", 0.14, 0.80, ROOT, "SU34_F_YG", SU34_T_MED, "LeftCenter")
su34_ptext("SU34_WP_NUM", "%.0f", 0.31, 0.80, ROOT, "SU34_F_YG", SU34_T_MED, "LeftCenter")
local wpv = su34_node(0, 0, ROOT, {"SU34_WP_VIS"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_ptext("SU34_WP_NUM", "%.0f", 0.80, 0.82, wpv, "SU34_F_YG", SU34_T_BIG, "RightCenter")
su34_ptext("SU34_ETA_H", "%02.0f", 0.46, 0.72, wpv, "SU34_F_YG", SU34_T_MED, "CenterCenter")
su34_text(":", 0.52, 0.72, wpv, "SU34_F_YG", SU34_T_MED)
su34_ptext("SU34_ETA_M", "%02.0f", 0.59, 0.72, wpv, "SU34_F_YG", SU34_T_MED, "CenterCenter")
su34_text(":", 0.65, 0.72, wpv, "SU34_F_YG", SU34_T_MED)
su34_ptext("SU34_ETA_S", "%02.0f", 0.72, 0.72, wpv, "SU34_F_YG", SU34_T_MED, "CenterCenter")
su34_ptext("SU34_WP_DIST", "%.1f", 0.66, 0.63, wpv, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_text("km", 0.80, 0.63, wpv, "SU34_F_YG", SU34_T_SMALL, "RightCenter")

su34_text("OFF", -0.80, -0.62, ROOT, "SU34_F_YG", SU34_T_MED, "LeftCenter")
su34_ptext("SU34_WIND_DIR", "%.0f", -0.66, -0.70, ROOT, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_deg(-0.64, -0.68, ROOT)
su34_ptext("SU34_WIND_SPD", "%.0f", -0.66, -0.78, ROOT, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_text("m/s", -0.62, -0.78, ROOT, "SU34_F_YG", SU34_T_SMALL, "CenterCenter")

su34_text("GPS", 0.80, -0.62, ROOT, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_ptext("SU34_BCN_BRG", "%.0f", 0.76, -0.70, ROOT, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_deg(0.78, -0.68, ROOT)
su34_ptext("SU34_BCN_DIST", "%.0f", 0.72, -0.78, ROOT, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_text("km", 0.80, -0.78, ROOT, "SU34_F_YG", SU34_T_SMALL, "RightCenter")
su34_text("BCN", 0.44, -0.76, ROOT, "SU34_F_YG", SU34_T_MED)

for k = 1, 10 do
	local n = su34_mnode(rose, "SU34_A"..k.."_X", "SU34_A"..k.."_Y", "SU34_A"..k.."_V")
	su34_ring(0, 0, 0.035, 0.005, n, "SU34_WHITE")
	local rw = su34_node(0, 0, n, {"SU34_A"..k.."_RWY"}, {{"rotate_using_parameter", 0, 1}})
	su34_seg(0, 0, {{0, -0.06}, {0, 0.06}}, 0.008, rw, "SU34_WHITE")
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = fonts["SU34_F_CYAN"]
	t.init_pos = {0.05, 0.045}
	t.stringdefs = SU34_T_SMALL
	t.alignment = "LeftCenter"
	t.formats = {"%s"}
	t.element_params = {SU34_BRT, "SU34_A"..k.."_NAME"}
	t.controllers = {{"opacity_using_parameter", 0}, {"text_using_parameter", 1, 0}}
	t.parent_element = n.name
	AddElement(t)
end

for k = 1, 19 do
	su34_dyn_line("SU34_LG"..k.."_X1", "SU34_LG"..k.."_Y1", "SU34_LG"..k.."_X2", "SU34_LG"..k.."_Y2", "SU34_LG"..k.."_V", 0.006, rose, "SU34_CYAN")
end
do
	local l = CreateElement "ceSimpleLineObject"
	l.name = create_guid_string()
	l.material = materials["SU34_YEL"]
	l.width = 0.006
	l.vertices = {{0, 0}, {0, 0}}
	l.init_pos = {0, 0}
	l.parent_element = rose.name
	l.element_params = {"SU34_CW_X", "SU34_CW_Y", "SU34_CW_V"}
	l.controllers = {{"line_object_set_point_using_parameters", 1, 0, 1, SU34_U, SU34_U}, {"parameter_in_range", 2, 0.9, 1.1}}
	AddElement(l)
end

for k = 1, 20 do
	local n = su34_mnode(rose, "SU34_R"..k.."_X", "SU34_R"..k.."_Y", "SU34_R"..k.."_V")
	su34_dot(0, 0, 0.036, n, "SU34_BLACK")
	su34_ring(0, 0, 0.036, 0.007, n, "SU34_CYAN")
	local cur = su34_node(0, 0, n, {"SU34_R"..k.."_CUR"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	su34_ring(0, 0, 0.056, 0.006, cur, "SU34_CYAN")
	su34_ptext("SU34_R"..k.."_N", "%.0f", 0, 0, n, "SU34_F_WHITE", SU34_T_SMALL)
end

local lk = su34_node(0, 0, ROOT, {"SU34_RWR_LOCK"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_text("LOCK", -0.80, 0.58, lk, "SU34_F_RED", SU34_T_MED, "LeftCenter")
local ln = su34_node(0, 0, ROOT, {"SU34_RWR_LAUNCH"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_text("LAUNCH", 0.80, 0.52, ln, "SU34_F_RED", SU34_T_MED, "RightCenter")

for k = 1, 20 do
	local base = su34_node(0, 0, rose, {"SU34_TH"..k.."_AZ", "SU34_TH"..k.."_V"},
		{{"rotate_using_parameter", 0, 1}, {"parameter_in_range", 1, 0.9, 1.1}})
	local pos = su34_node(0, 0, base, {"SU34_TH"..k.."_R"}, {{"move_up_down_using_parameter", 0, SU34_U}})
	local up = su34_node(0, 0, pos, {"SU34_TH"..k.."_AZ", "SU34_TH"..k.."_BL"},
		{{"rotate_using_parameter", 0, -1}, {"parameter_in_range", 1, 0.9, 1.1}})
	for _, colour in ipairs({{"SU34_YEL", "SU34_F_YEL", 0.9, 1.1}, {"SU34_RED", "SU34_F_RED", 1.9, 3.1}}) do
		local cnode = su34_node(0, 0, up, {"SU34_TH"..k.."_SIG"}, {{"parameter_in_range", 0, colour[3], colour[4]}})
		local nn = su34_node(0, 0, cnode, {"SU34_TH"..k.."_ISNUM"}, {{"parameter_in_range", 0, 0.9, 1.1}})
		su34_ptext("SU34_TH"..k.."_NUM", "%.0f", 0, 0, nn, colour[2], SU34_T_MED)
		local sn = su34_node(0, 0, cnode, {"SU34_TH"..k.."_ISNUM"}, {{"parameter_in_range", 0, 0.1, 0.5}})
		local t = CreateElement "ceStringPoly"
		t.name = create_guid_string()
		t.material = fonts[colour[2]]
		t.init_pos = {0, 0}
		t.stringdefs = SU34_T_MED
		t.alignment = "CenterCenter"
		t.formats = {"%s"}
		t.element_params = {SU34_BRT, "SU34_TH"..k.."_SYM"}
		t.controllers = {{"opacity_using_parameter", 0}, {"text_using_parameter", 1, 0}}
		t.parent_element = sn.name
		AddElement(t)
	end
	local pr = su34_node(0, 0, up, {"SU34_TH"..k.."_PRI"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	su34_seg(0, 0, {{0, 0.065}, {0.065, 0}, {0, -0.065}, {-0.065, 0}, {0, 0.065}}, 0.006, pr, "SU34_YG")
	local lr = su34_node(0, 0, up, {"SU34_TH"..k.."_SIG"}, {{"parameter_in_range", 0, 1.9, 3.1}})
	su34_ring(0, 0, 0.075, 0.007, lr, "SU34_RED")
end

su34_own_jet(rose)

su34_night_dim(ROOT)
