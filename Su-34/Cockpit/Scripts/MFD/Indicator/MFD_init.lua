dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua") 
dofile(LockOn_Options.script_path.."MFD/Indicator/utils.lua")

SU30MFD_ID = get_param_handle("SU30MFD_ID")
SU30MFDID = SU30MFD_ID:get()

indicator_type = indicator_types.COMMON
purposes       = {render_purpose.GENERAL, render_purpose.HUD_ONLY_VIEW}

dofile(LockOn_Options.script_path.."MFD/Indicator/MFD_pages_id.lua")
 
page_subsets  = {
	[SUB_PAGE_ID.BASE] = LockOn_Options.script_path.."MFD/Indicator/PAGES/MFD_SU34_ALL.lua",
}

pages = {
	[PAGE_ID] = {SUB_PAGE_ID.BASE},
}
 
init_pageID = 1
 
if SU30MFDID < 3 then
	local w = LockOn_Options.screen.width;
	local h = LockOn_Options.screen.height;
	local default_viewport = try_find_assigned_viewport('SU30_SU30MFD'..SU30MFDID, 'SU30MFD'..SU30MFDID)

	local hud_only_view_position = best_fit_rect((SU30MFDID) * (w/3) , h * (1 - 50/120), w/3 , h * 50/120, Viewport_Align.left, Viewport_Align.vcenter, aspect)
	dedicated_viewport           = hud_only_view_position
	dedicated_viewport_arcade    = hud_only_view_position

	if default_viewport then
		dedicated_viewport = {default_viewport.x, default_viewport.y, default_viewport.width, default_viewport.height}
		dedicated_viewport_arcade = {default_viewport.x, default_viewport.y, default_viewport.width, default_viewport.height}
		purposes                  = {render_purpose.GENERAL, render_purpose.SCREENSPACE_INSIDE_COCKPIT, render_purpose.HUD_ONLY_VIEW}
		render_target_always      = true
	end
else
	local w = LockOn_Options.screen.width;
	local h = LockOn_Options.screen.height;
	local default_viewport = try_find_assigned_viewport('SU30_SU30MFD'..SU30MFDID, 'SU30MFD'..SU30MFDID)

	local hud_only_view_position = best_fit_rect((-SU30MFDID) * (w/3) , h * (1 - 50/120), w/3 , h * 50/120, Viewport_Align.left, Viewport_Align.vcenter, aspect)
	dedicated_viewport           = hud_only_view_position
	dedicated_viewport_arcade    = hud_only_view_position

	if default_viewport then
		dedicated_viewport = {default_viewport.x, default_viewport.y, default_viewport.width, default_viewport.height}
		dedicated_viewport_arcade = {default_viewport.x, default_viewport.y, default_viewport.width, default_viewport.height}
		purposes                  = {render_purpose.GENERAL, render_purpose.SCREENSPACE_INSIDE_COCKPIT, render_purpose.HUD_ONLY_VIEW}
		render_target_always      = true
	end
end
