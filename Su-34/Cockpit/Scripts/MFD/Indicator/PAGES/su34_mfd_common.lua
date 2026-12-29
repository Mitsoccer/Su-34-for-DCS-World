
SU34_BRT = "SU30MFD"..SU30MFDID.."BRIGHT"

SU34_U = GetScale()

local function col(name, rgba)
	if materials[name] == nil then materials[name] = MakeMaterial(nil, rgba) end
end
local SU34_GREEN = {40, 255, 70, 255}
col("SU34_YG",    SU34_GREEN)
col("SU34_WHITE", {235, 235, 235, 255})
col("SU34_CYAN",  {60, 230, 240, 255})
col("SU34_RED",   {255, 60, 40, 255})
col("SU34_YEL",   {255, 220, 40, 255})
col("SU34_BLACK", {0, 0, 0, 255})
col("SU34_SKY2",  {22, 78, 125, 255})
col("SU34_GND2",  {112, 28, 16, 255})
col("SU34_CREAM", {240, 228, 180, 255})
col("SU34_SHADE", {0, 0, 0, 150})
col("SU34_GREY",  {110, 110, 110, 255})
col("SU34_DKBLUE", {10, 45, 185, 255})
col("SU34_DKRED",  {190, 0, 0, 255})
col("SU34_DKPURP", {100, 0, 140, 255})

local function fnt(name, rgba)
	if fonts[name] == nil then
		fonts[name] = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, rgba, 50, "test_font")
	end
end
fnt("SU34_F_YG",    SU34_GREEN)
fnt("SU34_F_WHITE", {235, 235, 235, 255})
fnt("SU34_F_CYAN",  {60, 230, 240, 255})
fnt("SU34_F_RED",   {255, 60, 40, 255})
fnt("SU34_F_YEL",   {255, 220, 40, 255})
fnt("SU34_F_CREAM", {240, 228, 180, 255})
fnt("SU34_F_DKBLUE", {10, 45, 185, 255})
fnt("SU34_F_DKPURP", {100, 0, 140, 255})

SU34_T_BIG   = {0.0095, 0.0024, 0, 0}
SU34_T_MED   = {0.0075, 0.0020, 0, 0}
SU34_T_SMALL = {0.0058, 0.0015, 0, 0}

function su34_node(x, y, parent, params, controllers)
	local n = CreateElement "ceSimple"
	n.name = create_guid_string()
	n.init_pos = {x, y}
	if parent then n.parent_element = parent.name end
	if params then n.element_params = params end
	if controllers then n.controllers = controllers end
	AddElement(n)
	return n
end

function su34_seg(x, y, verts, w, parent, mat, level)
	local last
	for i = 1, #verts - 1 do
		local l = CreateElement "ceSimpleLineObject"
		l.name = create_guid_string()
		l.material = materials[mat or "SU34_YG"]
		l.width = w or 0.006
		l.vertices = {verts[i], verts[i + 1]}
		l.init_pos = {x, y}
		if parent then l.parent_element = parent.name end
		l.element_params = {SU34_BRT}
		l.controllers = {{"opacity_using_parameter", 0}}
		if level then l.level = level end
		AddElement(l)
		last = l
	end
	return last
end

function su34_rect(x, y, hw, hh, w, parent, mat, level)
	return su34_seg(x, y, {{-hw, hh}, {hw, hh}, {hw, -hh}, {-hw, -hh}, {-hw, hh}}, w, parent, mat, level)
end

function su34_fill(verts, indices, parent, mat, level, x, y)
	local m = CreateElement "ceMeshPoly"
	m.name = create_guid_string()
	m.primitivetype = "triangles"
	m.vertices = verts
	m.indices = indices
	m.init_pos = {x or 0, y or 0}
	m.material = materials[mat]
	if parent then m.parent_element = parent.name end
	if level then m.level = level end
	AddElement(m)
	return m
end

function su34_box_fill(x, y, hw, hh, parent, mat, level)
	return su34_fill({{-hw, hh}, {hw, hh}, {hw, -hh}, {-hw, -hh}}, {0, 1, 2, 0, 2, 3}, parent, mat, level, x, y)
