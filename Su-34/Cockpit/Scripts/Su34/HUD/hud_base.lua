-- Su-34 NAV HUD: the area the page may draw in.

dofile(LockOn_Options.script_path.."Su34/HUD/hud_defs.lua")
local m = CreateElement "ceMeshPoly"
m.name = create_guid_string()
m.primitivetype = "triangles"
m.vertices = {{-420, 300}, {420, 300}, {420, -340}, {-420, -340}}
m.indices = {0, 1, 2, 0, 2, 3}
m.init_pos = {0, 0}
m.material = MakeMaterial(nil, {0, 0, 0, 0})
m.h_clip_relation = h_clip_relations.REWRITE_LEVEL
m.level = SU34_HUD_LEVEL
m.collimated = true
m.isdraw = true
m.isvisible = false
m.change_opacity = false
Add(m)
