
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

if materials["SU34_JET"]  == nil then materials["SU34_JET"]  = MakeMaterial(nil, {95, 200, 215, 255}) end

local ROOT = su34_page_root(SUB_PAGE_ID.SU34SYS)
local TAB = "SU34_SYS_TAB"..SU30MFDID          -- every display keeps its own tab
local W, G, FW, FG = "SU34_WHITE", "SU34_YG", "SU34_F_WHITE", "SU34_F_YG"
local SUB = {0.0042, 0.0011, 0, 0}

local function pill(x, y, hw, hh, parent, mat)
	local v, idx = {{0, 0}}, {}
	local n = 0
	for i = 0, 12 do
		local a = math.pi * i / 12
		v[#v + 1] = {hw * math.cos(a), hh - hw + hw * math.sin(a)}
	end
	for i = 12, 24 do
		local a = math.pi * i / 12
		v[#v + 1] = {hw * math.cos(a), -(hh - hw) + hw * math.sin(a)}
	end
	for i = 2, #v - 1 do idx[#idx + 1] = 0 idx[#idx + 1] = i - 1 idx[#idx + 1] = i end
	idx[#idx + 1] = 0 idx[#idx + 1] = #v - 1 idx[#idx + 1] = 1
	return su34_fill(v, idx, parent, mat, nil, x, y)
end

su34_seg(0, 0.47, {{-0.63, 0}, {0.63, 0}}, 0.008, ROOT, W)
su34_seg(0, -0.815, {{-0.72, 0}, {0.72, 0}}, 0.008, ROOT, W)
su34_page_mark(ROOT, 3)

local TX, HW = -0.33, 0.09
local function ty(v)
	if v < 80 then return -0.034 + (v - 80) * 0.0089 end
	if v <= 100 then return -0.034 + (v - 80) * 0.0136 end
	return 0.238 + (v - 100) * 0.0189
end
local FL = 0.055
local function fx(v)
	if v >= 80 then return 0 end
	local t = (80 - v) / 20
	return FL * t * t
end
for side = -1, 1, 2 do
	for v = 100, 109.5, 1.0 do
		su34_seg(TX + side * HW, 0, {{0, ty(v)}, {0, ty(v + 0.55)}}, 0.007, ROOT, W)
	end
	su34_seg(TX + side * HW, ty(110), {{0, 0}, {-side * 0.034, 0}}, 0.008, ROOT, W)
	su34_seg(TX + side * HW, ty(105), {{0, 0}, {-side * 0.018, 0}}, 0.006, ROOT, W)
	local pts = {}
	for v = 100, 60, -2 do pts[#pts + 1] = {TX + side * (HW + fx(v)), ty(v)} end
	su34_seg(0, 0, pts, 0.008, ROOT, W)
	for v = 60, 95, 5 do
		local major = (v % 10 == 0)
		local len = major and 0.034 or 0.020
		local x0 = TX + side * (HW + fx(v))
		su34_seg(x0, ty(v), {{0, 0}, {-side * (len + ((v == 60) and 0.02 or 0)), 0}}, 0.006, ROOT, W)
	end
	su34_seg(TX + side * HW, ty(100), {{0, 0}, {-side * 0.034, 0}}, 0.006, ROOT, W)
end
for _, v in ipairs({100, 90, 80, 70, 60}) do
	su34_text(string.format("%d", v), TX - 0.004, ty(v), ROOT, FW, SU34_T_MED)
end
local pl = su34_node(TX - HW - 0.012, ty(60), ROOT, {"SU34_RPM_L_Y"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, 0}, {-0.028, 0.024}, {-0.072, 0.024}, {-0.072, -0.024}, {-0.028, -0.024}, {0, 0}}, 0.006, pl, W)
local pr = su34_node(TX + HW + 0.010, ty(60), ROOT, {"SU34_RPM_R_Y"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, 0}, {0.028, 0.024}, {0.072, 0.024}, {0.072, -0.024}, {0.028, -0.024}, {0, 0}}, 0.006, pr, W)

local function n2box(x, y, param)
	su34_rect(x, y, 0.068, 0.040, 0.007, ROOT, W)
	su34_ptext(param, "%.0f", x, y, ROOT, FW, SU34_T_MED)
	su34_text("n", x - 0.006, y - 0.090, ROOT, FW, SU34_T_SMALL)
	su34_text("2", x + 0.014, y - 0.106, ROOT, FW, SUB)
end
n2box(-0.63, 0.10, "SU34_RPM_L")
n2box(-0.03, 0.10, "SU34_RPM_R")

local VPS = su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, 4.9, 5.1}})

