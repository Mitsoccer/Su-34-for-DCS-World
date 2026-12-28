-- Su-34 MFD: air-to-air page (multirole variant only, not in use).

dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")

-- must match WeaponSystem_efm.lua
local OWN_Y   = -0.80     -- own jet position
local R_MAX   = 1.15      -- radius of the outer arc = full range scale
local AZ_MAX  = 60        -- degrees either side

local BRT = "SU30MFD"..SU30MFDID.."BRIGHT"

local SU34AA 			= CreateElement "ceSimple"
SU34AA.init_pos			= {0, 0}
SU34AA.name				= create_guid_string()
SU34AA.element_params 	= {"SU30MFD"..SU30MFDID.."MODE"}
SU34AA.controllers    	= {{"parameter_compare_with_number", 0, SUB_PAGE_ID.SU34AA}}
AddElement(SU34AA)

-- black background
local bg 			= CreateElement "ceMeshPoly"
bg.name 			= create_guid_string()
bg.primitivetype 	= "triangles"
bg.vertices	    	= {{-1.2, 1.2}, {1.2, 1.2}, {1.2, -1.2}, {-1.2, -1.2}}
bg.indices			= {0, 1, 2, 0, 2, 3}
bg.init_pos			= {0, 0}
bg.material			= materials["BBLACK"]
bg.parent_element	= SU34AA.name
AddElement(bg)

-- range arcs (1/3, 2/3, full) built from short straight pieces
local function su34_arc(radius, material, width)
	local steps = 24
	for s = 0, steps - 1 do
		local a1 = math.rad(-AZ_MAX + (2 * AZ_MAX) * s / steps)
		local a2 = math.rad(-AZ_MAX + (2 * AZ_MAX) * (s + 1) / steps)
		AddElement(create_line(0, OWN_Y, 0, width, SU34AA, material,
			{{radius * math.sin(a1), radius * math.cos(a1)}, {radius * math.sin(a2), radius * math.cos(a2)}}))
	end
end
su34_arc(R_MAX,       "DGREEN", 0.006)
su34_arc(R_MAX * 2/3, "DGREEN", 0.003)
su34_arc(R_MAX / 3,   "DGREEN", 0.003)

-- azimuth lines: 0, +-30, +-60
for _, a in ipairs({-60, -30, 0, 30, 60}) do
	local r = math.rad(a)
	local w = (a == 0 or a == -60 or a == 60) and 0.004 or 0.002
	AddElement(create_line(0, OWN_Y, 0, w, SU34AA, "DGREEN",
		{{0, 0}, {R_MAX * math.sin(r), R_MAX * math.cos(r)}}))
end

-- own jet
AddElement(create_line(0, OWN_Y, 0, 0.008, SU34AA, "MWHITE", {{-0.06, 0}, {0.06, 0}}))
AddElement(create_line(0, OWN_Y, 0, 0.008, SU34AA, "MWHITE", {{0, 0.05}, {0, -0.06}}))
AddElement(create_line(0, OWN_Y, 0, 0.006, SU34AA, "MWHITE", {{-0.025, -0.05}, {0.025, -0.05}}))

-- range labels (km) on the arcs
add_text_param(-R_MAX * 0.5 - 0.03,  OWN_Y + R_MAX * 0.866 + 0.04, "RANGE-SCALE", "%0.0f", SU34AA, mfd_strdefs_text, nil, "RightCenter")
add_text_param(-R_MAX * 0.333 - 0.03,  OWN_Y + R_MAX * 0.577 + 0.04, "SU34_MFD_RANGE_23", "%0.0f", SU34AA, mfd_strdefs_text, nil, "RightCenter")

