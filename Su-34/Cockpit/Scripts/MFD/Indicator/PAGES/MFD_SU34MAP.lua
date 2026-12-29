
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_hsi_frame.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34MAP)
local HX = 1.0
local T_S, T_M = SU34_T_SMALL, SU34_T_MED

local TURN = su34_node(0, 0, ROOT, {"SU34_HDG_RAD"}, {{"rotate_using_parameter", 0, 1}})

local MAP_RANGES = {10000, 25000, 50000, 100000, 200000, 400000}
local BG_HALF = 1048576
local function chart_quad(parent, mat, h)
	local e = CreateElement "ceTexPoly"
	e.name = create_guid_string()
	e.material = mat
	e.vertices = {{-h, h}, {h, h}, {h, -h}, {-h, -h}}
	e.indices = {0, 1, 2, 0, 2, 3}
	e.tex_coords = {{0, 0}, {1, 0}, {1, 1}, {0, 1}}
	e.init_pos = {0, 0}
	e.element_params = {SU34_BRT}
	e.controllers = {{"opacity_using_parameter", 0}}
	e.parent_element = parent.name
	e.use_mipfilter = true
	e.additive_alpha = false
	e.change_opacity = true
	e.h_clip_relation = h_clip_relations.COMPARE
	e.level = MFD_DEFAULT_LEVEL
	Add(e)
end
local function mover(parent, dz, dx, k)
	return su34_node(0, 0, parent, {dz, dx},
		{{"move_left_right_using_parameter", 0, k * SU34_U}, {"move_up_down_using_parameter", 1, k * SU34_U}})
