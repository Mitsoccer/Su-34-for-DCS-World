dofile(LockOn_Options.common_script_path.."elements_defs.lua")
HMD_IND_TEX_PATH        = LockOn_Options.script_path .. "Resources/"  
SetScale(FOV)
-- SetScale(MILLYRADIANS)

HMD_init_pos = {-0,0}

HMD_SCALE = 1

SetScale(FOV) -- MILLIRADIANS
use_mipfilter = true

HMD_FOV_LEVEL = 2
HMD_DEFAULT_LEVEL = HMD_FOV_LEVEL + 1

default_eye_distance = 0.58542335
HMD_zone = default_eye_distance*math.tan(math.rad(11.2))

stringdefs = {0.012,0.75 * 0.012, 0, 0}
HMD_strdefs_text  = {0.015,0.0035, 0, 0}
HMD_strdefs_indc  = {0.025,0.01, 0, 0}

box_indices =
{
	0,1,2;0,2,3
}

aspect = GetAspect()

materials = {}
materials["BASE_GREEN"] = {0, 80, 0, 255}
-- materials["BASE_GREEN"] = {79, 151, 17, 255}
materials["DGREEN"]  = MakeMaterial(nil, materials["BASE_GREEN"])
materials["MWHITE"]  = MakeMaterial(nil, {255,255,255, 255})

DEGREE_TO_MRAD = 17.4532925199433
DEGREE_TO_RAD  = 0.0174532925199433
RAD_TO_DEGREE  = 57.29577951308233
MRAD_TO_DEGREE = 0.05729577951308233
 
HMD_DEFAULT_LEVEL = 7                               
HMD_DEFAULT_NOCLIP_LEVEL  = HMD_DEFAULT_LEVEL - 1  
 
DEBUG_COLOR                 = {0,255,0,200}
HMD_DAY_COLOR               = {255,255,255,255}

HUDELEMENT = MakeMaterial(HMD_IND_TEX_PATH.."HUD/hud.png", materials["BASE_GREEN"])
HEADINGTAPE = MakeMaterial(HMD_IND_TEX_PATH.."HUD/headingtape_hud.png", materials["BASE_GREEN"])

default_HMD_x = 512
default_HMD_y = 512

default_HMD_z_offset = 0.8
default_HMD_rot_offset = 30

-- materials = {}
materials["DBG_GREEN"]   = {0, 80, 0, 255}

fonts = {}
fonts["FONT_GREEN"]   = MakeFont({used_DXUnicodeFontData = "font_cockpit_rus_2"}, materials["DBG_GREEN"],40,"test_font") --this is font object declaration. Mig-21 does not have fonts, therefore disabled.

FONT_SCALE = 1
FONT_SIZE  = 0.005
FONT_W = FONT_SIZE * 144 / 128
FONT_H = FONT_W * FONT_SCALE
CMFD_STRINGDEFS_DEF  = {0.80 * FONT_W, 0.80 * FONT_W, 0, 0}

function HMD_vert_gen(width, height)
    return {{(0 - width) / 2 / default_HMD_x , (0 + height) / 2 / default_HMD_y},
    {(0 + width) / 2 / default_HMD_x , (0 + height) / 2 / default_HMD_y},
    {(0 + width) / 2 / default_HMD_x , (0 - height) / 2 / default_HMD_y},
    {(0 - width) / 2 / default_HMD_x , (0 - height) / 2 / default_HMD_y},}
end

function HMD_duo_vert_gen(width, total_height, not_include_height)
    return {
        {(0 - width) / 2 / default_HMD_x , (0 + total_height) / 2 / default_HMD_y},
        {(0 + width) / 2 / default_HMD_x , (0 + total_height) / 2 / default_HMD_y},
        {(0 + width) / 2 / default_HMD_x , (0 + not_include_height) / 2 / default_HMD_y},
        {(0 - width) / 2 / default_HMD_x , (0 + not_include_height) / 2 / default_HMD_y},
        {(0 + width) / 2 / default_HMD_x , (0 - not_include_height) / 2 / default_HMD_y},
        {(0 - width) / 2 / default_HMD_x , (0 - not_include_height) / 2 / default_HMD_y},
        {(0 + width) / 2 / default_HMD_x , (0 - total_height) / 2 / default_HMD_y},
        {(0 - width) / 2 / default_HMD_x , (0 - total_height) / 2 / default_HMD_y},
    }
