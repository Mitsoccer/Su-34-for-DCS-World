dofile(LockOn_Options.common_script_path.."devices_defs.lua")
dofile(LockOn_Options.common_script_path.."ViewportHandling.lua") 

indicator_type 	= indicator_types.HELMET	
purposes 	   	= {render_purpose.GENERAL} 
-- indicator_type = indicator_types.COLLIMATOR
-- purposes       = {render_purpose.GENERAL, render_purpose.HUD_ONLY_VIEW}
init_pageID     	= 1

BASE    = 1 

BASE    	= 1
COMMON		= 2

page_subsets  = {
	[BASE]    		= LockOn_Options.script_path.."HMD/Indicator/HMD_base_page.lua",   
	[COMMON]   		= LockOn_Options.script_path.."HMD/Indicator/HMD_indication_page.lua",   
}

pages = {}
pages[1] = 	{
				BASE,COMMON
			}
				
 

