dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua")

purposes 	 	= {render_purpose.GENERAL,render_purpose.HUD_ONLY_VIEW}
indicator_type  = indicator_types.COLLIMATOR--[[HELMET--]]--[[COMMON--]]

try_find_assigned_viewport("avionics")

----------------------------------------------------------------------
init_pageID     	= 1

----------------------------------------------------------------------
BASE    	= 1
COMMON		= 2
PAGE1   	= 3
PAGE2  		= 4
PAGE3   	= 5

page_subsets  = {
	[BASE]    		= LockOn_Options.script_path.."HUD/Indicator_sm_mc/HUD_page_base.lua",   
	[COMMON]   		= LockOn_Options.script_path.."HUD/Indicator_sm_mc/HUD_page_common.lua",   
	[PAGE1]    		= LockOn_Options.script_path.."HUD/Indicator_sm_mc/HUD_NAV_page.lua",   
	[PAGE2]    		= LockOn_Options.script_path.."HUD/Indicator_sm_mc/HUD_AA_page.lua",   
	-- [PAGE3]    		= LockOn_Options.script_path.."HUD/Indicator_sm_mc/HUD_AG_page.lua",   
}

pages = {}
pages[1] = 	{
				BASE, COMMON, PAGE1, PAGE2, PAGE3
			}
				
 




