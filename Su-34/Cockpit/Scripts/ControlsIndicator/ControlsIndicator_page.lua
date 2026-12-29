dofile(LockOn_Options.common_script_path.."elements_defs.lua")
local texture_red = MakeMaterial("arcade.tga",{255, 0, 0, 255})

SetCustomScale(1.0)

function AddElement(object)
	object.screenspace = ScreenType.SCREENSPACE_TRUE
    object.use_mipfilter = true
    Add(object)
end

function AddText(label,font,param,base_name,x,y,p)

	local txt = CreateElement "ceStringPoly"
	txt.material = font
	txt.init_pos = { x , y }
	txt.alignment = "LeftCenter"
	txt.stringdefs = { 0.0025, 0.0007, 0, 0 }
	txt.use_mipfilter = true
	txt.h_clip_relation = h_clip_relations.COMPARE
	txt.level = DEFAULT_LEVEL
	-- txt.value = "TEST text"
	txt.formats = {tostring(label).." = %-2."..tostring(p).."f","%s"}
	txt.element_params = {tostring(param)}
	txt.controllers = {{"text_using_parameter",0,0}}
	txt.parent_element	= base_name
	AddElement(txt) 
	
end

function AddTextStr(label,font,param,base_name,x,y)

	local txt = CreateElement "ceStringPoly"
	txt.material = font
	txt.init_pos = { x , y }
	txt.alignment = "LeftCenter"
	txt.stringdefs = { 0.0025, 0.0007, 0, 0 }
	txt.use_mipfilter = true
	txt.h_clip_relation = h_clip_relations.COMPARE
	txt.level = DEFAULT_LEVEL
	-- txt.value = "TEST text"
	txt.formats = {"%s","%s"}
	txt.element_params = {tostring(param)}
	txt.controllers = {{"text_using_parameter",0,0}}
	txt.parent_element	= base_name
	AddElement(txt) 
	
end

local pitch_stick_real_range	= 9.03125
local pitch_stick_part_positive	= (5)/(5+17)
local pitch_stick_part_negative	= (17)/(5+17)
local roll_stick_real_range		= 11.875
local roll_stick_part_left		= 0.5
local roll_stick_part_right		= 0.5

local throttleMil				= 0.8

local aspect			= LockOn_Options.screen.aspect
local size_x			= 0.15	-- +-size_x
local size_y_positive	= size_x * 2.0 * pitch_stick_real_range / roll_stick_real_range * pitch_stick_part_positive
local size_y_negative	= size_x * 2.0 * pitch_stick_real_range / roll_stick_real_range * pitch_stick_part_negative
local tex_scale			= 0.25/size_x
local line_width		= (4.5/512)/tex_scale * 0.3


local roll_stick_movement           = 140
local k                             = size_x / roll_stick_movement
local pitch_stick_movement_positive = 0.76 * roll_stick_movement * 0.625 * k
local pitch_stick_movement_negative = 0.76 * roll_stick_movement * 0.375 * k
--[[
    CURR_SCREENSPACE_NONE = 0,
    CURR_SCREENSPACE_HUD_ONLY_VIEW = 1,
    CURR_SCREENSPACE_ARCADE = 2,
--]]

local ds				= 0.05 * size_x
local rud_shift			= 2*0.1*size_x
local rud_base_shift	= rud_shift --0.05*size_x
local rudder_shift		= 0.1*size_x

local orange_mat		= MakeMaterial("", {255, 100, 0, 50})
local green_mat		= MakeMaterial("", {0, 255, 0, 50})

local FONT = MakeFont({ used_DXUnicodeFontData = "font_dejavu_lgc_sans_condensed_17" }, { 255, 255, 255, 255 }) 

-- BASE -----------------------------------------------------------------------

local MFD_size = 0.7;
local half_size = MFD_size / 2

local x_init = 0.9
local y_init = 0.3

base				= CreateElement "ceMeshPoly"
base.name			= "base"
base.primitivetype	= "triangles"
base.material		= green_mat 
base.init_pos		= {x_init,y_init}
base.vertices		= {
	{-half_size,	half_size},
	{half_size,		half_size},
	{half_size,		-half_size},
	{-half_size,		-half_size}
}
base.indices		= default_box_indices
base.controllers	= {{"show"}}
base.h_clip_relation	= h_clip_relations.REWRITE_LEVEL
base.level			= DEFAULT_LEVEL
AddElement(base)

-- DATA ----------------------------------------------------------------------

local text_x_align = -0.25
local text_x_align2 = -0.0

local text_y_align = 0.3
local delta_y = 0.03

