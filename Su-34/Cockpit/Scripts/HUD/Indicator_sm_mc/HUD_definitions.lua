dofile(LockOn_Options.common_script_path.."elements_defs.lua")
dofile(LockOn_Options.script_path.."locale.lua")

HUD_IND_TEX_PATH        = LockOn_Options.script_path .. "Resources/"  
HUD_SCALE = 1

SetScale(FOV) -- MILLIRADIANS
use_mipfilter = true

aspect = 1 

HUD_FOV_LEVEL = 2
HUD_DEFAULT_LEVEL = HUD_FOV_LEVEL + 1
HUD_NOCLIP_LEVEL      = HUD_DEFAULT_LEVEL - 1

default_eye_distance = 0.58542335
hud_zone = default_eye_distance*math.tan(math.rad(11.2))

box_indices =
{
	0,1,2;0,2,3
}
 
----Colors---------------{RED,GREEN,BLUE,OPACITY}--------------
HUD_COLOR			= {20, 255, 50, 220}
TEXT_GREEN_COLOR 	= {20, 255, 50, 255}	--255
BG_BLACK_COLOR		= {30, 30, 30, 255}
TEXT_BLACK_COLOR 	= BG_BLACK_COLOR--{2, 2, 2, 255}
---------------------------------------------------------------
HUD_DEBUG_BLACK	= MakeMaterial(nil,{20,25,25,200})
----------------------------------------------------------------
materials = {}
materials["BASE_GREEN"] = {0,255,0, 255}
materials["DGREEN"]  	= MakeMaterial(nil, materials["BASE_GREEN"])
materials["MWHITE"]  	= MakeMaterial(nil, {255,255,255, 255})
materials["MWHITE1"]  	= MakeMaterial(nil, {255,255,255, 10})
materials["DBG_GREEN"]  = {0, 80, 0, 255}

HUDELEMENT  = MakeMaterial(HUD_IND_TEX_PATH.."HUD/hud.png", materials["BASE_GREEN"])
HEADINGTAPE = MakeMaterial(HUD_IND_TEX_PATH.."HUD/headingtape_hud.png", materials["BASE_GREEN"])
PITCHLADDER = MakeMaterial(HUD_IND_TEX_PATH.."HUD/pitchladder.png", materials["BASE_GREEN"])

default_hud_x = 512
default_hud_y = 512
	
-------FONTS------------------------------------------------------------------------------
fonts = {}
fonts["FONT_GREEN"]    = MakeFont({used_DXUnicodeFontData = "FUI/Fonts/font_arial_17"}, materials["DBG_GREEN"],20,"test_font") 

stringdefs = {0.012,0.75 * 0.012, 0, 0}
HUD_strdefs_menu  = {0.015,0.003, 0, 0}
HUD_strdefs_text  = {0.015,0.0035, 0, 0}
HUD_strdefs_text1 = {0.01,0.003, 0, 0}
HUD_strdefs_text2 = {0.01,0.0026, 0, 0}
HUD_strdefs_digit = {0.008,0.002, 0, 0}
HUD_strdefs_indc  = {0.01,0.0026, 0, 0}
HUD_strdefs_digit_b = {0.01,0.002, 0, 0}
HUD_strdefs_digit_f = {0.01,0.0028, 0, 0}
HUD_strdefs_indc1  = {0.008,0.002, 0, 0}
HUD_strdefs_1  = {0.015,0.0032, 0, 0}

FONT_SCALE = HUD_SCALE + ( (1-HUD_SCALE) / 2)

