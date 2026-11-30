--todo what it has named lwui is really lwui_object.

local lwui = {}
lwui.__index = lwui



--[[

There should only be one object, with different properties you can add to it.






I want to have tags? inside of methods where I can hook into those tags


ah here is the #number part of this function, when you do #number things to your stuff, this should change as well.
which is almost what I have been doing, just less idomatically.

So I think what I want is lots of placeholder idenpotent functions that return their inputs.
Code needs tools to write it.  So for something like Overworld, you need a tool that shows you all the code blobs that touch a given override, in like a scrollable window thing.
Not enough people are using neat graphical features in their windows.  What if a little pseudo-3d scroll pane list popped out and I could like cycle through
little snippets of semi-transparent code blobs?

]]


function lwui.addTopLevel(node, layer)
    local list = lwui.layers[layer]
    if not list then
        error("Invalid layer: " .. tostring(layer))
    end

    node.parent = nil
    node.layer = layer
    table.insert(list, node)
end

--Checks which nodes are marked as dirty and recomputes them.
--Uh, I think with my current layout, this means an update anywhere means an entire rerender.
function lwui.updateAll()
    
end

function lwui.renderAll()
    for _, layerName in ipairs({"background", "ui", "overlay"}) do
        for _, node in ipairs(lwui.layers[layerName]) do
            node:draw()
        end
    end
end