local JX, JY = 0.47, 0.025
local jet = su34_node(JX, JY, VPS)
local half_up = {{-0.35, 0}, {-0.22, 0.040}, {-0.118, 0.076}, {-0.103, 0.102}, {-0.082, 0.136},
                 {-0.052, 0.160}, {-0.018, 0.172}}
local half_lo = {{-0.018, 0.001}, {-0.040, 0.001}, {-0.050, -0.034}, {-0.112, -0.034},
                 {-0.130, -0.007}, {-0.35, 0}}
local outline = {}
for _, p in ipairs(half_up) do outline[#outline + 1] = p end
for i = #half_up, 1, -1 do outline[#outline + 1] = {-half_up[i][1], half_up[i][2]} end
for i = #half_lo, 1, -1 do outline[#outline + 1] = {-half_lo[i][1], half_lo[i][2]} end
for _, p in ipairs(half_lo) do outline[#outline + 1] = p end
su34_seg(0, 0, outline, 0.009, jet, "SU34_JET")

local el = su34_node(JX - 0.23, JY - 0.052, VPS, {"SU34_FLAP_L"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_box_fill(0, 0, 0.078, 0.021, el, G)
local er = su34_node(JX + 0.23, JY - 0.052, VPS, {"SU34_FLAP_R"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_box_fill(0, 0, 0.078, 0.021, er, G)

local function leg(x, y, param)
	local mv = su34_node(x, y, VPS, {param}, {{"parameter_in_range", 0, 0.9, 1.1}})
	pill(0, 0, 0.018, 0.038, mv, "SU34_YEL")
	local dn = su34_node(x, y, VPS, {param}, {{"parameter_in_range", 0, 1.9, 2.1}})
	pill(0, 0, 0.018, 0.038, dn, G)
end
leg(JX, JY - 0.120, "SU34_GEAR_N")
leg(JX - 0.090, JY - 0.235, "SU34_GEAR_L")
leg(JX + 0.090, JY - 0.235, "SU34_GEAR_R")

local function brake_box(x, y, param)
	su34_rect(x, y, 0.082, 0.052, 0.007, VPS, G)
	local on = su34_node(x, y, VPS, {param}, {{"parameter_in_range", 0, 0.5, 1.5}})
	su34_box_fill(0, 0, 0.070, 0.040, on, G)
end
brake_box(JX - 0.225, -0.325, "SU34_WBRK_L")
brake_box(JX + 0.225, -0.325, "SU34_WBRK_R")
su34_text("P", JX - 0.075, -0.465, VPS, FG, SU34_T_MED, "LeftCenter")
su34_text("brk", JX - 0.037, -0.472, VPS, FG, SU34_T_SMALL, "LeftCenter")

for _, c in ipairs({{"SU34_HYD_G", {120, 205, 40, 255}}, {"SU34_HYD_Y", {235, 185, 30, 255}}, {"SU34_HYD_R", {205, 35, 30, 255}}}) do
	if materials[c[1]] == nil then materials[c[1]] = MakeMaterial(nil, c[2]) end
end
local HYD = su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, 3.9, 4.1}})
local HX, HB = 0.46, -0.22
su34_text("HYD", HX, 0.42, HYD, FW, SU34_T_MED)
su34_box_fill(HX, 0.22, 0.085, 0.09, HYD, "SU34_HYD_G")
su34_fill({{-0.085, 0.13}, {0.085, 0.13}, {0.012, -0.06}, {-0.012, -0.06}}, {0, 1, 2, 0, 2, 3}, HYD, "SU34_HYD_Y", nil, HX, 0)
su34_box_fill(HX, -0.14, 0.012, 0.08, HYD, "SU34_HYD_R")
local h1 = su34_node(HX - 0.090, HB, HYD, {"SU34_HYD1"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, 0}, {-0.028, 0.024}, {-0.072, 0.024}, {-0.072, -0.024}, {-0.028, -0.024}, {0, 0}}, 0.006, h1, W)
su34_text("1", -0.100, 0.0, h1, FW, SU34_T_MED)
local h2 = su34_node(HX + 0.090, HB, HYD, {"SU34_HYD2"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, 0}, {0.028, 0.024}, {0.072, 0.024}, {0.072, -0.024}, {0.028, -0.024}, {0, 0}}, 0.006, h2, W)
su34_text("2", 0.100, 0.0, h2, FW, SU34_T_MED)

local DZP = su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, 1.9, 2.1}})
local SX, SY, SL = 0.19, 0.0, 0.55
local side = {{0, 0}, {0.08, 0.03}, {0.18, 0.05}, {0.25, 0.08}, {0.33, 0.06}, {0.75, 0.06}, {0.88, 0.20},
              {0.95, 0.20}, {0.97, 0.06}, {1.0, 0.03}, {1.0, -0.02}, {0.85, -0.04}, {0.40, -0.05},
              {0.32, -0.02}, {0.12, -0.02}, {0, 0}}