end

function tex_coord_gen(x_dis,y_dis,width,height,size_X,size_Y)
    return {{x_dis / size_X , y_dis / size_Y},
			{(x_dis + width) / size_X , y_dis / size_Y},
			{(x_dis + width) / size_X , (y_dis + height) / size_Y},
			{x_dis / size_X , (y_dis + height) / size_Y},}
end

function mirror_tex_coord_gen(x_dis,y_dis,width,height,size_X,size_Y)
    return {{(x_dis + width) / size_X , y_dis / size_Y},
			{x_dis / size_X , y_dis / size_Y},
			{x_dis / size_X , (y_dis + height) / size_Y},
			{(x_dis + width) / size_X , (y_dis + height) / size_Y},}
end

function AddElementHUD(object)
	object.h_clip_relation  = h_clip_relations.COMPARE
	object.level			= HMD_DEFAULT_LEVEL  
    object.use_mipfilter    = false
    object.additive_alpha   = true
    object.collimated       = false
    Add(object)
end

function AddElementHUD2(object)
    if object.name == nil or string.len(object.name) < 1 then
        object.name        = create_guid_string()
    end
    if type(object.stringdefs) ~= "table" or next(object.stringdefs) == nil then
        object.stringdefs        = CMFD_STRINGDEFS_DEF
    end
    if object.h_clip_relation == nil then
        object.h_clip_relation   = h_clip_relations.COMPARE
    end
    object.use_mipfilter    = true
    object.additive_alpha   = true
    object.collimated       = true	
    Add(object)
end

function AddElement(object)
	object.h_clip_relation  = h_clip_relations.compare
	object.level			= HMD_DEFAULT_LEVEL
	-- object.isdraw           = true
    -- object.isvisible        = true
    object.use_mipfilter    = true
    -- object.additive_alpha   = true
    object.collimated       = true
	object.change_opacity	= true
    Add(object)
end

function AddElementObject(object)
    if (object.name == nil) or (string.len(object.name) < 1) then
        object.name            = create_guid_string()
    end
    if (type(object.stringdefs) ~= "table") or (next(object.stringdefs) == nil) then
        object.stringdefs      = CMFD_STRINGDEFS_DEF
    end
    if (object.h_clip_relation == nil) then
        object.h_clip_relation = h_clip_relations.COMPARE
    end 
    
    if (object.level == nil) or (object.level < HMD_DEFAULT_LEVEL) then
        object.level        = HMD_DEFAULT_LEVEL
    end
    object.use_mipfilter    = true
    object.additive_alpha   = true
    object.collimated       = false
    Add(object)
end
 
function AddElementObject2(object)
    if object.name == nil or string.len(object.name) < 1 then
        object.name        = create_guid_string()
    end
    if type(object.stringdefs) ~= "table" or next(object.stringdefs) == nil then
        object.stringdefs        = CMFD_STRINGDEFS_DEF
    end
    if object.h_clip_relation == nil then
        object.h_clip_relation   = h_clip_relations.COMPARE
    end
    Add(object)
end

function AddElement2(object)
	object.use_mipfilter    = true
	object.additive_alpha   = true
	object.change_opacity	= false
	object.collimated       = true
    Add(object)
end

local texture_size_x = 2048
local texture_size_y = 2048

function texture_box (UL_X,UL_Y,W,H, texture_size_x, texture_size_y)
local ux = UL_X / texture_size_x
local uy = UL_Y / texture_size_y
local w  = W / texture_size_x
local h  = H / texture_size_y
return {{ux	    ,uy},
		{ux + w ,uy},
		{ux + w ,uy + h},
		{ux	 	,uy + h}}
end
 

function create_mfd_tex(mfd_material, UL_X,UL_Y,DR_X,DR_Y,CENTER_X,CENTER_Y,vscale)
local scale = 9
	if vscale ~= nill then
		scale = vscale
	end
local mils_per_pixel =  scale/2801
local W 	   		 = DR_X - UL_X
local H 	   		 = DR_Y - UL_Y
local cx		     = (UL_X + 0.5 * W)
local cy		     = (UL_Y + 0.5 * H)

local CENTER_X 		 = CENTER_X or cx
local CENTER_Y 		 = CENTER_Y or cy
local dcx 		 	 = mils_per_pixel * (CENTER_X - cx)
local dcy 		     = mils_per_pixel * (CENTER_Y - cy)

