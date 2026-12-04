local lwl = mods.lightweight_lua
local primitiveList = mods.lightweight_lua.primitiveList

--[[

Things that should be cached.  Centralized because it should be and to reduce code duplication.

TODO ADD wiki: you don't need to pass img/ to this function, it is implicit.

]]

--This won't be as useful as I thought outside of this, as it can't do other parameters.
--Allows a render event to refer to an already-existing primitive of a png file if possible to avoid creating duplicates.
--TODO update to the Brightness version with position saved.
function lwl.primitiveListManager(string, createCentered)
    if not createCentered then
        createCentered = false
    else
        createCentered = true
    end
    local x, y = 0, 0
    local cacheString = string..tostring(createCentered)
    if not primitiveList[cacheString] then
        local stringID = Hyperspace.Resources:GetImageId(string)
        if createCentered then
            x = -stringID.width / 2
            y = -stringID.height / 2
        end
        primitiveList[cacheString] = {primative=Hyperspace.Resources:CreateImagePrimitiveString(
            string,
            x,
            y,
            0,
            Graphics.GL_Color(1, 1, 1, 1),
            1.0,
            false
        ), properties={width=stringID.width, height=stringID.height}}
    end
    return primitiveList[cacheString]
end