local vter = mods.multiverse.vter
local get_room_at_location = mods.multiverse.get_room_at_location
local lwl = mods.lightweight_lua
if not mods.brightness then
  error("Brightness Particles was not patched, or was patched after Lightweight Lua.  Install it properly or face undefined behavior.")
else
end
local ___global___ = Hyperspace.Global.GetInstance()
local m_crew_member_factory = ___global___:GetCrewFactory()
local TAU = (math.pi * 2)
local OWNSHIP = 0
local ENEMY_SHIP = 1
local TILE_SIZE = 35
lwl.SCREEN_WIDTH = 1280
lwl.SCREEN_HEIGHT = 720
lwl.NOOP = function()
end
lwl.TILE_SIZE = function()
  return TILE_SIZE
end
lwl.OWNSHIP = function()
  return 0
end
lwl.CONTACT_1 = function()
  return 1
end
lwl.UNSELECTED = function()
  return 0
end
lwl.SELECTED = function()
  return 1
end
lwl.SELECTED_HOVER = function()
  return 2
end
local SYS_SHIELDS = 0
local SYS_ENGINES = 1
local SYS_OXYGEN = 2
local SYS_WEAPONS = 3
local SYS_DRONES = 4
local SYS_MEDBAY = 5
local SYS_PILOT = 6
local SYS_SENSORS = 7
local SYS_DOORS = 8
local SYS_TELEPORTER = 9
local SYS_CLOAKING = 10
local SYS_ARTILLERY = 11
local SYS_BATTERY = 12
local SYS_CLONEBAY = 13
local SYS_MIND = 14
local SYS_HACKING = 15
local SYS_TEMPORAL = 20
local SKILL_PILOT = 0
local SKILL_ENGINES = 1
local SKILL_SHIELDS = 2
local SKILL_WEAPONS = 3
local SKILL_REPAIR = 4
local SKILL_COMBAT = 5
lwl.SKILL_PILOT = function()
  return SKILL_PILOT
end
lwl.SKILL_ENGINES = function()
  return SKILL_ENGINES
end
lwl.SKILL_SHIELDS = function()
  return SKILL_SHIELDS
end
lwl.SKILL_WEAPONS = function()
  return SKILL_WEAPONS
end
lwl.SKILL_REPAIR = function()
  return SKILL_REPAIR
end
lwl.SKILL_COMBAT = function()
  return SKILL_COMBAT
end
lwl.SYS_SHIELDS = function()
  return SYS_SHIELDS
end
lwl.SYS_ENGINES = function()
  return SYS_ENGINES
end
lwl.SYS_OXYGEN = function()
  return SYS_OXYGEN
end
lwl.SYS_WEAPONS = function()
  return SYS_WEAPONS
end
lwl.SYS_DRONES = function()
  return SYS_DRONES
end
lwl.SYS_MEDBAY = function()
  return SYS_MEDBAY
end
lwl.SYS_PILOT = function()
  return SYS_PILOT
end
lwl.SYS_SENSORS = function()
  return SYS_SENSORS
end
lwl.SYS_DOORS = function()
  return SYS_DOORS
end
lwl.SYS_TELEPORTER = function()
  return SYS_TELEPORTER
end
lwl.SYS_CLOAKING = function()
  return SYS_CLOAKING
end
lwl.SYS_ARTILLERY = function()
  return SYS_ARTILLERY
end
lwl.SYS_BATTERY = function()
  return SYS_BATTERY
end
lwl.SYS_CLONEBAY = function()
  return SYS_CLONEBAY
end
lwl.SYS_MIND = function()
  return SYS_MIND
end
lwl.SYS_HACKING = function()
  return SYS_HACKING
end
lwl.SYS_TEMPORAL = function()
  return SYS_TEMPORAL
end
lwl.nilSet = function(object, value)
  if (object == nil) then
    object = value
  else
  end
  return object
end
lwl.setIfNil = function(object, value)
  return lwl.nilSet(object, value)
