
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local G, FG = "SU34_YG", "SU34_F_YG"
local ROOT = su34_page_root(SUB_PAGE_ID.SU34TV)
su34_page_mark(ROOT, 6, G)

local LX, RX, DY = -0.87, 0.87, 0.03
for i, k in ipairs({"ТВ", "ТП", "Г1", "Г2", "КАИ", "ПДВ"}) do su34_stack(k, LX, SU34_KEY_SIDE[i + 1] + DY, ROOT, FG) end
su34_rect(LX, SU34_KEY_SIDE[2] + DY, 0.040, 0.075, 0.006, ROOT, G)
for i, k in pairs({[1] = "ТМС", [2] = "ПДЦ", [4] = "СТБ", [5] = "ТЧН", [6] = "МТБ", [7] = "СКН"}) do su34_stack(k, RX, SU34_KEY_SIDE[i] + DY, ROOT, FG) end

local BY = -0.935
su34_text("ВК", -0.75, BY, ROOT, "SU34_F_YEL", SU34_T_SMALL)
for i, k in ipairs({"АС", "РСП", "УДУ", "АЛО", "ПЦ"}) do su34_text(k, SU34_KEY_BOT[i], BY, ROOT, FG, SU34_T_SMALL) end
su34_rect(SU34_KEY_BOT[3], BY, 0.075, 0.035, 0.006, ROOT, G)
su34_rect(SU34_KEY_BOT[5], BY, 0.060, 0.035, 0.006, ROOT, G)

local GAP = 0.10
su34_seg(0, 0, {{-0.81, 0}, {-GAP, 0}}, 0.005, ROOT, "SU34_WHITE")
su34_seg(0, 0, {{GAP, 0}, {0.81, 0}}, 0.005, ROOT, "SU34_WHITE")
su34_seg(0, 0, {{0, 0.92}, {0, GAP}}, 0.005, ROOT, "SU34_WHITE")
su34_seg(0, 0, {{0, -GAP}, {0, -0.88}}, 0.005, ROOT, "SU34_WHITE")

local LAD_X, LAD_Y0, LAD_Y1 = -0.70, -0.45, 0.43
local marks = {"0", "4", "8", "12", "16", "20", "30", "40"}
local step = (LAD_Y1 - LAD_Y0) / (#marks - 1)
su34_seg(LAD_X, 0, {{0, LAD_Y0}, {0, LAD_Y1}}, 0.005, ROOT, G)
for i, m in ipairs(marks) do
	local y = LAD_Y0 + (i - 1) * step
	su34_seg(LAD_X, y, {{0, 0}, {-0.025, 0}}, 0.005, ROOT, G)
	if i < #marks then su34_seg(LAD_X, y + step / 2, {{0, 0}, {-0.013, 0}}, 0.005, ROOT, G) end
	su34_text(m, LAD_X - 0.035, y, ROOT, FG, SU34_T_SMALL, "RightCenter")
end

su34_ptext("SU34_CLOCK", "%s", 0.76, 0.79, ROOT, FG, SU34_T_SMALL, "RightCenter")
su34_night_dim(ROOT)
