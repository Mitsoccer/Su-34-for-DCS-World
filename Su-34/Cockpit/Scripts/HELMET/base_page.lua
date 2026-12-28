dofile(LockOn_Options.common_script_path.."elements_defs.lua")
dofile(LockOn_Options.script_path.."materials.lua")

DEFAULT_LEVEL = 12
NOCLIP_LEVEL = DEFAULT_LEVEL - 1
CLIP_LEVEL = DEFAULT_LEVEL + 1

local BASE_COLOR2 = {0,100,0,255} 
local TST = MakeMaterial(nil,{0,100,0,255})
local HELMETRETICAL  =  MakeMaterial(LockOn_Options.script_path.."/Resources/SG/helmet_retical.tga", {10, 10, 10, 200} ) -- image of the fixed net
local CROSSRETICAL   =  MakeMaterial(LockOn_Options.script_path.."/Resources/SG/su30_cross.png", {255, 255, 255, 190} ) -- image of the fixed net
local DEBUG_BACKGROUND   =  MakeMaterial(nil,{0,0,0,80})

local SG0 =  MakeMaterial(LockOn_Options.script_path.."/Resources/SG/SunGlass.dds", BASE_COLOR2) -- image of the fixed net
local SG  =  MakeMaterial(LockOn_Options.script_path.."/Resources/SG/SunGlass Black (Gradient).dds", BASE_COLOR2) -- image of the fixed net
local SG1 =  MakeMaterial(LockOn_Options.script_path.."/Resources/SG/SunGlass Black (Solid).dds", BASE_COLOR2) -- image of the fixed 

-- SetCustomScale(1.0)

dl=LockOn_Options.screen.aspect -- demi-largeur
dh=LockOn_Options.screen.width/LockOn_Options.screen.height
log.info("SURA: log")
log.info("GetScale(): "..GetScale())
log.info("dl: "..tostring(dl))
log.info("dh: "..tostring(dh))
base					= CreateElement "ceMeshPoly"
base.name				= create_guid_string()
base.primitivetype		= "triangles"
base.material			= TST
base.vertices			= {{-dl, dh},{-dl,  -dh}, { dl,  -dh},{ dl, dh}}        
base.indices			= default_box_indices
base.init_pos			= {0,0} -- centre ecran si ScreenType.SCREENSPACE_TRUE
base.h_clip_relation	= h_clip_relations.REWRITE_LEVEL
base.level				= NOCLIP_LEVEL
base.isvisible		= false

if not LockOn_Options.screen.oculus_rift then
	base.screenspace = ScreenType.SCREENSPACE_TRUE
end

Add(base)

total_field_of_view 			= CreateElement "ceMeshPoly"
total_field_of_view.name 			= create_guid_string()
total_field_of_view.primitivetype 	= "triangles"
total_field_of_view.vertices		= {{-dl, dh},{-dl,  -dh}, { dl,  -dh},{ dl, dh}}   
total_field_of_view.indices		 	= default_box_indices
total_field_of_view.material		= TST
total_field_of_view.h_clip_relation = h_clip_relations.INCREASE_IF_LEVEL
total_field_of_view.level			= NOCLIP_LEVEL
total_field_of_view.isvisible		= false
total_field_of_view.parent_element	= base.name

if not LockOn_Options.screen.oculus_rift then
	total_field_of_view.screenspace = ScreenType.SCREENSPACE_TRUE
end

Add(total_field_of_view)

texture_size=2048 -- 2048x2048
-- pour remplir tout l'écran
-- fonctionne jusqu'à 1920
coeff=2
if LockOn_Options.screen.width > 1920 then
	coeff=2 * LockOn_Options.screen.width/1920
end
log.info("coeff: "..tostring(coeff))
tex_scale = LockOn_Options.screen.height/(coeff*texture_size)
log.info("tex_scale: "..tostring(tex_scale))
dlpix=0.5 /tex_scale
dhpix=0.5 /tex_scale
log.info("dlpix: "..tostring(dlpix))
log.info("dhpix: "..tostring(dhpix))

aspect = GetAspect()

