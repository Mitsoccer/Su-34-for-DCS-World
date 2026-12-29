-- HUD der Su-34 (Navigationsmodus).
-- Die Seiten stammen aus HUD/Indicator_mk (Codename Flanker, Su-30MKM).
dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua")

purposes       = {render_purpose.GENERAL, render_purpose.HUD_ONLY_VIEW}
indicator_type = indicator_types.COLLIMATOR

try_find_assigned_viewport("avionics")

init_pageID = 1

BASE   = 1
COMMON = 2
NAV    = 3

page_subsets = {
	[BASE]   = LockOn_Options.script_path.."HUD/Indicator_su34/base.lua",
	[COMMON] = LockOn_Options.script_path.."HUD/Indicator_mk/HUD_page_common.lua",
	[NAV]    = LockOn_Options.script_path.."HUD/Indicator_mk/HUD_NAV_page.lua",
}

pages = {}
pages[1] = {BASE, COMMON, NAV}
