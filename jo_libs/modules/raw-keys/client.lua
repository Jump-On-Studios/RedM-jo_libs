jo.createModule("rawKeys")
jo.file.load("raw-keys.vk_qwerty")
jo.file.load("raw-keys.vk_azerty")

local nextListenerId = 1

local alias = {
    backspace = "back",
    enter = "return",
    ctrl = "control",
    kanji = "hanja",
    esc = "escape",
    pageup = "prior",
    pagedown = "next",
    numpad_multiply = "multiply",
    numpad_add = "add",
    numpad_subtract = "subtract",
    numpad_decimal = "decimal",
    ["l shift"] = "lshift",
    ["r shift"] = "rshift",
    ["l ctrl"] = "lcontrol",
    ["r ctrl"] = "rcontrol",
    ["l alt"] = "lmenu",
    ["r alt"] = "rmenu",
    [";"] = "oem_1",
    ["+"] = "oem_plus",
    [","] = "oem_comma",
    ["-"] = "oem_minus",
    ["."] = "oem_period",
    ["/"] = "oem_2",
    ["`"] = "oem_3",
    ["["] = "oem_4",
    ["\\"] = "oem_5",
    ["]"] = "oem_6",
    ["'"] = "oem_7",
}
local reverseAlias = {}
for alias, key in pairs(alias) do reverseAlias[key] = alias end

local events = {}
local anyKeyListeners = {}

local keyboard_layout = GetConvar("jo_libs:keyboard_layout", "qwerty") -- "qwerty" or "azerty"
keyboard_layout = string.lower(keyboard_layout)

local reverseMap = {}
local reverseMapQwerty = {}
local keyToVK = {}           -- [key] = vk with the current layout
local registeredKeymaps = {} -- [vk] = true once its raw keymap is registered

--- When several names share the same vk, prefer readable names over `oem_*` ones, then the alphabetical order.
--- Keeps the result independent from the `pairs()` iteration order.
local function isBetterName(candidate, current)
    if not current then return true end
    local candidateIsOem = candidate:sub(1, 4) == "oem_"
    local currentIsOem = current:sub(1, 4) == "oem_"
    if candidateIsOem ~= currentIsOem then return not candidateIsOem end
    return candidate < current
end

local function addNames(map, list)
    for key, vk in pairs(list) do
        key = key:lower()
        if isBetterName(key, map[vk]) then
            map[vk] = key
        end
    end
end

addNames(reverseMapQwerty, vk_qwerty)

local function generateReverseMap()
    reverseMap = {}
    keyToVK = {}
    local list = table.clone(vk_qwerty)
    if keyboard_layout == "azerty" then
        table.merge(list, vk_azerty)
    end
    addNames(reverseMap, list)
    for key, vk in pairs(list) do
        keyToVK[key:lower()] = vk
    end

    if keyboard_layout == "azerty" then
        -- the layout names always win for the vk they redefine
        local azertyMap = {}
        addNames(azertyMap, vk_azerty)
        for vk, key in pairs(azertyMap) do
            reverseMap[vk] = key
        end
    end
end
generateReverseMap()

--- Returns the vk of a key name with the current layout
--- A name of the layout wins over the aliases, which follow the QWERTY layout (e.g. `;` is not on the same key in AZERTY).
local function resolveVK(key)
    return keyToVK[key] or keyToVK[alias[key]]
end

local registerKeymap

AddConvarChangeListener("jo_libs:keyboard_layout", function()
    keyboard_layout = GetConvar("jo_libs:keyboard_layout", "qwerty") -- "qwerty" or "azerty"
    keyboard_layout = string.lower(keyboard_layout)
    generateReverseMap()
    -- the listened keys may be on other vks with the new layout
    for key in pairs(events) do
        registerKeymap(resolveVK(key))
    end
end)