for i, p in ipairs(side) do side[i] = {p[1] * SL, p[2] * SL} end
su34_seg(SX, SY, side, 0.008, DZP, "SU34_JET")
local probe = su34_node(SX, SY, DZP, {"SU34_PROBE"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_seg(0, 0, {{0.20 * SL, 0.06 * SL}, {0.12 * SL, 0.12 * SL}, {0.02 * SL, 0.12 * SL}}, 0.008, probe, G)
local pin = su34_node(0, 0, DZP, {"SU34_PROBE"}, {{"parameter_in_range", 0, -0.5, 0.5}})
su34_text("PROBE NOT EXTENDED", 0.05, 0.56, pin, FW, SU34_T_SMALL)
su34_text("PROBE EXTENDED", 0.05 - SX, 0.56 - SY, probe, FG, SU34_T_SMALL)

local TOP = su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, 0.9, 1.1}})
local FY0, FK = -0.584, 0.073
local PXL, TXL = 0.395, 0.59
local function scale(x, v0, v1, base, dir)
	local function y(v) return base + (v - v0) * FK end
	su34_seg(x, 0, {{0, y(v0)}, {0, y(v1)}}, 0.006, TOP, W)
	for v = v0, v1, 0.5 do
		local major = (v % 2 == 0)
		su34_seg(x, y(v), {{0, 0}, {dir * (major and 0.022 or 0.012), 0}}, 0.005, TOP, W)
		if major then su34_text(string.format("%d", v), x + dir * 0.045, y(v), TOP, FW, SU34_T_SMALL) end
	end
end
scale(PXL, 0, 12, FY0, -1)
scale(TXL, 0, 12, FY0, 1)
scale(0.195, 12, 20, FY0 + 0.049, -1)
su34_text("P", PXL + 0.035, FY0 + 12 * FK, TOP, FW, SU34_T_SMALL)
su34_text("T", TXL - 0.035, FY0 + 12 * FK, TOP, FW, SU34_T_SMALL)
su34_text("P", 0.225, FY0 + 0.049 + 8 * FK + 0.03, TOP, FW, SU34_T_SMALL)
local function bar(param, x0, x1)
	for k = 1, 48 do
		local n = su34_node(0, 0, TOP, {param}, {{"parameter_in_range", 0, (k - 0.5) * 0.25, 99}})
		su34_box_fill((x0 + x1) / 2, FY0 + (k - 0.5) * 0.25 * FK, (x1 - x0) / 2, 0.25 * FK / 2 + 0.001, n, G)
	end
