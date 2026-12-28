
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34ADI)
local T_S, T_M, T_B = SU34_T_SMALL, SU34_T_MED, SU34_T_BIG

local PX, PY = 0.0, 0.435
local WIN = {{-0.30, 0.415}, {0.30, 0.415}, {0.38, 0.345}, {0.38, -0.315},
             {0.26, -0.415}, {-0.26, -0.415}, {-0.38, -0.315}, {-0.38, 0.345}}
local HALF = 0.40

local win = su34_node(PX, PY, ROOT)
su34_fill({{-0.45, 0.45}, {0.45, 0.45}, {0.45, -0.45}, {-0.45, -0.45}}, {0, 1, 2, 0, 2, 3}, win, "SU34_SKY2")

local ball = su34_node(0, 0, win, {"SU34_ADI_PITCH_Y"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_fill({{-0.45, 0}, {0.45, 0}, {0.45, -1.0}, {-0.45, -1.0}}, {0, 1, 2, 0, 2, 3}, ball, "SU34_GND2")

local LK = 0.19
for n = -40, 40, 10 do
	if n ~= 0 then
		local y = n / 10 * LK
		local mark = su34_node(0, y, ball, {"SU34_ADI_PITCH_Y"},
			{{"parameter_in_range", 0, -HALF - y, HALF - y}})
		su34_seg(0, 0, {{-0.09, 0}, {-0.045, 0}}, 0.005, mark, "SU34_WHITE")
		su34_seg(0, 0, {{0.045, 0}, {0.09, 0}}, 0.005, mark, "SU34_WHITE")
		su34_text(string.format("%d", math.abs(n)), 0, 0, mark, "SU34_F_WHITE", T_M)
	end
end

do
	local OUT = {{-0.45, 0.87}, {0.45, 0.87}, {1.30, 0.87}, {1.30, -1.74},
	             {0.45, -1.74}, {-0.45, -1.74}, {-1.30, -1.74}, {-1.30, 0.87}}
	local verts, idx = {}, {}
	for i = 1, #WIN do
		verts[#verts + 1] = WIN[i]
		verts[#verts + 1] = OUT[i]
	end
	for i = 0, #WIN - 1 do
		local a, b = i * 2, ((i + 1) % #WIN) * 2
		idx[#idx + 1] = a idx[#idx + 1] = b idx[#idx + 1] = b + 1
		idx[#idx + 1] = a idx[#idx + 1] = b + 1 idx[#idx + 1] = a + 1
	end
	su34_fill(verts, idx, win, "SU34_BLACK")
end

for _, a in ipairs({-60, -30, 30, 60}) do
	local t = math.rad(-90 + a)
	su34_seg(0, 0, {{0.31 * math.cos(t), 0.31 * math.sin(t)}, {0.35 * math.cos(t), 0.35 * math.sin(t)}}, 0.005, win, "SU34_WHITE")
	su34_text(string.format("%d", math.abs(a)), 0.27 * math.cos(t), 0.27 * math.sin(t), win, "SU34_F_WHITE", T_S)
end

local sym = su34_node(0, 0, win, {"SU34_ROLL"}, {{"rotate_using_parameter", 0, -1}})
for _, d in ipairs({-1, 1}) do
	su34_seg(0, 0, {{d * 0.355, 0}, {d * 0.215, 0}, {d * 0.185, -0.048}, {d * 0.155, 0}, {d * 0.045, 0}},
		0.008, sym, "SU34_WHITE")
end
su34_seg(0, 0, {{0, 0.012}, {0, 0.075}}, 0.007, sym, "SU34_WHITE")
su34_ptext("SU34_IAS", "%.0f", -0.62, -0.06, ROOT, "SU34_F_WHITE", T_B)
su34_ptext("SU34_ALT", "%.0f",  0.68, -0.06, ROOT, "SU34_F_WHITE", T_B)

su34_page_mark(ROOT, 1)

local GX, G0 = -0.80, 0.26
su34_seg(GX, 0, {{0, 0.82}, {0, G0 - 0.04}}, 0.005, ROOT, "SU34_WHITE")
su34_seg(GX, 0, {{0, 0.82}, {0.03, 0.82}}, 0.005, ROOT, "SU34_WHITE")
for gv = 0, 6 do
	local y = G0 + gv * 0.08
	su34_seg(GX, y, {{0, 0}, {-0.025, 0}}, 0.004, ROOT, "SU34_WHITE")
	if gv == 0 or gv == 1 or gv == 3 or gv == 5 then
		su34_text(string.format("%d", gv), GX - 0.05, y, ROOT, "SU34_F_WHITE", T_S)
	end
end
local gp = su34_node(GX + 0.01, G0, ROOT, {"SU34_ADI_G_Y"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, 0}, {0.03, 0.018}}, 0.005, gp, "SU34_WHITE")
su34_seg(0, 0, {{0, 0}, {0.03, -0.018}}, 0.005, gp, "SU34_WHITE")
su34_seg(0, 0, {{0, 0}, {0.10, 0}}, 0.005, gp, "SU34_WHITE")
su34_ptext("SU34_G", "%.1f", -0.835, 0.17, ROOT, "SU34_F_WHITE", T_S)
su34_seg(-0.835, 0.135, {{-0.04, 0}, {0.04, 0}}, 0.004, ROOT, "SU34_WHITE")

local AC_X, AC_Y, AR = -0.01, 0.48, 0.68
local arcC = su34_node(AC_X, AC_Y, ROOT)
local function aoa_ang(a) return math.rad(198 - a * 2.55) end
do
	local pts = {}
	for a = -5, 25, 1 do
		local t = aoa_ang(a)
		pts[#pts + 1] = {AR * math.cos(t), AR * math.sin(t)}
	end
	su34_seg(0, 0, pts, 0.006, arcC, "SU34_WHITE")
	for a = -5, 25, 5 do
		local t = aoa_ang(a)
		local len = (a % 10 == 0) and 0.035 or 0.02
		su34_seg(0, 0, {{AR * math.cos(t), AR * math.sin(t)}, {(AR + len) * math.cos(t), (AR + len) * math.sin(t)}}, 0.004, arcC, "SU34_WHITE")
		if a == 0 or a == 10 or a == 20 then
			su34_text(string.format("%d", a), (AR + 0.075) * math.cos(t), (AR + 0.075) * math.sin(t), arcC, "SU34_F_WHITE", T_S)
		end
	end
end
local aoaP = su34_node(0, 0, arcC, {"SU34_ADI_AOA_N"}, {{"rotate_using_parameter", 0, 1}})
su34_seg(0, 0, {{-AR + 0.005, 0}, {-AR + 0.035, 0.018}}, 0.005, aoaP, "SU34_WHITE")
su34_seg(0, 0, {{-AR + 0.005, 0}, {-AR + 0.035, -0.018}}, 0.005, aoaP, "SU34_WHITE")
su34_seg(0, 0, {{-AR + 0.005, 0}, {-AR + 0.11, 0}}, 0.005, aoaP, "SU34_WHITE")

local VX, VY, VR = 0.84, 0.50, 0.22
local vd = su34_node(VX, VY, ROOT)
local function vdeg(v)
	local av = math.abs(v)
	local d = (av <= 10) and av * 6 or (60 + (math.min(av, 30) - 10) * 1.5)
	return (v < 0) and -d or d
end
do
	local pts = {}
	for v = -30, 30, 2 do
		local t = math.rad(180 - vdeg(v))
		pts[#pts + 1] = {VR * math.cos(t), VR * math.sin(t)}
	end
	su34_seg(0, 0, pts, 0.006, vd, "SU34_WHITE")
	for _, v in ipairs({-30, -20, -10, -5, 0, 5, 10, 20, 30}) do
		local t = math.rad(180 - vdeg(v))
		local len = (v % 10 == 0) and 0.035 or 0.02
		su34_seg(0, 0, {{VR * math.cos(t), VR * math.sin(t)}, {(VR + len) * math.cos(t), (VR + len) * math.sin(t)}}, 0.004, vd, "SU34_WHITE")
	end
	for _, v in ipairs({10, -10}) do
		local t = math.rad(180 - vdeg(v))
		su34_text("10", (VR - 0.05) * math.cos(t), (VR - 0.05) * math.sin(t), vd, "SU34_F_WHITE", T_S)
	end
end
local vn = su34_node(0, 0, vd, {"SU34_ADI_VVI_L"}, {{"rotate_using_parameter", 0, 1}})
su34_seg(0, 0, {{0, 0}, {-(VR - 0.01), 0}}, 0.006, vn, "SU34_WHITE")
su34_seg(-(VR - 0.01), 0, {{0, 0}, {0.035, 0.018}}, 0.005, vn, "SU34_WHITE")
su34_seg(-(VR - 0.01), 0, {{0, 0}, {0.035, -0.018}}, 0.005, vn, "SU34_WHITE")
su34_ptext("SU34_VVI", "%.0f", -VR - 0.08, 0, vd, "SU34_F_WHITE", T_S)

local DY = 0.02
for i, k in pairs({[1] = "ДЕН", [2] = "ТНГ", [3] = "Vпр", [4] = "АП", [5] = "САУ"}) do su34_stack(k, 0.93, SU34_KEY_SIDE[i] + DY, ROOT, "SU34_F_YG") end
su34_rect(0.93, SU34_KEY_SIDE[5] + DY, 0.035, 0.1, 0.005, ROOT, "SU34_YG")
for i, k in pairs({[1] = "СВН", [2] = "МРШ", [3] = "АВТ", [4] = "ВЫС", [5] = "РВ", [6] = "АУТ", [7] = "V"}) do su34_stack(k, -0.93, SU34_KEY_SIDE[i] + DY, ROOT, "SU34_F_YG") end
for i = 2, 4 do su34_rect(-0.93, SU34_KEY_SIDE[i] + DY, 0.035, 0.1, 0.005, ROOT, "SU34_YG") end
su34_seg(-0.93, SU34_KEY_SIDE[7] + DY + 0.035, {{-0.016, 0}, {0, 0.03}, {0.016, 0}, {-0.016, 0}}, 0.004, ROOT, "SU34_YG")

local function ticks(parent, r, n, len_major, len_minor, mat, every)
	for i = 0, n - 1 do
		local th = math.rad(360 * i / n)
		local major = (i % every == 0)
		local len = major and len_major or len_minor
		su34_seg(0, 0, {{r * math.sin(th), r * math.cos(th)}, {(r - len) * math.sin(th), (r - len) * math.cos(th)}}, major and 0.005 or 0.003, parent, mat)
	end
end
local function numerals(parent, r, labels, font)
	for i, l in ipairs(labels) do
		local th = math.rad(360 * (i - 1) / #labels)
		su34_text(l, r * math.sin(th), r * math.cos(th), parent, font, T_S)
	end
end
local function needle(parent, param, len, w, mat, tail)
	local n = su34_node(0, 0, parent, {param}, {{"rotate_using_parameter", 0, 1}})
	su34_seg(0, 0, {{0, -(tail or 0)}, {0, len}}, w, n, mat)
	return n
end

local SR = 0.28
local sd = su34_node(-0.64, -0.40, ROOT)
su34_ring(0, 0, SR, 0.006, sd, "SU34_WHITE")
ticks(sd, SR, 50, 0.035, 0.018, "SU34_WHITE", 5)
numerals(sd, SR - 0.07, {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}, "SU34_F_WHITE")
su34_ptext("SU34_MACH", "%.2f", -0.02, 0.10, sd, "SU34_F_WHITE", T_M)
su34_text("м", 0.09, 0.09, sd, "SU34_F_WHITE", T_S)
needle(sd, "SU34_ADI_TAS_N", SR - 0.10, 0.007, "SU34_WHITE", 0.02)
needle(sd, "SU34_ADI_IAS_N", SR - 0.03, 0.007, "SU34_WHITE", 0.03)
su34_dot(0, 0, 0.015, sd, "SU34_WHITE")

local CR = 0.31
local cd = su34_node(-0.03, -0.64, ROOT)
su34_ring(0, 0, CR, 0.006, cd, "SU34_WHITE")
local card = su34_node(0, 0, cd, {"SU34_HDG_RAD"}, {{"rotate_using_parameter", 0, 1}})
ticks(card, CR, 72, 0.035, 0.018, "SU34_WHITE", 2)
for b = 0, 330, 30 do
	local th = math.rad(b)
	local up = su34_node((CR - 0.075) * math.sin(th), (CR - 0.075) * math.cos(th), card, {"SU34_HDG_RAD"}, {{"rotate_using_parameter", 0, -1}})
	su34_text(string.format("%d", b / 10), 0, 0, up, "SU34_F_WHITE", T_S)
end
su34_ring(0, 0, 0.14, 0.005, cd, "SU34_WHITE")
for _, d in ipairs({-0.10, -0.05, 0.05, 0.10}) do
	su34_dot(d, 0, 0.008, cd, "SU34_WHITE")
	su34_dot(0, d, 0.008, cd, "SU34_WHITE")
end
local locb = su34_node(0, 0, cd, {"SU34_ILS_X"}, {{"move_left_right_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0, -0.17}, {0, 0.17}}, 0.006, locb, "SU34_WHITE")
local gsb = su34_node(0, 0, cd, {"SU34_ILS_Y"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{-0.17, 0}, {0.17, 0}}, 0.006, gsb, "SU34_WHITE")
su34_seg(0, CR + 0.07, {{0, 0}, {0, -0.05}}, 0.005, cd, "SU34_WHITE")
su34_seg(0, CR + 0.02, {{0, 0}, {-0.015, 0.025}, {0.015, 0.025}, {0, 0}}, 0.005, cd, "SU34_WHITE")

local AR2 = 0.29
local ad = su34_node(0.61, -0.45, ROOT)
for k = 1, 36 do
	local seg = su34_node(0, 0, ad, {"SU34_ADI_RALT_SEGS"}, {{"parameter_in_range", 0, k - 0.5, 99}})
	local pts = {}
	for s2 = 0, 2 do
		local th = math.rad((k - 1) * 10 + s2 * 5)
		pts[#pts + 1] = {(AR2 + 0.02) * math.sin(th), (AR2 + 0.02) * math.cos(th)}
	end
	su34_seg(0, 0, pts, 0.012, seg, "SU34_CREAM")
end
su34_ring(0, 0, AR2, 0.005, ad, "SU34_CREAM")
ticks(ad, AR2, 50, 0.035, 0.018, "SU34_CREAM", 5)
numerals(ad, AR2 - 0.075, {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}, "SU34_F_CREAM")
local an = su34_node(0, 0, ad, {"SU34_ALT_NEEDLE"}, {{"rotate_using_parameter", 0, 1}})
su34_seg(0, 0, {{0, 0}, {0, AR2 - 0.04}}, 0.009, an, "SU34_WHITE")
su34_seg(0, AR2 - 0.04, {{0, 0}, {-0.025, -0.05}}, 0.007, an, "SU34_WHITE")
su34_seg(0, AR2 - 0.04, {{0, 0}, {0.025, -0.05}}, 0.007, an, "SU34_WHITE")
local an10 = su34_node(0, 0, ad, {"SU34_ADI_ALT10_N"}, {{"rotate_using_parameter", 0, 1}})
su34_seg(0, 0, {{0, 0}, {0, AR2 - 0.13}}, 0.012, an10, "SU34_WHITE")
su34_dot(0, 0, 0.015, ad, "SU34_WHITE")
su34_ptext("SU34_QFE", "%.1f", 0, -0.12, ad, "SU34_F_WHITE", T_M)

su34_ptext("SU34_TAS", "%.0f", -0.78, -0.72, ROOT, "SU34_F_WHITE", T_M, "LeftCenter")
su34_text("и", -0.62, -0.72, ROOT, "SU34_F_WHITE", T_M, "LeftCenter")
su34_rect(-0.72, -0.84, 0.055, 0.035, 0.004, ROOT, "SU34_WHITE")
su34_ptext("SU34_RPM_L", "%.0f", -0.72, -0.84, ROOT, "SU34_F_WHITE", T_S)
su34_rect(-0.56, -0.84, 0.055, 0.035, 0.004, ROOT, "SU34_WHITE")
su34_ptext("SU34_RPM_R", "%.0f", -0.56, -0.84, ROOT, "SU34_F_WHITE", T_S)
su34_ptext("SU34_WP_DIST", "%.1f", 0.08, -0.88, ROOT, "SU34_F_WHITE", T_M)
su34_ptext("SU34_RALT", "%.0f", 0.70, -0.86, ROOT, "SU34_F_WHITE", T_M, "RightCenter")
su34_text("р", 0.72, -0.86, ROOT, "SU34_F_WHITE", T_M, "LeftCenter")

su34_night_dim(ROOT)