local function dispatch(vk, isPressed)
    local key = reverseMap[vk]
    if not key then return end
    -- The listeners are stored by the name they were registered with: every name on this vk with the current layout fires.
    -- They are collected in a new list, as a callback may add or remove listeners while they run.
    local listeners = {}
    for name, nameListeners in pairs(events) do
        if resolveVK(name) == vk then
            for l = 1, #nameListeners do
                listeners[#listeners + 1] = nameListeners[l]
            end
        end
    end
    for e = 1, #listeners do
        listeners[e].callback(isPressed, key, vk)
    end
    local anyListeners = table.clone(anyKeyListeners)
    for l = 1, #anyListeners do
        anyListeners[l].callback(isPressed, key, vk)
    end
end

local function keyDown(vk)
    dispatch(vk, true)
end

local function keyUp(vk)
    dispatch(vk, false)
end

--- Registers the raw keymap of a vk the first time a listener needs it
--- Every registered keymap runs this resource on each press and release of its key, and can't be unregistered: a resource only registers the keys it listens to.
--- One keymap per vk: some names share the same vk (e.g. KANA/HANGUL) and would fire twice.
registerKeymap = function(vk)
    if not vk or registeredKeymaps[vk] then return end
    local key = reverseMapQwerty[vk]
    if not key then return end
    registeredKeymaps[vk] = true
    RegisterRawKeymap(jo.resourceName .. ":rawKeys:" .. key, function() keyDown(vk) end, function() keyUp(vk) end, vk, true)
end

--- Registers a listener for a specific key. When the key is pressed or released, the provided callback function is executed with a boolean value indicating the event state (true for pressed, false for released).
--- @param key string (The identifier of the key to listen for. This should correspond to one of the keys defined in the [keyboard mappings](#keyboard-keys-mapping) (e.g., "A", "B", "F1", etc.) or the numerical key code)
--- @param callback function (The function fired when the key state changes. Arguments: `isPressed` boolean, resolved `key` string, raw `vk` number.)
--- @return integer (The unique identifier for the listener, which can be used to remove it later.)
function jo.rawKeys.listen(key, callback)
    nextListenerId += 1
    local id = nextListenerId
    if type(key) == "number" then
        key = reverseMapQwerty[key]
        if not key then return eprint("invalid vk key code") end
    end
    -- stored with its own name: its vk is resolved with the current layout (see dispatch)
    key = key:lower()
    events[key] = events[key] or {}
    table.insert(events[key], { id = id, callback = callback })
    registerKeymap(resolveVK(key))
    return id
end

--- Registers a listener fired for every key. The callback receives the key resolved with the current keyboard layout.
--- @param callback function (The function fired when any key state changes. Arguments: `isPressed` boolean, resolved `key` string, raw `vk` number.)
--- @return integer (The unique identifier for the listener, which can be used to remove it later.)
function jo.rawKeys.listenAll(callback)
    nextListenerId += 1
    local id = nextListenerId
    table.insert(anyKeyListeners, { id = id, callback = callback })
    for vk in pairs(reverseMapQwerty) do
        registerKeymap(vk)
    end
    return id
end

--- Removes all listeners associated with the specified key. Use this function to stop listening for events on a key when it is no longer needed.
---@deprecated since v2.9.0. Use jo.rawKeys.removeListener instead
--- @param key string (The identifier of the key for which the listener should be removed.)
function jo.rawKeys.remove(key)
    if type(key) == "number" then
        key = reverseMapQwerty[key]
        if not key then return eprint("invalid vk key code") end
    end
    -- every name on the same key (e.g. `enter` and `return`)
    local vk = resolveVK(key:lower())
    if not vk then return end
    for name in pairs(events) do
        if resolveVK(name) == vk then events[name] = nil end
    end
end

--- Removes the listener associated with the specified ID. Use this function to stop listening for events on a key when it is no longer needed.
---@param id string (The ID of the listener to remove.)
function jo.rawKeys.removeListener(id)
    if not id then return false end
    for l = 1, #anyKeyListeners do
        if anyKeyListeners[l].id == id then
            table.remove(anyKeyListeners, l)
            return true
        end
    end
    for _, listeners in pairs(events) do
        for l = 1, #listeners do
            if listeners[l].id == id then
                table.remove(listeners, l)
                return true
            end
        end
    end
    return false
end

function jo.rawKeys.getKeyFromVK(vk)
    local key = reverseMap[vk]
    return key
end

--- Returns the vk of a key with the current keyboard layout
--- @param key string (The identifier of the key, as for `jo.rawKeys.listen`)
--- @return integer|nil (The vk of the key, `nil` when the key is unknown)
function jo.rawKeys.getVKFromKey(key)
    return resolveVK(tostring(key):lower())
end

function jo.rawKeys.getAliasFromStandardKey(key)
    key = key:lower()
    return reverseAlias[key] or key
end

local vks
function jo.rawKeys.getAllVK()
    if vks then return vks end
    vks = {}
    local known = {}
    for _, vk in pairs(vk_qwerty) do
        if not known[vk] then
            known[vk] = true
            vks[#vks + 1] = vk
        end
    end
    return vks
end
