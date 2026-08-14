local lwl = mods.lightweight_lua
local lweb = mods.lightweight_event_broadcaster

--[[
Usage:
local myPlayerVariableInterface = lwl.CreatePlayerVariableInterface("SOMETHING")
script.on_init(function(newGame)
    if newGame then
        myPlayerVariableInterface.clearAll()
    else
        --load stuff from interface
    end
end)

Ok, this library is all about letting you define player variables for things that are kind of clunky.

You can have numbers or strings.

The hard thing this helps with is being able to return you a list of all the uuids for a given interface.
Then you can kind of refer to the registered things as objects, with properties you can get through this interface.

--TODO add this so it properly removes variable stuff.
Internally, an object is a {index=uuid, "var1"={}, "var2"={}} 
]]

local GLOBAL_NAME = "lwl_player_vars"
local GLOBAL_NUMBER_KEY = "NUM_ENTRIES"
local GLOBAL_UUID_KEY = "_uuidindex_"


--Then we have a number of fields of the form thing-UUID-fieldname = number
--These numbers don't mean anything by themselves, you will need to parse them, or build a layer.
--Maybe having people define an enum is enough.  Yeah, just build a table of the things you want this to return, and it will do that.
--tables are implicitly indexed by number.  You should define them yourself, and the translations from number to other thing.

local mRegisteredNames = {}

local function asInt(n)
    -- force a canonical integer-style string regardless of int/float subtype
    return string.format("%d", math.floor(tonumber(n)))
end

local function buildInterfaceKey(name)
    return GLOBAL_NAME..name..GLOBAL_NUMBER_KEY
end

local function buildObjectKey(name)
    return GLOBAL_NAME..name..GLOBAL_UUID_KEY
end

local buildVariableKey = function(uuid, key, name)
    return GLOBAL_NAME..name..asInt(uuid)..key
end

---You must only access this from within a run or it will give you tons of bugs.
---@param name string unique to this interface.
---@return table|nil nil if this name is already in use
function lwl.CreatePlayerVariableInterface(name)
    return lwl.CreateVariableInterface(name, Hyperspace.playerVariables)
end

---
---@param name string unique to this interface.
---@return table|nil nil if this name is already in use
function lwl.CreateMetaVariableInterface(name)
    return lwl.CreateVariableInterface(name, Hyperspace.metaVariables)
end

