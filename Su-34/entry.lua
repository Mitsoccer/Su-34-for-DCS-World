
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

make_flyable('Su-30MKM',  current_mod_path..'/Cockpit/Scripts/', {'Su-33 Flanker by Eagle Dynamics','Su33', old = 54}, current_mod_path..'/Comm/Su-34.lua')

plugin_done()