for vMFDPylons_id=1, 12 do
AddText("P:"..tostring(vMFDPylons_id), FONT, "PYLON"..vMFDPylons_id.."NBSTATIONCOUNT", base.name, text_x_align , text_y_align - (vMFDPylons_id * delta_y),1)
end
AddText("ShowCurtain", FONT, "ShowCurtain", base.name, text_x_align , text_y_align - (0 * delta_y),1)

-- AddText("IAS (Kts)", FONT, "PARAM_IAS_KTS", base.name, text_x_align , text_y_align - (1 * delta_y),1)
-- AddText("TAS (Kph)", FONT, "PARAM_TAS", base.name, text_x_align , text_y_align - (2 * delta_y),1)
-- AddText("Mach", FONT, "PARAM_Mach", base.name, text_x_align , text_y_align - (3 * delta_y),2)
-- AddText("RALT (m)", FONT, "PARAM_RALT", base.name, text_x_align , text_y_align - (4 * delta_y),1)
-- AddText("RALT (f)", FONT, "PARAM_RALT_FEET", base.name, text_x_align , text_y_align - (5 * delta_y),1)
-- AddText("Gs", FONT, "PARAM_Gs", base.name, text_x_align , text_y_align - (6 * delta_y),1)
-- AddText("AOA", FONT, "PARAM_AOA", base.name, text_x_align , text_y_align - (7 * delta_y),1)
-- AddText("Thrust", FONT, "PARAM_Thrust", base.name, text_x_align , text_y_align - (8 * delta_y),1)
-- AddText("Pitch", FONT, "PARAM_Pitch", base.name, text_x_align , text_y_align - (9 * delta_y),1)
-- AddText("Roll", FONT, "PARAM_Roll", base.name, text_x_align , text_y_align - (10 * delta_y),1)
-- AddText("Pitch M", FONT, "PARAM_PitchMoment", base.name, text_x_align , text_y_align - (11 * delta_y),1)
-- AddText("Roll M", FONT, "PARAM_RollMoment", base.name, text_x_align , text_y_align - (12 * delta_y),1)
-- AddText("Yaw M", FONT, "PARAM_YawMoment", base.name, text_x_align , text_y_align - (13 * delta_y),1)
-- AddText("Cd Total", FONT, "PARAM_CDTot", base.name, text_x_align , text_y_align - (14 * delta_y),5)
-- AddText("CL Total", FONT, "PARAM_CLTot", base.name, text_x_align , text_y_align - (15 * delta_y),5)
-- AddText("X Force", FONT, "PARAM_XForce", base.name, text_x_align , text_y_align - (16 * delta_y),1)
-- AddText("Y Force", FONT, "PARAM_YForce", base.name, text_x_align , text_y_align - (17 * delta_y),1)
-- AddText("Z Force", FONT, "PARAM_ZForce", base.name, text_x_align , text_y_align - (18 * delta_y),1)
-- AddText("mass", FONT, "PARAM_Mass", base.name, text_x_align , text_y_align - (19 * delta_y),1)

-- column 2

AddText("PARAM_H", FONT, "PARAM_H", base.name, text_x_align2 , text_y_align - (0 * delta_y),5)
AddText("ALT", FONT, "ALT_BARO", base.name, text_x_align2 , text_y_align - (1 * delta_y),5)
AddText("PARAM_QNH", FONT, "PARAM_QNH", base.name, text_x_align2 , text_y_align - (2 * delta_y),5)
AddText("PARAM_QFE", FONT, "PARAM_QFE", base.name, text_x_align2 , text_y_align - (3 * delta_y),5)
AddText("ATMO_P", FONT, "PARAM_ATMO_P", base.name, text_x_align2 , text_y_align - (4 * delta_y),1)
AddText("ALT", FONT, "ALT_BARO", base.name, text_x_align2 , text_y_align - (5 * delta_y),2)
AddText("ALT_QFE", FONT, "ALT_BARO_QFE", base.name, text_x_align2 , text_y_align - (6 * delta_y),5)

-- AddTextStr("PS1INPUT", FONT, "PS1INPUT", base.name, text_x_align2 , text_y_align - (6 * delta_y))
-- AddText("TC", FONT, "PARAM_ATMO_TC", base.name, text_x_align2 , text_y_align - (7 * delta_y),2)
-- AddText("NOWTIMEH", FONT, "NOWTIMEH", base.name, text_x_align2 , text_y_align - (8 * delta_y),5)
-- AddText("DAYTIME", FONT, "DAYTIME", base.name, text_x_align2 , text_y_align - (9 * delta_y),5)

