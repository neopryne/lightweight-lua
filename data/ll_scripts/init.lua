local MOD_NAME = "Lightweight Lua"
local MOD_NAME_INTERNAL = "lightweight_lua"

if not mods.multiverse then
    error("Multiverse was not patched, or was patched after "..MOD_NAME..".  It will be broken.")
end

--This is the minimal code you need for an init file of this style, which accounts for multiple contributers to a table.
local function initIfNil(modTable, name)
    if not modTable then
        modTable = {}
        modTable.name = name
    end
    if not modTable.owners then
        modTable.owners = {}
    else
        print(MOD_NAME.." loading "..name..", previously modified by: ")
        for owner in modTable.owners do
            print(owner)
        end
    end
    table.insert(modTable.owners, MOD_NAME_INTERNAL)
    return modTable
end

-- todo see if this works require("../../batteries"):export()


mods.lightweight_lua = initIfNil(mods.lightweight_lua, "lightweight_lua")
mods.lightweight_lua.StableIndexVector = initIfNil(mods.lightweight_lua.StableIndexVector, "StableIndexVector")
mods.lightweight_lua.sound_manager = initIfNil(mods.lightweight_lua.sound_manager, "sound_manager")
mods.lightweight_lua.safe_script = initIfNil(mods.lightweight_lua.safe_script, "safe_script")
mods.lightweight_lua.safe_script.eventFunctionWrappers = initIfNil(mods.lightweight_lua.safe_script.eventFunctionWrappers, "eventFunctionWrappers")
mods.lightweight_keybinds = initIfNil(mods.lightweight_keybinds, "lightweight_keybinds")
mods.lightweight_doublylinkedlist = initIfNil(mods.lightweight_doublylinkedlist, "lightweight_doublylinkedlist")
mods.lightweight_user_interface = initIfNil(mods.lightweight_user_interface, "lightweight_user_interface")
mods.lightweight_lua.primitiveList = initIfNil(mods.lightweight_lua.primitiveList, "primitiveList")
mods.lightweight_crew_effects = initIfNil(mods.lightweight_crew_effects, "lightweight_crew_effects")

-- --Debug tools (doesn't work(too early?))
-- if (Hyperspace.metaVariables["lwl_debug_mode"] == 1) then
--     lwl = mods.lightweight_lua
-- end