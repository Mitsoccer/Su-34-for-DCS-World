
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_hsi_frame.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34RWR)
local rose, RR = su34_hsi_frame(ROOT, "EW")
su34_page_mark(ROOT, 5)

su34_ptext("SU34_ALT", "%.0f", 0.80, 0.80, ROOT, "SU34_F_YG", SU34_T_BIG, "RightCenter")
local rv = su34_node(0, 0, ROOT, {"SU34_RALT_VIS"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_ptext("SU34_RALT", "%.0f", 0.74, 0.71, rv, "SU34_F_YG", SU34_T_MED, "RightCenter")
su34_text("R", 0.78, 0.71, rv, "SU34_F_YG", SU34_T_MED)
su34_text("EW", 0.24, 0.80, ROOT, "SU34_F_YG", SU34_T_MED)

local lk = su34_node(0, 0, ROOT, {"SU34_RWR_LOCK"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_text("LOCK", -0.30, 0.66, lk, "SU34_F_RED", SU34_T_BIG)
local ln = su34_node(0, 0, ROOT, {"SU34_RWR_LAUNCH"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_text("LAUNCH", 0.30, 0.66, ln, "SU34_F_RED", SU34_T_BIG)

-- Khibiny jammer state and number of emitters
su34_text("L175V", -0.80, -0.66, ROOT, "SU34_F_YG", SU34_T_SMALL, "LeftCenter")
local eo = su34_node(0, 0, ROOT, {"SU34_K_ECM"}, {{"parameter_in_range", 0, -0.1, 0.1}})
su34_text("STBY", -0.80, -0.74, eo, "SU34_F_YG", SU34_T_MED, "LeftCenter")
local en = su34_node(0, 0, ROOT, {"SU34_K_ECM"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_text("JAM", -0.80, -0.74, en, "SU34_F_YEL", SU34_T_MED, "LeftCenter")
su34_text("EMITTERS", 0.80, -0.66, ROOT, "SU34_F_YG", SU34_T_SMALL, "RightCenter")
su34_ptext("SU34_EW_N", "%.0f", 0.80, -0.74, ROOT, "SU34_F_YG", SU34_T_MED, "RightCenter")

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

-- dispenser: counters, program and mode, as on the Su-30 CMDS panel. The counters blink while a program runs.
local bl = su34_node(0, 0, ROOT, {"SU34_CM_BLINK"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_ptext("SU34_CM_FL", "FL %03.0f", -0.80, 0.61, bl, "SU34_F_YG", SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_CM_CF", "CF %03.0f", -0.80, 0.54, bl, "SU34_F_YG", SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_CM_PRG", "PRG-%.0f", 0.80, 0.61, ROOT, "SU34_F_YG", SU34_T_SMALL, "RightCenter")
for m, t in ipairs({"OFF", "STBY", "MAN", "SEMI", "AUTO"}) do
	local n = su34_node(0, 0, ROOT, {"SU34_CM_MODE"}, {{"parameter_in_range", 0, m - 0.1, m + 0.1}})
	su34_text(t, 0.80, 0.54, n, (m >= 3) and "SU34_F_WHITE" or "SU34_F_YG", SU34_T_SMALL, "RightCenter")
end

su34_own_jet(rose)

su34_night_dim(ROOT)