end
bar("SU34_FUEL_P", PXL + 0.004, PXL + 0.028)
bar("SU34_FUEL_T", TXL - 0.032, TXL - 0.004)
local function valbox(x, param)
	su34_rect(x, 0.39, 0.065, 0.033, 0.006, TOP, W)
	su34_ptext(param, "%.1f", x, 0.39, TOP, FW, SU34_T_SMALL)
end
valbox(PXL, "SU34_FUEL_P")
valbox(TXL + 0.03, "SU34_FUEL_T")
local BXC, BHW = 0.4875, 0.0575
for i, t in ipairs({{"6", "SU34_TANK6"}, {"3", "SU34_TANKS"}, {"1", "SU34_TANKS"}, {"4", "SU34_TANKS"}}) do
	local y = -0.07 - (i - 1) * 0.11
	su34_rect(BXC, y, BHW, 0.035, 0.005, TOP, G)
	local w = (2 * BHW - 0.012) / 8
	for s8 = 1, 8 do
		local n = su34_node(0, 0, TOP, {t[2]}, {{"parameter_in_range", 0, (s8 - 0.5) / 8, 9}})
		su34_box_fill(BXC - BHW + 0.006 + (s8 - 0.5) * w, y, w / 2 + 0.001, 0.028, n, G)
	end
	su34_text(t[1], BXC, y, TOP, FW, SU34_T_SMALL)
end
su34_seg(0, 0, {{0.04, 0.36}, {0.30, 0.36}}, 0.005, TOP, W)
do
	local v = {}
	for i = 0, 16 do local a = math.pi * i / 16 v[#v + 1] = {0.045 * math.cos(a), 0.045 * math.sin(a)} end
	su34_seg(0.16, 0.36, v, 0.005, TOP, W)
end
for _, x in ipairs({0.075, 0.165, 0.255}) do su34_ring(x, 0.285, 0.037, 0.005, TOP, W) end

local TOP2 = su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, 5.9, 6.1}})
local CX, CB, CH = 0.30, -0.40, 0.72
su34_text("FUEL", 0.46, 0.40, TOP2, FW, SU34_T_MED)
su34_box_fill(CX, CB + 0.05 * CH, 0.04, 0.05 * CH, TOP2, "SU34_HYD_R")
su34_box_fill(CX, CB + 0.175 * CH, 0.04, 0.075 * CH, TOP2, "SU34_HYD_Y")
su34_box_fill(CX, CB + 0.625 * CH, 0.04, 0.375 * CH, TOP2, "SU34_HYD_G")
for _, v in ipairs({0, 25, 50, 75, 100}) do
	local y = CB + v / 100 * CH
	su34_seg(CX + 0.04, y, {{0, 0}, {0.025, 0}}, 0.006, TOP2, W)
	su34_text(string.format("%d", v), CX + 0.075, y, TOP2, FW, SU34_T_SMALL, "LeftCenter")
end
local fp = su34_node(CX - 0.045, CB, TOP2, {"SU34_FUEL_Y"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, 0}, {-0.028, 0.024}, {-0.072, 0.024}, {-0.072, -0.024}, {-0.028, -0.024}, {0, 0}}, 0.006, fp, W)
su34_text("%", CX + 0.18, CB + CH, TOP2, FW, SU34_T_SMALL, "LeftCenter")

