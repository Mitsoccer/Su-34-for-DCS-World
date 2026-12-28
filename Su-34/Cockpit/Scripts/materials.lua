dofile(LockOn_Options.script_path.."fonts.lua")

materials = {}
fonts = {}

materials["green"]	= {0,200,0,255}
materials["white"]	= {255, 255, 255, 255}
materials["cyan"]	= {0, 255, 255, 255}
materials["amber"]	= {255, 194, 0, 255}
materials["red"]	= {255, 0, 0, 255}
materials["black"]	= {0, 0, 0, 255}
materials["FONT_DED"] = {121, 255, 19, 255}	-- {251, 220, 0, 255}

local BASE_COLOR_GREEN1  = {0,255,0, 255}
local BASE_COLOR_GREEN  = {0,200,0,255}
local BASE_YELLOW  = {255,255,0,255}
 
fonts["font_green"]   = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"},BASE_COLOR_GREEN1)
fonts["font_yellow"]  = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"},BASE_YELLOW)

fonts["font_DED_green"]			=  MakeFont(fontdescription["su30_font_DED"], BASE_COLOR_GREEN1 )
fonts["font_DED_yellow"]		=  MakeFont(fontdescription["su30_font_DED"], BASE_YELLOW )

-- fonts["font_DED_yellow"]		=  MakeFont(fontdescription["su30_font_DED"], BASE_COLOR_GREEN )
fonts["su30_font_arial_yellow"]	=  MakeFont(fontdescription["su30_font_arial"], BASE_YELLOW )

fonts["font_cockpit_rus_2"]		= MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_cockpit_rus_2"}, BASE_COLOR_GREEN1) 


textures = {}
local ResourcesPath = LockOn_Options.script_path.."../IndicationResources/"
textures["ARCADE"]							= {"arcade.tga",	materials["red"]}		-- Control Indicator
textures["ARCADE_WHITE"]					= {"arcade.tga",	materials["white"]}				-- Control Indicator

local MFD_IND_TEX_PATH       = LockOn_Options.script_path .. "Resources/"  
preload_texture = 
{
	MFD_IND_TEX_PATH .. "MFD/VSD-BG.tga",
	MFD_IND_TEX_PATH .. "MFD/MFWS-ELEMENTS.tga",
	MFD_IND_TEX_PATH .. "MFD/MASD-ELEMENTS.tga",
	MFD_IND_TEX_PATH .. "MFD/VSD-ELEMENTS.tga",
	MFD_IND_TEX_PATH .. "MFD/MFWS-AEP.tga",
	
	MFD_IND_TEX_PATH .. "MFD/VSD-BG_SM.tga",
	MFD_IND_TEX_PATH .. "MFD/MFWS-ELEMENTS_SM.tga",
	MFD_IND_TEX_PATH .. "MFD/MASD-ELEMENTS_SM.tga",
	MFD_IND_TEX_PATH .. "MFD/VSD-ELEMENTS_SM.tga",
	MFD_IND_TEX_PATH .. "MFD/MFWS-AEP_SM.tga",
	MFD_IND_TEX_PATH .. "MFD/TSD-Compass.tga",
}