end

function su34_ring(x, y, r, w, parent, mat, level)
	local c = CreateElement "ceMeshPoly"
	c.name = create_guid_string()
	c.primitivetype = "triangles"
	c.init_pos = {x, y}
	set_circle(c, r + w / 2, r - w / 2, 360, 48)
	c.material = materials[mat or "SU34_WHITE"]
	c.element_params = {SU34_BRT}
	c.controllers = {{"opacity_using_parameter", 0}}
	if parent then c.parent_element = parent.name end
	if level then c.level = level end
	AddElement(c)
	return c
end

function su34_dot(x, y, r, parent, mat, level)
	local c = CreateElement "ceMeshPoly"
	c.name = create_guid_string()
	c.primitivetype = "triangles"
	c.init_pos = {x, y}
	set_circle(c, r)
	c.material = materials[mat or "SU34_WHITE"]
	if parent then c.parent_element = parent.name end
	if level then c.level = level end
	AddElement(c)
	return c
end

function su34_text(txt, x, y, parent, font, sdefs, align, level, rot)
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = fonts[font or "SU34_F_YG"]
	t.init_pos = {x, y}
	if rot then t.init_rot = {rot, 0, 0} end
	t.stringdefs = sdefs or SU34_T_MED
	t.alignment = align or "CenterCenter"
	t.value = txt
	t.element_params = {SU34_BRT}
	t.controllers = {{"opacity_using_parameter", 0}}
	if parent then t.parent_element = parent.name end
	if level then t.level = level end
	AddElement(t)
	return t
end

function su34_ptext(param, fmt, x, y, parent, font, sdefs, align, level)
	local t = CreateElement "ceStringPoly"
	t.name = create_guid_string()
	t.material = fonts[font or "SU34_F_YG"]
	t.init_pos = {x, y}
	t.stringdefs = sdefs or SU34_T_MED
	t.alignment = align or "CenterCenter"
	t.formats = {fmt}
	t.element_params = {SU34_BRT, param}
	t.controllers = {{"opacity_using_parameter", 0}, {"text_using_parameter", 1, 0}}
	if parent then t.parent_element = parent.name end
	if level then t.level = level end
	AddElement(t)
	return t
end

SU34_NIGHT_ALPHA = {90, 150, 195, 220}
for i, a in ipairs(SU34_NIGHT_ALPHA) do col("SU34_DIM"..i, {0, 0, 0, a}) end

function su34_night_dim(root)
	for i = 1, #SU34_NIGHT_ALPHA do
		local lo = (i - 0.5) / #SU34_NIGHT_ALPHA
		local hi = (i == #SU34_NIGHT_ALPHA) and 1.1 or (i + 0.5) / #SU34_NIGHT_ALPHA
		local n = su34_node(0, 0, root, {"SU34_MFD_DIM"}, {{"parameter_in_range", 0, lo, hi}})
		su34_box_fill(0, 0, 1.3, 1.3, n, "SU34_DIM"..i)
	end
end

local SU34_PAGE_FILE = {}
if SUB_PAGE_ID ~= nil then
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34ADI or -100] = "MFD_SU34ADI.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34HSI or -101] = "MFD_SU34HSI.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34SYS or -103] = "MFD_SU34SYS.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34SMS or -104] = "MFD_SU34SMS.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34MAP or -105] = "MFD_SU34MAP.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34INF or -106] = "MFD_SU34INF.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34RDR or -109] = "MFD_SU34RDR.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34TV or -110] = "MFD_SU34TV.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34BMB or -111] = "MFD_SU34BMB.lua"
	SU34_PAGE_FILE[SUB_PAGE_ID.SU34RWR or -112] = "MFD_SU34RWR.lua"
end
local SU34_FLIP_ROT = {[1] = {0, 180, 0}, [2] = {0, 0, 180}}

