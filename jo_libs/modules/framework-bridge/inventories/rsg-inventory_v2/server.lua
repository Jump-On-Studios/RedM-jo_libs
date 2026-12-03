local RSGCore = exports["rsg-core"]:GetCoreObject()
local Inventory = exports["rsg-inventory"]
jo.framework.inv = Inventory

AddEventHandler("RSGCore:Server:UpdateObject", function()
  RSGCore = exports["rsg-core"]:GetCoreObject()
end)

-------------
-- INVENTORY
-------------

-- rsg-inventory sends the use of these item types to rsg-weapons, never to CreateUseableItem: their callbacks are also called from the use event below.
-- rsg-weapons equips them as well when it is started.
local weaponItemTypes = { weapon = true, weapon_thrown = true, equipment = true }
local allowedDuringMelee = { weapon = true, weapon_thrown = true }
local weaponUseCallbacks = {}
local useCooldowns = {}

RegisterNetEvent("rsg-inventory:server:useItem", function(clientItem)
  local source = source
  local slot = type(clientItem) == "table" and clientItem.slot
  if not slot then return end
  -- Same checks as rsg-inventory before it sends the item to rsg-weapons.
  local now = GetGameTimer()
  if useCooldowns[source] and now - useCooldowns[source] < 250 then return end
  useCooldowns[source] = now
  local Player = RSGCore.Functions.GetPlayer(source)
  local playerMetadata = Player and Player.PlayerData.metadata
  if not playerMetadata or playerMetadata.isdead or playerMetadata.ishandcuffed then return end
  -- Only the slot comes from the client: the item is read again on the server.
  local itemData = Inventory:GetItemBySlot(source, slot)
  local use = itemData and weaponUseCallbacks[itemData.name]
  if not use or not weaponItemTypes[itemData.type] then return end
  -- Only the client knows the melee state: it is asked through the ox_lib callback of rsg-inventory, when this resource loads ox_lib.
  if not allowedDuringMelee[itemData.type] and lib?.callback and lib.callback.await("rsg-inventory:client:isInMelee", source) then return end
  use.callback(source, { metadata = itemData.info })
  if use.closeAfterUsed then
    TriggerClientEvent("rsg-inventory:client:closeInv", source)
  end
end)

function jo.framework:registerUseItem(item, closeAfterUsed, callback)
  if type(closeAfterUsed) == "function" then
    callback = closeAfterUsed
    closeAfterUsed = true
  end
  local itemExists = RSGCore.Shared.Items[item] ~= nil
  if not itemExists then
    return eprint(item .. " < item does not exist in the core configuration")
  end
  RSGCore.Functions.CreateUseableItem(item, function(source, data)
    callback(source, { metadata = data.info })
    if closeAfterUsed then
      TriggerClientEvent("rsg-inventory:client:closeInv", source)
    end
  end)
  if weaponItemTypes[RSGCore.Shared.Items[item].type] then
    weaponUseCallbacks[item] = { callback = callback, closeAfterUsed = closeAfterUsed }
  end
end

function jo.framework:createInventory(id, name, invConfig)
  local config = {
    label = name,
    maxweight = invConfig.maxWeight and (invConfig.maxWeight * 1000), --convert kg to g
    slots = invConfig.maxSlots
  }

  Inventory:CreateInventory(id, config)
end

function jo.framework:openInventory(source, id)
  Inventory:OpenInventory(source, id)
end

function jo.framework:addItemInInventory(source, invId, item, quantity, metadata, needWait)
  if not invId then
    return false, eprint("jo.framework:addItemInInventory: Inventory ID is missing")
  end
  if not Inventory:GetInventory(invId) then
    Inventory:CreateInventory(invId, {})
  end
  local isAdded = Inventory:AddItem(invId, item, quantity, false, metadata)
  if not isAdded then
    return false, eprint("Item " .. item .. " was not added to inventory: " .. invId)
  end
  jo.timeout.delay("SaveStash:" .. invId, 1000, function()
    Inventory:SaveStash(invId)
  end)
  return true
end

