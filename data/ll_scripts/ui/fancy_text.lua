--[[
Extended calls to render text with a nice wrapper.  Call as you would normally, and have text printed fancy-style.

Functions here must match the signatures to the freetype functions they call, and can only be used to directly replace those same calls.
]]


local lwl = mods.lightweight_lua
--todo a debug flag where it sets up lwl as a global param.

local WHITE = Graphics.GL_Color(1, 1, 1, 1)
local BLACK = Graphics.GL_Color(0, 0, 0, 1)
local RED = Graphics.GL_Color(1, 0, 0, 1)
local CYAN = Graphics.GL_Color(0, 1, 1, 1)
local saved = Graphics.GL_Color(252/256, 217/256, 217/256, 1)

--lDivisor = 15
function lwl.print_fancy_her_AutoNewlines(fontSize, xPos, yPos, lineLength, text)
    return lwl.print_fancy_her_AutoNewlines_Internal(fontSize, xPos, yPos, lineLength, text, WHITE)
end

function lwl.print_fancy_her_dark_AutoNewlines(fontSize, xPos, yPos, lineLength, text)
    return lwl.print_fancy_her_AutoNewlines_Internal(fontSize, xPos, yPos, lineLength, text, BLACK)
end

function lwl.print_fancy_her_AutoNewlines_Internal(fontSize, xPos, yPos, lineLength, text, mainColor)
    --todo pull this out into a text util that does this for all text kinds.
    local fontHeight = Graphics.freetype.easy_print(fontSize, -1000, -1000, "j").y + 1000
    local textOffset = math.max(1, math.floor(fontHeight / 15))

    Graphics.CSurface.GL_PushMatrix()
    Graphics.CSurface.GL_SetColor(RED)
    Graphics.freetype.easy_printAutoNewlines(fontSize, xPos + textOffset, yPos - textOffset, lineLength, text)
    Graphics.CSurface.GL_SetColor(CYAN)
    Graphics.freetype.easy_printAutoNewlines(fontSize, xPos - textOffset, yPos + textOffset, lineLength, text)
    Graphics.CSurface.GL_SetColor(mainColor)
    local retVal = Graphics.freetype.easy_printAutoNewlines(fontSize, xPos, yPos, lineLength, text)
    Graphics.CSurface.GL_PopMatrix()
    return retVal
end

--[[
lua testHer("hellowo wha;)", 30)
]]
function testHer(text, size)
    lwl.safe_script.on_render_event("NC_TEST_TEXT_HER", Defines.RenderEvents.GUI_CONTAINER, function () end, function()
        lwl.print_fancy_her_AutoNewlines(size, 300, 300, 500, text)
end)
end