function su34_page_root(page_id)
	local root = CreateElement "ceSimple"
	root.name = create_guid_string()
	root.init_pos = {0, 0}
	root.element_params = {"SU30MFD"..SU30MFDID.."MODE"}
	root.controllers = {{"parameter_compare_with_number", 0, page_id}}
	AddElement(root)
	if SU30MFDID == 4 and SU34_PAGE_FILE[page_id] ~= nil then
		local copy = SU34_FLIP_PASS
		if copy == nil then
			copy = 0
			for v = 1, 2 do
				SU34_FLIP_PASS = v
				dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/"..SU34_PAGE_FILE[page_id])
			end
			SU34_FLIP_PASS = nil
		end
		local f = CreateElement "ceSimple"
		f.name = create_guid_string()
		f.init_pos = {0, 0}
		if SU34_FLIP_ROT[copy] then f.init_rot = SU34_FLIP_ROT[copy] end
		f.parent_element = root.name
		f.element_params = {"SU34_MFD5_FLIP"}
		f.controllers = {{"parameter_in_range", 0, copy - 0.1, copy + 0.1}}
		AddElement(f)
		root = f
	end
	su34_box_fill(0, 0, 1.3, 1.3, root, "SU34_BLACK")
	return root
end

SU34_KEY_TOP  = {-0.69, -0.42, -0.155, 0.115, 0.38, 0.65}
SU34_KEY_SIDE = {0.72, 0.452, 0.184, -0.084, -0.352, -0.62, -0.888}
SU34_KEY_BOT  = {-0.555, -0.29, -0.02, 0.25, 0.515}

-- Page menu next to the six top keys; the open page is boxed
dofile(LockOn_Options.script_path.."Su34/mfd_keys.lua")
function su34_page_mark(root, k)
	for i, t in ipairs(SU34_TOP_KEYS) do
		su34_text(t, SU34_KEY_TOP[i], 0.957, root, (i == k) and "SU34_F_WHITE" or "SU34_F_YG", SU34_T_SMALL)
	end
	su34_rect(SU34_KEY_TOP[k], 0.957, 0.075, 0.034, 0.005, root, "SU34_WHITE")
end

-- Labels of the side and bottom keys of a page, from Su34/mfd_keys.lua. Active functions are boxed.
function su34_draw_keys(root, page, x, by, dy, shade)
	x, by, dy = x or 0.93, by or -0.94, dy or 0
	for k, f in pairs(SU34_KEYS[page]) do
		local tx, ty, hw, hh
		if k >= 21 then tx, ty, hw, hh = SU34_KEY_BOT[k - 20], by, 0.080, 0.036
		elseif k >= 14 then tx, ty = -x, SU34_KEY_SIDE[k - 13] + dy
		else tx, ty = x, SU34_KEY_SIDE[k - 6] + dy end
		if hw == nil then hw, hh = 0.036, 0.0275 * #f[1] + 0.012 end
		if shade then su34_box_fill(tx, ty, hw, hh, root, "SU34_SHADE") end
		if f[3] == true then su34_rect(tx, ty, hw, hh, 0.005, root, "SU34_WHITE")
		elseif f[3] then
			local on = su34_node(0, 0, root, {(f[3]:gsub("@", tostring(SU30MFDID)))}, {{"parameter_in_range", 0, f[4] - 0.1, f[4] + 0.1}})
			su34_rect(tx, ty, hw, hh, 0.005, on, "SU34_WHITE")
		end
		if k >= 21 then su34_text(f[1], tx, ty, root, "SU34_F_YG", SU34_T_SMALL)
		else su34_stack(f[1], tx, ty, root, "SU34_F_YG") end
	end
end

function su34_stack(txt, x, yc, parent, font)
	local ch = {}
	for c in txt:gmatch("[%z\1-\127\194-\244][\128-\191]*") do ch[#ch + 1] = c end
	local y0 = yc + (#ch - 1) * 0.0275
	for i, c in ipairs(ch) do su34_text(c, x, y0 - (i - 1) * 0.055, parent, font or "SU34_F_YG", SU34_T_SMALL) end
end
