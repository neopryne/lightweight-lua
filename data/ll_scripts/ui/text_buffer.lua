--[[
A new kind of minibuffer.  This is not the emacs style bottomsitter of old, this is an abstract concept that does not render the text, nor the cursor.
It merely stores the string of characters, along with an index of where the cursor should be, if indeed it was somewhere.
There will be many minibuffers in a given application, each for its own text field.  In this way they can store state.
All minibuffers will be part of a global set, so as to force deselect a stale one if it has not been done so already.


Focus is controlled externally, you must tell the minibuffer when it should preempt keystrokes and store them in itself.
It will update you whenever the contents change.
So listener pattern and class pattern.

Uh so I have to instance these and whatever.

Modifier keys will be global.

For the part that renders the text, that's not just a buffer.
It's a gui element with a buffer it uses for text.
That element could have onclick to move the cursor.
Which is wild usage.  Assumes single line only.  Or maybe some fake printing to do more.
The GUI element is just a text box now.  I may want some kind of highlighting for when it is selected.
Having a cursor is probably good enough, and scales well.

Maybe have a sound for the typewriter text.
]]

local lwl = mods.lightweight_lua
local lwk = mods.lightweight_keybinds
local lwst = mods.lightweight_stable_time


lwl.TextBuffer = {}
local TextBuffer = lwl.TextBuffer
TextBuffer.__index = TextBuffer

local keyNameTable = {
    [0] = "KEY_UNKNOWN",
    [8] = "KEY_BACKSPACE",
    [9] = "KEY_TAB",
    [12] = "KEY_CLEAR",
    [13] = "KEY_RETURN",
    [19] = "KEY_PAUSE",
    [27] = "KEY_ESCAPE",
    [32] = "KEY_SPACE",
    [33] = "KEY_EXCLAIM",
    [34] = "KEY_QUOTEDBL",
    [36] = "KEY_DOLLAR",
    [38] = "KEY_AMPERSAND",
    [40] = "KEY_LEFTPAREN",
    [41] = "KEY_RIGHTPAREN",
    [42] = "KEY_ASTERISK",
    [43] = "KEY_PLUS",
    [44] = "KEY_COMMA",
    [45] = "KEY_MINUS",
    [46] = "KEY_PERIOD",
    [47] = "KEY_SLASH",
    [48] = "KEY_0",
    [49] = "KEY_1",
    [50] = "KEY_2",
    [51] = "KEY_3",
    [52] = "KEY_4",
    [53] = "KEY_5",
    [54] = "KEY_6",
    [55] = "KEY_7",
    [56] = "KEY_8",
    [57] = "KEY_9",
    [58] = "KEY_COLON",
    [59] = "KEY_SEMICOLON",
    [61] = "KEY_EQUALS",
    [63] = "KEY_QUESTION",
    [64] = "KEY_AT",
    [91] = "KEY_LEFTBRACKET",
    [92] = "KEY_BACKSLASH",
    [93] = "KEY_RIGHTBRACKET",
    [94] = "KEY_CARET",
    [95] = "KEY_UNDERSCORE",
    [96] = "KEY_BACKQUOTE",
    [97] = "KEY_a",
    [98] = "KEY_b",
    [99] = "KEY_c",
    [100] = "KEY_d",
    [101] = "KEY_e",
    [102] = "KEY_f",
    [103] = "KEY_g",
    [104] = "KEY_h",
    [105] = "KEY_i",
    [106] = "KEY_j",
    [107] = "KEY_k",
    [108] = "KEY_l",
    [109] = "KEY_m",
    [110] = "KEY_n",
    [111] = "KEY_o",
    [112] = "KEY_p",
    [113] = "KEY_q",
    [114] = "KEY_r",
    [115] = "KEY_s",
    [116] = "KEY_t",
    [117] = "KEY_u",
    [118] = "KEY_v",
    [119] = "KEY_w",
    [120] = "KEY_x",
    [121] = "KEY_y",
    [122] = "KEY_z",
    [127] = "KEY_DELETE",
    [256] = "KEY_KP0",
    [257] = "KEY_KP1",
    [258] = "KEY_KP2",
    [259] = "KEY_KP3",
    [260] = "KEY_KP4",
    [261] = "KEY_KP5",
    [262] = "KEY_KP6",
    [263] = "KEY_KP7",
    [264] = "KEY_KP8",
    [265] = "KEY_KP9",
    [266] = "KEY_KP_PERIOD",
    [267] = "KEY_KP_DIVIDE",
    [268] = "KEY_KP_MULTIPLY",
    [269] = "KEY_KP_MINUS",
    [270] = "KEY_KP_PLUS",
    [271] = "KEY_KP_ENTER",
    [272] = "KEY_KP_EQUALS",
    [273] = "KEY_UP",
    [274] = "KEY_DOWN",
    [275] = "KEY_RIGHT",
    [276] = "KEY_LEFT",
    [277] = "KEY_INSERT",
    [278] = "KEY_HOME",
    [279] = "KEY_END",
    [280] = "KEY_PAGEUP",
    [281] = "KEY_PAGEDOWN",
    [282] = "KEY_F1",
    [283] = "KEY_F2",
    [284] = "KEY_F3",
    [285] = "KEY_F4",
    [286] = "KEY_F5",
    [287] = "KEY_F6",
    [288] = "KEY_F7",
    [289] = "KEY_F8",
    [290] = "KEY_F9",
    [291] = "KEY_F10",
    [292] = "KEY_F11",
    [293] = "KEY_F12",
    [294] = "KEY_F13",
    [295] = "KEY_F14",
    [296] = "KEY_F15",
    [300] = "KEY_NUMLOCK",
    [301] = "KEY_CAPSLOCK",
    [302] = "KEY_SCROLLOCK",
    [303] = "KEY_RSHIFT",
    [304] = "KEY_LSHIFT",
    [305] = "KEY_RCTRL",
    [306] = "KEY_LCTRL",
    [307] = "KEY_RALT",
    [308] = "KEY_LALT",
    [309] = "KEY_RMETA",
    [310] = "KEY_LMETA",
    [311] = "KEY_LSUPER",
    [312] = "KEY_RSUPER",
    [313] = "KEY_MODE",
    [314] = "KEY_COMPOSE",
    [315] = "KEY_HELP",
    [316] = "KEY_PRINTSCREEN",
    [317] = "KEY_SYSREQ",
    [318] = "KEY_BREAK",
    [319] = "KEY_MENU",
    [320] = "KEY_POWER",
    [321] = "KEY_EURO",
    [322] = "KEY_UNDO"
}