end
lwl.floatEquals = function(f1, f2, epsilon)
  epsilon = lwl.nilSet(epsilon, 0.0001)
  return (math.abs((f1 - f2)) < epsilon)
end
lwl.xor = function(a, b)
  return ((a or b) and not (a and b))
end
lwl.round = function(number)
  return ((number + (2 ^ 52) + (2 ^ 51)) - ((2 ^ 52) + (2 ^ 51)))
end
local function test_round(number, expected)
  local result = lwl.round(number)
  if not (expected == result) then
    return print("ERROR! Round failed on your computer!  Tell the mod author that this cannot be relied on!", number, expected, result)
  else
    return nil
  end
end
test_round(0.5, 0)
test_round(0.5, 0)
test_round(1.5, 2)
test_round(6.4, 6)
test_round(6.6, 7)
test_round(0, 0)
test_round(1, 1)
test_round(7.4, 7)
test_round(7.6, 8)
test_round(16.4, 16)
test_round(16.6, 17)
test_round(66.4, 66)
test_round(66.6, 67)
lwl.addType = function(object, type)
  for k, v in pairs(source) do
    if (target[k] == nil) then
      target[k] = v
    else
    end
  end
  return nil
end
lwl.createClass = function(parent)
  local c = {}
  c.__index = c
  setmetatable(c, {__index = parent})
  return c
end
local function dump_object_internal(o, depth, max_depth)
  if (o == nil) then
    return ""
  else
  end
  if (depth >= max_depth) then
    local ___antifnl_rtn_1___ = ("ABORTING, MAX LIMIT REACHED: " .. max_depth)
    return ___antifnl_rtn_1___
  else
  end
  if (type(o) == "table") then
    local s = "{ "
    for k, v in pairs(o) do
      if (type(k) ~= "number") then
        k = ("\"" .. k .. "\"")
      else
      end
      s = (s .. "[" .. k .. "] = " .. dump_object_internal(v, (depth + 1), max_depth) .. ",")
    end
    return (s .. "} ")
  else
    return tostring(o)
  end
end
mods.lightweight_lua.dumpObject = function(o, max_depth)
  max_depth = lwl.setIfNil(max_depth, 10)
  return dump_object_internal(o, 0, max_depth)
