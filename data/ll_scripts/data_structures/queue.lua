--[[
A queue is a deque that only uses one side of things.

You could also make a stack like this.
]]
local lwl = mods.lightweight_lua
lwl.queue = {}

local Queue = lwl.queue
lwl.queue.__index = lwl.queue

Queue.new = function()
    local mUnderlying = lwl.deque.new()
    local object = {deque=mUnderlying}
    return setmetatable(object, lwl.queue)
end

function Queue:push()
    return self.deque:push_right()
end

function Queue:pop()
    return self.deque:pop_left()
end

function Queue:peek()
    return self.deque:peek_left()
end

function Queue:length()
    return self.deque:length()
end