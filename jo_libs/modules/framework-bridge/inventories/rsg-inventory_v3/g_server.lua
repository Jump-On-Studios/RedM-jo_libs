-- rsg-inventory V3 has no event when an item leaves a player: the items are compared after each player update.
local RSGCore = exports["rsg-core"]:GetCoreObject()
local playersItems = {}

local function getItemsBySlot(items)
  local itemsBySlot, quantities = {}, {}
  for key, item in pairs(items or {}) do
    local slot = tonumber(item.slot or key)
    if slot and item.name then
      itemsBySlot[slot] = { name = item.name, amount = item.amount or 0, info = item.info }
      quantities[item.name] = (quantities[item.name] or 0) + (item.amount or 0)
    end
  end
  return itemsBySlot, quantities
end

local function updatePlayerItems(playerData)
  local source = playerData?.source
  if not source or not playerData.citizenid then return end

  local previous = playersItems[source]
  local itemsBySlot, quantities = getItemsBySlot(playerData.items)
  -- Saved before the events: a listener can edit the inventory again
  playersItems[source] = { citizenid = playerData.citizenid, itemsBySlot = itemsBySlot, quantities = quantities }
  if not previous or previous.citizenid ~= playerData.citizenid then return end

  local removedItems = {}
  for slot, item in pairs(previous.itemsBySlot) do
    -- The total quantity ignores the moves inside the inventory
    local missing = previous.quantities[item.name] - (quantities[item.name] or 0)
    if missing > 0 then
      local current = itemsBySlot[slot]
      local remaining = current and current.name == item.name and current.amount or 0
      local quantity = math.min(item.amount - remaining, missing)
      if quantity > 0 then
        previous.quantities[item.name] -= quantity
        removedItems[#removedItems + 1] = { name = item.name, quantity = quantity, metadata = item.info }
      end
    end
  end

  for i = 1, #removedItems do
    local item = removedItems[i]
    TriggerEvent("jo_libs:inventory:listenerItemRemoved", source, item.name, { quantity = item.quantity, metadata = item.metadata })
  end
end

AddEventHandler("RSGCore:Player:SetPlayerData", updatePlayerItems)

AddEventHandler("RSGCore:Server:OnPlayerUnload", function(source)
  playersItems[source] = nil
end)

AddEventHandler("playerDropped", function()
  local source = source
  playersItems[source] = nil
end)

-- Players already connected when jo_libs starts
local players = GetPlayers()
for i = 1, #players do
  local Player = RSGCore.Functions.GetPlayer(tonumber(players[i]))
  if Player then updatePlayerItems(Player.PlayerData) end
end