SG				= CreateElement "ceTexPoly"
SG.name			= create_guid_string()
SG.vertices		= {{-dlpix, dhpix}, {-dlpix, -dhpix},{dlpix, -dhpix}, {dlpix, dhpix}}
SG.indices		= default_box_indices
SG.tex_params 	= {0.5, 0.5, tex_scale, tex_scale} -- pos x centre, pos y centre texture
SG.init_pos		= {0, -0.5, 0}
SG.material		= SG1
SG.use_mipfilter	= true
SG.isvisible		= true
SG.h_clip_relation	= h_clip_relations.COMPARE
SG.element_params	= {"SUNGLASS"}
SG.controllers		= {{"move_up_down_using_parameter",0,(-1/tex_scale)}}
SG.level			= DEFAULT_LEVEL
SG.parent_element	= base.name

if not LockOn_Options.screen.oculus_rift then
	SG.screenspace = ScreenType.SCREENSPACE_TRUE
end
Add(SG)

SG1					= Copy(SG)
SG1.material		= SG1
Add(SG1)

--*********************
-- frame_mover is positioned as pivot for the rotation
frame_mover           = CreateElement "ceSimple"
frame_mover.name      = create_guid_string()
frame_mover.init_pos  = { 0.326, 1.46, 0}
frame_mover.init_rot  = { 0, 0, 0 }
frame_mover.init_rot  = { 75, 0 }
frame_mover.element_params    = {"HELMETRETICAL"}
frame_mover.controllers       = {{"rotate_using_parameter",0, math.rad(-90) }}
if not LockOn_Options.screen.oculus_rift then
	frame_mover.screenspace = ScreenType.SCREENSPACE_TRUE
end
Add(frame_mover)

local frame_size_width = 0.835
local frame_size_height = frame_size_width / 4 -- 4 is width/height of frame texture
local frame_texture_pivot_x = 0.5                                   	-- pivot at center of texture
local frame_texture_pivot_y = 0.5                                 		-- pivot at center of texture
local frame_texture_size = 1 											-- we will take 75% of the texture
local texture_scale_x = (frame_texture_size / frame_size_width) / 2 	-- calculate scale factor x
local texture_scale_y = (frame_texture_size / frame_size_height) / 2 	-- calculate scale factor y
local frame_rotation_pivot_x = -frame_size_width
local frame_rotation_pivot_y = 0.75 * frame_size_height
 
-- Used to display monocle frame of sura
frame           = CreateElement "ceTexPoly"
frame.name      = create_guid_string()
frame.vertices  =   {
	{ -frame_size_width, -frame_size_height},
	{ -frame_size_width,  frame_size_height},
	{  frame_size_width,  frame_size_height},
	{  frame_size_width, -frame_size_height}
}
frame.indices   = default_box_indices
frame.material  = HELMETRETICAL
frame.parent_element = frame_mover.name
if not LockOn_Options.screen.oculus_rift then
	frame.screenspace = ScreenType.SCREENSPACE_TRUE
end
frame.tex_params= {frame_texture_pivot_x, frame_texture_pivot_y, texture_scale_x, texture_scale_y}
frame.init_pos  = { frame_rotation_pivot_x, frame_rotation_pivot_y, 0 }
Add(frame)

local element_size = 1 / 14.25            						-- element size is 1/10 of the screen
local texture_pivot_x = 0.5                                 -- pivot at center of texture
local texture_pivot_y = 0.5                                 -- pivot at center of texture
local texture_size = 0.75 									-- we will take 75% of the texture
local texture_scale_x = (texture_size / element_size) / 2 	-- calculate scale factor x
local texture_scale_y = (texture_size / element_size) / 2 	-- calculate scale factor y
 
frame_cross           = CreateElement "ceTexPoly"
frame_cross.name      = create_guid_string()
frame_cross.vertices = {
							{ -element_size, -element_size},
							{ -element_size,  element_size},
							{  element_size,  element_size},
							{  element_size, -element_size}
						}
frame_cross.indices   = default_box_indices
frame_cross.material  = CROSSRETICAL
frame_cross.parent_element = frame.name
frame_cross.tex_params = {texture_pivot_x, texture_pivot_y, texture_scale_x, texture_scale_y}   -- factors are used position the cross relative to frame width and height
frame_cross.init_pos   = {-0.78 * frame_size_width, frame_size_height * 0.070, 0}
frame_cross.init_rot   = { 6,0}													  -- the reticle needs to be rotated, so it ends with proper orientation when active
frame_cross.additive_alpha  = true
frame_cross.collimated     = false
frame_cross.element_params = {"HELMETRETICALBRT"}
frame_cross.controllers	= {{"parameter_in_range" ,0,0,2.0}}
if not LockOn_Options.screen.oculus_rift then
	frame_cross.screenspace = ScreenType.SCREENSPACE_TRUE
end
Add(frame_cross)
 