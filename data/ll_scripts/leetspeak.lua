--[[
Replaces normal text with 13375P34]<
idk if I get |, need to check.  I don't, that's drone.  }{ are missiles and fuel. $ is repair
]]

local lwl = mods.lightweight_lua

--percent chance for each letter to swap them.  force lower before formatting, it's cooler that way.
local LEET_REPLACEMENTS = {a={"4", "@"}, b={"8"}, c={"("}, d={"])"}, e={"3"}, f={"7-"}, g={"6"}, h={"]-[", ")-("},
     i={"1", "!"}, j={"?"}, k={"]<"}, l={"1"}, m={"]\\/[", "^^"}, n={"]\\[", "/\\/"}, o={"0"}, p={"?"}, q={"9"}, 
     r={"4", "]?", "]?", "]?"}, s={"5"}, t={"7"}, u={"\\/", "[_]", "(_)"}, v={"\\/"}, w={"\\/\\/"}, x={"%", "><", "*"}, y={"`/"}, z={"Z"}}
--Ччtɕ
--"Аа a	Бб b	Ввv	Ггɡ	Ддd	Ееje	Ёёjo	Жжʐ	Ззz	Ииi	ЙйjКкk	Ллl	Ммm	Ннn	Оо	Ппp	Ррr	Ссs	Ттt	УуuФфfХхx	Ццts	Ччtɕ	Шшʂ	Щщɕː	Ъъ-	Ыы	Ьь	Ээe	Ююju	Яяja"
--These all print fine, it's just a matter of deciding the encoding. ɨʲ
--Don't have replacements for S, Z, F, L, J, C, V
local RUSSIAN_REPLACEMENTS = {a={"Д","д"}, b={"Б","Ъ","ъ","Ы","ы","Ь","ь"}, c={"C"}, d={"Б"}, e={"З","з","Ё","ё","Э","э"}, f={"F"}, g={"б"}, h={"н"},
     i={"1", "!"}, j={"J"}, k={"к"}, l={"L"}, m={"ПП", "пп"}, n={"П","п","И","и","Й","й"}, o={"ф"}, p={"Ф"}, q={"Ф"}, 
     r={"Г","г","Я","я"}, s={"S"}, t={"т"}, u={"Ц","ц"}, v={"V"}, w={"ШЩщ","ш","Щ","щ"}, x={"Ж","ж"}, y={"У"}, z={"Z"}}

--If enabled, whenever an event is rendered, translate text into this.
--[[
oh right, I need to force it lowercase first.
then force it uppercase
]]

local function replaceCharacters(text, weight, replacementMap)
    weight = lwl.setIfNil(weight, 1)
    local modifiedText = string.lower(text)
    --None of the options in the replace list are characters we would replace.
    for character,replacements in pairs(replacementMap) do
        
        if #replacements == 1 and weight == 1 then
            modifiedText = modifiedText:gsub(character, replacements[1])
        else
            while modifiedText:find(character) do
                if (math.random() < weight) then
                    local chosenReplacement = replacements[math.random(#replacements)]
                    modifiedText = modifiedText:gsub(character, chosenReplacement, 1)
                else
                    modifiedText = modifiedText:gsub(character, string.upper(character), 1)
                end
            end
        end
    end
    -- print("1337ified:", text, modifiedText)
    return modifiedText
end


---Turns normal text into 1337sp34k
---@param text string Text to translate
---@param weight number [0-1], chance to translate a given character.
---@return string translated
function lwl.trans1337(text, weight)
    return replaceCharacters(text, weight, LEET_REPLACEMENTS)
end

---Turns normal text into badly parsed cyrillic letters.
---@param text string Text to translate
---@param weight number [0-1], chance to translate a given character.
---@return string translated
function lwl.transliterateRussian(text, weight)
    return replaceCharacters(text, weight, LEET_REPLACEMENTS)
end


