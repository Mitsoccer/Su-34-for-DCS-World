-- Su-34 NAV HUD indicator (not registered at the moment, see device_init.lua).

dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua")

purposes 	 	= {render_purpose.GENERAL, render_purpose.HUD_ONLY_VIEW}
indicator_type  = indicator_types.COLLIMATOR

try_find_assigned_viewport("avionics")

init_pageID = 1
BASE = 1
NAV  = 2

page_subsets = {
	[BASE] = LockOn_Options.script_path.."Su34/HUD/hud_base.lua",
	[NAV]  = LockOn_Options.script_path.."Su34/HUD/hud_nav.lua",
}
pages = { [1] = { BASE, NAV } }
