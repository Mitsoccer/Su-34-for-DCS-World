
function su34_seg_np(x, y, verts, w, parent, mat)
	local last
	for i = 1, #verts - 1 do
		local l = CreateElement "ceSimpleLineObject"
		l.name = create_guid_string()
		l.material = materials[mat or "SU34_YG"]
		l.width = w or 0.006
		l.vertices = {verts[i], verts[i + 1]}
		l.init_pos = {x, y}
		if parent then l.parent_element = parent.name end
		AddElement(l)
		last = l
	end
	return last
end

function su34_ptext_np(param, fmt, x, y, parent, font, sdefs, align)
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = fonts[font or "SU34_F_YG"]
	t.init_pos = {x, y}
	t.stringdefs = sdefs or SU34_T_MED
	t.alignment = align or "CenterCenter"
	t.formats = {fmt}
	t.element_params = {param}
	t.controllers = {{"text_using_parameter", 0, 0}}
	if parent then t.parent_element = parent.name end
	AddElement(t)
	return t
end

function su34_text_np(txt, x, y, parent, font, sdefs, align)
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = fonts[font or "SU34_F_YG"]
	t.init_pos = {x, y}
	t.stringdefs = sdefs or SU34_T_MED
	t.alignment = align or "CenterCenter"
	t.value = txt
	if parent then t.parent_element = parent.name end
	AddElement(t)
	return t
end

function su34_ring_np(x, y, r, w, parent, mat)
	local c = CreateElement "ceMeshPoly"
	c.name = create_guid_string()
	c.primitivetype = "triangles"
	c.init_pos = {x, y}
	set_circle(c, r + w / 2, r - w / 2, 360, 32)
	c.material = materials[mat or "SU34_WHITE"]
	if parent then c.parent_element = parent.name end
	AddElement(c)
	return c
end

function su34_dyn_line(px1, py1, px2, py2, pvis, w, parent, mat)
	local l = CreateElement "ceSimpleLineObject"
	l.name = create_guid_string()
	l.material = materials[mat]
	l.width = w
	l.vertices = {{0, 0}, {0, 0}}
	l.init_pos = {0, 0}
	l.parent_element = parent.name
	l.element_params = {px1, py1, px2, py2, pvis}
	l.controllers = {{"line_object_set_point_using_parameters", 0, 0, 1, SU34_U, SU34_U},
	                 {"line_object_set_point_using_parameters", 1, 2, 3, SU34_U, SU34_U},
	                 {"parameter_in_range", 4, 0.9, 1.1}}
	AddElement(l)
	return l
end

function su34_deg(x, y, parent)
	su34_ring(x, y, 0.009, 0.004, parent, "SU34_YG")
end

