(local vter mods.multiverse.vter)
(local get-room-at-location mods.multiverse.get_room_at_location)
(local lwl mods.lightweight_lua)
(when (not mods.brightness)
  (error "Brightness Particles was not patched, or was patched after Lightweight Lua.  Install it properly or face undefined behavior."))
(local ___global___ (Hyperspace.Global.GetInstance))
(local m-crew-member-factory (___global___:GetCrewFactory))
(local TAU (* math.pi 2))
(local OWNSHIP 0)
(local ENEMY_SHIP 1)
(local TILE_SIZE 35)

(set lwl.SCREEN_WIDTH 1280)
(set lwl.SCREEN_HEIGHT 720)
(fn lwl.NOOP [])
(fn lwl.TILE_SIZE [] TILE_SIZE)
(fn lwl.OWNSHIP [] 0)
(fn lwl.CONTACT_1 [] 1)
(fn lwl.UNSELECTED [] 0)
(fn lwl.SELECTED [] 1)
(fn lwl.SELECTED_HOVER [] 2)

(local SYS_SHIELDS 0)
(local SYS_ENGINES 1)
(local SYS_OXYGEN 2)
(local SYS_WEAPONS 3)
(local SYS_DRONES 4)
(local SYS_MEDBAY 5)
(local SYS_PILOT 6)
(local SYS_SENSORS 7)
(local SYS_DOORS 8)
(local SYS_TELEPORTER 9)
(local SYS_CLOAKING 10)
(local SYS_ARTILLERY 11)
(local SYS_BATTERY 12)
(local SYS_CLONEBAY 13)
(local SYS_MIND 14)
(local SYS_HACKING 15)
(local SYS_TEMPORAL 20)
(local SKILL_PILOT 0)
(local SKILL_ENGINES 1)
(local SKILL_SHIELDS 2)
(local SKILL_WEAPONS 3)
(local SKILL_REPAIR 4)
(local SKILL_COMBAT 5)
(fn lwl.SKILL_PILOT [] SKILL_PILOT)
(fn lwl.SKILL_ENGINES [] SKILL_ENGINES)
(fn lwl.SKILL_SHIELDS [] SKILL_SHIELDS)
(fn lwl.SKILL_WEAPONS [] SKILL_WEAPONS)
(fn lwl.SKILL_REPAIR [] SKILL_REPAIR)
(fn lwl.SKILL_COMBAT [] SKILL_COMBAT)
(fn lwl.SYS_SHIELDS [] SYS_SHIELDS)
(fn lwl.SYS_ENGINES [] SYS_ENGINES)
(fn lwl.SYS_OXYGEN [] SYS_OXYGEN)
(fn lwl.SYS_WEAPONS [] SYS_WEAPONS)
(fn lwl.SYS_DRONES [] SYS_DRONES)
(fn lwl.SYS_MEDBAY [] SYS_MEDBAY)
(fn lwl.SYS_PILOT [] SYS_PILOT)
(fn lwl.SYS_SENSORS [] SYS_SENSORS)
(fn lwl.SYS_DOORS [] SYS_DOORS)
(fn lwl.SYS_TELEPORTER [] SYS_TELEPORTER)
(fn lwl.SYS_CLOAKING [] SYS_CLOAKING)
(fn lwl.SYS_ARTILLERY [] SYS_ARTILLERY)
(fn lwl.SYS_BATTERY [] SYS_BATTERY)
(fn lwl.SYS_CLONEBAY [] SYS_CLONEBAY)
(fn lwl.SYS_MIND [] SYS_MIND)
(fn lwl.SYS_HACKING [] SYS_HACKING)
(fn lwl.SYS_TEMPORAL [] SYS_TEMPORAL)



(fn lwl.nilSet [object value]
  (when (= object nil) (set-forcibly! object value))
  object)

(fn lwl.setIfNil [object value] (lwl.nilSet object value))

(fn lwl.floatEquals [f1 f2 epsilon]
  (set-forcibly! epsilon (lwl.nilSet epsilon 0.0001))
  (< (math.abs (- f1 f2)) epsilon))

