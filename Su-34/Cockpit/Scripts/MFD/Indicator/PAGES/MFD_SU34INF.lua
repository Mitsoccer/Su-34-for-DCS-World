
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_hsi_frame.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34INF)
local T_S = SU34_T_SMALL

su34_rect(0, 0, 0.86, 0.88, 0.006, ROOT, "SU34_YG")
su34_softkeys(ROOT, 5, false, {"МРШ", "ППМ", "АЭР"})
su34_page_mark(ROOT, 4, "SU34_YG")
for t = 1, 2 do
	local sel = su34_node(0, 0, ROOT, {"SU34_INF_TAB"}, {{"parameter_in_range", 0, t - 0.1, t + 0.1}})
	su34_rect(SU34_KEY_BOT[t + 1], -0.94, 0.075, 0.035, 0.005, sel, "SU34_YG")
end

local NUM_X, NAME_X, LAT_X, LON_X = -0.62, -0.55, -0.08, 0.32
local Y0, DY = 0.66, 0.105

su34_text("№", NUM_X, 0.78, ROOT, "SU34_F_YG", T_S, "RightCenter")
su34_text("ИМЯ", NAME_X, 0.78, ROOT, "SU34_F_YG", T_S, "LeftCenter")
su34_text("ШИР", LAT_X, 0.78, ROOT, "SU34_F_YG", T_S, "LeftCenter")
su34_text("ДОЛ", LON_X, 0.78, ROOT, "SU34_F_YG", T_S, "LeftCenter")

for k = 1, 12 do
	local row = su34_node(0, Y0 - (k - 1) * DY, ROOT, {"SU34_INF"..k.."_V"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	for c = 0, 1 do
		local layer = su34_node(0, 0, row, {"SU34_INF"..k.."_CUR"}, {{"parameter_in_range", 0, c - 0.1, c + 0.1}})
		local font = (c == 1) and "SU34_F_CYAN" or "SU34_F_YG"
		su34_ptext("SU34_INF"..k.."_NUM", "%.0f", NUM_X, 0, layer, font, T_S, "RightCenter")
		su34_ptext("SU34_INF"..k.."_NAME", "%s", NAME_X, 0, layer, font, T_S, "LeftCenter")
		su34_ptext("SU34_INF"..k.."_LAT", "%s", LAT_X, 0, layer, font, T_S, "LeftCenter")
		su34_ptext("SU34_INF"..k.."_LON", "%s", LON_X, 0, layer, font, T_S, "LeftCenter")
	end
end

su34_night_dim(ROOT)
