local RSGCore = exports["rsg-core"]:GetCoreObject()
local Inventory = exports["rsg-inventory"]
jo.framework.inv = Inventory

AddEventHandler("RSGCore:Server:UpdateObject", function()
  RSGCore = exports["rsg-core"]:GetCoreObject()
end)

--- rsg-inventory reads an id made only of digits as a player: it must never be used for a stash
local function getStashId(invId)
  invId = tostring(invId)
  return invId:find("^%d+$") and ("stash_" .. invId) or invId
end

-------------
-- INVENTORY
-------------

-- rsg-inventory sends the use of these item types to rsg-weapons, never to CreateUseableItem: their callbacks are also called from the use event below.
-- rsg-weapons equips them as well when it is started.
local weaponItemTypes = { weapon = true, weapon_thrown = true, equipment = true }
local weaponUseCallbacks = {}
local useCooldowns = {}

local function executeUseCallback(source, item, use)
  use.callback(source, { metadata = item.info })
  if use.closeAfterUsed then
    Inventory:CloseInventory(source)
  end
end

RegisterNetEvent("rsg-inventory:server:useItem", function(slot)
  local source = source
  slot = math.tointeger(tonumber(slot))
  if not slot then return end
  -- Same checks as rsg-inventory before it sends the item to rsg-weapons.
  local now = GetGameTimer()
  if useCooldowns[source] and now - useCooldowns[source] < 500 then return end
  useCooldowns[source] = now
  local Player = RSGCore.Functions.GetPlayer(source)
  local playerMetadata = Player and Player.PlayerData.metadata
  if not playerMetadata or playerMetadata.isdead or playerMetadata.inlaststand or playerMetadata.ishandcuffed then return end
  -- Only the slot comes from the client: the item is read again on the server.
  local item = Inventory:GetItemBySlot(source, slot)
  local use = item and weaponUseCallbacks[item.name]
  if not use or not weaponItemTypes[item.type] then return end
  executeUseCallback(source, item, use)
end)

AddEventHandler("playerDropped", function()
  local source = source
  useCooldowns[source] = nil
end)

function jo.framework:registerUseItem(item, closeAfterUsed, callback)
  if type(closeAfterUsed) == "function" then
    callback = closeAfterUsed
    closeAfterUsed = true
  end
  local itemData = RSGCore.Shared.Items[item]
  if not itemData then
    return eprint(item .. " < item does not exist in the core configuration")
  end
  local use = { callback = callback, closeAfterUsed = closeAfterUsed }
  RSGCore.Functions.CreateUseableItem(item, function(source, data)
    executeUseCallback(source, data, use)
  end)
  if weaponItemTypes[itemData.type] then
    weaponUseCallbacks[item] = use
  end
end

function jo.framework:giveItem(source, item, quantity, meta)
  return Inventory:AddItem(source, item, quantity, meta)
end

function jo.framework:createInventory(id, name, invConfig)
  Inventory:CreateInventory(getStashId(id), {
    label = name,
    maxweight = invConfig.maxWeight and (invConfig.maxWeight * 1000), --convert kg to g
    slots = invConfig.maxSlots
  })
end

function jo.framework:openInventory(source, id)
  Inventory:OpenInventory(source, getStashId(id))
end

function jo.framework:addItemInInventory(source, invId, item, quantity, metadata, needWait)
  if not invId then
    return false, eprint("jo.framework:addItemInInventory: Inventory ID is missing")
  end
  invId = getStashId(invId)
  local isAdded = Inventory:AddItem(invId, item, quantity, metadata)
  if not isAdded then
    return false, eprint("Item " .. item .. " was not added to inventory: " .. invId)
  end
  jo.timeout.delay("SaveStash:" .. invId, 1000, function()
    Inventory:SaveStash(invId)
  end)
  return true
end

function jo.framework:getItemsFromInventory(invId)
  local inventory = Inventory:GetInventory(getStashId(invId))
  local items = {}
  for slot, item in pairs(inventory?.items or {}) do
    items[#items + 1] = {
      id = item.slot or slot,
      metadata = item.info,
      amount = item.amount,
      item = item.name
    }
  end
  return items
end

function jo.framework:removeInventory(invId)
  return Inventory:DeleteInventory(getStashId(invId))
end

-- Keys rsg-inventory adds to the info by itself: decay state and weapon serial
local rsgInfoKeys = { quality = true, lastUpdate = true, serie = true }

--- Whether an item has exactly the given metadata, as vorp_inventory: an item without metadata must not stand for another one.
--- The keys rsg-inventory adds by itself (decay, serial) are ignored unless `meta` sets them.
local function hasSameMetadata(data, meta)
  local info = {}
  for key, value in pairs(type(data.info) == "table" and data.info or {}) do
    if meta[key] ~= nil or not rsgInfoKeys[key] then
      info[key] = value
    end
  end
  return table.isEgal(meta, info)
end

--- Returns the stacks of an item and their total quantity
local function getStacks(source, item, meta)
  local stacks, count = {}, 0
  local items = Inventory:GetItemsByName(source, item) or {}
  for i = 1, #items do
    if not meta or hasSameMetadata(items[i], meta) then
      stacks[#stacks + 1] = items[i]
      count += items[i].amount
    end
  end
  return stacks, count
end

function jo.framework:canUseItem(source, item, amount, meta, remove)
  local stacks, count = getStacks(source, item, meta)
  if #stacks == 0 or count < amount then return false end
  if not remove then return true end

  -- rsg-inventory V3 can limit the size of the stacks: the quantity may be split into several slots
  local left = amount
  for i = 1, #stacks do
    if left <= 0 then break end
    local quantity = math.min(stacks[i].amount, left)
    if not Inventory:RemoveItem(source, item, quantity, stacks[i].slot) then return false end
    left -= quantity
  end
  return true
end

function jo.framework:getItemCount(source, item, meta)
  local _, count = getStacks(source, item, meta)
  return count
end

local function normalizeItem(data, slot)
  return {
    id = data.slot or slot,
    amount = data.amount or 0,
    item = data.name,
    metadata = type(data.info) == "table" and data.info or {}
  }
end

local function itemMatchesSelector(item, selector)
  if not selector then return true end
  if selector.id ~= nil and tostring(item.id) ~= tostring(selector.id) then return false end
  if selector.metadata and not table.isEgal(selector.metadata, item.metadata, false) then return false end
  return true
end

function jo.framework:getItem(source, item, selector, invId)
  local items = Inventory:GetItemsByName(invId and getStashId(invId) or source, item) or {}
  for i = 1, #items do
    local normalizedItem = normalizeItem(items[i])
    if itemMatchesSelector(normalizedItem, selector) then
      return normalizedItem
    end
  end
end

function jo.framework:setItemMetadata(source, itemId, metadata, invId)
  if itemId == nil or type(metadata) ~= "table" then return false end

  local target = invId and getStashId(invId) or source
  local item = Inventory:GetItemBySlot(target, itemId)
  if not item then return false end

  local info = table.merge(false, {}, type(item.info) == "table" and item.info or {}, metadata)
  if not Inventory:SetItemInfo(target, itemId, info) then return false end
  if invId then
    Inventory:SaveStash(target)
  end
  return true
end

function jo.framework:getUserInventoryItems(source)
  local Player = RSGCore.Functions.GetPlayer(source)
  if not Player or not Player.PlayerData then return {} end

  local items = {}
  for slot, data in pairs(Player.PlayerData.items or {}) do
    local item = normalizeItem(data, slot)
    item.type = data.type == "weapon" and "weapon" or "item"
    items[#items + 1] = item
  end
  return items
end
