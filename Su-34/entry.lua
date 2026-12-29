
dofile(current_mod_path..'/config.lua')

declare_plugin("Su-34",
{
	displayName     = _("Su-34"),
	developerName   =   "awentyy, alexey1111",

	image     	 = "FC.bmp",
	installed 	 = true,
	dirName	  	 = current_mod_path,
	fileMenuName = _("Su-34"),

	version		 = "0.1.0",
	state		 = "installed",
	binaries	 = SU34_EFM and { 'SU34_EFM.dll' } or nil,
	info		 = _("Su-34"),

	Skins =
	{
		{
			name	= _("Su-34"),
			dir		= "Skins/1"
		},
	},

	LogBook =
	{
		{
			name		= _("Su-34"),
			type		= "Su-30MKM",
		},
	},

	InputProfiles =
	{
		["Su-30MKM"]  = current_mod_path.. '/Input/Su-34',
		["Su-34"]     = current_mod_path.. '/Input/Su-34',
		["Su-34_RFF"] = current_mod_path.. '/Input/Su-34',
		["Su-34_AA"]  = current_mod_path.. '/Input/Su-34',
		["Su-34_MR"]  = current_mod_path.. '/Input/Su-34',
	},

})

dofile(current_mod_path ..  "/Entries/Aircrafts.lua")
mount_vfs_model_path    (current_mod_path .. "/Cockpit/Shape")
mount_vfs_texture_path  (current_mod_path .. "/Skins/1/ME")
mount_vfs_liveries_path (current_mod_path .. "/Liveries")
mount_vfs_texture_path  (current_mod_path .. "/Textures/OldLivery")

dofile(current_mod_path.."/Views/Su-34.lua")
make_view_settings('Su-30MKM', ViewSettings, SnapViews)
mount_vfs_model_path	(current_mod_path .. "/Shapes/Su-34")

mount_vfs_texture_path  (current_mod_path .. "/Cockpit/Textures/SU-34-CPT-TEXTURES.zip")
mount_vfs_texture_path  (current_mod_path .. "/Cockpit/Textures/zz_SU-34-CPT-AMBER.zip")
mount_vfs_texture_path  (current_mod_path .. "/Cockpit/Textures/zz2_SU-34-INTERIOR.zip")
mount_vfs_texture_path  (current_mod_path .. "/Cockpit/Textures/zz3_SU-34-TABLO.zip")

-- STANDALONE-SCHALTER: SU34_STANDALONE steht in config.lua
local flugmodell = {'Su-33 Flanker by Eagle Dynamics','Su33', old = 54}
if SU34_STANDALONE then
	flugmodell = {nil, old = 54}
end
if SU34_EFM then
	local efm = current_mod_path..'/FM/efm_config.lua'
	dofile(efm)
	flugmodell = SU34_FM
	flugmodell[1] = "Su-34"
	flugmodell[2] = 'SU34_EFM.dll'
	flugmodell.config_path = efm
	flugmodell.old = 54            -- Avionik und Waffen wie bisher
end

make_flyable('Su-30MKM',  current_mod_path..'/Cockpit/Scripts/', flugmodell, current_mod_path..'/Comm/Su-34.lua')

plugin_done()