(fn lwl.xor [a b]
  (and (or a b) (not (and a b))))

(fn lwl.round [number]
  (- (+ number (^ 2 52) (^ 2 51)) (+ (^ 2 52) (^ 2 51))))

(fn test-round [number expected]
  (let [result (lwl.round number)]
    (when (not (= expected result))
      (print "ERROR! Round failed on your computer!  Tell the mod author that this cannot be relied on!"
             number expected result))))

(test-round 0.5 0)
(test-round 0.5 0)
(test-round 1.5 2)
(test-round 6.4 6)
(test-round 6.6 7)
(test-round 0 0)
(test-round 1 1)
(test-round 7.4 7)
(test-round 7.6 8)
(test-round 16.4 16)
(test-round 16.6 17)
(test-round 66.4 66)
(test-round 66.6 67)

;;Unused
(fn lwl.addType [object type]
  (each [k v (pairs source)]
    (when (= (. target k) nil) (tset target k v))))

(fn lwl.createClass [parent]
  (let [c {}] (set c.__index c) (setmetatable c {:__index parent}) c))



(fn dump-object-internal [o depth max-depth]
  (when (= o nil) (lua "return \"\""))
  (when (>= depth max-depth)
    (let [___antifnl_rtn_1___ (.. "ABORTING, MAX LIMIT REACHED: " max-depth)]
      (lua "return ___antifnl_rtn_1___")))
  (if (= (type o) :table) (do
                            (var s "{ ")
                            (each [k v (pairs o)]
                              (when (not= (type k) :number)
                                (set-forcibly! k (.. "\"" k "\"")))
                              (set s
                                   (.. s "[" k "] = "
                                       (dump-object-internal v (+ depth 1)
                                                             max-depth)
                                       ",")))
                            (.. s "} ")) (tostring o)))

(fn mods.lightweight_lua.dumpObject [o max-depth]
  (set-forcibly! max-depth (lwl.setIfNil max-depth 10))
  (dump-object-internal o 0 max-depth))



(fn lwl.tableMerge [t1 t2]
  (let [t3 {}]
    (for [i 1 (length t1)]
      (tset t3 (+ (length t3) 1) (. t1 i)))
    (for [i 1 (length t2)]
      (tset t3 (+ (length t3) 1) (. t2 i)))
    t3))
  
(fn lwl.deepCopyTable [t]
  (when (not= (type t) :table) (lua "return t"))
  (local copy {})
  (each [k v (pairs t)]
    (if (= (type v) :table) (tset copy k (lwl.deepCopyTable v)) (tset copy k v)))
  copy)

(fn lwl.arrayRemove [table filter-function on-remove]
  (var (j n) (values 1 (length table)))
  (for [i 1 n]
    (if (filter-function table i)
        (do
          (when (not= i j) (tset table j (. table i)) (tset table i nil))
          (set j (+ j 1)))
        (do
          (when on-remove (on-remove (. table i)))
          (tset table i nil))))
  table)

(fn lwl.getRandomKey [table]
  (let [keys {}]
    (each [key (pairs table)]
      (tset keys (+ (length keys) 1) key))
    (when (= (length keys) 0) (lua "return nil"))
    (local random-index (math.random (length keys)))
    (. keys random-index)))

(fn lwl.getRandomValue [table]
  (let [key (lwl.getRandomKey table)] (when (= key nil) (lua "return nil"))
    (. table key)))

(fn lwl.getNewElements [new-set initial-set]
  (let [elements {}]
    (each [_ new-element (ipairs new-set)]
      (var was-present false)
      (each [_ old-element (ipairs initial-set)]
        (when (= old-element new-element) (set was-present true) (lua :break)))
      (when (not was-present) (table.insert elements new-element)))
    elements))

(fn lwl.setRemove [base-set elements-to-remove]
  (global elements {})
  (each [_ old-element (ipairs base-set)]
    (var was-present false)
    (each [_ remove-this (ipairs elements-to-remove)]
      (when (= old-element remove-this) (set was-present true) (lua :break)))
    (when (not was-present) (table.insert elements old-element)))
  elements)