--todo it's because they're player variables, and I'm loading them in the main screen.
--ok, this one, you have to make sure you only create once you're in a run.  Otherwise it doesn't work.
function lwl.CreateVariableInterface(name, underlying)
    if (mRegisteredNames[name] ~= nil) then
        error(name.." is already registered, aborting.")
        return
    end
    local mUnderlying = underlying
    mRegisteredNames[name] = true
    local mInitialized = false
    local interface = {}
    interface.name = name
    interface.uuidToObjectTable = {}
    local buildUuidToObjectTable

    local function printInterface(interface)
        -- print("total number", Hyperspace.playerVariables[GLOBAL_NAME..name..GLOBAL_NUMBER_KEY])
        -- print("uuidtable", lwl.dumpObject(interface.uuidToObjectTable))
        -- for uuid,object in pairs(interface.uuidToObjectTable) do
        --     print("uuid", uuid)
        --     print("object", interface.getVariableString(uuid, ))
        -- end
    end

    local function buildUuidKey(id)
        -- print("buildUuidKey", buildObjectKey(name)..asInt(id))
        return buildObjectKey(name)..asInt(id)
    end

    ---Print the current value of this interface.
    ---@param keys table of the form {strings={}, numbers={}}, where strings is all keys used to save string values,
    ---and numbers is all keys used to save number values.
    interface.printSelf = function(keys)
        for _,uuid in ipairs(interface.getUuids()) do
            print("print object uuid", uuid, interface.getCount())
            for _,key in ipairs(keys.strings) do
                print("\t", key, interface.getVariableString(uuid, key))
            end
            for _,key in ipairs(keys.numbers) do
                print("\t", key, interface.getVariable(uuid, key))
            end
        end
    end

    interface.getCount = function()
        return mUnderlying[buildInterfaceKey(name)]
    end

    ---@return table of uuids
    interface.getUuids = function()
        local uuids = {}
        for i=1,interface.getCount() do
            -- print("getUuids Found var", buildUuidKey(i), mUnderlying[buildUuidKey(i)])
            table.insert(uuids, mUnderlying[buildUuidKey(i)])
        end
        return uuids
    end

    buildUuidToObjectTable = function()
        local uuids = {}
        for i=1,interface.getCount() do
            uuids[mUnderlying[buildUuidKey(i)]] = {}
            local object = uuids[mUnderlying[buildUuidKey(i)]]
            object.index = i
            -- print("uuid", mUnderlying[buildUuidKey(i)], "index", i, "key", buildUuidKey(i))
        end
        -- print("uuidtable:", lwl.dumpObject(uuids))
        return uuids
    end

    ---Sets a variable of an object, creating the object if it does not already exist.
    ---@param uuid number uniquely identifies the object, non-zero.
    interface.createObject = function(uuid)
            if uuid == 0 then print("Error in createObject: uuid cannot be zero") return end
            -- print("Creating object with uuid", uuid)
            --insert new variable into all places that track it.
            local newIndex = interface.getCount() + 1
            -- print("uuidToObjectTable", lwl.dumpObject(interface.uuidToObjectTable), newIndex)
            interface.uuidToObjectTable[uuid] = {} --why is this complaining about being nil?
            interface.uuidToObjectTable[uuid].index = newIndex
            mUnderlying[buildUuidKey(newIndex)] = uuid
            -- print("createObject Added var", buildUuidKey(newIndex), mUnderlying[buildUuidKey(newIndex)], uuid)
            mUnderlying[buildInterfaceKey(name)] = newIndex
    end

    --I am now realizing that this should keep track of all keys (variables) the user sets so it can nil them out.
    --but also this is player vars so who gives a crap.
    --eh I need it for metavars, so might as well add it here also.

    ---Sets an integer variable of an object, creating the object if it does not already exist.
    ---@param uuid number uniquely identifies the object
    ---@param key string name of the variable to set
    ---@param value number value of the variable
    interface.setVariable = function(uuid, key, value)
        if uuid == 0 then print("Error in setVariable: uuid cannot be zero") return end
        if value == nil then
            lwl.logError(GLOBAL_NAME, "Value must not be nil!")
        end
        local object = interface.uuidToObjectTable[uuid]
        ---If object is not present, create it, else find its index.
        if not object then
            interface.createObject(uuid)
            object = interface.uuidToObjectTable[uuid]
        end

        mUnderlying[buildVariableKey(uuid, key, name)] = value
        -- print("set variable", uuid, key, mUnderlying[buildVariableKey(uuid, key, name)], value)
        printInterface(interface)
    end

    interface.getVariable = function(uuid, key)
        printInterface(interface)
        return mUnderlying[buildVariableKey(uuid, key, name)]
    end

    ---Sets a String variable of an object, creating the object if it does not already exist.
    ---@param uuid number uniquely identifies the object
    ---@param key string name of the variable to set
    ---@param value string value of the variable
    interface.setVariableString = function(uuid, key, value)
        if uuid == 0 then print("Error in setVariableString: uuid cannot be zero") return end
        if value == nil then
            lwl.logError(GLOBAL_NAME, "Value must not be nil!")
        end
        local object = interface.uuidToObjectTable[uuid]
        ---If object is not present, create it, else find its index.
        if not object then
            interface.createObject(uuid)
            object = interface.uuidToObjectTable[uuid]
        end

        lwl.persistStringPlayerVariable(buildVariableKey(uuid, key, name), value)
        -- print("set variable", uuid, key, mUnderlying[buildVariableKey(uuid, key, name)], value)
        printInterface(interface)
    end

    interface.getVariableString = function(uuid, key)
        printInterface(interface)
        return lwl.loadStringPlayerVariable(buildVariableKey(uuid, key, name))
    end

    --Zero out all saved values, because you can't set these to nil.
    interface.removeInternal = function(uuid)
        local object = interface.uuidToObjectTable[uuid]
        for key,_ in pairs(object) do
            mUnderlying[buildVariableKey(uuid, key, name)] = 0
        end
    end

    --[[
    Yeah the remove methods don't work, don't use them.

    Claude-- Two more things I noticed while tracing this that will bite you later even after the fix above:

    removeObject doesn't fix up indices after the shift. It shifts the _uuidindex_N player vars down by one but never updates .index on the other entries still in interface.uuidToObjectTable. 
    Any uuid after the removed one will have a stale .index cached locally, so a later removeObject on it will hit the wrong slot. 
    You'll need to update every affected entry's .index (or just rebuild via buildUuidToObjectTable()) after a removal.
    clearAll doesn't actually clear your data. 
    removeInternal does for key,_ in pairs(object) where object is {index = N} — the only key that ever exists there is "index", so it's zeroing out a variable literally named "index" that was never set as real data, instead of WEAPON_NAME/M_STATUS_NAME/M_ATTRIB_NAME. 
    If you want clearAll to work, uuidToObjectTable[uuid] needs to track the actual variable keys the caller has set (as your own TODO comment already flags), not just index.
]]

    ---Currently broken, don't use.
    ---@param uuid any
    interface.removeObject = function(uuid)
        local uuidIndex = interface.uuidToObjectTable[uuid].index
        if not uuidIndex then
            error("No such object found", uuid)
            return
        end
        
        --remove all the things in it.
        interface.removeInternal(uuid)

        for i=uuidIndex, interface.getCount() - 1 do
            mUnderlying[buildUuidKey(i)] = mUnderlying[buildUuidKey(i + 1)]
        end
        interface.uuidToObjectTable[uuid] = nil
        mUnderlying[buildInterfaceKey(name)] = lwl.setIfNil(interface.getCount(), 0) - 1
        interface.uuidToObjectTable = buildUuidToObjectTable() --todo redo all these functions.
    end

    ---Currently broken, don't use.
    interface.clearAll = function()
        for uuid,object in pairs(interface.uuidToObjectTable) do
            interface.removeInternal(uuid)
        end
        mUnderlying[buildInterfaceKey(name)] = 0
        interface.uuidToObjectTable = buildUuidToObjectTable()
    end
    
    --if the interface has any local structure, populate it from stored vars.
    --You have to do this inside of a run.
    --If you create one after this triggers, it will never get initialized. todo fix
    local function setupSave(newGame)
        -- print("Loadedpvs, is new game?", newGame)
        if newGame then
            --noop
        else
            if not mInitialized then
                interface.uuidToObjectTable = buildUuidToObjectTable()
                mInitialized = true
            end
        end
    end
    lweb.registerPlayerVariableInitializationListener(setupSave)
    
    return interface
end