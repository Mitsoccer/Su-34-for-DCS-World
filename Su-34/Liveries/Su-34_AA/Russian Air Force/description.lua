-- Copied from DCS's own CoreMods/aircraft/Su-34/Liveries/Su-34/ (2026-09-19).
--
-- WHY THIS EXISTS. DCS looks a unit's liveries up by UNIT NAME, not by model. ED's two
-- Su-34 liveries live in a folder called "Su-34", and this mod's units are Su-34_RFF and
-- Su-34_AA, so from the rename onwards DCS could not find them:
--     Can't open file: /textures/liveries/su-34_rff/standard/description.lua
-- appears in dcs.log. The aircraft fell back to a single default skin. Re-filing the same
-- descriptions under each unit's own name is all that was needed.

livery = {

	{"Su-34_1", 0 ,"Su-34_1_D",true};
	{"Su-34_1", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1", DECAL ,"Su-34_nomer_",true};
	
	{"Su-34_2", 0 ,"Su-34_2_D",true};
	{"Su-34_2", ROUGHNESS_METALLIC ,"Su-34_2_D_RoughMet",true};
	{"Su-34_2", DECAL ,"Su-34_nomer_",true};
	
	{"Su-34_3", 0 ,"Su-34_3_D",true};
	{"Su-34_3", ROUGHNESS_METALLIC ,"Su-34_3_D_RoughMet",true};

	
	
	
	
	
	{"Su-34_1_MAIN_N_R", 0 ,"Su-34_1_D",true};
	{"Su-34_1_MAIN_N_R", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_MAIN_N_R", DECAL ,"Su-34_nomer_",true};
	
	{"Su-34_MAIN_N_N_R", 0 ,"Su-34_1_D",true};
	{"Su-34_MAIN_N_N_R", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_MAIN_N_N_R", DECAL ,"Su-34_nomer_",true};	

	

	{"Su-34_1_MAIN_L_N", 0 ,"Su-34_1_D",true};
	{"Su-34_1_MAIN_L_N", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_MAIN_L_N", DECAL ,"Su-34_nomer_",true};
	
	{"Su-34_1_MAIN_L_N_N", 0 ,"Su-34_1_D",true};
	{"Su-34_1_MAIN_L_N_N", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_MAIN_L_N_N", DECAL ,"Su-34_nomer_",true};	

	
	
	


	
	
	{"Su-34_1_KIL_R_MAIN_N", 0 ,"Su-34_1_D",true};
	{"Su-34_1_KIL_R_MAIN_N", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_KIL_R_MAIN_N", DECAL ,"Su-34_nomer_",true};
	
	{"Su-34_1_KIL_R_MAIN_N_N", 0 ,"Su-34_1_D",true};
	{"Su-34_1_KIL_R_MAIN_N_N", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_KIL_R_MAIN_N_N", DECAL ,"Su-34_nomer_",true};	


	
	{"Su-34_1_KIL_MAIN_N", 0 ,"Su-34_1_D",true};
	{"Su-34_1_KIL_MAIN_N", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_KIL_MAIN_N", DECAL ,"Su-34_nomer_",true};
	
	{"Su-34_1_KIL_MAIN_N_N", 0 ,"Su-34_1_D",true};
	{"Su-34_1_KIL_MAIN_N_N", ROUGHNESS_METALLIC ,"Su-34_1_D_RoughMet",true};
	{"Su-34_1_KIL_MAIN_N_N", DECAL ,"Su-34_nomer_",true};	




	
}
name = "1 Russian Air Force"
name_ru = "ВВС России"
countries = {"RUS",}