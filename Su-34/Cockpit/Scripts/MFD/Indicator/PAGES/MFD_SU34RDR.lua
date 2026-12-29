
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local G, W, FG, FW = "SU34_YG", "SU34_WHITE", "SU34_F_YG", "SU34_F_WHITE"
local ROOT = su34_page_root(SUB_PAGE_ID.SU34RDR)
su34_page_mark(ROOT, 2, G)

su34_text("ИЗЛ", -0.80, 0.86, ROOT, FW, SU34_T_SMALL, "LeftCenter")
local off = su34_node(0, 0, ROOT, {"SU34_RDR_ON"}, {{"parameter_in_range", 0, -0.1, 0.5}})
su34_text("НЕ ВКЛ", -0.56, 0.86, off, FW, SU34_T_SMALL, "LeftCenter")
local on = su34_node(0, 0, ROOT, {"SU34_RDR_ON"}, {{"parameter_in_range", 0, 0.5, 1.1}})
su34_text("ВКЛ", -0.56, 0.86, on, FG, SU34_T_SMALL, "LeftCenter")
su34_ptext("SU34_CLOCK", "%s", 0.82, 0.86, ROOT, FW, SU34_T_SMALL, "RightCenter")

su34_text("ПАН", -0.62, -0.50, ROOT, FG, SU34_T_SMALL, "LeftCenter")
su34_text("ПО 1", 0, -0.82, ROOT, FG, SU34_T_SMALL)
su34_rect(SU34_KEY_BOT[1], -0.94, 0.075, 0.035, 0.005, ROOT, G)
su34_text("ВВ", SU34_KEY_BOT[1], -0.94, ROOT, FG, SU34_T_SMALL)
su34_night_dim(ROOT)