AddText("MODECANNON" , FONT, "MODECANNON", base.name, text_x_align2 , text_y_align - (11 * delta_y),5)
AddText("GUNCOUNT" , FONT, "GUNCOUNT", base.name, text_x_align2 , text_y_align - (8 * delta_y),5)

-- AddText("PVIS"  , FONT, "PVIS" , base.name, text_x_align2 , text_y_align - (7 * delta_y),5)
-- AddText("PVIS1" , FONT, "PVIS1", base.name, text_x_align2 , text_y_align - (8 * delta_y),5)
-- AddText("PVIS2" , FONT, "PVIS2", base.name, text_x_align2 , text_y_align - (9 * delta_y),5)
-- AddText("PVIS3" , FONT, "PVIS3", base.name, text_x_align2 , text_y_align - (10 * delta_y),5)
-- AddTextStr("inputFREQ1" , FONT, "inputFREQ1", base.name, text_x_align2 , text_y_align - (10 * delta_y))

-- AddText("PILOT2O2LEVEL", FONT, "PILOT2O2LEVEL", base.name, text_x_align2 , text_y_align - (11 * delta_y),2)
-- AddText("MFD_VAC", FONT, "MFD_VAC", base.name, text_x_align2 , text_y_align - (12 * delta_y),2)
-- AddText("VACC", FONT, "VACC", base.name, text_x_align2 , text_y_align - (13 * delta_y),2)

-- AddText("Kelvins", FONT, "Kelvins", base.name, text_x_align2 , text_y_align - (14 * delta_y),2)


-- AddText("CD TOTAL", FONT, "PARAM_CDTOT", base.name, text_x_align2 , text_y_align - (9 * delta_y),5)
-- AddText("TERRAINHEIGHT", FONT, "TERRAINHEIGHT", base.name, text_x_align2 , text_y_align - (10 * delta_y),2)
-- AddText("HGTABOVE", FONT, "HGTABOVE", base.name, text_x_align2 , text_y_align - (11 * delta_y),2)
-- AddText("HGT", FONT, "HGT", base.name, text_x_align2 , text_y_align - (12 * delta_y),2)
-- AddText("HGTOBJ", FONT, "HGTOBJ", base.name, text_x_align2 , text_y_align - (13 * delta_y),2)

-- AddText("GEARSTATE", FONT, "GEARSTATE", base.name, text_x_align2 , text_y_align - (15 * delta_y),2)
-- AddText("TSD_MAP2_Y", FONT, "TSD_MAP2_Y", base.name, text_x_align2 , text_y_align - (16 * delta_y),5)
-- AddText("TSD_MAP2_X", FONT, "TSD_MAP2_X", base.name, text_x_align2 , text_y_align - (17 * delta_y),5)
-- AddText("TSD_MAP1_Y", FONT, "TSD_MAP1_Y", base.name, text_x_align2 , text_y_align - (18 * delta_y),5)
-- AddText("TSD_MAP1_X", FONT, "TSD_MAP1_X", base.name, text_x_align2 , text_y_align - (19 * delta_y),5)
-- AddText("FPM_VERT", FONT, "HUD_FPM_VERT", base.name, text_x_align2 , text_y_align - (19 * delta_y),5)
-- AddText("FPM_SLIDE", FONT, "HUD_FPM_SLIDE", base.name, text_x_align2 , text_y_align - (20 * delta_y),5)
-- AddText("NOWTIME1", FONT, "NOWTIME1", base.name, text_x_align2 , text_y_align - (19 * delta_y),5)
-- AddText("ITSDAYTIME", FONT, "ITSDAYTIME", base.name, text_x_align2 , text_y_align - (20 * delta_y),5)


-- STICK ----------------------------------------------------------------------
local stick_index_size = 0.1 * size_x
stick_position				= CreateElement "ceTexPoly"
stick_position.name			= "stick_position"
stick_position.vertices		= {	{-stick_index_size, -stick_index_size},
								{-stick_index_size,  stick_index_size},
								{ stick_index_size,  stick_index_size},
								{ stick_index_size, -stick_index_size}}
stick_position.indices		= default_box_indices
stick_position.material		= MakeMaterial("", {255, 0, 0, 125})
-- stick_position.tex_params	= {330/512, 365.5 / 512, 2*tex_scale, 2*tex_scale/0.8}
stick_position.init_pos = { 0 , 0 }
stick_position.element_params	= {	"PARAM_stick_pitch", "PARAM_stick_roll" }
stick_position.controllers	= {
	{"move_up_down_using_parameter", 0, -0.3 },
	{"move_left_right_using_parameter", 1, 0.3 }
}
stick_position.parent_element	= base.name
AddElement(stick_position)

