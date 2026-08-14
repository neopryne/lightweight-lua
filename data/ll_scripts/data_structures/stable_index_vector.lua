--Claude 2026

-- stable_index_vector.lua
-- A stable-ID container with O(1) add, remove, and access.
--
-- Three parallel arrays mirror the C++ StableIndexVector:
--   data[]        -- the actual stored values, packed tightly
--   data_index[]  -- data_index[id] -> index into data[]
--   id[]          -- id[data_index] -> the id that owns that slot
--
-- Items are always accessed as:  data[ data_index[id] ]
-- IDs are never reused (monotonically increasing), but freed IDs are
-- recycled via a free-list so the id array stays compact over time.

local StableIndexVector = mods.lightweight_lua.StableIndexVector
StableIndexVector.__index = StableIndexVector

--- Create a new StableIndexVector.
function StableIndexVector.new()
    return setmetatable({
        data        = {},   -- packed data storage
        data_index  = {},   -- data_index[id]  -> position in data[]
        id          = {},   -- id[pos]         -> id of the item at data[pos]
        size        = 0,    -- number of live items
        next_id     = 1,    -- next id to hand out (never decreases)
        free_ids    = {},   -- recycled ids available for reuse
    }, StableIndexVector)
end

--- Add a value. Returns the stable id for this item.
function StableIndexVector:add(value)
    -- Grab a recycled id or mint a new one
    local new_id
    if #self.free_ids > 0 then
        new_id = table.remove(self.free_ids)
    else
        new_id = self.next_id
        self.next_id = self.next_id + 1
    end

    -- Append to the packed data array
    self.size = self.size + 1
    local pos = self.size

    self.data[pos]          = value
    self.data_index[new_id] = pos
    self.id[pos]            = new_id

    return new_id
end

--- Remove the item with the given id. O(1) via swap-with-last.
function StableIndexVector:remove(id)
    local pos = self.data_index[id]
    assert(pos, "StableIndexVector: id does not exist: " .. tostring(id))

    local last_pos = self.size
    local last_id  = self.id[last_pos]

    -- Swap the target slot with the last slot
    self.data[pos]              = self.data[last_pos]
    self.data_index[last_id]    = pos
    self.id[pos]                = last_id

    -- Clear the last slot
    self.data[last_pos]         = nil
    self.id[last_pos]           = nil
    self.data_index[id]         = nil

    self.size = self.size - 1

    -- Recycle the removed id
    table.insert(self.free_ids, id)
end

--- Get the value stored under id.
function StableIndexVector:get(id)
    local pos = self.data_index[id]
    assert(pos, "StableIndexVector: id does not exist: " .. tostring(id))
    return self.data[pos]
end

--- Set (overwrite) the value stored under id.
function StableIndexVector:set(id, value)
    local pos = self.data_index[id]
    assert(pos, "StableIndexVector: id does not exist: " .. tostring(id))
    self.data[pos] = value
end

--- Returns true if the id is currently live.
function StableIndexVector:has(id)
    return self.data_index[id] ~= nil
end

--- Iterate over all live items. Callback receives (id, value).
-- Safe to call remove() on OTHER items during iteration, but do not
-- remove the current item mid-callback (use a deferred list instead).
function StableIndexVector:forEach(callback)
    for pos = 1, self.size do
        callback(self.id[pos], self.data[pos])
    end
end

--- Return the number of live items.
function StableIndexVector:count()
    return self.size
end

--- Clear all items.
function StableIndexVector:clear()
    self.data       = {}
    self.data_index = {}
    self.id         = {}
    self.size       = 0
    self.free_ids   = {}
    -- next_id intentionally NOT reset so old ids can never come back
end


-- =============================================================================
-- USAGE EXAMPLE (uncomment to run tests)
-- =============================================================================

-- local v = StableIndexVector.new()

-- local id_a = v:add({ name = "Alice", hp = 100 })
-- local id_b = v:add({ name = "Bob",   hp = 80  })
-- local id_c = v:add({ name = "Carol", hp = 60  })

-- print("Count:", v:count())           --> 3
-- print("Bob:", v:get(id_b).name)      --> Bob

-- v:remove(id_a)   -- Alice removed; Carol swaps into her slot internally

-- print("Count after remove:", v:count())  --> 2

-- -- id_b and id_c still work perfectly
-- print("Bob still valid:", v:get(id_b).name)   --> Bob
-- print("Carol still valid:", v:get(id_c).name) --> Carol

-- -- Iterate all survivors
-- v:forEach(function(id, item)
--     print("id=" .. id, item.name, "hp=" .. item.hp)
-- end)

-- -- Reusing a freed id slot
-- local id_d = v:add({ name = "Dave", hp = 90 })
-- print("Dave id:", id_d)   -- may be id_a (recycled) or a fresh id

