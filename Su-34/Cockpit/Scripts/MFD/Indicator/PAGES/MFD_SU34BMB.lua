
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local G, W, C = "SU34_YG", "SU34_WHITE", "SU34_CREAM"
local FG, FW, FC = "SU34_F_YG", "SU34_F_WHITE", "SU34_F_CREAM"
local ROOT = su34_page_root(SUB_PAGE_ID.SU34BMB)
su34_page_mark(ROOT, 6, G)

local FX0, FX1, FY0, FY1 = -0.60, 0.79, -0.70, 0.76
local AX, AY = (FX0 + FX1) / 2, -0.468
local R = 0.232
local K = R / 25

local function inside(x, y)
	return x >= FX0 - 1e-4 and x <= FX1 + 1e-4 and y >= FY0 - 1e-4 and y <= FY1 + 1e-4
end

local function ring(r, mat)
	local run = {}
	local function flush()
		if #run > 1 then su34_seg(0, 0, run, 0.005, ROOT, mat or C) end
		run = {}
	end
	local function pt(a) return AX + r * math.cos(a), AY + r * math.sin(a) end
	local step = math.rad(3)
	local px, py = pt(0)
	local pin = inside(px, py)
	if pin then run[1] = {px, py} end
	for i = 1, 120 do
		local a = i * step
		local x, y = pt(a)
		local inn = inside(x, y)
		if inn ~= pin then
			local lo, hi = a - step, a
			for _ = 1, 12 do
				local m = (lo + hi) / 2
				local mx, my = pt(m)
				if inside(mx, my) == pin then lo = m else hi = m end
			end
			local bx, by = pt(pin and lo or hi)
			run[#run + 1] = {bx, by}
			if pin then flush() end
		end
		if inn then run[#run + 1] = {x, y} end
		pin = inn
	end
	flush()
end

su34_rect((FX0 + FX1) / 2, (FY0 + FY1) / 2, (FX1 - FX0) / 2, (FY1 - FY0) / 2, 0.005, ROOT, C)
for k, lbl in ipairs({"25", "50", "75"}) do
	ring(R * k)
	local d = (R * k + 0.035) * 0.7071
	su34_text(lbl, AX + d, AY + d, ROOT, FC, SU34_T_SMALL)
end
ring(R * 4, G)
su34_text("100", AX + (R * 4 + 0.035) * 0.64, AY + (R * 4 + 0.035) * 0.77, ROOT, FG, SU34_T_SMALL)

local D0, D1 = 17 * K, 72 * K
local HA = math.asin(25 / 72)
local function arc(r, a0, a1)
	local v = {}
	for i = 0, 16 do
		local a = math.pi / 2 + a0 + (a1 - a0) * i / 16
		v[#v + 1] = {r * math.cos(a), r * math.sin(a)}
	end
	return v
end
local function zone(parent, mat)
	for _, x in ipairs({-R, R}) do
		local y = FY0
		while y < FY1 do
			su34_seg(AX + x, 0, {{0, y}, {0, math.min(y + 0.04, FY1)}}, 0.005, parent, mat)
			y = y + 0.065
		end
	end
	local v = arc(D1, HA, -HA)
	for _, p in ipairs(arc(D0, -HA, HA)) do v[#v + 1] = p end
	v[#v + 1] = v[1]
	su34_seg(AX, AY, v, 0.006, parent, mat)
end
zone(su34_node(0, 0, ROOT, {"SU34_BMB_OK"}, {{"parameter_in_range", 0, 0.5, 1.5}}), G)
zone(su34_node(0, 0, ROOT, {"SU34_BMB_OK"}, {{"parameter_in_range", 0, -0.5, 0.5}}), "SU34_YEL")
do
	local c0, c1 = D1 + 0.058, D1 + 0.075
	local s, c = math.sin(HA), math.cos(HA)
	su34_seg(AX, AY, {{-D1 * s, D1 * c}, {-c1 * s, c1 * c}}, 0.005, ROOT, C)
	su34_seg(AX, AY, {{D1 * s, D1 * c}, {c1 * s, c1 * c}}, 0.005, ROOT, C)
	su34_seg(AX, AY, arc(c1, HA, -HA), 0.005, ROOT, C)
	su34_seg(AX, AY, arc(c0, HA * 1.04, -HA * 1.04), 0.005, ROOT, C)
end

local wp = su34_node(0, 0, ROOT, {"SU34_WP_VIS"}, {{"parameter_in_range", 0, 0.9, 1.1}})
do
	local l = CreateElement "ceSimpleLineObject"
	l.name = create_guid_string()
	l.material = materials["SU34_CYAN"]
	l.width = 0.006
	l.vertices = {{0, 0}, {0, 0}}
	l.init_pos = {AX, AY}
	l.parent_element = wp.name
	l.element_params = {SU34_BRT, "SU34_BMB_X", "SU34_BMB_Y"}
	l.controllers = {{"opacity_using_parameter", 0}, {"line_object_set_point_using_parameters", 1, 1, 2, SU34_U, SU34_U}}
	AddElement(l)
end
local tgt = su34_node(AX, AY, wp, {"SU34_BMB_X", "SU34_BMB_Y", "SU34_BMB_V"},
	{{"move_left_right_using_parameter", 0, SU34_U}, {"move_up_down_using_parameter", 1, SU34_U}, {"parameter_in_range", 2, 0.9, 1.1}})
su34_dot(0, 0, 0.016, su34_node(0, 0, tgt, {"SU34_BMB_OK"}, {{"parameter_in_range", 0, 0.5, 1.5}}), G)
su34_dot(0, 0, 0.016, su34_node(0, 0, tgt, {"SU34_BMB_OK"}, {{"parameter_in_range", 0, -0.5, 0.5}}), C)

su34_seg(AX, AY, {{0, 0.022}, {0, -0.026}}, 0.007, ROOT, W)
su34_seg(AX, AY, {{-0.022, 0.002}, {0.022, 0.002}}, 0.006, ROOT, W)
su34_seg(AX, AY, {{-0.010, -0.022}, {0.010, -0.022}}, 0.006, ROOT, W)
local ok = su34_node(0, 0, ROOT, {"SU34_BMB_OK"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_text("ПР", AX - 0.075, AY - 0.125, ok, FC, SU34_T_MED)
local cue = su34_node(AX, AY, wp, {"SU34_BMB_OK"}, {{"parameter_in_range", 0, -0.5, 0.5}})
su34_rect(0.165, -0.128, 0.15, 0.037, 0.005, cue, W)
su34_seg(0.115, 0, {{0, -0.091}, {0, -0.165}}, 0.005, cue, W)
su34_seg(0.215, 0, {{0, -0.091}, {0, -0.165}}, 0.005, cue, W)
su34_text("V", 0.25, -0.128, cue, "SU34_F_YEL", SU34_T_SMALL)
su34_seg(0.287, -0.128, {{0, 0.022}, {0, -0.022}}, 0.005, cue, "SU34_YEL")
su34_seg(0.287, -0.128, {{-0.012, -0.008}, {0, -0.022}, {0.012, -0.008}}, 0.005, cue, "SU34_YEL")
su34_text("М:100", FX1 - 0.012, FY0 + 0.025, ROOT, FG, SU34_T_SMALL, "RightCenter")

local LAD_X, LAD_0 = -0.71, -0.659
su34_seg(LAD_X, LAD_0, {{0, 100 * K}, {0, -0.157}, {-0.02, -0.157}}, 0.006, ROOT, G)
su34_seg(LAD_X, LAD_0 + 100 * K, {{0, 0}, {-0.025, 0}}, 0.006, ROOT, G)
for v = 0, 80, 20 do
	local y = LAD_0 + v * K
	su34_seg(LAD_X, y, {{0, 0}, {-0.025, 0}}, 0.006, ROOT, G)
	su34_text(tostring(v), LAD_X - 0.032, y, ROOT, FG, SU34_T_SMALL, "RightCenter")
end
su34_seg(LAD_X, LAD_0 + 72 * K, {{0, 0}, {0.05, 0}, {0.05, -0.02}}, 0.006, ROOT, G)
su34_seg(LAD_X, LAD_0 + 17 * K, {{0, 0}, {0.05, 0}, {0.05, 0.02}}, 0.006, ROOT, G)
local arrow = su34_node(LAD_X, LAD_0, wp, {"SU34_BMB_LAD"}, {{"move_up_down_using_parameter", 0, SU34_U}})
su34_seg(0, 0, {{0.006, 0}, {0.04, 0.02}, {0.04, 0.008}, {0.115, 0.008}, {0.115, -0.008}, {0.04, -0.008}, {0.04, -0.02}, {0.006, 0}}, 0.005, arrow, G)

local GL = -0.898
su34_seg(0, 0, {{-0.82, GL}, {-0.82, 0.80}, {0.82, 0.80}, {0.82, GL}, {-0.82, GL}}, 0.006, ROOT, G)

local TX, TY, TR = -0.535, -0.786, 0.057
su34_ring(TX, TY, TR, 0.006, ROOT, G)
su34_seg(TX, 0, {{0, TY + TR}, {0, FY0}}, 0.006, ROOT, G)
su34_ptext("SU34_BMB_T", "%.0f", TX, TY, wp, FG, SU34_T_SMALL)
su34_text("ПО 1", -0.43, -0.735, ROOT, FG, SU34_T_SMALL)
su34_text("СПЗ", -0.465, -0.868, ROOT, FG, SU34_T_SMALL)
su34_text("УМПК", 0.535, -0.741, ROOT, FG, SU34_T_SMALL, "LeftCenter")
su34_text("УМПБ", 0.535, -0.816, ROOT, FG, SU34_T_SMALL, "LeftCenter")

local BR = 0.045
for i, st in ipairs({{"1", 0.322}, {"2", -0.232}, {"3", 0.433}, {"4", -0.343}}) do
	local n = su34_node(st[2], -0.835, ROOT, {"SU34_BOMBS"}, {{"parameter_in_range", 0, i - 0.5, 999}})
	su34_dot(0, 0, BR, n, G)
	for _, a in ipairs({45, 135, 225, 315}) do
		local c, s = math.cos(math.rad(a)), math.sin(math.rad(a))
		su34_seg(0, 0, {{c * (BR - 0.004), s * (BR - 0.004)}, {c * (BR + 0.018), s * (BR + 0.018)}}, 0.005, n, G)
	end
	su34_seg(0, 0, {{-0.012, 0}, {0.012, 0}}, 0.004, n, "SU34_BLACK")
	su34_seg(0, 0, {{0, -0.012}, {0, 0.012}}, 0.004, n, "SU34_BLACK")
	su34_text(st[1], st[2], -0.765, ROOT, FG, SU34_T_SMALL)
end

local DY = 0.03
su34_stack("БЗ", -0.87, SU34_KEY_SIDE[3] + DY, ROOT, FG)
su34_rect(-0.87, SU34_KEY_SIDE[3] + DY, 0.045, 0.12, 0.006, ROOT, G)
for i, k in ipairs({"Г1", "Г2", "КАИ", "ПДВ"}) do su34_stack(k, -0.87, SU34_KEY_SIDE[i + 3] + DY, ROOT, FG) end
for i = 1, 6 do su34_stack("Ц"..i, 0.87, SU34_KEY_SIDE[i + 1] + DY, ROOT, FG) end
for i = 2, 4 do
	local y = SU34_KEY_SIDE[i + 1] + DY
	su34_rect(0.87, y, 0.045, 0.12, 0.006, ROOT, G)
	su34_dot(FX1, y, 0.017, ROOT, G)
	su34_seg(0, y, {{FX1, 0}, {0.825, 0}}, 0.006, ROOT, G)
end

local BY = -0.935
su34_text("ВК", -0.75, BY, ROOT, "SU34_F_YEL", SU34_T_SMALL)
for i, k in ipairs({"Т Р К", "И С П", "М>", "М<", "П Ц"}) do su34_text(k, SU34_KEY_BOT[i], BY, ROOT, FG, SU34_T_SMALL) end
su34_rect(SU34_KEY_BOT[1], BY, 0.09, 0.035, 0.006, ROOT, G)
su34_rect(SU34_KEY_BOT[5], BY, 0.09, 0.035, 0.006, ROOT, G)

su34_ptext("SU34_CLOCK", "%s", 0.79, 0.87, ROOT, FG, SU34_T_SMALL, "RightCenter")
su34_night_dim(ROOT)
