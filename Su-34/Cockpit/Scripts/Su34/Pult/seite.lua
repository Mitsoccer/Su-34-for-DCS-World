-- Draws one side-console panel. SU34_PULT_SEITE ("L"/"R") is set by seite_l.lua / seite_r.lua.
-- The real unit is a dark green monochrome indicator: one wide header window and 3 x 5 windows behind a metal grid.
-- Glass and grid belong to the 3D model, so only the glowing characters are drawn here. Content: Su34/Device/su34_pult.lua
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")
dofile(LockOn_Options.script_path.."Su34/Pult/felder.lua")
SU34_BRT = "SU34_PULT_"..SU34_PULT_SEITE.."_BRT"

local N    = "SU34_PU_"..SU34_PULT_SEITE.."_"
local HH   = 1.336                          -- half height, unit = half width
local GLOW = {165, 255, 120, 255}
materials["SU34_P_LIT"] = MakeMaterial(nil, GLOW)
materials["SU34_P_BG"]  = MakeMaterial(nil, {6, 26, 20, 255})
fonts["SU34_F_LIT"] = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, GLOW, 50, "test_font")
fonts["SU34_F_INV"] = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, {4, 22, 16, 255}, 50, "test_font")

local mask = CreateElement "ceMeshPoly"      -- clip area only, invisible
mask.name            = create_guid_string()
mask.primitivetype   = "triangles"
mask.vertices        = {{-1, HH}, {1, HH}, {1, -HH}, {-1, -HH}}
mask.indices         = {0, 1, 2, 0, 2, 3}
mask.material        = materials["SU34_P_BG"]
mask.h_clip_relation = h_clip_relations.REWRITE_LEVEL
mask.level           = MFD_DEFAULT_LEVEL
mask.isdraw          = true
mask.isvisible       = false
mask.collimated      = false
Add(mask)

-- DCS draws the indicators on the far right side of the cockpit mirrored (seen on MFD 5 and on this panel):
-- the right panel is turned by 180 degrees about its vertical axis, as MFD 5 is.
local ROOT = CreateElement "ceSimple"
ROOT.name = create_guid_string()
ROOT.init_pos = {0, 0}
if SU34_PULT_SEITE == "R" then ROOT.init_rot = {0, 180, 0} end
AddElement(ROOT)
local T_HEAD, T_CELL = {0.0062, 0.0017, 0, 0}, {0.0047, 0.0012, 0, 0}

su34_ptext(N.."H1", "%s", -0.90, 1.165, ROOT, "SU34_F_LIT", T_HEAD, "LeftCenter")
su34_ptext(N.."H2", "%s",  0.90, 1.165, ROOT, "SU34_F_LIT", T_HEAD, "RightCenter")
su34_ptext(N.."H3", "%s", -0.90, 0.945, ROOT, "SU34_F_LIT", T_CELL, "LeftCenter")
su34_ptext("SU34_CLOCK", "%s", 0.90, 0.945, ROOT, "SU34_F_LIT", T_CELL, "RightCenter")

-- window centres, measured on the glass of the 3D model
local CX = {-0.66, 0.0, 0.66}
local CY = {0.555, 0.143, -0.270, -0.700, -1.125}
local HW, HT = 0.285, 0.160
for k = 1, 15 do
	local x, y = CX[(k - 1) % 3 + 1], CY[math.floor((k - 1) / 3) + 1]
	local c = N..k.."_"
	local off = su34_node(x, y, ROOT, {c.."ON"}, {{"parameter_in_range", 0, -0.1, 0.1}})
	su34_ptext(c.."A", "%s", 0, 0.072, off, "SU34_F_LIT", T_CELL)
	-- active function: label shown inverse
	local on = su34_node(x, y, ROOT, {c.."ON"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	local fill = su34_box_fill(0, 0.072, HW - 0.02, 0.066, on, "SU34_P_LIT")
	fill.element_params = {SU34_BRT}
	fill.controllers = {{"opacity_using_parameter", 0}}
	su34_ptext(c.."A", "%s", 0, 0.072, on, "SU34_F_INV", T_CELL)
	-- value: text (format 0) or number (format 1..n)
	local txt = su34_node(x, y - 0.075, ROOT, {c.."F"}, {{"parameter_in_range", 0, -0.1, 0.1}})
	su34_ptext(c.."B", "%s", 0, 0, txt, "SU34_F_LIT", T_CELL)
	for i, fmt in ipairs(SU34_PULT_FMT) do
		local n = su34_node(x, y - 0.075, ROOT, {c.."F"}, {{"parameter_in_range", 0, i - 0.1, i + 0.1}})
		su34_ptext(c.."N", fmt, 0, 0, n, "SU34_F_LIT", T_CELL)
	end
	-- cursor
	local cur = su34_node(x, y, ROOT, {c.."CUR"}, {{"parameter_in_range", 0, 0.9, 1.1}})
	su34_rect(0, 0, HW, HT, 0.012, cur, "SU34_P_LIT")
end