--[[

Params list

PARAM_Mach
PARAM_TAS
PARAM_IAS
PARAM_SAS
PARAM_SV
PARAM_Heading
PARAM_MagHead
PARAM_SideSlip
PARAM_Roll
PARAM_Pitch
PARAM_TotalFuel
PARAM_AOA
PARAM_Takeoff
PARAM_TouchdownPARAM16.parameter_name   = PARAM_LiftLoad
PARAM_GroundStop
PARAM_Throttle
PARAM_RALT
PARAM_Lift
PARAM_Drag
PARAM_Thrust
PARAM_TDR
PARAM_PitchMoment
PARAM_StaticMargin

]]
local green_mat		= MakeMaterial("", {0, 0, 0, 50})

base				= CreateElement "ceMeshPoly"
base.name			= "base1"
base.primitivetype	= "triangles"
base.material		= green_mat 
base.init_pos		= {x_init,y_init - 1}
base.vertices		= {
	{-half_size,	half_size},
	{half_size,		half_size},
	{half_size,		-half_size},
	{-half_size,		-half_size}
}
base.indices		= default_box_indices
base.controllers	= {{"show"}}
base.h_clip_relation	= h_clip_relations.REWRITE_LEVEL
base.level			= DEFAULT_LEVEL
AddElement(base)


local aspect        = LockOn_Options.screen.aspect
local size          = 0.15
local tex_scale     = 0.25/size
local line_width    = (4.5/512)/tex_scale

local roll_stick_lim		        = 130
local pitch_stick_pos               = 120
local pitch_stick_neg               = 120
local rudder_lim	                = 81.5
local k                             = size / roll_stick_lim
local pitch_stick_movement_positive = pitch_stick_pos * k
local pitch_stick_movement_negative = pitch_stick_neg * k
--[[
    CURR_SCREENSPACE_NONE = 0,
    CURR_SCREENSPACE_HUD_ONLY_VIEW = 1,
    CURR_SCREENSPACE_ARCADE = 2,
--]]

local ds           = 0.05 * size
local collec_shift = 0.3*size
local rud_shift    = 0.1*size

local orange_mat   = MakeMaterial("",{255,100,0,50})

pitch_scale                = CreateElement "ceTexPoly"
pitch_scale.name		   = "pitch_scale"
pitch_scale.vertices       = {{-pitch_stick_movement_positive   , -line_width},
                              {-pitch_stick_movement_positive   ,  line_width},
                              { pitch_stick_movement_negative   ,  line_width},
                              { pitch_stick_movement_negative   , -line_width}}
pitch_scale.indices		   = default_box_indices
pitch_scale.material	   = texture_red
pitch_scale.init_rot       = {90,0,0}
pitch_scale.tex_params	   = {256/512,176.5/512,0.5*tex_scale,2*tex_scale}
pitch_scale.parent_element = base.name
AddElement(pitch_scale)

roll_scale                = CreateElement "ceTexPoly"
roll_scale.name		      = "roll_scale"
roll_scale.vertices       = {{-size   , -line_width},
                             {-size   ,  line_width},
                             { size   ,  line_width},
                             { size   , -line_width}}
roll_scale.indices		  = default_box_indices
roll_scale.material	      = texture_red
roll_scale.tex_params	  = {256/512,176.5/512,tex_scale,2*tex_scale}
roll_scale.parent_element = base.name
AddElement(roll_scale)

local stick_index_sz           = 0.1 * size

stick_position                  = CreateElement "ceTexPoly"
stick_position.name             = "stick_position"
stick_position.vertices         = {{-stick_index_sz, -stick_index_sz},
                                   {-stick_index_sz,  stick_index_sz},
                                   { stick_index_sz,  stick_index_sz},
                                   { stick_index_sz, -stick_index_sz}}
stick_position.indices          = default_box_indices
stick_position.material	       = texture_red
stick_position.tex_params	   = {330/512, 365.5 / 512, 2*tex_scale, 2*tex_scale/0.8}
-- stick_position.controllers    = {{"PARAM_stick_pitch", -size*100/roll_stick_lim,
                                                 -- size*100/roll_stick_lim},
                                 -- {"PARAM_stick_roll",  size*100/roll_stick_lim}}
stick_position.element_params	= {	"PARAM_stick_pitch", "PARAM_stick_roll" }
stick_position.controllers	= {
	{"move_up_down_using_parameter", 0, -size*100/roll_stick_lim, },
	{"move_left_right_using_parameter", 1, size*100/roll_stick_lim }
}								 
stick_position.parent_element = base.name
AddElement(stick_position)

