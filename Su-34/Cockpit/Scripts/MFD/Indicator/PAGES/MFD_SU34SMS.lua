
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34SMS)
local W, G, FW, FG = "SU34_WHITE", "SU34_YG", "SU34_F_WHITE", "SU34_F_YG"

local function poly(verts, parent, mat, x, y)
	local idx = {}
	for i = 2, #verts - 1 do idx[#idx + 1] = 0 idx[#idx + 1] = i - 1 idx[#idx + 1] = i end
	return su34_fill(verts, idx, parent, mat, nil, x or 0, y or 0)
end

su34_rect(0.02, -0.02, 0.80, 0.86, 0.007, ROOT, G)
su34_page_mark(ROOT, 6)

local JX, SY = -0.03, 0.44
local jet = su34_node(JX, SY, ROOT)
su34_seg(0, 0, {{-0.66, 0}, {0.66, 0}}, 0.007, jet, W)
local contour = {
	{-0.66, 0.000}, {-0.40, 0.010}, {-0.255, 0.020},
	{-0.240, 0.190}, {-0.225, 0.022},
	{-0.16, 0.026}, {-0.13, 0.035}, {-0.115, 0.060}, {-0.10, 0.090}, {-0.08, 0.125},
	{-0.05, 0.152}, {-0.02, 0.165}, {0.01, 0.165}, {0.04, 0.155}, {0.07, 0.130},
	{0.09, 0.100}, {0.11, 0.070}, {0.13, 0.048}, {0.15, 0.036}, {0.17, 0.034},
	{0.225, 0.034}, {0.240, 0.190}, {0.255, 0.034},
	{0.40, 0.022}, {0.66, 0.000}}
su34_seg(0, 0, contour, 0.007, jet, W)
su34_dot(0.11, 0.035, 0.018, jet, W)

su34_text("ALL", JX - 0.045, SY + 0.30, ROOT, FG, SU34_T_MED, "RightCenter")
local drop = su34_node(0, 0, ROOT, {"SU34_BOMBS"}, {{"parameter_in_range", 0, 0.5, 99}})
su34_text(":", JX - 0.015, SY + 0.30, drop, FG, SU34_T_MED, "RightCenter")
su34_ptext("SU34_BOMBS", "%.0f", JX + 0.01, SY + 0.30, drop, FG, SU34_T_MED, "LeftCenter")

local REAL_NUM = {7, 5, 3, 11, 9, 1, 2, 10, 12, 4, 6, 8}
local MSL_Y, BMB_Y = SY - 0.310, SY - 0.400

local function missile(parent, mat)
	su34_ring(0, 0, 0.045, 0.007, parent, mat)
	for _, a in ipairs({45, 135, 225, 315}) do
		local c, s = math.cos(math.rad(a)), math.sin(math.rad(a))
		su34_seg(0, 0, {{c * 0.040, s * 0.040}, {c * 0.060, s * 0.060}}, 0.006, parent, mat)
	end
end