local font_size 					= 0.008						* FONT_SCALE
local default_char_height  			= font_size or 0.004		* FONT_SCALE
local default_char_width   			= 0.3 * default_char_height	* FONT_SCALE
local default_char_vert_spaceing 	= -0.001							--must be adjustet manualy to scale (scale 0.8   	-0.001

txt_box_stringdefs 	= 	{default_char_height		, default_char_width		,0, default_char_vert_spaceing} 
txt_head_stringdefs = 	{default_char_height * 1.3 	, default_char_width * 1.3	,0, -0.0025} 

txt_wpt_stringdefs 	= 	{default_char_height * 1.2 	, default_char_width * 1.2	,0, default_char_vert_spaceing} 

txt_hud_stringdefs 	= 	{default_char_height * 1		, default_char_width * 1		,0, default_char_vert_spaceing} 
txt_hud_s_stringdefs= 	{default_char_height * 1 * 0.5	, default_char_width * 1 * 0.5	,0, default_char_vert_spaceing} 
txt_hud_1_stringdefs= 	{default_char_height * 1		, default_char_width * 1		,-0.00051, default_char_vert_spaceing}
-----------------------------------------------------------------------------------------

function create_HUD_element(element_type)
	local element			= CreateElement(element_type)
	element.additive_alpha	= true
	element.collimated		= true
	element.use_mipfilter	= use_mipfilter
	return element
end

function AddElementHUD(object)
	object.h_clip_relation = h_clip_relations.COMPARE
	object.level        = HUD_DEFAULT_LEVEL
    object.use_mipfilter    = use_mipfilter
    object.additive_alpha   = true
    object.collimated       = true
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
    if (object.h_clip_relation == nil) then
        object.h_clip_relation = h_clip_relations.COMPARE
    end 
    
    if (object.level == nil)   then
        object.level        = HUD_DEFAULT_LEVEL
    end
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
    
    if (object.level == nil) or (object.level < HUD_DEFAULT_LEVEL) then
        object.level        = HUD_DEFAULT_LEVEL
    end
    object.use_mipfilter    = true
    object.additive_alpha   = true
    object.collimated       = true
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
local scale = 3.6
	if vscale ~= nil then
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


function create_hdg_textr_box(vth_hdg_material, UL_X,UL_Y,DR_X,DR_Y, scale, CENTER_X,CENTER_Y)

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

local object = create_HUD_element( "ceTexPoly")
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
		    RWR_circle_i 				= create_HUD_element "ceMeshPoly"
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
			radius = radius + 0.001
	end
	

	return RWR_circle_i
end

function AddCircle_b1(xpos, ypos, radius, border, fill, vparent_element, color)

	local rec_parent       		= create_HUD_element ("ceSimple")
	rec_parent.name				= create_guid_string()
	rec_parent.init_pos       	= {xpos, ypos}
	rec_parent.parent_element	= vparent_element
	
	if border <=0 then
		border = 1
	end
	if color == nil then
		color =  materials["DGREEN"]
	end
	for i=1, border do
		    RWR_circle_i 				= create_HUD_element("ceMeshPoly")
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
	RWR_circle_i 				= create_HUD_element( "ceMeshPoly")
	RWR_circle_i.name 			= create_guid_string()
	RWR_circle_i.primitivetype 	= "triangles"
	RWR_circle_i.init_pos       = {xpos, ypos}
	if fill == true then
		set_circle	(RWR_circle_i, radius + 0.0020 )
	else
		set_circle	(RWR_circle_i, radius + (border / 1000), radius, arc, 36)
	end
	RWR_circle_i.material 		= vmaterial
	if parent_element ~= nil then
		RWR_circle_i.parent_element = parent_element.name
	end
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
		stringdefs = HUD_strdefs_text
	end	
	
	local parent          = create_HUD_element( "ceStringPoly")
	parent.name           = create_guid_string()
	parent.material       = vfont_mat
	parent.init_pos       = {posx, posy}
	parent.stringdefs     = stringdefs
	parent.alignment	  = talignment
	if pparent ~= nil then
		parent.parent_element = pparent.name
	end
	parent.formats           = {tformat} 
	parent.element_params    = {"UFC1HUDBRT", element_parm }
	parent.controllers       = {{"opacity_using_parameter", 0},  {"text_using_parameter",1},}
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
		vstringdefs = HUD_strdefs_menu
	end		
	-------------------
	local parent          = create_HUD_element( "ceStringPoly")
	parent.name           = create_guid_string()
	parent.material       = fonts["FONT_GREEN"]
	parent.init_pos       = {posx, posy}
	parent.stringdefs     = vstringdefs
	parent.alignment	  = align
	parent.value  	      = getLocale(text)
	parent.element_params = {"UFC1HUDBRT"}
	parent.controllers    = {{"opacity_using_parameter", 0}}	
	if pparent ~= nil then
		parent.parent_element	= pparent.name
	end	
	-------------------
	return parent
end

function create_line(PosX, PosY, lLenght, lwidth, parent, material, vertices)
	vmaterial =  materials["DGREEN"]
	if material ~= nil then
		vmaterial =  materials[material]
	end
	vvertices = {{0, 0}, {lLenght,0}}
	if vertices ~= nil then
		vvertices = vertices
	end	
	line_object				 = create_HUD_element( "ceSimpleLineObject")
	line_object.name		 = create_guid_string()
	line_object.material	 = vmaterial
	line_object.width		 = lwidth
	line_object.vertices	 =  vvertices
	line_object.init_pos     = {PosX, PosY}
	line_object.parent_element	= parent.name
	line_object.element_params = {"UFC1HUDBRT"}
	line_object.controllers	   = {{"opacity_using_parameter", 0}} 	
	return line_object
end

function create_rect(xpos, ypos, bw, bh, Border, parent, material)
	local rec_parent       		= create_HUD_element( "ceSimple")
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