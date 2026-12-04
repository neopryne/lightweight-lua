local lwl = mods.lightweight_lua

--[[
The text sizes in FTL are not actually sizes at all, but rather some kind of enum.  This file is for the proper retrieval of the font you mean to print.

You can specify the kind of font, and the size you want, and if you want error smaller or larger.

Types are filled and hollow.

[Lua]: 0    15.0
[Lua]: 1    20.0    
[Lua]: 2    20.0    
[Lua]: 3    20.0    
[Lua]: 4    20.0    
[Lua]: 5    11.0    this isn't smaller than 6-9 what the hell? its the same size with larger spaces.
[Lua]: 6    15.0    
[Lua]: 7    15.0    
[Lua]: 8    15.0    10 to my count, top to bottom.  But then maybe whitespace is usually included.  Well.  We want to know both.  Also some of these are bold.
[Lua]: 9    15.0    
[Lua]: 10    17.0    
[Lua]: 11    20.0    14
[Lua]: 12    20.0    
[Lua]: 13    22.0    
[Lua]: 14    34.0    
[Lua]: 15    20.0    
[Lua]: 16    34.0    
[Lua]: 17    20.0    
[Lua]: 18    34.0    
[Lua]: 19    20.0    
[Lua]: 20    53.0    33
[Lua]: 21    20.0    
[Lua]: 22    20.0    
[Lua]: 23    20.0    
[Lua]: 24    53.0    27
[Lua]: 25    20.0    
[Lua]: 26    20.0    
[Lua]: 27    20.0    
[Lua]: 28    20.0    
[Lua]: 29    20.0    
[Lua]: 30    20.0    
[Lua]: 31    20.0    
[Lua]: 32    20.0    
[Lua]: 33    20.0    
[Lua]: 34    20.0    
[Lua]: 35    20.0    
[Lua]: 36    20.0    
[Lua]: 37    20.0    
[Lua]: 38    20.0    
[Lua]: 39    20.0    
[Lua]: 40    20.0    
[Lua]: 41    20.0    
[Lua]: 42    20.0    
[Lua]: 43    20.0    
[Lua]: 44    20.0    
[Lua]: 45    20.0    
[Lua]: 46    20.0    
[Lua]: 47    20.0    
[Lua]: 48    20.0    
[Lua]: 49    20.0    
[Lua]: 50    20.0    
[Lua]: 51    10.0    
[Lua]: 52    24.0    
[Lua]: 53    38.0    
[Lua]: 54    20.0    
[Lua]: 55    20.0    
[Lua]: 56    20.0    
[Lua]: 57    20.0    
[Lua]: 58    20.0    
[Lua]: 59    24.0    
[Lua]: 60    20.0    
[Lua]: 61    10.0    
[Lua]: 62    24.0    
[Lua]: 63    38.0    
[Lua]: 64    52.0    
[Lua]: 65    20.0    
[Lua]: 66    20.0    
[Lua]: 67    20.0    
[Lua]: 68    20.0    
[Lua]: 69    20.0    
[Lua]: 70    20.0    
[Lua]: 71    20.0    
[Lua]: 72    20.0    
[Lua]: 73    20.0    
[Lua]: 74    20.0    
[Lua]: 75    20.0    
[Lua]: 76    20.0    
[Lua]: 77    20.0    
[Lua]: 78    20.0    
[Lua]: 79    20.0    
[Lua]: 80    20.0    
[Lua]: 81    20.0    
[Lua]: 82    20.0    
[Lua]: 83    20.0    
[Lua]: 84    20.0    
[Lua]: 85    20.0    
[Lua]: 86    20.0    
[Lua]: 87    20.0    
[Lua]: 88    20.0    
[Lua]: 89    20.0    
[Lua]: 90    20.0    
[Lua]: 91    20.0    
[Lua]: 92    20.0    
[Lua]: 93    20.0    
[Lua]: 94    20.0    
[Lua]: 95    20.0    
[Lua]: 96    20.0    
[Lua]: 97    20.0    
[Lua]: 98    20.0    
[Lua]: 99    20.0    
[Lua]: 100    18.25    
[Lua]: 101    18.25    
[Lua]: 102    20.0    
[Lua]: 103    20.0    
[Lua]: 104    20.0    
[Lua]: 105    20.0    
[Lua]: 106    20.0    
[Lua]: 107    20.0    
[Lua]: 108    20.0    
[Lua]: 109    20.0    
[Lua]: 110    20.0    
[Lua]: 111    20.0    
[Lua]: 112    20.0    
[Lua]: 113    20.0    
[Lua]: 114    20.0    
[Lua]: 115    20.0    
[Lua]: 116    20.0    
[Lua]: 117    20.0    
[Lua]: 118    20.0    
[Lua]: 119    20.0    
[Lua]: 120    20.0    
[Lua]: 121    20.0    
[Lua]: 122    20.0 
]]

local defaultFont = {enum=1, size=20, type=filled}

--Zero indexed, like things should be
lwl.fontsList = {}
local fontsList = lwl.fontsList
fontsList[0] = {}
fontsList[1] = defaultFont
fontsList[2] = defaultFont
fontsList[3] = defaultFont
fontsList[4] = defaultFont
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}
fontsList[0] = {}

function printFontSizes()
    for i = 0,122 do
        print(i, Graphics.freetype.easy_print(i, -1000, -1000, "j").y + 1000)
    end
end

---
---@param enum number called font size in hyperspace.
function lwl.getFontProperties(enum)
    local fontSpec = nil
    --Hey moron, just return different thigns if it's a specific different one.

    --else fontSpec = defaultFont
    return fontSpec
end



function lwl.getFont(size, type, preferSmaller)



end