local QX = 0.52
su34_text("Q", QX, 0.22, TOP2, FW, SU34_T_MED, "LeftCenter")
su34_text("L", QX + 0.072, 0.198, TOP2, FW, SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_FF_L", "%.0f", QX + 0.30, 0.22, TOP2, FW, SU34_T_MED, "RightCenter")
su34_text("Q", QX, 0.12, TOP2, FW, SU34_T_MED, "LeftCenter")
su34_text("R", QX + 0.072, 0.098, TOP2, FW, SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_FF_R", "%.0f", QX + 0.30, 0.12, TOP2, FW, SU34_T_MED, "RightCenter")
su34_text("kg/min", QX + 0.12, 0.03, TOP2, FW, SU34_T_SMALL, "LeftCenter")
su34_text("T", QX, -0.10, TOP2, FW, SU34_T_MED, "LeftCenter")
su34_text("rem", QX + 0.072, -0.122, TOP2, FW, SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_FUEL_MIN", "%.0f", QX + 0.21, -0.20, TOP2, FW, SU34_T_MED, "RightCenter")
su34_text("min", QX + 0.23, -0.205, TOP2, FW, SU34_T_SMALL, "LeftCenter")

local OTH = su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, 1.5, 9}})
su34_seg(0, 0, {{0.125, -0.815}, {0.125, -0.535}, {0.76, -0.535}}, 0.008, OTH, W)
su34_seg(0, 0, {{0.125, -0.815}, {0.125, -0.625}, {0.76, -0.625}}, 0.008, TOP, W)
su34_text("G", 0.155, -0.595, OTH, FW, SU34_T_MED, "LeftCenter")
su34_text("f", 0.225, -0.617, OTH, FW, SU34_T_SMALL, "LeftCenter")
su34_text("=", 0.40, -0.595, OTH, FW, SU34_T_MED)
su34_ptext("SU34_FUEL_T", "%.1f", 0.575, -0.595, OTH, FW, SU34_T_MED, "RightCenter")
su34_text("t", 0.585, -0.600, OTH, FW, SU34_T_MED, "LeftCenter")
su34_text("R", 0.155, -0.685, ROOT, FW, SU34_T_MED, "LeftCenter")
su34_text("cr", 0.227, -0.707, ROOT, FW, SU34_T_SMALL, "LeftCenter")
su34_text("=", 0.40, -0.685, ROOT, FW, SU34_T_MED)
su34_text("R", 0.155, -0.770, ROOT, FW, SU34_T_MED, "LeftCenter")
su34_text("cur", 0.227, -0.792, ROOT, FW, SU34_T_SMALL, "LeftCenter")
su34_text("=", 0.40, -0.770, ROOT, FW, SU34_T_MED)
local air = su34_node(0, 0, ROOT, {"SU34_AIRBORNE"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_ptext("SU34_RANGE_CR", "%.0f", 0.600, -0.685, air, FW, SU34_T_MED, "RightCenter")
su34_text("km", 0.615, -0.690, air, FW, SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_RANGE_KM", "%.0f", 0.600, -0.770, air, FW, SU34_T_MED, "RightCenter")
su34_text("km", 0.615, -0.775, air, FW, SU34_T_SMALL, "LeftCenter")

local function t4box(x, param)
	su34_rect(x, -0.762, 0.090, 0.037, 0.007, ROOT, W)
	su34_ptext(param, "%.0f", x + 0.075, -0.762, ROOT, FW, SU34_T_SMALL, "RightCenter")
end
t4box(-0.47, "SU34_T4_L")
t4box(-0.26, "SU34_T4_R")

-- right half: extra tabs
local function tab_node(t) return su34_node(0, 0, ROOT, {TAB}, {{"parameter_in_range", 0, t - 0.1, t + 0.1}}) end
local function row(tab, y, name, param, fmt, unit)
	su34_text(name, 0.13, y, tab, FW, SU34_T_SMALL, "LeftCenter")
	su34_ptext(param, fmt, 0.70, y, tab, FG, SU34_T_SMALL, "RightCenter")
	if unit then su34_text(unit, 0.72, y, tab, FW, SU34_T_SMALL, "LeftCenter") end
end
local function lamp(tab, y, name, param, texts)
	su34_text(name, 0.13, y, tab, FW, SU34_T_SMALL, "LeftCenter")
	for v, t in pairs(texts) do
		local n = su34_node(0, 0, tab, {param}, {{"parameter_in_range", 0, v - 0.1, v + 0.1}})
		su34_text(t[1], 0.70, y, n, t[2], SU34_T_SMALL, "RightCenter")
	end
end
local FY = "SU34_F_YEL"

local ECS = tab_node(3)
su34_text("ECS", 0.46, 0.40, ECS, FW, SU34_T_MED)
row(ECS, 0.26, "CABIN ALT", "SU34_ECS_ALT", "%.0f", "m")
row(ECS, 0.16, "ALTITUDE", "SU34_ALT", "%.0f", "m")
lamp(ECS, 0.06, "PRESSURE", "SU34_ECS_CAN", {[0] = {"NORM", FG}, [1] = {"OPEN", FY}})
lamp(ECS, -0.04, "CANOPY", "SU34_ECS_CAN", {[0] = {"CLOSED", FG}, [1] = {"OPEN", FY}})
lamp(ECS, -0.14, "BLEED L", "SU34_EL_GL", {[0] = {"OFF", FY}, [1] = {"ON", FG}})
lamp(ECS, -0.24, "BLEED R", "SU34_EL_GR", {[0] = {"OFF", FY}, [1] = {"ON", FG}})

local EL = tab_node(8)
su34_text("ELEC", 0.46, 0.40, EL, FW, SU34_T_MED)
lamp(EL, 0.26, "GEN L", "SU34_EL_GL", {[0] = {"OFF", FY}, [1] = {"ON", FG}})
lamp(EL, 0.16, "GEN R", "SU34_EL_GR", {[0] = {"OFF", FY}, [1] = {"ON", FG}})
lamp(EL, 0.06, "APU GEN", "SU34_EL_APU", {[0] = {"OFF", FW}, [1] = {"ON", FG}})
row(EL, -0.10, "AC BUS", "SU34_EL_AC", "%.0f", "V")
row(EL, -0.20, "DC BUS", "SU34_EL_DC", "%.0f", "V")

local FC = tab_node(7)
su34_text("FCS", 0.46, 0.40, FC, FW, SU34_T_MED)
for i, c in ipairs({{"STAB", "S"}, {"FLAPERON", "F"}, {"RUDDER", "R"}}) do
	local y = 0.27 - (i - 1) * 0.17
	su34_text(c[1], 0.46, y, FC, FW, SU34_T_SMALL)
	for side, x in pairs({L = 0.29, R = 0.63}) do
		su34_seg(x, y - 0.075, {{-0.11, 0.015}, {-0.11, 0}, {0.11, 0}, {0.11, 0.015}}, 0.005, FC, W)
		su34_seg(x, y - 0.075, {{0, 0}, {0, 0.015}}, 0.005, FC, W)
		local m = su34_node(x, y - 0.075, FC, {"SU34_FCS_"..c[2]..side.."_X"}, {{"move_left_right_using_parameter", 0, SU34_U}})
		su34_fill({{0, 0.004}, {-0.016, 0.036}, {0.016, 0.036}}, {0, 1, 2}, m, G)
	end
end
row(FC, -0.24, "FLAPS", "SU34_FCS_FLAP", "%.0f", "%")
row(FC, -0.32, "SLATS", "SU34_FCS_SLAT", "%.0f", "%")
row(FC, -0.40, "AOA LIMIT", "SU34_FCS_ALIM", "%.0f", "deg")
lamp(FC, -0.48, "TRIM", "SU34FM_FM_WOW", {[0] = {"AUTO", FG}, [1] = {"GROUND", FW}})

su34_draw_keys(ROOT, "SYS", 0.93, -0.905)

su34_night_dim(ROOT)