-- mode text, top left
local bvr_txt = add_text("BVR", -0.85, 0.85, SU34AA, mfd_strdefs_digit, "FONT_GREEN", "LeftCenter")
bvr_txt.element_params = {BRT, "AA_SUBMODE"}
bvr_txt.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 0.9, 1.1}}
AddElement(bvr_txt)
local hmd_txt = add_text("HMD", -0.85, 0.85, SU34AA, mfd_strdefs_digit, "FONT_GREEN", "LeftCenter")
hmd_txt.element_params = {BRT, "AA_SUBMODE"}
hmd_txt.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, 1.9, 2.1}}
AddElement(hmd_txt)

local off_txt = add_text("RADAR OFF", 0, 0, SU34AA, mfd_strdefs_digit, "FONT_GREEN", "CenterCenter")
off_txt.element_params = {BRT, "RADARSTATE"}
off_txt.controllers    = {{"opacity_using_parameter", 0}, {"parameter_in_range", 1, -0.1, 0.1}}
AddElement(off_txt)

-- radar contacts
for ia = 1, 15 do
	local i = string.format("_%02d_", ia)
	local c 			= CreateElement "ceSimple"
	c.name  			= create_guid_string()
	c.init_pos			= {0, 0}
	c.parent_element 	= SU34AA.name
	c.element_params 	= {"SU34_MFD_C"..i.."X", "SU34_MFD_C"..i.."Y", "SU34_BVR_C"..i.."V"}
	c.controllers    	= {{"move_left_right_using_parameter", 0, 1}, {"move_up_down_using_parameter", 1, 1}, {"parameter_in_range", 2, 0.9, 1.1}}
	AddElement(c)
	AddElement(create_line(0, 0, 0, 0.018, c, "DGREEN", {{-0.04, 0}, {0.04, 0}}))
end

-- target designator: small rectangle with a line either side
local tdc 			= CreateElement "ceSimple"
tdc.name  			= create_guid_string()
tdc.init_pos		= {0, 0}
tdc.parent_element 	= SU34AA.name
tdc.element_params 	= {"SU34_MFD_TDC_X", "SU34_MFD_TDC_Y", "RADARSTATE"}
tdc.controllers    	= {{"move_left_right_using_parameter", 0, 1}, {"move_up_down_using_parameter", 1, 1}, {"parameter_in_range", 2, 0.9, 1.1}}
AddElement(tdc)
create_rect(0, 0, 0.05, 0.03, 0.005, tdc, "MWHITE")
AddElement(create_line(0, 0, 0, 0.004, tdc, "MWHITE", {{-0.12, 0}, {-0.05, 0}}))
AddElement(create_line(0, 0, 0, 0.004, tdc, "MWHITE", {{ 0.05, 0}, { 0.12, 0}}))

-- locked target
local stt 			= CreateElement "ceSimple"
stt.name  			= create_guid_string()
stt.init_pos		= {0, 0}
stt.parent_element 	= SU34AA.name
stt.element_params 	= {"SU34_MFD_STT_X", "SU34_MFD_STT_Y", "SU34_AA_LOCKED"}
stt.controllers    	= {{"move_left_right_using_parameter", 0, 1}, {"move_up_down_using_parameter", 1, 1}, {"parameter_in_range", 2, 0.9, 1.1}}
AddElement(stt)
AddCircle(0, 0, 0.05, 2, stt.name, false, "DYELLOW")

-- locked target data, top right
local lock_box 			 = CreateElement "ceSimple"
lock_box.name  			 = create_guid_string()
lock_box.init_pos		 = {0, 0}
lock_box.parent_element  = SU34AA.name
lock_box.element_params  = {"SU34_AA_LOCKED"}
lock_box.controllers     = {{"parameter_in_range", 0, 0.9, 1.1}}
AddElement(lock_box)
AddElement(add_text("LOCK", 0.85, 0.85, lock_box, mfd_strdefs_digit, "FONT_YELLOW", "RightCenter"))
add_text_param(0.85, 0.75, "SU34_STT_RANGE_KM", "%0.1f km", lock_box, mfd_strdefs_text, "FONT_YELLOW", "RightCenter")