local KEY_TO_CHARACTER_MAP = {
    KEY_a = {"a", "A"},
    KEY_b = {"b", "B"},
    KEY_c = {"c", "C"},
    KEY_d = {"d", "D"},
    KEY_e = {"e", "E"},
    KEY_f = {"f", "F"},
    KEY_g = {"g", "G"},
    KEY_h = {"h", "H"},
    KEY_i = {"i", "I"},
    KEY_j = {"j", "J"},
    KEY_k = {"k", "K"},
    KEY_l = {"l", "L"},
    KEY_m = {"m", "M"},
    KEY_n = {"n", "N"},
    KEY_o = {"o", "O"},
    KEY_p = {"p", "P"},
    KEY_q = {"q", "Q"},
    KEY_r = {"r", "R"},
    KEY_s = {"s", "S"},
    KEY_t = {"t", "T"},
    KEY_u = {"u", "U"},
    KEY_v = {"v", "V"},
    KEY_w = {"w", "W"},
    KEY_x = {"x", "X"},
    KEY_y = {"y", "Y"},
    KEY_z = {"z", "Z"},

    KEY_0 = {"0", ")"},
    KEY_1 = {"1", "!"},
    KEY_2 = {"2", "@"},
    KEY_3 = {"3", "#"},
    KEY_4 = {"4", "$"},
    KEY_5 = {"5", "%"},
    KEY_6 = {"6", "^"},
    KEY_7 = {"7", "&"},
    KEY_8 = {"8", "*"},
    KEY_9 = {"9", "("},

    KEY_COMMA = {",", "<"},
    KEY_PERIOD = {".", ">"},
    KEY_SLASH = {"/", "?"},
    KEY_SEMICOLON = {";", ":"},
    KEY_APOSTROPHE = {"'", "\""},
    KEY_LEFTBRACKET = {"[", "{"},
    KEY_RIGHTBRACKET = {"]", "}"},
    KEY_BACKSLASH = {"\\", "|"},
    KEY_MINUS = {"-", "_"},
    KEY_EQUAL = {"=", "+"},

    -- Keys that do not change with shift
    KEY_SPACE = {" ", " "},
        -- Additional keys for shifted characters
    KEY_EXCLAIM = {"!", "!"},
    KEY_AT = {"@", "@"},
    KEY_HASH = {"#", "#"},
    KEY_DOLLAR = {"$", "$"},
    KEY_PERCENT = {"%", "%"},
    KEY_CARET = {"^", "^"},
    KEY_AMPERSAND = {"&", "&"},
    KEY_ASTERISK = {"*", "*"},
    KEY_LEFTPAREN = {"(", "("},
    KEY_RIGHTPAREN = {")", ")"},
    KEY_UNDERSCORE = {"_", "_"},
    KEY_PLUS = {"+", "+"},
    KEY_LEFTCURLY = {"{", "{"},
    KEY_RIGHTCURLY = {"}", "}"},
    KEY_PIPE = {"|", "|"},
    KEY_TILDE = {"~", "~"},
    KEY_LESS = {"<", "<"},
    KEY_GREATER = {">", ">"},
    KEY_QUESTION = {"?", "?"},
    KEY_QUOTE = {"\"", "\""},
    
        -- Keypad keys
    KEY_KP0 = {"0", "0"},
    KEY_KP1 = {"1", "1"},
    KEY_KP2 = {"2", "2"},
    KEY_KP3 = {"3", "3"},
    KEY_KP4 = {"4", "4"},
    KEY_KP5 = {"5", "5"},
    KEY_KP6 = {"6", "6"},
    KEY_KP7 = {"7", "7"},
    KEY_KP8 = {"8", "8"},
    KEY_KP9 = {"9", "9"},
    KEY_KP_PERIOD = {".", "."},
    KEY_KP_DIVIDE = {"/", "/"},
    KEY_KP_MULTIPLY = {"*", "*"},
    KEY_KP_MINUS = {"-", "-"},
    KEY_KP_PLUS = {"+", "+"},
    KEY_KP_ENTER = nil,

    -- Special keys (no printed character)
}

