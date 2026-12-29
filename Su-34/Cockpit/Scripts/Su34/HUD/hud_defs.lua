-- Su-34 NAV HUD: shared definitions and drawing helpers. Units are milliradians.

dofile(LockOn_Options.common_script_path.."elements_defs.lua")
SetScale(MILLYRADIANS)

MR = 17.4533                  -- mrad per degree
SU34_HUD_LEVEL = 8


SU34_GREEN_C  = {40, 255, 70, 255}
SU34_YELLOW_C = {255, 225, 40, 255}
SU34_MAT = {
	G = MakeMaterial(nil, SU34_GREEN_C),
	Y = MakeMaterial(nil, SU34_YELLOW_C),
}
SU34_FONT = {
	G = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, SU34_GREEN_C, 50, "test_font"),
	Y = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, SU34_YELLOW_C, 50, "test_font"),
}
SU34_TXT_BIG   = {0.015, 0.0035, 0, 0}
SU34_TXT_SMALL = {0.010, 0.0028, 0, 0}

function su34_add(o)
	o.h_clip_relation = h_clip_relations.COMPARE
	o.level           = SU34_HUD_LEVEL
	o.collimated      = true
	o.additive_alpha  = true
	o.use_mipfilter   = true
	Add(o)
	return o
end

-- invisible positioning node; params/controllers optional
function su34_node(x, y, parent, params, controllers)
	local n = CreateElement "ceSimple"
	n.name = create_guid_string()
	n.init_pos = {x, y}
	if parent then n.parent_element = parent.name end
	if params then n.element_params = params end
	if controllers then n.controllers = controllers end
	return su34_add(n)
end

function su34_line(x, y, verts, width, parent, col)
	local last
	for i = 1, #verts - 1 do
		local l = CreateElement "ceSimpleLineObject"
		l.name = create_guid_string()
		l.material = SU34_MAT[col or "G"]
		l.width = width or 1.2
		l.vertices = {verts[i], verts[i + 1]}
		l.init_pos = {x, y}
		if parent then l.parent_element = parent.name end
		last = su34_add(l)
	end
	return last
end

function su34_text(txt, x, y, parent, align, col, sdefs)
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = SU34_FONT[col or "G"]
	t.init_pos = {x, y}
	t.stringdefs = sdefs or SU34_TXT_BIG
	t.alignment = align or "CenterCenter"
	t.value = txt
	if parent then t.parent_element = parent.name end
	return su34_add(t)
end

function su34_ptext(param, fmt, x, y, parent, align, col, sdefs)
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = SU34_FONT[col or "G"]
	t.init_pos = {x, y}
	t.stringdefs = sdefs or SU34_TXT_BIG
	t.alignment = align or "CenterCenter"
	t.formats = {fmt}
	t.element_params = {param}
	t.controllers = {{"text_using_parameter", 0, 0}}
	if parent then t.parent_element = parent.name end
	return su34_add(t)
end

function su34_ring(x, y, r, w, parent, col)
	local c = CreateElement "ceMeshPoly"
	c.name = create_guid_string()
	c.primitivetype = "triangles"
	c.init_pos = {x, y}
	set_circle(c, r + w / 2, r - w / 2, 360, 32)
	c.material = SU34_MAT[col or "G"]
	if parent then c.parent_element = parent.name end
	return su34_add(c)
end