end
lwl.tableMerge = function(t1, t2)
  local t3 = {}
  for i = 1, #t1 do
    t3[(#t3 + 1)] = t1[i]
  end
  for i = 1, #t2 do
    t3[(#t3 + 1)] = t2[i]
  end
  return t3
end
lwl.deepCopyTable = function(t)
  if (type(t) ~= "table") then
    return t
  else
  end
  local copy = {}
  for k, v in pairs(t) do
    if (type(v) == "table") then
      copy[k] = lwl.deepCopyTable(v)
    else
      copy[k] = v
    end
  end
  return copy
end
lwl.arrayRemove = function(table, filter_function, on_remove)
  local j, n = 1, #table
  for i = 1, n do
    if filter_function(table, i) then
      if (i ~= j) then
        table[j] = table[i]
        table[i] = nil
      else
      end
      j = (j + 1)
    else
      if on_remove then
        on_remove(table[i])
      else
      end
      table[i] = nil
    end
  end
  return table
end
lwl.getRandomKey = function(table)
  local keys = {}
  for key in pairs(table) do
    keys[(#keys + 1)] = key
  end
  if (#keys == 0) then
    return nil
  else
  end
  local random_index = math.random(#keys)
  return keys[random_index]
end
lwl.getRandomValue = function(table)
  local key = lwl.getRandomKey(table)
  if (key == nil) then
    return nil
  else
  end
  return table[key]
end
lwl.getNewElements = function(new_set, initial_set)
  local elements = {}
  for _, new_element in ipairs(new_set) do
    local was_present = false
    for _0, old_element in ipairs(initial_set) do
      if (old_element == new_element) then
        was_present = true
        break
      else
      end
    end
    if not was_present then
      table.insert(elements, new_element)
    else
    end
  end
  return elements
end
lwl.setRemove = function(base_set, elements_to_remove)
  elements = {}
  for _, old_element in ipairs(base_set) do
    local was_present = false
    for _0, remove_this in ipairs(elements_to_remove) do
      if (old_element == remove_this) then
        was_present = true
        break
      else
      end
    end
    if not was_present then
      table.insert(elements, old_element)
    else
    end
  end
  return elements
end
lwl.vterToTable = function(vter_object)
  local table_object = {}
  for item in vter(vter_object) do
    table.insert(table_object, item)
  end
  return table_object
end
lwl.setMerge = function(set1, set2)
  local elements = lwl.deepCopyTable(set2)
  for _, new_element in ipairs(set1) do
    local was_present = false
    for _0, old_element in ipairs(set2) do
      if (old_element == new_element) then
        was_present = true
        break
      else
      end
    end
    if not was_present then
      table.insert(elements, new_element)
    else
    end
  end
  return elements
end
lwl.setXor = function(set1, set2)
  return lwl.setMerge(lwl.getNewElements(set1, set2), lwl.getNewElements(set2, set1))
end
lwl.setIntersectionTable = function(set1, set2)
  local inter_set = {}
  for i = 1, #set1 do
    local value = set1[i]
    for j = 1, #set2 do
      if (value == set2[j]) then
        table.insert(inter_set, value)
      else
      end
    end
  end
  return inter_set
end
lwl.setIntersectionVter = function(userdata1, userdata2)
  local inter_set = {}
  for door1 in vter(userdata1) do
    for door2 in vter(userdata2) do
      if (door1 == door2) then
        table.insert(inter_set, door1)
      else
      end
    end
  end
  return inter_set
end
lwl.countKeys = function(table)
  local count = 0
  for _ in pairs(table) do
    count = (count + 1)
  end
  return count
end
lwl.deepTableMerge = function(t1, t2)
  local t1_copy = lwl.deepCopyTable(t1)
  local t2_copy = lwl.deepCopyTable(t2)
  return lwl.tableMerge(t1_copy, t2_copy)
end
lwl.tableContains = function(current_table, value)
  for _, val in ipairs(current_table) do
    if (val == value) then
      return true
    else
    end
  end
  return false
end
lwl.setMetavar = function(name, value)
  if (name ~= nil) then
    Hyperspace.metaVariables[name] = value
  else
  end
  return (value ~= nil)
end
lwl.isPaused = function()
  local command_gui = Hyperspace.Global.GetInstance():GetCApp().gui
  return (((command_gui.bPaused or command_gui.bAutoPaused) or command_gui.event_pause) or command_gui.menu_pause)
end
lwl.varAsBoolean = function(hs_variable)
  return (lwl.setIfNil(hs_variable, 0) == 1)
end
lwl.colorString = function(color, string)
  return ("[style[color:" .. color .. "]]" .. string .. "[[/style]]")
end
local m_crew_portrait_cache = {}
lwl.tryCrewAnim = function(base_id)
  if (not base_id or (base_id == "")) then
    return nil
  else
  end
  local anim_name = (base_id .. "_walk_down")
  local anim = Hyperspace.Animations:GetAnimation(anim_name)
  if (not anim or not anim.info) then
    return nil
  else
  end
  if (((anim.info.frameWidth and (anim.info.frameWidth > 0)) and anim.info.frameHeight) and (anim.info.frameHeight > 0)) then
    anim.info.numFrames = 1
    anim:SetCurrentFrame(0)
    local ___antifnl_rtn_1___ = anim
    local ___antifnl_rtn_2___ = anim_name
    local ___antifnl_rtn_3___ = anim.info.frameWidth
    local ___antifnl_rtn_4___ = anim.info.frameHeight
    return ___antifnl_rtn_1___, ___antifnl_rtn_2___, ___antifnl_rtn_3___, ___antifnl_rtn_4___
  else
  end
  return nil
end
lwl.getCrewPortraitAnim = function(base_id, fallback_id)
  if (base_id and m_crew_portrait_cache[base_id]) then
    local ___antifnl_rtn_1___ = m_crew_portrait_cache[base_id]
    return ___antifnl_rtn_1___
  else
  end
  local anim, anim_name, frame_w, frame_h = lwl.tryCrewAnim(base_id)
  if (not anim and fallback_id) then
    anim, anim_name, frame_w, frame_h = lwl.tryCrewAnim(fallback_id)
  else
  end
  if not anim then
    return nil
  else
  end
  local cached = {anim = anim, animName = anim_name, frameH = frame_h, frameW = frame_w}
  if base_id then
    m_crew_portrait_cache[base_id] = cached
  else
  end
  return cached
end
local LOG_LEVELS = {{level = 0, text = "ERROR"}, {level = 1, text = "WARN"}, {level = 2, text = "DEBUG"}, {level = 3, text = "INFO"}, {level = 4, text = "VERBOSE"}}
lwl.logShouldOverride = function(name)
  if (name == nil) then
    return nil
  else
  end
  local VAR = Hyperspace.metaVariables[name]
  if (not VAR or (VAR == ( - 1))) then
    return nil
  else
    return VAR
  end
end
local function log_internal(tag, text, message_log_level, override_var_name)
  local max_log_level = lwl.logShouldOverride(override_var_name)
  if (max_log_level == nil) then
    max_log_level = Hyperspace.metaVariables.lwl_global_log_level
  else
  end
  local log_level = LOG_LEVELS[message_log_level]
  if (log_level.level <= max_log_level) then
    return print((log_level.text .. ": " .. tag .. " - " .. text))
  else
    return nil
  end
end
lwl.logError = function(tag, text, override_var_name)
  return log_internal(tag, text, 1, override_var_name)
end
lwl.logWarn = function(tag, text, override_var_name)
  return log_internal(tag, text, 2, override_var_name)
end
lwl.logDebug = function(tag, text, override_var_name)
  return log_internal(tag, text, 3, override_var_name)
end
lwl.logInfo = function(tag, text, override_var_name)
  return log_internal(tag, text, 4, override_var_name)
end
lwl.logVerbose = function(tag, text, override_var_name)
  return log_internal(tag, text, 5, override_var_name)
end
lwl.pointFuzzyEquals = function(p1, p2, epsilon)
  if not epsilon then
    epsilon = 1
  else
  end
  return (lwl.floatEquals(p1.x, p2.x, epsilon) and lwl.floatEquals(p1.y, p2.y, epsilon))
end
lwl.goalExists = function(goal_point)
  return not (lwl.floatEquals(goal_point.x, ( - 1)) and lwl.floatEquals(goal_point.y, ( - 1)))
end
lwl.distanceBetweenPoints = function(point1, point2)
  return math.sqrt((((point1.x - point2.x) ^ 2) + ((point1.y - point2.y) ^ 2)))
end
lwl.getPoint = function(origin, angle, distance)
  return Hyperspace.Pointf((origin.x - (distance * math.cos(angle))), (origin.y - (distance * math.sin(angle))))
end
lwl.getDistance = function(origin, target)
  return math.abs(math.sqrt((((origin.x - target.x) ^ 2) + ((origin.y - target.y) ^ 2))))
end
lwl.getAngle = function(origin, target)
  local delta_x = (origin.x - target.x)
  local delta_y = (origin.y - target.y)
  local inner_angle = math.atan(delta_y, delta_x)
  return inner_angle
end
lwl.isMoving = function(crewmem)
  return (not crewmem:AtFinalGoal() and (crewmem.blockingDoor == nil))
end
lwl.setCrewName = function(crewmem, name)
  local name_text_string = Hyperspace.TextString()
  name_text_string.data = name
  return crewmem:SetName(name_text_string, true)
end
lwl.noFilter = function(crewmem)
  return true
end
lwl.filterLivingCrew = function(crewmem)
  return not (crewmem:OutOfGame() or crewmem.bDead)
end
lwl.filterTrueCrewNoDrones = function(crewmem)
  return crewmem:CountForVictory()
end
lwl.filterOwnshipTrueCrew = function(crewmem)
  return (crewmem:CountForVictory() and (crewmem.iShipId == 0))
end
lwl.getAllMemberCrewFromFactory = function(filter_function)
  local member_crew = {}
  for crewmem in vter(m_crew_member_factory.crewMembers) do
    if filter_function(crewmem) then
      table.insert(member_crew, crewmem)
    else
    end
  end
  return member_crew
end
lwl.getAllMemberCrew = function(ship_manager, tracking, include_no_warn)
  tracking = lwl.setIfNil(tracking, "all")
  include_no_warn = lwl.setIfNil(include_no_warn, true)
  local function selection_filter(crewmem)
    local should_track = (((tracking == "all") or ((tracking == "crew") and not crewmem:IsDrone())) or ((tracking == "drones") and crewmem:IsDrone()))
    local warningless = not (not include_no_warn and crewmem.extend:GetDefinition().noWarning)
    return (((should_track and warningless) and lwl.filterLivingCrew(crewmem)) and (crewmem.iShipId == ship_manager.iShipId))
  end
  return lwl.getAllMemberCrewFromFactory(selection_filter)
end
lwl.getCrewById = function(self_id)
  local function selection_filter(crewmem)
    return (crewmem.extend.selfId == self_id)
  end
  local crew_array = lwl.getAllMemberCrewFromFactory(selection_filter)
  if (#crew_array == 0) then
    return nil
  else
  end
  return crew_array[1]
end
lwl.getCrewOnSameShip = function(target_ship_manager, crew_ship_manager)
  local function selection_filter(crewmem)
    return ((crewmem.iShipId == crew_ship_manager.iShipId) and (crewmem.currentShipId == target_ship_manager.iShipId))
  end
  return lwl.getAllMemberCrewFromFactory(selection_filter)
end
lwl.getSelectedCrew = function(selection_state)
  local function selection_filter(crewmem)
    return (crewmem.selectionState == selection_state)
  end
  return lwl.getAllMemberCrewFromFactory(selection_filter)
end
lwl.get_ship_crew_point = function(ship_manager, crew_ship_manager, x, y, get_drones, get_non_drones, max_count)
  local res = {}
  x = math.floor((x / TILE_SIZE))
  y = math.floor((y / TILE_SIZE))
  for crewmem in vter(ship_manager.vCrewList) do
    if (((crewmem.iShipId == crew_ship_manager.iShipId) and (x == math.floor((crewmem.x / TILE_SIZE)))) and (y == math.floor((crewmem.y / TILE_SIZE)))) then
      if ((crewmem:IsDrone() and ((get_drones == nil) or get_drones)) or (not crewmem:IsDrone() and ((get_non_drones == nil) or get_non_drones))) then
        table.insert(res, crewmem)
        if (max_count and (#res >= max_count)) then
          return res
        else
        end
      else
      end
    else
    end
  end
  return res
end
lwl.getFoesAtSpace = function(allegiance, current_ship, location)
  local enemy_list = {}
  local current_ship_manager = Hyperspace.ships(current_ship)
  local foe_ship_manager = Hyperspace.ships((1 - allegiance))
  if (current_ship_manager and foe_ship_manager) then
    enemy_list = lwl.get_ship_crew_point(current_ship_manager, foe_ship_manager, location.x, location.y)
  else
  end
  return enemy_list
end
lwl.getFoesAtSelf = function(crewmem)
  return lwl.getFoesAtSpace(crewmem.iShipId, crewmem.currentShipId, crewmem:GetPosition())
end
lwl.getRoomAtCrewmember = function(crewmem)
  local ship_manager = Hyperspace.ships(crewmem.currentShipId)
  local room = get_room_at_location(ship_manager, crewmem:GetPosition(), true)
  return room
end
lwl.getRoomById = function(ship_id, room_id)
  return Hyperspace.ships(ship_id).ship.vRoomList[room_id]
end
lwl.crewSpeedToScreenSpeed = function(crew_speed)
  return crew_speed
end
return lwl.crewSpeedToScreenSpeed
