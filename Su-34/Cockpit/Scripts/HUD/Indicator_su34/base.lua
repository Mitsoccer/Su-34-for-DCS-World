-- Sichtfenster des HUD: ein unsichtbares Rechteck in der Groesse des
-- HUD-Glases. Nur darin wird gezeichnet, und nur in NAV. Die Lage kommt aus den Ankern SU34-HUD-CENTER/RIGHT/DOWN.
-- Einheit: 1 = Abstand CENTER -> RIGHT im Modell (7,2 cm).
dofile(LockOn_Options.script_path.."HUD/Indicator_mk/HUD_definitions.lua")

local window = CreateElement "ceMeshPoly"
window.name            = create_guid_string()
window.primitivetype   = "triangles"
window.vertices        = {{-1.5, 1.45}, {1.5, 1.45}, {1.5, -2.5}, {-1.5, -2.5}}
window.indices         = {0, 1, 2, 0, 2, 3}
window.material        = MakeMaterial(nil, {0, 0, 0, 0})
window.h_clip_relation = h_clip_relations.REWRITE_LEVEL
window.level           = HUD_DEFAULT_LEVEL
window.isdraw          = true
window.isvisible       = false
window.collimated      = false
window.element_params  = {"CURMODE"}
window.controllers     = {{"parameter_in_range", 0, 1}}   -- nur NAV, sonst zeichnet DCS
Add(window)