local half_x 		 = 0.5 * W * mils_per_pixel
local half_y 		 = 0.5 * H * mils_per_pixel


local object = CreateElement "ceTexPoly"
	  object.material =  mfd_material
 	  object.vertices =  {{-half_x - dcx, half_y + dcy},
						  { half_x - dcx, half_y + dcy},
						  { half_x - dcx,-half_y + dcy},
						  {-half_x - dcx,-half_y + dcy}}
	  object.tex_coords = texture_box(UL_X,UL_Y,W,H, 2048, 2048)
	  object.indices	  = box_indices
	  return object
end


function create_hdg_textr_box(vth_hdg_material, UL_X,UL_Y,DR_X,DR_Y,scale, CENTER_X,CENTER_Y)

if scale == nil then
	scale = 1.4
end

local mils_per_pixel =  scale/4096

local W 	   		 = DR_X - UL_X
local H 	   		 = DR_Y - UL_Y
local cx		     = (UL_X + 0.5 * W)
local cy		     = (UL_Y + 0.5 * H)

local CENTER_X 		 = CENTER_X or cx
local CENTER_Y 		 = CENTER_Y or cy
local dcx 		 	 = mils_per_pixel * (CENTER_X - cx)
local dcy 		     = mils_per_pixel * (CENTER_Y - cy)

local half_x 		 = 0.5 * W * mils_per_pixel
local half_y 		 = 0.5 * H * mils_per_pixel

local object = CreateElement "ceTexPoly"
	  object.material =  vth_hdg_material
 	  object.vertices =  {{-half_x - dcx, half_y + dcy},
						  { half_x - dcx, half_y + dcy},
						  { half_x - dcx,-half_y + dcy},
						  {-half_x - dcx,-half_y + dcy}}
	  object.tex_coords = texture_box(UL_X,UL_Y,W,H, 4096,64)
	  object.indices	  = box_indices
	  return object
end

function AddCircle(xpos, ypos, radius, border, fill, parent_element, color)
	if border <=0 then
		border = 1
	end
	if color == nil then
		color =  materials["DGREEN"]
	end
	for i=1, border do
		    RWR_circle_i 				= CreateElement "ceMeshPoly"
			RWR_circle_i.name 			= create_guid_string()
			RWR_circle_i.primitivetype 	= "triangles"
			RWR_circle_i.init_pos       = {xpos, ypos}
			if fill == true then
				set_circle	(RWR_circle_i, radius + 0.0020 )
			else
				set_circle	(RWR_circle_i, radius + 0.0020, radius - 0.0020, 360, 36)
			end
			RWR_circle_i.material 		= color
			RWR_circle_i.parent_element = parent_element
			-- AddElement(RWR_circle_i)
			radius = radius + 0.001
	end
	

	return RWR_circle_i
end

function AddCircle_b1(xpos, ypos, radius, border, fill, parent_element, color)

	local rec_parent       		= CreateElement "ceSimple"
	rec_parent.name				= create_guid_string()
	rec_parent.init_pos       	= {xpos, ypos}
	rec_parent.parent_element	= parent_element
	-- AddElement(rec_parent)
	
	if border <=0 then
		border = 1
	end
	if color == nil then
		color =  materials["DGREEN"]
	end
	for i=1, border do
		    RWR_circle_i 				= CreateElement "ceMeshPoly"
			RWR_circle_i.name 			= create_guid_string()
			RWR_circle_i.primitivetype 	= "triangles"
			RWR_circle_i.init_pos       = {0 , 0}
			if fill == true then
				set_circle	(RWR_circle_i, radius + 0.0020 )
			else
				set_circle	(RWR_circle_i, radius + 0.0020, radius - 0.0020, 360, 36)
			end
			RWR_circle_i.material 		= color
			RWR_circle_i.parent_element = rec_parent.name
			AddElement(RWR_circle_i)
			radius = radius + 0.001
	end
	

	return rec_parent
end

