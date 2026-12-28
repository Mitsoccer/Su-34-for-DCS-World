dofile(LockOn_Options.common_script_path.."elements_defs.lua")
dofile(LockOn_Options.script_path.."materials.lua")
 
SetScale(FOV)

UFCP_DEFAULT_LEVEL = 4
UFCP_DEFAULT_NOCLIP_LEVEL  = UFCP_DEFAULT_LEVEL - 1

local UFCP_Contrast = 100
local BASE_COLOR  = {255,255,0,255}
local BASE_COLOR2 = {0,255,0,255} --128,165,0,120
local BASE_GREEN   = {0, 210, 0, 255}
local BASE_YELLOW  = {255,255,0,255}

stringdefs   = {0.0065, 0.006}
stringdefsSM = {0.008 , 0.004}

local aspect       = 1

TextureSize		= 9.03
TextureScale	= 1.0

-- *******************************************************************

function SetCenterOrigin(object)
	object.parent_element =  "CenterOrigin"
end

function AddElement(object)
    object.use_mipfilter    = false
	object.additive_alpha   = false
	object.h_clip_relation  = h_clip_relations.COMPARE
	object.level			= UFCP_DEFAULT_LEVEL
    Add(object)
end

function use_mipfilter(object)
	if mip_filter_used then
		object.use_mipfilter = true
	end
end

function AddText(Xpos, Ypos, Controllers, Value, vformat, vType, vparent_element)
		vstringdefs = stringdefs
		vFONT_NAV   = fonts["font_DED_yellow"]
		if vType == "SM" then
			vFONT_NAV = fonts["font_green"]
			vstringdefs = stringdefsSM		
		end
		local txt			= CreateElement "ceStringPoly"
		txt.name			=  create_guid_string()
		txt.material		= vFONT_NAV
		txt.stringdefs		= vstringdefs
		txt.init_pos		= {Xpos, Ypos, 0.0}
		txt.formats			= {vformat}
		txt.alignment	    = "LeftCenter"
		txt.parent_element	= vparent_element.name
		txt.element_params  = {"UFC1BRT", Controllers, "UFCP1POWER_STATE"}
		txt.controllers     = {{"opacity_using_parameter",0}, {"text_using_parameter",1}, {"parameter_in_range" ,2,0.9,1.1}} 
		if Value ~= nil then
			txt.value		= Value
		else
			txt.value		= ""
		end
		use_mipfilter(txt)
		AddElement(txt)
end