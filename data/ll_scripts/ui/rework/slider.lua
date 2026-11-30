-- local lwl = mods.lightweight_lua
-- local lwui = mods.lightweight_user_interface
--[[TODO make this when I revamp the whole lwUI with probably ai.
Like I want to make a really tight spec, and then have it generate code for it which it should do really well if I instruct it really clearly.

]]

-- lwui.Slider = {}
-- local Slider = lwui.Slider
-- Slider.__index = Slider

-- local function NOOP() end
-- local TRANS_BACK = Graphics.GL_Color(.3, .3, .8, .2)
-- local TRANS_BACK_2 = Graphics.GL_Color(.8, .8, .8, .2)
-- local TRANS_BACK_TEXT = Graphics.GL_Color(.3, .3, .3, .2)

-- ---comment
-- ---@param name string unique value that is also the text of the slider (no spaces?)
-- ---@param x any
-- ---@param y any
-- ---@param varSetCallback function that takes one argument, the current value of the slider.  Use this function to set the variable you are using to the slider value.
-- ---@return table
-- function Slider.new(name, x, y, varSetCallback)
--     local self = setmetatable({}, Slider)
--     --50, 150 for slider size.
--     self.scaleValue = 1

--     --Top of slider prints name, min, max, current, scale.
--     --Init a component of lwui that's a slider with given box size
--     --lwui code for making the hovered element snap to the mouse if you press [F7]
--     --code to persist the positions of these as metavars so that position updates save after you do modifications to the game.
--     --min, max, current, and scale.
--     --scaling of the slider if you hold ctrl while scroling (range and sensitivity) (leaving current position-meaning in-tact)
--     --scrolling of the slider if you scroll.

--     -- self.infoText = lwui.buildDynamicHeightTextBox(0, 0, 100, 20, lwui.alwaysOnVisibilityFunction, lwui.solidRectRenderFunction(TRANS_BACK_TEXT), 2)

--     -- self.emptybox = lwui.buildObject(0, 0, 10, 130 * 2, lwui.alwaysOnVisibilityFunction, lwui.solidRectRenderFunction(TRANS_BACK_2))
    
--     self.sliderBox = lwui.buildVerticalScrollContainer(0, 0, 20, 130, lwui.alwaysOnVisibilityFunction, {}, lwui.defaultScrollBarSkin)

--     -- self.sliderObject = lwui.buildVerticalContainer(x, y, 50, 150, lwui.alwaysOnVisibilityFunction, lwui.solidRectRenderFunction(TRANS_BACK), {self.infoText, self.sliderObject}, true, true, 2)

--     -- script.on_internal_event(Defines.InternalEvents.ON_TICK, function()
--     --     self.value = self.sliderBox.scrollValue * self.scaleValue
--     --     varSetCallback(self.value)
--     --     self.infoText.setText(name.." min: "..self.minValue.." max:"..self.maxValue.." current: "..self.value.." scale: "..self.scaleValue)
--     -- end)
--     -- lwui.addTopLevelObject(self.sliderObject, "LAYER_FRONT")

--     return self
-- end


-- testVar = 50001
-- local varSetCallback = function(value)
--     testVar = value
-- end

-- local testSlider = Slider.new("test var", 200, 200, varSetCallback)



-- script.on_internal_event(Defines.InternalEvents.ON_TICK, function()
--     print("testVar", testVar)
-- end)