function AddCircle_b(xpos, ypos, radius, border, fill, parent_element, color, arc)
	vmaterial =  materials["DGREEN"]
	if border <=0 then
		border = 1
	end
	if color ~= nil then
		vmaterial =  materials[color]
	end
	RWR_circle_i 				= CreateElement "ceMeshPoly"
	RWR_circle_i.name 			= create_guid_string()
	RWR_circle_i.primitivetype 	= "triangles"
	RWR_circle_i.init_pos       = {xpos, ypos}
	RWR_circle_i.element_params = {"HMD_BRIGHTNESS"}
	RWR_circle_i.controllers    = {{"opacity_using_parameter", 0}}	
	if fill == true then
		set_circle	(RWR_circle_i, radius + 0.0020 )
	else
		set_circle	(RWR_circle_i, radius + (border / 1000), radius, arc, 36)
	end
	RWR_circle_i.material 		= vmaterial
	if parent_element ~= nil then
		RWR_circle_i.parent_element = parent_element
	end
	-- AddElementHUD(RWR_circle_i)
	return RWR_circle_i
end

function add_text_param(posx, posy, element_parm, tformat, pparent, stringdefs, font_mat, talignment)
 
	if tformat == nil then
		tformat = "%.0f"
	end
	if talignment == nil then
		talignment = "CenterCenter"
	end
	vfont_mat = fonts["FONT_GREEN"]
	if font_mat ~= nil then
		vfont_mat = fonts[font_mat]
	end	
	if stringdefs == nil then
		stringdefs = HMD_strdefs_text
	end	
	
	local parent          = CreateElement "ceStringPoly"
	parent.name           = create_guid_string()
	parent.material       = vfont_mat
	parent.init_pos       = {posx, posy}
	parent.stringdefs     = stringdefs
	parent.alignment	  = talignment
	if pparent ~= nil then
		parent.parent_element = pparent.name
	end
	parent.formats           = {tformat} 
	parent.element_params    = {"HMD_BRIGHTNESS", element_parm }
	parent.controllers       = {{"opacity_using_parameter", 0},  {"text_using_parameter",1},}
	-- AddElementHUD(parent)
	-------------------
	return parent
end


function add_text(text, posx, posy, pparent, vstringdefs, font_mat, valign)
	-------------------
	if valign == nil then
		align = "CenterCenter"
	end
	if font_mat == nil then
		font_mat = "FONT_GREEN"
	end
	
	if vstringdefs == nil then
		vstringdefs = HMD_strdefs_indc
	end		
	-------------------
	local parent          = CreateElement "ceStringPoly"
	parent.name           = create_guid_string()
	parent.material       = fonts["FONT_GREEN"]
	parent.init_pos       = {posx, posy}
	parent.stringdefs     = vstringdefs
	parent.alignment	  = align
	parent.value  	      = text
	parent.element_params = {"HMD_BRIGHTNESS"}
	parent.controllers    = {{"opacity_using_parameter", 0}}	
	if pparent ~= nil then
		parent.parent_element	= pparent.name
	end	
-- AddElement(parent)	
	-------------------
	return parent
end

function create_line(PosX, PosY, lLenght, lwidth, parent, material, vertices)
	vmaterial =  materials["MWHITE"]
	if material ~= nil then
		vmaterial =  materials[material]
	end
	vvertices = {{0, 0}, {lLenght,0}}
	if vertices ~= nil then
		vvertices = vertices
	end	
	line_object				 = CreateElement "ceSimpleLineObject"
	line_object.name		 = create_guid_string()
	line_object.material	 = vmaterial
	line_object.width		 = lwidth
	line_object.vertices	 =  vvertices
	line_object.init_pos     = {PosX, PosY}
	line_object.parent_element	= parent.name
	line_object.element_params = {"HMD_BRIGHTNESS"}
	line_object.controllers	   = {{"opacity_using_parameter", 0}} 	
	return line_object
end


function create_rect(xpos, ypos, bw, bh, Border, parent, material)
	local rec_parent       		= CreateElement "ceSimple"
	rec_parent.name				= create_guid_string()
	rec_parent.init_pos       	= {xpos, ypos}
	if parent ~= nil then
		rec_parent.parent_element	= parent.name
	end
	AddElementHUD(rec_parent)
	
	AddElementHUD( create_line(0,  bh, 0.3, Border, rec_parent, material , {{-bw, 0}, { bw , 0}}) )
	AddElementHUD( create_line(0, -bh, 0.3, Border, rec_parent, material, {{-bw, 0}, { bw , 0}}) )
	
	AddElementHUD( create_line(-bw, 0, 0.3, Border, rec_parent, material, {{0, -bh}, { 0, bh }}) )
	AddElementHUD( create_line( bw, 0, 0.3, Border, rec_parent, material, {{0, -bh}, { 0, bh }}) )
	return rec_parent
end