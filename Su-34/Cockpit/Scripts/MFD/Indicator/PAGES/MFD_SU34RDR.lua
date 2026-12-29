
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local G, W, FG, FW = "SU34_YG", "SU34_WHITE", "SU34_F_YG", "SU34_F_WHITE"
local ROOT = su34_page_root(SUB_PAGE_ID.SU34RDR)
su34_page_mark(ROOT, 2)

su34_text("EMIT", -0.80, 0.86, ROOT, FW, SU34_T_SMALL, "LeftCenter")
local off = su34_node(0, 0, ROOT, {"SU34_RDR_ON"}, {{"parameter_in_range", 0, -0.1, 0.5}})
su34_text("OFF", -0.56, 0.86, off, FW, SU34_T_SMALL, "LeftCenter")
local on = su34_node(0, 0, ROOT, {"SU34_RDR_ON"}, {{"parameter_in_range", 0, 0.5, 1.1}})
su34_text("ON", -0.56, 0.86, on, FG, SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_CLOCK", "%s", 0.82, 0.86, ROOT, FW, SU34_T_SMALL, "RightCenter")

su34_draw_keys(ROOT, "RDR", 0.93, -0.94)
su34_night_dim(ROOT)