local function bomb(parent, mat)
	poly({{-0.027, 0.043}, {0.027, 0.043}, {0.015, 0.016}, {-0.015, 0.016}}, parent, mat)
	su34_seg(0, 0, {{-0.014, 0.020}, {0.014, 0.020}}, 0.006, parent, "SU34_BLACK")
	local body = {}
	for i = 0, 18 do
		local a = math.rad(i * 20)
		body[#body + 1] = {0.021 * math.sin(a), -0.012 + 0.030 * math.cos(a)}
	end
	poly(body, parent, mat)
end

for k = 1, 12 do
	local x = JX + (k - 6.5) * 0.11
	su34_seg(x, SY, {{0, 0}, {0, -0.045}}, 0.006, ROOT, W)
	su34_text(string.format("%d", REAL_NUM[k]), x, SY - 0.095, ROOT, FW, SU34_T_MED)

	local LD, SEL, TP = "SU34_ST"..k.."_LD", "SU34_ST"..k.."_SEL", "SU34_ST"..k.."_TYPE"
	local rack = su34_node(x, 0, ROOT, {"SU34_ST"..k.."_RACK"}, {{"parameter_in_range", 0, 0.5, 1.5}})
	for _, v in ipairs({{1, MSL_Y + 0.050}, {2, BMB_Y + 0.048}}) do
		local n = su34_node(0, 0, rack, {TP}, {{"parameter_in_range", 0, v[1] - 0.5, v[1] + 0.5}})
		local nsel = su34_node(0, 0, n, {SEL}, {{"parameter_in_range", 0, -0.5, 0.5}})
		su34_seg(0, 0, {{0, SY - 0.135}, {0, v[2]}}, 0.005, nsel, W)
		local sel = su34_node(0, 0, n, {SEL}, {{"parameter_in_range", 0, 0.5, 1.5}})
		su34_seg(0, 0, {{0, SY - 0.135}, {0, v[2]}}, 0.005, sel, G)
	end
	local ld = su34_node(x, 0, ROOT, {LD}, {{"parameter_in_range", 0, 0.5, 1.5}})
	local msl = su34_node(0, MSL_Y, ld, {TP}, {{"parameter_in_range", 0, 0.5, 1.5}})
	missile(su34_node(0, 0, msl, {SEL}, {{"parameter_in_range", 0, -0.5, 0.5}}), G)
	missile(su34_node(0, 0, msl, {SEL}, {{"parameter_in_range", 0, 0.5, 1.5}}), W)
	local bmb = su34_node(0, BMB_Y, ld, {TP}, {{"parameter_in_range", 0, 1.5, 2.5}})
	bomb(su34_node(0, 0, bmb, {SEL}, {{"parameter_in_range", 0, -0.5, 0.5}}), G)
	bomb(su34_node(0, 0, bmb, {SEL}, {{"parameter_in_range", 0, 0.5, 1.5}}), W)
end

su34_ptext("SU34_SEL_ABR", "%s", 0.78, -0.10, ROOT, FW, SU34_T_SMALL, "RightCenter")
su34_ptext("SU34_LOAD_ABR", "%s", 0.78, -0.19, ROOT, FG, SU34_T_SMALL, "RightCenter")

su34_text("GUN:", 0.30, -0.62, ROOT, FW, SU34_T_MED, "LeftCenter")
su34_ptext("SU34_GUN", "%.0f", 0.76, -0.62, ROOT, FW, SU34_T_MED, "RightCenter")
su34_text("BMB:", 0.30, -0.72, ROOT, FW, SU34_T_MED, "LeftCenter")
su34_ptext("SU34_BOMBS", "%.0f", 0.76, -0.72, ROOT, FW, SU34_T_MED, "RightCenter")

-- system states, bottom left
local function state(row, name, param, texts)
	local y = -0.42 - row * 0.10
	su34_text(name, -0.72, y, ROOT, FW, SU34_T_MED, "LeftCenter")
	for v, t in pairs(texts) do
		local n = su34_node(0, 0, ROOT, {param}, {{"parameter_in_range", 0, v - 0.1, v + 0.1}})
		su34_text(t, -0.32, y, n, (v == 0) and FW or FG, SU34_T_MED, "LeftCenter")
	end
end
state(0, "MODE",  "SU34_MODE",   {[1] = "NAV", [2] = "A/A", [3] = "A/G"})
state(1, "RADAR", "SU34_RDR_ON", {[0] = "OFF", [1] = "ON"})
state(2, "TV",    "MFD_TV_ON",   {[0] = "OFF", [1] = "ON"})
state(3, "LASER", "SU34_K_LAS",  {[0] = "OFF", [1] = "ON"})
local jt = su34_node(0, 0, ROOT, {"SU34_K_JETT"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_text("JETTISON: PRESS JET AGAIN", 0, -0.28, jt, "SU34_F_RED", SU34_T_MED)
su34_draw_keys(ROOT, "WPN", 0.93, -0.94)

su34_night_dim(ROOT)
