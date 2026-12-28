dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua") 
dofile(LockOn_Options.script_path.."MFD/Indicator/utils.lua")

 
indicator_type = indicator_types.COMMON
purposes       = {render_purpose.GENERAL, render_purpose.HUD_ONLY_VIEW}

BASE       = 1
INDICATION = 2

page_subsets  = {
	[BASE]    		= LockOn_Options.script_path.."UFCP/Indicator/base_page.lua",
	[INDICATION]    = LockOn_Options.script_path.."UFCP/Indicator/indication_sm.lua",
}

pages = 
{
	{ BASE, INDICATION },
}

init_pageID     = BASE
 