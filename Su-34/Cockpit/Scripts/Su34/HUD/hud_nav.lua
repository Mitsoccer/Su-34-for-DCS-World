-- Su-34 NAV HUD, drawn after Atlas's photo of the real one.
-- Everything is anchored: the aircraft symbol sits in the middle of the glass and
-- only banks about its own centre, the scales keep their place and it is the
-- readings that travel along them.

dofile(LockOn_Options.script_path.."Su34/HUD/hud_defs.lua")

local ROOT = su34_node(0, 0, nil, {"SU34_NAV"}, {{"parameter_in_range", 0, 0.9, 1.1}})

-- ---------------------------------------------------------------- heading scale (top)
do
	local y = 150
	for k = -6, 6 do
		local x = k * 15
		local len = (k % 3 == 0) and 14 or 8
		su34_line(x, y, {{0, 0}, {0, len}}, 1.3, ROOT, "G")
	end
	su34_line(0, 0, {{-90, y}, {90, y}}, 1.3, ROOT, "G")
	su34_line(0, 0, {{0, y - 4}, {0, y - 22}}, 1.5, ROOT, "G")
	su34_line(0, 0, {{-7, y - 15}, {0, y - 24}, {7, y - 15}}, 1.5, ROOT, "G")
	su34_ring(0, y + 30, 7, 1.4, ROOT, "G")
	su34_ptext("SU34_HDG", "%.0f", 0, y + 54, ROOT, "CenterCenter", "G", SU34_TXT_BIG)
end

-- ---------------------------------------------------------------- speed and altitude
su34_ptext("SU34_IAS", "%.0f", -128, 150, ROOT, "RightCenter", "G", SU34_TXT_BIG)
su34_line(-120, 150, {{0, 0}, {14, 0}}, 1.5, ROOT, "G")
su34_line(0, 0, {{120, 136}, {212, 136}, {212, 168}, {120, 168}, {120, 136}}, 1.3, ROOT, "G")
su34_ptext("SU34_ALT", "%.0f", 206, 152, ROOT, "RightCenter", "G", SU34_TXT_BIG)
local ralt = su34_node(0, 0, ROOT, {"SU34_RALT_VIS"}, {{"parameter_in_range", 0, 0.9, 1.1}})
su34_ptext("SU34_RALT", "%.0f", 206, 112, ralt, "RightCenter", "G", SU34_TXT_BIG)
su34_line(216, 112, {{0, 0}, {14, 0}}, 1.5, ralt, "G")

-- ---------------------------------------------------------------- aircraft symbol
-- pinned in the middle of the glass, turns about its own centre with the bank
local sym = su34_node(0, 0, ROOT, {"SU34_ROLL"}, {{"rotate_using_parameter", 0, -1}})
su34_line(0, 0, {{-96, -14}, {-84, 0}, {-30, 0}}, 2.0, sym, "G")
su34_line(0, 0, {{96, -14}, {84, 0}, {30, 0}}, 2.0, sym, "G")
su34_ring(0, 0, 15, 1.8, sym, "G")
su34_line(0, 0, {{0, 17}, {0, 40}}, 1.8, sym, "G")
su34_line(0, 0, {{-58, 0}, {-52, -12}, {-46, 0}}, 1.6, sym, "G")
su34_line(0, 0, {{58, 0}, {52, -12}, {46, 0}}, 1.6, sym, "G")
su34_ring(0, -48, 7, 1.4, ROOT, "G")

-- ---------------------------------------------------------------- pitch scale (right)
-- the scale keeps its place; the index walks up and down it, a step a degree
local PK = 4.5                          -- mrad per degree
do
	for d = -20, 20, 5 do
		local y = d * PK
		if d % 10 == 0 then
			su34_line(0, y, {{100, 0}, {116, 0}}, 1.5, ROOT, "G")
			su34_text(string.format("%d", d), 124, y, ROOT, "LeftCenter", "G", SU34_TXT_SMALL)
		else
			su34_line(0, y, {{104, 0}, {112, 0}}, 1.3, ROOT, "G")
		end
	end
	su34_line(0, 0, {{98, -20 * PK}, {98, 20 * PK}}, 1.2, ROOT, "G")
	for i = 0, 40 do
		local step = su34_node(0, (i - 20) * PK, ROOT, {"SU34_HUD_PI"},
			{{"parameter_in_range", 0, i - 0.5, i + 0.5}})
		su34_line(0, 0, {{74, 0}, {94, 0}}, 1.6, step, "G")
		su34_line(0, 0, {{94, 0}, {86, 6}}, 1.6, step, "G")
		su34_line(0, 0, {{94, 0}, {86, -6}}, 1.6, step, "G")
	end
end

-- ---------------------------------------------------------------- vertical speed arc
local VC, VR = 250, 105
do
	local arc = su34_node(VC, 0, ROOT)
	for a = 130, 230, 8 do
		local t1, t2 = math.rad(a), math.rad(a + 4)
		su34_line(0, 0, {{VR * math.cos(t1), VR * math.sin(t1)}, {VR * math.cos(t2), VR * math.sin(t2)}}, 1.3, arc, "G")
	end
	for _, a in ipairs({155, 180, 205}) do
		local t = math.rad(a)
		su34_line(0, 0, {{VR * math.cos(t), VR * math.sin(t)}, {(VR + 10) * math.cos(t), (VR + 10) * math.sin(t)}}, 1.4, arc, "G")
	end
	local ptr = su34_node(0, 0, arc, {"SU34_HUD_VVI_A"}, {{"rotate_using_parameter", 0, 1}})
	su34_line(0, 0, {{-VR - 4, 0}, {-VR + 20, 0}}, 1.6, ptr, "G")
	su34_line(0, 0, {{-VR - 4, 0}, {-VR + 10, 7}}, 1.6, ptr, "G")
	su34_line(0, 0, {{-VR - 4, 0}, {-VR + 10, -7}}, 1.6, ptr, "G")
end

-- ---------------------------------------------------------------- mode block and bottom line
su34_text("МРШ", 168, -118, ROOT, "CenterCenter", "G", SU34_TXT_SMALL)
su34_text("ВЫС", 168, -148, ROOT, "CenterCenter", "G", SU34_TXT_SMALL)
su34_text("АВТ", 168, -178, ROOT, "CenterCenter", "G", SU34_TXT_SMALL)
su34_ptext("SU34_WP_DIST", "%.1f", -40, -232, ROOT, "CenterCenter", "G", SU34_TXT_BIG)
su34_text("УВОД ОТКЛ", 110, -232, ROOT, "CenterCenter", "G", SU34_TXT_BIG)