rudder_scale                = Copy(roll_scale)
rudder_scale.init_pos       = {0,-(pitch_stick_movement_positive + 0.1*size)}
AddElement(rudder_scale)

rudder_index             = Copy(roll_scale)
rudder_index.vertices    = {{-2.0*line_width , -line_width},
                            {-2.0*line_width ,  line_width},
                            { 2.0*line_width ,  line_width},
                            { 2.0*line_width , -line_width}}
-- rudder_index.controllers = {{"PARAM_stick_yaw",size*81.5/rudder_lim},{"rotate",math.rad(90)}}
rudder_index.init_rot       = {90}
rudder_index.element_params	= {	"PARAM_stick_yaw"}
rudder_index.controllers	= {
	{"move_up_down_using_parameter", 0, size*81.5/rudder_lim }
}	
rudder_index.parent_element = rudder_scale.name
AddElement(rudder_index)
 
local rud_base			= CreateElement "ceSimple"
rud_base.name		    = "rud_base"
rud_base.init_pos 		= {-(size + rud_base_shift) ,0}
-- rud_base.init_rot       = {90}
rud_base.parent_element	= base.name
AddElement(rud_base)
 
-- THROTTLE SCALE -------------------------------------------------------------
throttle_scale					= Copy(pitch_scale)
throttle_scale.name				= "throttle_scale"
throttle_scale.vertices		= {	{-size_y_negative*1.15,	-line_width},
								{-size_y_negative*1.15,	line_width},
								{size_y_positive,	line_width},
								{size_y_positive,	-line_width}}
throttle_scale.init_pos			= {-(size_x + rud_base_shift + ds), 0}
throttle_scale.parent_element	= rud_base.name
AddElement(throttle_scale)

local throttleScaleL = size_y_negative*1.15 + size_y_positive
local throttleScaleD = -size_y_negative*1.15
idle_scale					= Copy(rudder_scale)
idle_scale.name				= "idle_scale"
idle_scale.vertices		= {	{-rud_shift*0.5,	-line_width},
							{-rud_shift*0.5,	line_width},
							{rud_shift*0.5,	line_width},
							{rud_shift*0.5,	-line_width}}
idle_scale.init_pos			= {0.1 * throttleScaleL + throttleScaleD, 0}
idle_scale.init_rot			= {-90,0,0}
idle_scale.parent_element	= throttle_scale.name
AddElement(idle_scale)

ab_scale				= Copy(idle_scale)
ab_scale.name			= "ab_scale"
ab_scale.vertices		= {	{-rud_shift*0.5,	-line_width},
							{-rud_shift*0.5,	line_width},
							{rud_shift*0.5,	line_width},
							{rud_shift*0.5,	-line_width}}
ab_scale.init_pos		= {0.77 * throttleScaleL + throttleScaleD, 0}
ab_scale.init_rot		= {-90,0,0}
ab_scale.parent_element	= throttle_scale.name
AddElement(ab_scale)

-- THROTTLE LEFT
throttleLeft_index					= Copy(roll_scale)
throttleLeft_index.vertices			= {	{-rud_shift,	-2*line_width},
										{-rud_shift,	2*line_width},
										{0*rud_shift,		2*line_width},
										{0*rud_shift,		-2*line_width}}
throttleLeft_index.init_pos			= {throttleScaleD, 0}
throttleLeft_index.init_rot			= {-90,0,0}
-- throttleLeft_index.controllers		= {{"throttlePos", 0, throttleScaleL},
									-- {"scale",1.0, 2.0}}
throttleLeft_index.element_params	= {	"PARAM_Thrust_left"}
throttleLeft_index.controllers	= {
	{"move_up_down_using_parameter", 0, throttleScaleL }
}										
throttleLeft_index.parent_element	= throttle_scale.name
AddElement(throttleLeft_index)

-- THROTTLE RIGHT
throttleRight_index					= Copy(roll_scale)
throttleRight_index.vertices		= {	{-0*rud_shift,	-2*line_width},
										{-0*rud_shift,	2*line_width},
										{rud_shift,		2*line_width},
										{rud_shift,		-2*line_width}}
throttleRight_index.init_pos		= {throttleScaleD, 0}
throttleRight_index.init_rot		= {-90,0,0}
-- throttleRight_index.controllers		= {{"throttlePos", 1, throttleScaleL},
									-- {"scale",1.0, 2.0}}
throttleRight_index.element_params	= {	"PARAM_Thrust_right"}
throttleRight_index.controllers	= {
	{"move_up_down_using_parameter", 0, throttleScaleL }
}									
throttleRight_index.parent_element	= throttle_scale.name
AddElement(throttleRight_index)