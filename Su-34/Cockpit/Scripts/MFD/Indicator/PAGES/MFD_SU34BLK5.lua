dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_def.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/PAGES/su34_mfd_common.lua")

local ROOT = su34_page_root(SUB_PAGE_ID.SU34BLK5)
su34_page_mark(ROOT, 5, "SU34_YG")
su34_night_dim(ROOT)