local function NOOP() end

local AllBuffers = {}
local sFocusedBuffer = nil
local sCapsLockPressed = false --xor
local sNumBuffers = 0


function TextBuffer.new()
    local self = setmetatable({}, TextBuffer)
    local tickdownTimer = 0

    sNumBuffers = sNumBuffers + 1
    self._uuid = sNumBuffers
    self._text = ""
    self._listeners = {}
    self._focused = false
    self._cursorPos = 0 --todo once I have this and the ui for it, add region select.
    self._typewriterTicks = 0
    self._typewriterTickdown = function()
        if tickdownTimer <= 0 then
            local character = self._pendingText:sub(1, 1)
            self._pendingText = self._pendingText:sub(2, #self._pendingText)
            self:appendText(character)
            tickdownTimer = self._typewriterTicks
            if #self._pendingText == 0 then
                lwst.registerOnTick(self:uniqueKey(), NOOP, false)
            end
        end
        tickdownTimer = tickdownTimer - 1
    end

    table.insert(AllBuffers, self)
    return self
end

function TextBuffer:uniqueKey()
    return "text_buffer"..self._uuid
end

---Global function to clear focus on all buffers.
function TextBuffer.clearFocus()
    for _,buffer in ipairs(AllBuffers) do
        buffer:releaseFocus()
    end
end

function TextBuffer:registerListener(onTextChanged, onReturn)
    -- onTextChanged = lwl.setIfNil(onTextChanged, NOOP)
    -- onReturn = lwl.setIfNil(onReturn, NOOP)
    local listener = {onTextChanged=onTextChanged, onReturn=onReturn}
    table.insert(self._listeners, listener)
end

---Calls back to the listener with the new contents.  Constantly called in typewriter mode.
function TextBuffer:onTextChanged()
    for _,listener in ipairs(self._listeners) do
        listener.onTextChanged(self._text)
    end
end

function TextBuffer:setCursorPosition(index)
    self._cursorPos = lwl.clamp(index, 0, #self._text)
end

function TextBuffer:setText(text)
    if self._typewriterTicks > 0 then
        self._text = ""
        self:setCursorPosition(0)
        self._pendingText = lwl.setIfNil(text, "")
        lwst.registerOnTick(self:uniqueKey(), self._typewriterTickdown, true) --deregister at the end of the typing.
    else
        self._text = lwl.setIfNil(text, "")
        self:setCursorPosition(self._cursorPos)
    end
end

---comment
---@param ticks number of ticks before rendering the next character. 0 will render it all at once.
function TextBuffer:setTypewriterMode(ticks)
    self._typewriterTicks = ticks
end

---Forces the typewriter to skip to being done.
function TextBuffer:finishWriting()
    if self._typewriterTicks > 0 then
        self:appendText(self._pendingText)
        self._pendingText = ""
        lwst.registerOnTick(self:uniqueKey(), NOOP, true)
    end
end
--todo some kind of typewriter print function you can pass in to text boxes.  setTypewriterText that slowly changes the text to what you pass.
--So, this is actually a property of text buffers.  When you set text on them, you can tell them to use typewriter mode, and how fast to go.

function TextBuffer:getText()
    return self._text
end

function TextBuffer:getPreCursorText()
    return self._text:sub(1, self._cursorPos)
end

function TextBuffer:getPostCursorText()
    return self._text:sub(self._cursorPos + 1)
end

function TextBuffer:onEnterPressed()
    for _,listener in ipairs(self._listeners) do
        listener.onReturn()
    end
end

function TextBuffer:takeFocus()
    --release all, take here.
    TextBuffer.clearFocus()
    self._focused = true
    sFocusedBuffer = self
end

function TextBuffer:releaseFocus()
    self._focused = false
    sFocusedBuffer = nil
end

function TextBuffer:appendText(text)
    --insert from cursor.
    if text and text ~= "" then
        self._text = self:getPreCursorText()..text..self:getPostCursorText()
        self:setCursorPosition(self._cursorPos + #text)
        self:onTextChanged()
    end
end

function TextBuffer:backspace()
    --self._text = self._text:sub(1, -2)
    --todo delete backwards from cursor
    self._text = self:getPreCursorText():sub(1, -2)..self:getPostCursorText()
    self:setCursorPosition(self._cursorPos - 1)
end

function TextBuffer:delete()
    --delete forwards from cursor
    self._text = self:getPreCursorText()..self:getPostCursorText():sub(2)
end

---todo implement
function TextBuffer:destroy()
    self = nil
    --remove self from global list
end

local function getPrintableCharacter(operatorKey)
    local characters = KEY_TO_CHARACTER_MAP[operatorKey]
    if not characters then return "" end
    
    local character = characters[1]
    if lwk.shiftPressed() then
        character = characters[2]
    end
    local useUppercase = not (not lwk.shiftPressed() == not sCapsLockPressed)
    if useUppercase then
        character = string.upper(character)
    end
    return character
end

-- Function to execute callbacks for a given key press
local function executeKeyFunctions(operatorKey)
    --keybinds are for lwk.  Don't do them here.
    local shouldPreempt = false
    if sFocusedBuffer then
        local newCharacter = getPrintableCharacter(operatorKey)
        if newCharacter ~= nil and newCharacter ~= "" then
            sFocusedBuffer:appendText(getPrintableCharacter(operatorKey))
            shouldPreempt = true
        end
    end
    return shouldPreempt
end

local function onFtlKeyDown(keyId)
    if sFocusedBuffer then
        local shouldPreempt = false
        --Keys that bypass modifiers, should not call into execute key functions
        if (keyId == "KEY_RETURN") then
            --flushMinibuffer(true) --print a newline character and signal to listener that enter was pressed.
            shouldPreempt = true
        elseif (keyId == "KEY_BACKSPACE") then
            sFocusedBuffer:backspace()
        elseif (keyId == "KEY_DELETE") then
            sFocusedBuffer:delete()
        elseif (keyId == "KEY_LEFT") then
            sFocusedBuffer:setCursorPosition(sFocusedBuffer._cursorPos - 1)
        --pgup, pgdown as front/end of buffer jumps
        --ctrl as advancing by word
        elseif (keyId == "KEY_RIGHT") then
            sFocusedBuffer:setCursorPosition(sFocusedBuffer._cursorPos + 1)
            --sFocusedBuffer:cursorRight()
        elseif (keyId == "KEY_CAPSLOCK") then
            sCapsLockPressed = not sCapsLockPressed
        else
            shouldPreempt = executeKeyFunctions(keyId)
        end
        return shouldPreempt
    end
end


if script then
    script.on_internal_event(Defines.InternalEvents.ON_KEY_DOWN, function(Key)
        local shouldPreempt = onFtlKeyDown(keyNameTable[Key])
        if shouldPreempt then
            return Defines.Chain.PREEMPT
        else
            return Defines.Chain.CONTINUE
        end
    end)
end