local function su34_chars(str)
	local out, i = {}, 1
	while i <= #str do
		local c, n = str:byte(i), 1
		if c >= 0xF0 then n = 4 elseif c >= 0xE0 then n = 3 elseif c >= 0xC0 then n = 2 end
		out[#out + 1] = str:sub(i, i + n - 1)
		i = i + n
	end
	return out
end

local function su34_vstack(str, x, y, parent, step)
	local ch = su34_chars(str)
	local top = y + (#ch - 1) * step / 2
	for k = 1, #ch do
		su34_text(ch[k], x, top - (k - 1) * step, parent, "SU34_F_YG", SU34_T_SMALL)
	end
end

function su34_softkeys(ROOT, left_sel, shade, bottom)
	local left  = {"УПР", "МРШ", "КРТ", "МБР", "ИНФ", "СВС", "УСИ"}
	local right = {"ТОС", "АОС", "НК", "", "", "СКЛ", "АЗД"}
	bottom = bottom or {"СБР", "М>", "<М"}
	if shade then
		for i = 1, 7 do
			local y = SU34_KEY_SIDE[i]
			if left[i] ~= "" then su34_box_fill(-0.93, y, 0.04, 0.095, ROOT, "SU34_SHADE") end
			if right[i] ~= "" then su34_box_fill(0.93, y, 0.04, 0.095, ROOT, "SU34_SHADE") end
		end
		for i = 1, #bottom do su34_box_fill(SU34_KEY_BOT[i], -0.94, 0.07, 0.035, ROOT, "SU34_SHADE") end
	end
	for i = 1, 7 do
		local y = SU34_KEY_SIDE[i]
		if left[i] ~= "" then su34_vstack(left[i], -0.93, y, ROOT, 0.050) end
		if right[i] ~= "" then su34_vstack(right[i], 0.93, y, ROOT, 0.050) end
	end
	su34_rect(-0.93, SU34_KEY_SIDE[left_sel or 2], 0.03, 0.08, 0.004, ROOT, "SU34_YG")
	for i = 1, #bottom do su34_text(bottom[i], SU34_KEY_BOT[i], -0.94, ROOT, "SU34_F_YG", SU34_T_SMALL) end
end

function su34_hsi_frame(ROOT, left_sel)
	su34_rect(0, 0, 0.86, 0.88, 0.006, ROOT, "SU34_YG")
	su34_softkeys(ROOT, left_sel)

	su34_ptext("SU34_TAS", "%.0f", -0.80, 0.80, ROOT, "SU34_F_YG", SU34_T_BIG, "LeftCenter")
	su34_text("и", -0.62, 0.80, ROOT, "SU34_F_YG", SU34_T_MED, "LeftCenter")
	su34_ptext("SU34_IAS", "%.0f", -0.80, 0.71, ROOT, "SU34_F_YG", SU34_T_MED, "LeftCenter")
	su34_rect(0, 0.80, 0.075, 0.045, 0.005, ROOT, "SU34_YG")
	su34_ptext("SU34_HDG", "%03.0f", 0, 0.80, ROOT, "SU34_F_YG", SU34_T_MED)
	su34_text("М", -0.36, -0.84, ROOT, "SU34_F_YG", SU34_T_MED)
	su34_ptext("SU34_HSI_RANGE_KM", "%.0f", -0.24, -0.84, ROOT, "SU34_F_YG", SU34_T_MED)

	local RR = 0.62
	local rose = su34_node(0, -0.04, ROOT)
	su34_seg(0, RR + 0.005, {{0, 0}, {-0.025, 0.05}, {0.025, 0.05}, {0, 0}}, 0.005, rose, "SU34_YG")
	local card = su34_node(0, 0, rose, {"SU34_HDG_RAD"}, {{"rotate_using_parameter", 0, 1}})
	do
		local pts = {}
		for s = 0, 72 do
			local th = math.rad(s * 5)
			pts[#pts + 1] = {RR * math.sin(th), RR * math.cos(th)}
		end
		su34_seg(0, 0, pts, 0.006, card, "SU34_YG")
	end
	for b = 0, 355, 5 do
		local th = math.rad(b)
		local len = (b % 10 == 0) and 0.045 or 0.022
		su34_seg(0, 0, {{RR * math.sin(th), RR * math.cos(th)}, {(RR + len) * math.sin(th), (RR + len) * math.cos(th)}}, 0.005, card, "SU34_YG")
		if b % 30 == 0 then
			local up = su34_node((RR + 0.10) * math.sin(th), (RR + 0.10) * math.cos(th), card, {"SU34_HDG_RAD"}, {{"rotate_using_parameter", 0, -1}})
			su34_text(string.format("%d", b / 10), 0, 0, up, "SU34_F_YG", SU34_T_MED)
		end
	end
	su34_ring(0, 0, RR / 2, 0.006, rose, "SU34_WHITE")
	return rose, RR
end

function su34_own_jet(rose)
	su34_seg(0, 0, {{0, 0.055}, {0, -0.05}}, 0.009, rose, "SU34_CYAN")
	su34_seg(0, 0, {{-0.05, 0.005}, {0.05, 0.005}}, 0.009, rose, "SU34_CYAN")
	su34_seg(0, 0, {{-0.022, -0.045}, {0.022, -0.045}}, 0.008, rose, "SU34_CYAN")
end

function su34_mnode(parent, px, py, pv)
	return su34_node(0, 0, parent, {px, py, pv},
		{{"move_left_right_using_parameter", 0, SU34_U}, {"move_up_down_using_parameter", 1, SU34_U}, {"parameter_in_range", 2, 0.9, 1.1}})
end
