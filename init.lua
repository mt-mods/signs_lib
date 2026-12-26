-- This mod provides the visible text on signs library used by Home Decor
-- and perhaps other mods at some point in the future.  Forked from thexyz's/
-- PilzAdam's original text-on-signs mod and rewritten by Vanessa Ezekowitz
-- and Diego Martinez

signs_lib = {}

signs_lib.path = core.get_modpath(core.get_current_modname())

signs_lib.S = core.get_translator(core.get_current_modname())

signs_lib.edit_priv = core.settings:get("signs_lib.edit_priv") or "signslib_edit"

dofile(signs_lib.path.."/encoding.lua")
dofile(signs_lib.path.."/api.lua")
dofile(signs_lib.path.."/standard_signs.lua")
dofile(signs_lib.path.."/compat.lua")