(fn lwl.vterToTable [vter-object]
  (let [table-object {}]
    (each [item (vter vter-object)] (table.insert table-object item))
    table-object))

(fn lwl.setMerge [set1 set2]
  (let [elements (lwl.deepCopyTable set2)]
    (each [_ new-element (ipairs set1)]
      (var was-present false)
      (each [_ old-element (ipairs set2)]
        (when (= old-element new-element) (set was-present true) (lua :break)))
      (when (not was-present) (table.insert elements new-element)))
    elements))

(fn lwl.setXor [set1 set2]
  (lwl.setMerge (lwl.getNewElements set1 set2) (lwl.getNewElements set2 set1)))

(fn lwl.setIntersectionTable [set1 set2]
  (let [inter-set {}]
    (for [i 1 (length set1)]
      (local value (. set1 i))
      (for [j 1 (length set2)]
        (when (= value (. set2 j)) (table.insert inter-set value))))
    inter-set))

(fn lwl.setIntersectionVter [userdata1 userdata2]
  (let [inter-set {}]
    (each [door1 (vter userdata1)]
      (each [door2 (vter userdata2)]
        (when (= door1 door2) (table.insert inter-set door1))))
    inter-set))

(fn lwl.countKeys [table]
  (var count 0)
  (each [_ (pairs table)] (set count (+ count 1)))
  count)

(fn lwl.deepTableMerge [t1 t2]
  (let [t1-copy (lwl.deepCopyTable t1)
        t2-copy (lwl.deepCopyTable t2)]
    (lwl.tableMerge t1-copy t2-copy)))

(fn lwl.tableContains [current-table value]
  (each [_ val (ipairs current-table)] (when (= val value) (lua "return true")))
  false)	



(fn lwl.setMetavar [name value]
  (when (not= name nil) (tset Hyperspace.metaVariables name value))
  (not= value nil))

(fn lwl.isPaused []
  (let [command-gui (. (: (Hyperspace.Global.GetInstance) :GetCApp) :gui)]
    (or (or (or command-gui.bPaused command-gui.bAutoPaused)
            command-gui.event_pause) command-gui.menu_pause)))

(fn lwl.varAsBoolean [hs-variable] (= (lwl.setIfNil hs-variable 0) 1))



(fn lwl.colorString [color string]
  (.. "[style[color:" color "]]" string "[[/style]]"))	
; --Color string formatting
; -- function arrayMidpoint()

; -- end

; -- function chunkArray(array)
; --     --this is wrong
; -- end

; -- function lwl.singleColor(color)
    
; -- end

; -- function lwl.color.alternation(definition)
    
; -- end

; -- function lwl.color.sequence(definition)
    
; -- end
; --Two color stuff either splits halfway, or does alternating for characters.
; ---Alternating is a special case of iterating.
; ---It's also a special case of one kind of snaking.  I like snaking better.  But you can just define your pattern to snake if you want that, so it's more general to iterate.
; ---Then we have what qud calls "alternations", which I call templates.  Templates let you define what sections should be what color, and then they get stretched to cover the whole thing.



(local m-crew-portrait-cache {})
;From 𝐄𝐯𝐢𝐥 𝐏𝐞𝐩𝐩𝐞𝐫𝐏𝐥𝐚𝐲𝐳
(fn lwl.tryCrewAnim [base-id]
  (when (or (not base-id) (= base-id "")) (lua "return nil"))
  (local anim-name (.. base-id :_walk_down))
  (local anim (Hyperspace.Animations:GetAnimation anim-name))
  (when (or (not anim) (not anim.info)) (lua "return nil"))
  (when (and (and (and anim.info.frameWidth (> anim.info.frameWidth 0))
                  anim.info.frameHeight)
             (> anim.info.frameHeight 0))
    (set anim.info.numFrames 1)
    (anim:SetCurrentFrame 0)
    (let [___antifnl_rtn_1___ anim
          ___antifnl_rtn_2___ anim-name
          ___antifnl_rtn_3___ anim.info.frameWidth
          ___antifnl_rtn_4___ anim.info.frameHeight]
      (lua "return ___antifnl_rtn_1___, ___antifnl_rtn_2___, ___antifnl_rtn_3___, ___antifnl_rtn_4___")))
  nil)