function jo.framework:getItemsFromInventory(invId)
  local inventory = Inventory:GetInventory(invId) or { items = {} }
  local items = {}
  for slot, item in pairs(inventory.items) do
    table.insert(items, {
      id = item.slot or slot,
      metadata = item.info,
      amount = item.amount,
      item = item.name
    })
  end
  return items
end

function jo.framework:removeInventory(invId)
  MySQL.update("DELETE FROM inventories WHERE identifier = ?", { invId })
  return Inventory.DeleteInventory(invId)
end

-- Keys rsg-inventory adds to the info by itself: decay state and weapon serial
local rsgInfoKeys = { quality = true, lastUpdate = true, serie = true }

--- Whether an item has exactly the given metadata, as vorp_inventory: an item without metadata must not stand for another one.
--- The keys rsg-inventory adds by itself (decay, serial, default info of the item) are ignored unless `meta` sets them.
local function hasSameMetadata(data, meta)
  local defaultInfo = RSGCore.Shared.Items[data.name]?.info or {}
  local info = {}
  for key, value in pairs(type(data.info) == "table" and data.info or {}) do
    local addedByRsg = rsgInfoKeys[key] or table.isEgal(defaultInfo[key], value)
    if meta[key] ~= nil or not addedByRsg then
      info[key] = value
    end
  end
  return table.isEgal(meta, info)
end

function jo.framework:canUseItem(source, item, amount, meta, remove)
  local items = Inventory:GetItemsByName(source, item)

  if not items or #items == 0 then
    return false
  end
  for i = 1, #items do
    local data = items[i]
    if meta then
      if hasSameMetadata(data, meta) then
        if data.amount >= amount then
          if remove then
            Inventory:RemoveItem(source, item, amount, data.slot)
          end
          return true
        end
      end
    else
      if data.amount >= amount then
        if remove then
          Inventory:RemoveItem(source, item, amount, data.slot)
        end
        return true
      end
    end
  end

  return false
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
  local invItems
  if invId then
    local inventory = Inventory:GetInventory(invId)
    invItems = inventory and inventory.items
  else
    invItems = Inventory:GetItemsByName(source, item)
  end

  for slot, data in pairs(invItems or {}) do
    local normalizedItem = normalizeItem(data, slot)
    if normalizedItem.item == item and itemMatchesSelector(normalizedItem, selector) then
      return normalizedItem
    end
  end
end

function jo.framework:setItemMetadata(source, itemId, metadata, invId)
  if itemId == nil or type(metadata) ~= "table" then return false end

  if invId then
    local inventory = Inventory:GetInventory(invId)
    if not inventory or not inventory.items then return false end

    for key, item in pairs(inventory.items) do
      local slot = item.slot or key
      if tostring(slot) == tostring(itemId) then
        -- GetInventory returns a copy of the stash: the item is replaced through rsg-inventory so its own stash gets the new metadata.
        local oldInfo = type(item.info) == "table" and item.info or {}
        if not Inventory:RemoveItem(invId, item.name, item.amount, slot) then return false end
        if not Inventory:AddItem(invId, item.name, item.amount, slot, table.merge(false, {}, oldInfo, metadata)) then
          Inventory:AddItem(invId, item.name, item.amount, slot, oldInfo)
          return false
        end
        Inventory:SaveStash(invId)
        return true
      end
    end
    return false
  end

  local Player = RSGCore.Functions.GetPlayer(source)
  if not Player then return false end

  for slot, item in pairs(Player.PlayerData.items or {}) do
    if tostring(item.slot or slot) == tostring(itemId) then
      item.info = table.merge(false, {}, type(item.info) == "table" and item.info or {}, metadata)
      Player.Functions.SetPlayerData("items", Player.PlayerData.items)
      return true
    end
  end
  return false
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

function jo.framework:getItemCount(source, item, meta)
  local items = Inventory:GetItemsByName(source, item)
  if not items or #items == 0 then
    return 0
  end
  local count = 0
  for i = 1, #items do
    local data = items[i]
    if meta then
      if hasSameMetadata(data, meta) then
        count = count + data.amount
      end
    else
      count = count + data.amount
    end
  end
  return count
end