end
do
	dofile(LockOn_Options.script_path.."Su34/su34_charts.lua")
	local chart = su34_node(0, 0, TURN, {"SU34_MAP_CHART"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	local only = nil
	if get_terrain_related_data ~= nil then only = su34_chart_for(get_terrain_related_data("name")) end
	for id, c in ipairs(SU34_CHARTS) do
		if only == nil or only == id then
			local th = su34_node(0, 0, chart, {"SU34_MAP_TH"}, {{"parameter_in_range", 0, id - 0.1, id + 0.1}})
			local bg_mat = MakeMaterial(MFD_IND_TEX_PATH.."MAP/"..c.bg[1]..".dds", {255, 255, 255, 255})
			local mats = {}
			for t, q in ipairs(c.quads) do mats[t] = MakeMaterial(MFD_IND_TEX_PATH.."MAP/"..q[1]..".dds", {255, 255, 255, 255}) end
			for i, range in ipairs(MAP_RANGES) do
				local k = HX / range
				local zoom = su34_node(0, 0, th, {"SU34_MAP_ZI"}, {{"parameter_in_range", 0, i - 0.1, i + 0.1}})
				chart_quad(mover(zoom, "SU34_MAPBG_DZ", "SU34_MAPBG_DX", k), bg_mat, BG_HALF * k)
				for t = 1, #c.quads do
					chart_quad(mover(zoom, "SU34_MAPC"..t.."_DZ", "SU34_MAPC"..t.."_DX", k), mats[t], c.half * k)
				end
			end
		end
	end
end

for i = 1, 15 do
	local v = su34_node(0, 0, TURN, {"SU34_MGV"..i.."_X", "SU34_MGV"..i.."_V"},
		{{"move_left_right_using_parameter", 0, SU34_U}, {"parameter_in_range", 1, 0.9, 1.1}})
	su34_seg(0, 0, {{0, -1.5}, {0, 1.5}}, 0.003, v, "SU34_GREY")
	local h = su34_node(0, 0, TURN, {"SU34_MGH"..i.."_Y", "SU34_MGH"..i.."_V"},
		{{"move_up_down_using_parameter", 0, SU34_U}, {"parameter_in_range", 1, 0.9, 1.1}})
	su34_seg(0, 0, {{-1.5, 0}, {1.5, 0}}, 0.003, h, "SU34_GREY")
end

local ROUTE_STYLE = {
	{0.9, 1.1, "SU34_DKBLUE", "SU34_WHITE", "SU34_F_DKBLUE", 0.008},
	{-0.1, 0.1, "SU34_CYAN", "SU34_BLACK", "SU34_F_WHITE", 0.006},
}
for _, st in ipairs(ROUTE_STYLE) do
	local layer = su34_node(0, 0, ROOT, {"SU34_MAP_CHART"}, {{"parameter_in_range", 0, st[1], st[2]}})
	for k = 1, 19 do
		su34_dyn_line("SU34_ML"..k.."_X1", "SU34_ML"..k.."_Y1", "SU34_ML"..k.."_X2", "SU34_ML"..k.."_Y2",
			"SU34_ML"..k.."_V", st[6], layer, st[3])
	end
	for k = 1, 20 do
		local n = su34_mnode(layer, "SU34_MW"..k.."_X", "SU34_MW"..k.."_Y", "SU34_MW"..k.."_V")
		su34_dot(0, 0, 0.030, n, st[4])
		su34_ring(0, 0, 0.030, 0.007, n, st[3])
		local cur = su34_node(0, 0, n, {"SU34_MW"..k.."_CUR"}, {{"parameter_in_range", 0, 0.9, 1.1}})
		su34_ring(0, 0, 0.048, 0.006, cur, st[3])
		su34_ptext("SU34_MW"..k.."_N", "%.0f", 0, 0, n, st[5], T_S)
	end
end

local AF_STYLE = {
	{0.9, 1.1, "SU34_DKPURP", "SU34_F_DKPURP", 0.009, 0.006},
	{-0.1, 0.1, "SU34_WHITE", "SU34_F_CYAN", 0.007, 0.004},
}
for _, st in ipairs(AF_STYLE) do
	local layer = su34_node(0, 0, ROOT, {"SU34_MAP_CHART"}, {{"parameter_in_range", 0, st[1], st[2]}})
	for k = 1, 10 do
		local n = su34_mnode(layer, "SU34_MA"..k.."_X", "SU34_MA"..k.."_Y", "SU34_MA"..k.."_V")
		local rw = su34_node(0, 0, n, {"SU34_MA"..k.."_RWY"}, {{"rotate_using_parameter", 0, 1}})
		su34_seg(0, 0, {{0, -0.045}, {0, 0.045}}, st[5], rw, st[3])
		su34_ring(0, 0, 0.022, st[6], n, st[3])
		local t = CreateElement "ceStringPoly"
		t.name = create_guid_string()
		t.material = fonts[st[4]]
		t.init_pos = {0.04, 0.04}
		t.stringdefs = T_S
		t.alignment = "LeftCenter"
		t.formats = {"%s"}
		t.element_params = {SU34_BRT, "SU34_MA"..k.."_NAME"}
		t.controllers = {{"opacity_using_parameter", 0}, {"text_using_parameter", 1, 0}}
		t.parent_element = n.name
		AddElement(t)
	end
end

do
	local ARROW = {{0, 0.060}, {-0.040, -0.050}, {0, -0.022}, {0.040, -0.050}, {0, 0.060}}
	local on = su34_node(0, 0, ROOT, {"SU34_MAP_CHART"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	su34_fill({{0, 0.060}, {-0.040, -0.050}, {0, -0.022}, {0.040, -0.050}}, {0, 1, 2, 0, 2, 3}, on, "SU34_DKRED")
	su34_seg(0, 0, ARROW, 0.006, on, "SU34_DKRED")
	local off = su34_node(0, 0, ROOT, {"SU34_MAP_CHART"}, {{"parameter_in_range", 0, -0.1, 0.1}})
	su34_seg(0, 0, ARROW, 0.007, off, "SU34_YEL")
end

su34_box_fill(-0.66, 0.86, 0.20, 0.045, ROOT, "SU34_SHADE")
su34_box_fill(-0.40, 0.86, 0.075, 0.055, ROOT, "SU34_SHADE")
su34_box_fill(0, 0.86, 0.09, 0.055, ROOT, "SU34_SHADE")
su34_box_fill(0.57, 0.86, 0.25, 0.045, ROOT, "SU34_SHADE")
su34_box_fill(-0.72, 0.76, 0.13, 0.04, ROOT, "SU34_SHADE")
su34_box_fill(0.68, 0.76, 0.16, 0.04, ROOT, "SU34_SHADE")
su34_box_fill(-0.60, -0.82, 0.28, 0.045, ROOT, "SU34_SHADE")
su34_box_fill(0.70, -0.82, 0.14, 0.04, ROOT, "SU34_SHADE")

su34_ptext("SU34_MAP_KM", "%.0f", -0.84, 0.86, ROOT, "SU34_F_YG", T_M, "LeftCenter")
su34_text("km", -0.66, 0.86, ROOT, "SU34_F_YG", T_S, "LeftCenter")

do
	local nn = su34_node(-0.38, 0.86, ROOT, {"SU34_HDG_RAD"}, {{"rotate_using_parameter", 0, 1}})
	su34_seg(0, 0, {{0, -0.04}, {0, 0.04}}, 0.006, nn, "SU34_YG")
	su34_seg(0, 0, {{-0.018, 0.015}, {0, 0.045}, {0.018, 0.015}}, 0.006, nn, "SU34_YG")
	su34_text("N", -0.445, 0.86, ROOT, "SU34_F_YG", T_S)
end

su34_rect(0, 0.86, 0.075, 0.045, 0.005, ROOT, "SU34_YG")
su34_ptext("SU34_HDG", "%03.0f", 0, 0.86, ROOT, "SU34_F_YG", T_M)

su34_text("WPT", 0.36, 0.86, ROOT, "SU34_F_YG", T_M, "LeftCenter")
su34_ptext("SU34_WP_NUM", "%.0f", 0.80, 0.86, ROOT, "SU34_F_YG", T_M, "RightCenter")
su34_ptext("SU34_WP_DIST", "%.1f", 0.72, 0.76, ROOT, "SU34_F_YG", T_M, "RightCenter")
su34_text("km", 0.74, 0.76, ROOT, "SU34_F_YG", T_S, "LeftCenter")

su34_ptext("SU34_IAS", "%.0f", -0.84, 0.76, ROOT, "SU34_F_YG", T_M, "LeftCenter")
su34_ptext("SU34_ALT", "%.0f", 0.82, -0.82, ROOT, "SU34_F_YG", T_M, "RightCenter")

do
	local x0, y0, w = -0.86, -0.82, 0.30
	su34_seg(x0, y0, {{0, -0.022}, {0, 0.022}}, 0.005, ROOT, "SU34_YG")
	su34_seg(x0 + w, y0, {{0, -0.022}, {0, 0.022}}, 0.005, ROOT, "SU34_YG")
	su34_seg(x0, y0, {{0, 0}, {w, 0}}, 0.004, ROOT, "SU34_YG")
	su34_ptext("SU34_MAP_BARKM", "%.0f", x0 + w + 0.04, y0, ROOT, "SU34_F_YG", T_S, "LeftCenter")
	su34_text("km", x0 + w + 0.15, y0, ROOT, "SU34_F_YG", T_S, "LeftCenter")
end

su34_softkeys(ROOT, "MAP", true)
su34_page_mark(ROOT, 4)
local dct = su34_node(0, 0, ROOT, {"SU34_K_DCT"}, {{"parameter_in_range", 0, 0.5, 1.5}})
su34_ptext("SU34_K_DCT_NAME", "DCT %s", 0.82, 0.68, dct, "SU34_F_CYAN", SU34_T_SMALL, "RightCenter")

su34_night_dim(ROOT)