(fn lwl.getCrewPortraitAnim [base-id fallback-id]
  (when (and base-id (. m-crew-portrait-cache base-id))
    (let [___antifnl_rtn_1___ (. m-crew-portrait-cache base-id)]
      (lua "return ___antifnl_rtn_1___")))
  (var (anim anim-name frame-w frame-h) (lwl.tryCrewAnim base-id))
  (when (and (not anim) fallback-id)
    (set (anim anim-name frame-w frame-h) (lwl.tryCrewAnim fallback-id)))
  (when (not anim) (lua "return nil"))
  (local cached {: anim :animName anim-name :frameH frame-h :frameW frame-w})
  (when base-id (tset m-crew-portrait-cache base-id cached))
  cached)	


(local LOG_LEVELS [{:level 0 :text :ERROR}
                   {:level 1 :text :WARN}
                   {:level 2 :text :DEBUG}
                   {:level 3 :text :INFO}
                   {:level 4 :text :VERBOSE}])

(fn lwl.logShouldOverride [name]
  (when (= name nil) (lua "return nil"))
  (local VAR (. Hyperspace.metaVariables name))
  (if (or (not VAR) (= VAR (- 1))) nil VAR))

(fn log-internal [tag text message-log-level override-var-name]
  (var max-log-level (lwl.logShouldOverride override-var-name))
  (when (= max-log-level nil)
    (set max-log-level (. Hyperspace.metaVariables :lwl_global_log_level)))
  (local log-level (. LOG_LEVELS message-log-level))
  (when (<= log-level.level max-log-level)
    (print (.. log-level.text ": " tag " - " text))))

(fn lwl.logError [tag text override-var-name]
  (log-internal tag text 1 override-var-name))
(fn lwl.logWarn [tag text override-var-name]
  (log-internal tag text 2 override-var-name))
(fn lwl.logDebug [tag text override-var-name]
  (log-internal tag text 3 override-var-name))
(fn lwl.logInfo [tag text override-var-name]
  (log-internal tag text 4 override-var-name))
(fn lwl.logVerbose [tag text override-var-name]
  (log-internal tag text 5 override-var-name))	



(fn lwl.pointFuzzyEquals [p1 p2 epsilon]
  (when (not epsilon) (set-forcibly! epsilon 1))
  (and (lwl.floatEquals p1.x p2.x epsilon) (lwl.floatEquals p1.y p2.y epsilon)))

(fn lwl.goalExists [goal-point]
  (not (and (lwl.floatEquals goal-point.x (- 1))
            (lwl.floatEquals goal-point.y (- 1)))))

(fn lwl.distanceBetweenPoints [point1 point2]
  (math.sqrt (+ (^ (- point1.x point2.x) 2) (^ (- point1.y point2.y) 2))))

(fn lwl.getPoint [origin angle distance]
  (Hyperspace.Pointf (- origin.x (* distance (math.cos angle)))
                     (- origin.y (* distance (math.sin angle)))))

(fn lwl.getDistance [origin target]
  (math.abs (math.sqrt (+ (^ (- origin.x target.x) 2)
                          (^ (- origin.y target.y) 2)))))

(fn lwl.getAngle [origin target]
  (let [delta-x (- origin.x target.x)
        delta-y (- origin.y target.y)
        inner-angle (math.atan delta-y delta-x)]
    inner-angle))	



(fn lwl.isMoving [crewmem]
  (and (not (crewmem:AtFinalGoal)) (= crewmem.blockingDoor nil)))

(fn lwl.setCrewName [crewmem name]
  (let [name-text-string (Hyperspace.TextString)]
    (set name-text-string.data name)
    (crewmem:SetName name-text-string true)))

(fn lwl.noFilter [crewmem] true)

(fn lwl.filterLivingCrew [crewmem]
  (not (or (crewmem:OutOfGame) crewmem.bDead)))

(fn lwl.filterTrueCrewNoDrones [crewmem] (crewmem:CountForVictory))

