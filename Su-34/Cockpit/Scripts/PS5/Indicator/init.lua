dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua")
dofile(LockOn_Options.script_path.."MFD/Indicator/utils.lua")


indicator_type       = indicator_types.COMMON----------------------
init_pageID     = 1

BASE    = 1
INDICATION = 2

page_subsets  = {
[BASE]    		= LockOn_Options.script_path.."PS5/Indicator/base_page.lua",
[INDICATION]    = LockOn_Options.script_path.."PS5/Indicator/indication_page.lua",
}
pages = 
{
	{
	 BASE,
	 INDICATION
	 },
}

local w = LockOn_Options.screen.width;
local h = LockOn_Options.screen.height;
local default_viewport = try_find_assigned_viewport('SU30_PS5S1', 'PS5S1')
 
local hud_only_view_position = best_fit_rect(1 , 100, w/3 , h * 50/120, Viewport_Align.left, Viewport_Align.vcenter, aspect)
dedicated_viewport           = hud_only_view_position
dedicated_viewport_arcade    = hud_only_view_position

if default_viewport then
	dedicated_viewport = {default_viewport.x, default_viewport.y, default_viewport.width, default_viewport.height}
	dedicated_viewport_arcade = {default_viewport.x, default_viewport.y, default_viewport.width, default_viewport.height}
	purposes                  = {render_purpose.GENERAL, render_purpose.SCREENSPACE_INSIDE_COCKPIT, render_purpose.HUD_ONLY_VIEW}
	render_target_always      = true
end
 