(fn lwl.filterOwnshipTrueCrew [crewmem]
  (and (crewmem:CountForVictory) (= crewmem.iShipId 0)))

(fn lwl.getAllMemberCrewFromFactory [filter-function]
  (let [member-crew {}]
    (each [crewmem (vter m-crew-member-factory.crewMembers)]
      (when (filter-function crewmem) (table.insert member-crew crewmem)))
    member-crew))

(fn lwl.getAllMemberCrew [ship-manager tracking include-no-warn]
  (set-forcibly! tracking (lwl.setIfNil tracking :all))
  (set-forcibly! include-no-warn (lwl.setIfNil include-no-warn true))

  (fn selection-filter [crewmem]
    (let [should-track (or (or (= tracking :all)
                               (and (= tracking :crew) (not (crewmem:IsDrone))))
                           (and (= tracking :drones) (crewmem:IsDrone)))
          warningless (not (and (not include-no-warn)
                                (. (crewmem.extend:GetDefinition) :noWarning)))]
      (and (and (and should-track warningless) (lwl.filterLivingCrew crewmem))
           (= crewmem.iShipId ship-manager.iShipId))))

  (lwl.getAllMemberCrewFromFactory selection-filter))

(fn lwl.getCrewById [self-id]
  (fn selection-filter [crewmem] (= crewmem.extend.selfId self-id))

  (local crew-array (lwl.getAllMemberCrewFromFactory selection-filter))
  (when (= (length crew-array) 0) (lua "return nil"))
  (. crew-array 1))

(fn lwl.getCrewOnSameShip [target-ship-manager crew-ship-manager]
  (fn selection-filter [crewmem]
    (and (= crewmem.iShipId crew-ship-manager.iShipId)
         (= crewmem.currentShipId target-ship-manager.iShipId)))

  (lwl.getAllMemberCrewFromFactory selection-filter))
(fn lwl.getSelectedCrew [selection-state]
  (fn selection-filter [crewmem] (= crewmem.selectionState selection-state))

  (lwl.getAllMemberCrewFromFactory selection-filter))

(fn lwl.get_ship_crew_point [ship-manager
                             crew-ship-manager
                             x
                             y
                             get-drones
                             get-non-drones
                             max-count]
  (let [res {}]
    (set-forcibly! x (math.floor (/ x TILE_SIZE)))
    (set-forcibly! y (math.floor (/ y TILE_SIZE)))
    (each [crewmem (vter ship-manager.vCrewList)]
      (when (and (and (= crewmem.iShipId crew-ship-manager.iShipId)
                      (= x (math.floor (/ crewmem.x TILE_SIZE))))
                 (= y (math.floor (/ crewmem.y TILE_SIZE))))
        (when (or (and (crewmem:IsDrone) (or (= get-drones nil) get-drones))
                  (and (not (crewmem:IsDrone))
                       (or (= get-non-drones nil) get-non-drones)))
          (table.insert res crewmem)
          (when (and max-count (>= (length res) max-count))
            (lua "return res")))))
    res))

(fn lwl.getFoesAtSpace [allegiance current-ship location]
  (var enemy-list {})
  (local current-ship-manager (Hyperspace.ships current-ship))
  (local foe-ship-manager (Hyperspace.ships (- 1 allegiance)))
  (when (and current-ship-manager foe-ship-manager)
    (set enemy-list (lwl.get_ship_crew_point current-ship-manager
                                             foe-ship-manager location.x
                                             location.y)))
  enemy-list)

(fn lwl.getFoesAtSelf [crewmem]
  (lwl.getFoesAtSpace crewmem.iShipId crewmem.currentShipId
                      (crewmem:GetPosition)))

(fn lwl.getRoomAtCrewmember [crewmem]
  (let [ship-manager (Hyperspace.ships crewmem.currentShipId)
        room (get-room-at-location ship-manager (crewmem:GetPosition) true)]
    room))

(fn lwl.getRoomById [ship-id room-id]
  (. (Hyperspace.ships ship-id) :ship :vRoomList room-id))
(fn lwl.crewSpeedToScreenSpeed [crew-speed] crew-speed)	



