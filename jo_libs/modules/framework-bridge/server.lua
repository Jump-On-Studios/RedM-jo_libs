jo.require("table")
jo.require("string")
jo.require("math")
jo.require("callback")

---@class UserClass
jo.framework.UserClass = {}

-------------
-- VARIABLES
-------------
local SourceFromIdentifiers = {}
local IdentifiersFromSource = {}

------------
-- CORE
------------

jo.framework:loadCoreFiles("server")

-------------
-- Inventories
-------------
jo.framework:loadInventoryFiles("server")


-- -----------
-- POWER UP FUNCTIONS
-- -----------

--- Checks if a player has sufficient funds of a specified currency type
---@param price number|table (The amount of money the player needs to have <br> if table: {money = 1, gold = 1, rol = 1})
---@param moneyType? integer (`0`: dollar, `1`: gold, `2`: rol <br> default:`1`)
---@param removeIfCan? boolean (Remove the money if the player has enough <br> default:`false`)
---@return boolean (Return `true` if the player has more money than the amount)
function jo.framework.UserClass:canBuy(price, moneyType, removeIfCan)
  if not price then
    return false, eprint("Price value is nil")
  end
  moneyType = GetValue(moneyType, 0)
  if type(price) == "table" then
    if moneyType == 2 then
      price = price.rol
    elseif moneyType == 1 then
      price = price.gold
    else
      price = price.money
    end
  end
  if not price then
    return false, eprint("PRICE IS NIL !")
  end
  if self.validateMoneyAmount and not self:validateMoneyAmount(price, moneyType) then
    return false
  end
  price = math.abs(price)
  local money = self:getMoney(moneyType)
  local hasEnough = money >= price
  if removeIfCan == true and hasEnough then
    local removalResult = self:removeMoney(price, moneyType)
    if moneyType == 1 and removalResult == false then
      return false
    end
  end
  return hasEnough
end

--- Adds gold to the player's account
---@param amount number (The amount of gold to add)
function jo.framework.UserClass:giveGold(amount)
  return self:addMoney(amount, 1)
end

--- Returns the name of the current active framework being used
---@return string (Return the name of the current framework : <br> `"VORP"` or `"RedEM"` or `"RedEM2023"` or `"qbr"` or `"rsg"` or `"qr"` or `"rpx"`)
function jo.framework:get()
  return jo.framework:getFrameworkDetected().id
end

--- Compares the current framework with a specified framework name
---@param name string (The name of the framework to check against <br> Supported frameworks : <br> `"VORP"` or `"RedEM"` or `"RedEM2023"` or `"qbr"` or `"rsg"` or `"qr"` or `"rpx"`)
---@return boolean (Return `true` if the current framework matches the name)
function jo.framework:is(name)
  local coreId = self:get()
  if not coreId then return false end
  return coreId:lower() == name:lower()
end

--- Retrieves a player's full UserClass object containing all player data and methods
---@param source integer (The source ID of the player)
---@return UserClass (Return a User class object containing player data and methods)
function jo.framework:getUser(source)
  local user = jo.framework.UserClass:get(source)
  return user
end

--- Retrieves all identifiers associated with a player <br> Shortcut for [jo.framework.UserClass:getIdentifiers()](./user#jo.framework.UserClass-getidentifiers) method
---@param source integer (The source ID of the player)
---@return table (Return the player's identifiers <br> `identifiers.identifier` - Unique identifier of the player <br> `identifiers.charid` - Unique id of the player)
function jo.framework:getUserIdentifiers(source)
  local user = jo.framework.UserClass:get(source)
  if not user or type(user) ~= "table" then
    return nil
  end
  return user:getIdentifiers()
end

jo.callback.register(jo.resourceName .. ":server:framework:getPlayerIdentifiers", function(source, playerId)
  return jo.framework:getUserIdentifiers(playerId or source)
end)

--- Returns the current job assigned to a player
---@param source integer (The source ID of the player)
---@return string (Return the job name of the player)
function jo.framework:getJob(source)
  local user = jo.framework.UserClass:get(source)
  return user:getJob()
end

--- Returns the roleplay name (first and last name) of the player
---@param source integer (The source ID of the player)
---@return string (Return the formatted first and last name of the player)
function jo.framework:getRPName(source)
  local user = jo.framework.UserClass:get(source)
  return user:getRPName()
end

--- Returns the character identity in a standard shape, whatever the framework
--- Fields the framework does not store are `nil`: VORP has an `age` but no `birthdate` or `nationality`.
---@param source integer (The source ID of the player)
---@return table|nil (Return `{ firstname, lastname, birthdate?: "YYYY-MM-DD", age?: integer, gender?: "male"|"female", nationality? }`, or `nil` without a character or when a custom core does not implement it)
function jo.framework:getUserIdentity(source)
  local user = jo.framework.UserClass:get(source)
  -- Every supported core implements getIdentity; a `_custom` core may not
  if not user or not user.getIdentity then return nil end
  return user:getIdentity()
end

--- Checks if a player has sufficient funds of a specified currency type
---@param source integer (The source ID of the player)
---@param amount number (The amount of money the player needs to have <br> {money = 10.5, gold = 3, rol = 1.5})
---@param moneyType? integer|string (`0`: dollar, `1`: gold, `2`: rol <br> default:`1`)
---@param removeIfCan? boolean (Remove the money if the player has enough <br> default:`false`)
---@return boolean (Returns `true` if the player has more money than the amount)
function jo.framework:canUserBuy(source, amount, moneyType, removeIfCan)
  if moneyType == "gold" then
    moneyType = 1
  elseif moneyType == "rol" then
    moneyType = 2
  elseif type(moneyType) ~= "number" then
    moneyType = 0
  end
  if type(amount) == "table" then
    if moneyType == 0 then
      if not amount.money then
        return false, eprint("No money define in the price: %s", json.encode(amount))
      else
        amount = amount.money
      end
    elseif moneyType == 1 then
      if not amount.gold then
        return false, eprint("No gold define in the price: %s", json.encode(amount))
      else
        amount = amount.gold
      end
    elseif moneyType == 2 then
      if not amount.rol then
        return false, eprint("No rol define in the price: %s", json.encode(amount))
      else
        amount = amount.rol
      end
    end
  end
  local user = jo.framework.UserClass:get(source)
  return user:canBuy(amount, moneyType, removeIfCan)
end

--- Give back one normalized price entry
---@param source integer (The source ID of the player)
---@param price table (One entry of jo.pricing.get)
local function refundPrice(source, price)
  if price.item and not price.keep then
    jo.framework:giveItem(source, price.item, price.quantity or 1, price.meta)
  elseif price.money then
    jo.framework:addMoney(source, price.money, 0)
  elseif price.gold then
    jo.framework:addMoney(source, price.gold, 1)
  elseif price.rol then
    jo.framework:addMoney(source, price.rol, 2)
  end
end

--- A function that checks if a player can pay multiple prices
---@param source integer (The source ID of the player)
---@param prices table (The prices to check)
---@param removeIfCan? boolean (Remove the prices if the player can pay)
---@return boolean (Return `true` if the player can pay the prices)
---@return boolean, number (Return `true` if the player can pay the prices and the index of the price that the player can't pay)
---@ignore
function jo.framework:canUserPayWith(source, prices, removeIfCan)
  jo.require("pricing")
  local success, normalizedPrices = pcall(jo.pricing.get, prices)
  if not success then
    eprint("jo.framework:canUserPayWith: Invalid prices: %s", normalizedPrices)
    return false
  end

  prices = normalizedPrices

  if type(prices) ~= "table" then
    eprint("jo.framework:canUserBuyMultiples: Wrong prices type. Need to be a table")
    eprint("Use jo.framework:canUserBuy() instead")
    return false
  end
  if table.type(prices) ~= "array" then prices = { prices } end
  for i = 1, #prices do
    local price = prices[i]
    if price.item then
      if not jo.framework:canUseItem(source, price.item, price.quantity or 1, price.meta, false) then
        return false, i
      end
    elseif price.money then
      if not jo.framework:canUserBuy(source, price.money, 0, false) then
        return false, i
      end
    elseif price.gold then
      if not jo.framework:canUserBuy(source, price.gold, 1, false) then
        return false, i
      end
    elseif price.rol then
      if not jo.framework:canUserBuy(source, price.rol, 2, false) then
        return false, i
      end
    end
  end

  if not removeIfCan then return true, 0 end

  for i = 1, #prices do
    local price = prices[i]
    local removed
    if price.item and not price.keep then
      removed = jo.framework:removeItem(source, price.item, price.quantity or 1, price.meta)
    elseif price.money then
      removed = jo.framework:removeMoney(source, price.money, 0)
    elseif price.gold then
      removed = jo.framework:removeMoney(source, price.gold, 1)
    elseif price.rol then
      removed = jo.framework:removeMoney(source, price.rol, 2)
    end
    -- Only an explicit false is a failure: some adapters return nil after a successful removal.
    -- Give back what was already taken so a refused payment never leaves a partial debit.
    if removed == false then
      for j = 1, i - 1 do refundPrice(source, prices[j]) end
      return false, i
    end
  end

  return true, 0
end

--- A function to refund a player with multiple prices
---@param source integer (The source ID of the player)
---@param prices table (The prices to refund)
---@return nil
function jo.framework:refundUserWith(source, prices)
  jo.require("pricing")
  local success, normalizedPrices = pcall(jo.pricing.get, prices)
  if not success then
    eprint("jo.framework:refundUserWith: Invalid prices: %s", normalizedPrices)
    return false
  end

  prices = normalizedPrices

  if type(prices) ~= "table" then return false end
  if table.type(prices) ~= "array" then prices = { prices } end

  for i = 1, #prices do refundPrice(source, prices[i]) end
end

--- A function to give money to a player
---@param source integer (The source ID of the player)
---@param amount number (The amount of money to add)
---@param moneyType? integer (`0`: dollar, `1`: gold, `2`: rol <br> default:`0`)
---@return boolean (Return `true` if the money is successfully added)
function jo.framework:addMoney(source, amount, moneyType)
  local user = jo.framework.UserClass:get(source)
  return user:addMoney(amount, moneyType)
end

--- A function to remove money from a player's account
---@param source integer (The source ID of the player)
---@param amount number (The amount of money to remove)
---@param moneyType? integer (`0`: dollar, `1`: gold, `2`: rol <br> default:`0`)
---@return boolean (Return `true` if the money is successfully removed)
function jo.framework:removeMoney(source, amount, moneyType)
  local user = jo.framework.UserClass:get(source)
  return user:removeMoney(amount, moneyType)
end

--- A function to remove an item from a player's inventory if they have enough quantity
---@param source integer (The source ID of the player)
---@param item string (The name of the item to remove)
---@param quantity integer (The quantity of the item to remove)
---@param meta? table (The metadata of the item)
---@return boolean (Return `true` if the item is successfully removed)
function jo.framework:removeItem(source, item, quantity, meta)
  return self:canUseItem(source, item, quantity, meta, true)
end

local listenerItemRemoved = {}
--- Listen when an item is removed of the player inventory
---@param item string|function (The name of the item)
---@param callback function (The function fired after remove the item <br> 1st argument: source <br> 2nd argument: the quantity removed <br> 3rd argument: metadata of the item <br> 4th argument: reason of the removal)
function jo.framework:listenItemRemoved(...)
  local args = { ... }
  local item, callback = args[1], args[2]
  if #args == 1 then
    item, callback = "_global", args[1]
  end
  listenerItemRemoved[item] = listenerItemRemoved[item] or {}
  table.insert(listenerItemRemoved[item], {
    callback = callback
  })
end

AddEventHandler("jo_libs:inventory:listenerItemRemoved", function(source, item, data)
  if listenerItemRemoved[item] then
    for i = 1, #listenerItemRemoved[item] do
      pcall(listenerItemRemoved[item][i].callback, source, item, data)
    end
  end
  if listenerItemRemoved["_global"] then
    for i = 1, #listenerItemRemoved["_global"] do
      pcall(listenerItemRemoved["_global"][i].callback, source, item, data)
    end
  end
end)

--- Converts a value to a percentage (between 0-1) whether input is in percentage or decimal form
---@param value number (The value to convert to percentage)
---@return number (Return the value as a decimal between -1 and 1)
---@autodoc:config ignore:true
function jo.framework:convertToPercent(value)
  value = tonumber(value)
  if not value then return 0 end
  if value > 1 or value < -1 then
    return value / 100
  end
  return value
end

---@param data any the clothes data
---@return table
local function formatComponentData(data)
  if type(data) == "table" then
    if data.comp then
      data.hash = data.comp
      data.comp = nil
    end
    if (not data.hash or data.hash == 0 or data.hash == -1) and not data.drawable and not data.wearableState then return nil end
    if type(data.hash) == "table" then
      return data.hash
    end
    return data
  end
  if type(data) ~= "number" then data = tonumber(data) end
  if data == 0 or data == -1 or data == 1 or data == nil then
    return nil
  end
  return {
    hash = data
  }
end

local function clearOverlaysTable(overlays)
  if not overlays then return end
  for layerName, overlay in pairs(overlays) do
    if not overlay then
      overlays[layerName] = nil
    end
    if table.type(overlay) == "array" then
      overlay = clearOverlaysTable(overlay)
    else
      if overlay.opacity == 0 then
        overlays[layerName] = nil
      else
        if overlay.palette and table.count(overlay) == 1 then
          overlays[layerName] = nil
        end
      end
    end
  end
end

local function clearExpressionsTable(expressions)
  for key, expression in pairs(expressions) do
    if expression == 0 then
      expressions[key] = nil
    else
      expressions[key] = jo.framework:convertToPercent(expression)
    end
  end
end

local function clearClothesTable(clothesList)
  if not clothesList then return {} end
  for cat, data in pairs(clothesList) do
    local clothes = formatComponentData(data)
    if clothes and (not clothes.palette or clothes.palette == 0) then
      clothes.palette = nil
      clothes.tint0 = nil
      clothes.tint1 = nil
      clothes.tint2 = nil
    end
    clothesList[cat] = clothes
  end
  return clothesList
end

--- Extracts the component hash from a data table if it's the only property
---@param data table (The component data to process)
---@return any (Return the hash if it's the only property, otherwise return the original data)
---@autodoc:config ignore:true
function jo.framework:extractComponentHashIfAlone(data)
  if type(data) ~= "table" then return data end
  if table.count(data) > 1 then return data end
  if not data.hash then return data end
  return data.hash
end

--- Converts framework-specific clothing data to a standardized format
---@param clothes table (The framework-specific clothes data)
---@return table (Return clothes data with standardized keys and structure)
function jo.framework:standardizeClothes(clothes)
  clothes = table.copy(clothes)
  local standard = self:standardizeClothesInternal(clothes)

  if jo.debug then
    for key, value in pairs(clothes) do
      oprint("Clothes key not standardized", key, value)
    end
  end

  table.merge(standard, clothes)
  clearClothesTable(standard)

  return standard
end

--- Converts standardized clothing data back to framework-specific format
---@param standard table (The standardized clothes data)
---@return table (Return clothes data with framework-specific keys)
function jo.framework:revertClothes(standard)
  standard = table.copy(standard or {})
  local clothes = self:revertClothesInternal(standard)

  if jo.debug then
    for key, value in pairs(standard) do
      dprint("Clothes key not reverted", key, value)
    end
  end

  table.merge(clothes, standard)
  return clothes
end

--- Converts framework-specific skin data to a standardized format
---@param skin table (The framework-specific skin data)
---@return table (Return skin data with standardized keys for components, overlays, and expressions)
function jo.framework:standardizeSkin(skin)
  skin = table.copy(skin)
  local standard = self:standardizeSkinInternal(skin)

  table.merge(standard, skin)

  clearOverlaysTable(standard.overlays)
  clearOverlaysTable(skin.overlays)
  if table.count(skin.overlays) == 0 then
    skin.overlays = nil
  end
  clearExpressionsTable(standard.expressions)

  if standard.hair and type(standard.hair) ~= "table" then
    standard.hair = { hash = standard.hair }
  end
  if standard.beards_complete and type(standard.beards_complete) ~= "table" then
    standard.beards_complete = { hash = standard.beards_complete }
  end
  if standard.beards_chin and type(standard.beards_chin) ~= "table" then
    standard.beards_chin = { hash = standard.beards_chin }
  end
  if standard.beards_chops and type(standard.beards_chops) ~= "table" then
    standard.beards_chops = { hash = standard.beards_chops }
  end
  if standard.beards_mustache and type(standard.beards_mustache) ~= "table" then
    standard.beards_mustache = { hash = standard.beards_mustache }
  end
  if standard.beards and type(standard.beards) ~= "table" then
    standard.beards = { hash = standard.beards }
  end
  if standard.hair_bonnet and type(standard.hair_bonnet) ~= "table" then
    standard.hair_bonnet = { hash = standard.hair_bonnet }
  end

  if jo.debug then
    if table.count(skin) > 0 then
      eprint("Skin keys not converted to standard")
      for key, value in pairs(skin) do
        print(key, type(value) == "table" and json.encode(value, { indent = true }) or value)
      end
    else
      gprint("All skin keys standardized")
    end
  end

  return standard
end

--- Converts standardized skin data back to framework-specific format
---@param standard table (The standardized skin data)
---@return table (Return skin data with framework-specific keys)
function jo.framework:revertSkin(standard)
  standard = table.copy(standard or {})
  --a partial update (one key, the hairdresser) has neither overlays nor expressions: the cores index both
  standard.overlays = standard.overlays or {}
  standard.expressions = standard.expressions or {}
  --a script that knows one scar only (the makeup hairdresser) writes its scar on a list: it replaces the scar of the same id
  local scar = standard.overlays.scar
  if type(scar) == "table" and scar.id ~= nil and #scar > 0 then
    local scars = { { id = scar.id, opacity = scar.opacity } }
    for i = 1, #scar do
      if scar[i].id ~= scar.id then
        scars[#scars + 1] = scar[i]
      end
    end
    standard.overlays.scar = scars
  end
  --a layer at opacity 0, or an empty one (left by a menu), shows nothing: some frameworks would paint it at full opacity
  for layerName, layer in pairs(standard.overlays) do
    if table.type(layer) == "array" then
      for i = #layer, 1, -1 do
        if layer[i].opacity == 0 or table.count(layer[i]) == 0 then
          table.remove(layer, i)
        end
      end
      if #layer == 0 then
        standard.overlays[layerName] = nil
      end
    elseif type(layer) == "table" and (layer.opacity == 0 or table.count(layer) == 0) then
      standard.overlays[layerName] = nil
    end
  end
  local skin = self:revertSkinInternal(standard)

  for key, data in pairs(skin.overlays or {}) do
    if table.count(data) == 0 then
      skin.overlays[key] = nil
    end
  end

  if table.count(skin.overlays) == 0 then
    skin.overlays = nil
  end
  if table.count(skin.expressions) == 0 then
    skin.expressions = nil
  end
  if standard.beards_chin ~= nil then
    skin.beards_chin = table.extract(standard, "beards_chin")
  end
  if standard.beards_chops ~= nil then
    skin.beards_chops = table.extract(standard, "beards_chops")
  end
  if standard.beards_mustache ~= nil then
    skin.beards_mustache = table.extract(standard, "beards_mustache")
  end
  if standard.beards ~= nil then
    skin.beards = table.extract(standard, "beards")
  end
  if standard.hair_bonnet ~= nil then
    skin.hair_bonnet = table.extract(standard, "hair_bonnet")
  end


  if jo.debug then
    if table.count(standard) > 0 then
      eprint("Skin keys not reverted")
      for key, value in pairs(standard) do
        print(key, type(value) == "table" and json.encode(value) or value)
      end
    else
      gprint("All skin keys reverted")
    end
  end
  return skin
end

--- Save new clothes.
--- The function has two ways to work:
--- - With 2 arguments to save multiple clothes
--- - With 3 arguments to save one piece of clothing
---@param source integer (The source ID of the player)
---@param clothes table (The list of clothes to apply or the category name)
---@param value? table (The clothing data if updating a single category)
---@param overwrite? boolean (If `true`, the new value overwrites the previous clothes. Else, it's merged)
function jo.framework:updateUserClothes(...)
  local args = { ... }
  local source, clothes, overwrite = args[1], {}, false

  if type(args[2]) == "string" then
    clothes = { [args[2]] = args[3] }
    overwrite = GetValue(args[math.max(4, #args)], overwrite)
  else
    clothes = args[2]
    overwrite = GetValue(args[math.max(3, #args)], overwrite)
  end

  clothes = self:revertClothes(clothes)
  self:updateUserClothesInternal(source, clothes, overwrite)
end

--- Retrieves a player's clothing data with standardized category names
---@param source integer (The source ID of the player)
---@return table (Return the list of clothes with standardized categories and properties)
function jo.framework:getUserClothes(source)
  local clothes = self:getUserClothesInternal(source)
  if table.isEmpty(clothes) then return {} end
  return self:standardizeClothes(clothes)
end

--- Retrieves a player's skin data with standardized properties and formatting
---@param source integer (The source ID of the player)
---@return table (Return the skin data)
function jo.framework:getUserSkin(source)
  local skin = self:getUserSkinInternal(source)

  local skinStandardized = self:standardizeSkin(skin)

  if not skinStandardized.teethHash and not skinStandardized.teethIndex then
    local clothes = self:getUserClothes(source)
    if clothes.teeth then
      skinStandardized.teethHash = clothes.teeth?.hash
    end
  end

  return skinStandardized
end

---@autodoc:config ignore:true
--- Standardize a skin & clothes couple and send them to the client to be applied
---@param source integer (The source ID of the player)
---@param ped? integer (The entity to dress. Defaults to the player ped, client-side)
---@param skin table (The skin data, in framework format)
---@param clothes table (The clothes data, in framework format)
function jo.framework:sendSkinAndClothes(source, ped, skin, clothes)
  skin = self:standardizeSkin(UnJson(skin))
  clothes = self:standardizeClothes(UnJson(clothes))

  --the teeth are stored with the clothes by some frameworks, but applied with the skin
  if clothes.teeth then
    skin.teeth = clothes.teeth.hash
    clothes.teeth = nil
  end

  TriggerClientEvent("jo_libs:client:applySkinAndClothes", source, ped, skin, clothes)
end

--- Save new skin values.
--- The function has two ways to work:
--- - With 3 arguments to save multiple skin data
--- - With 4 arguments to save only one skin data
---@param source integer (The source ID of the player)
---@param skinData table (The list of skin data with category for key and skin data for value)
---@param category string (The category of the skin data)
---@param data table (The skin data)
---@param overwrite? boolean (If `true`, the new value overwrites the previous skin. Else, it's merged)
function jo.framework:updateUserSkin(...)
  local args = { ... }
  local source, _skin, overwrite = args[1], {}, false

  if type(args[2]) == "string" then
    _skin = { [args[2]] = args[3] }
    overwrite = GetValue(args[math.max(4, #args)], overwrite)
  else
    _skin = args[2]
    overwrite = GetValue(args[math.max(3, #args)], overwrite)
  end
  local skin = self:revertSkin(_skin)

  self:updateUserSkinInternal(source, skin, overwrite)
end

local charSelectedCallbacks = {}

---@autodoc:config ignore:true
function ExecCharacterSelectedCallback(source, isNew)
  isNew = GetValue(isNew, false)
  for i = 1, #charSelectedCallbacks do
    charSelectedCallbacks[i](source, isNew)
  end
end

--- Callback when a character is selected
--- @param cb function (The callback function triggered when the character is selected, contains (source:integer, isNew:boolean))
function jo.framework:onCharacterSelected(cb)
  table.insert(charSelectedCallbacks, cb)
end

local function generateKey(identifier, charid)
  return ("%s|%s"):format(identifier, charid)
end

local function dropIdentifiersLink(source)
  local identifiers = IdentifiersFromSource[source]
  if not identifiers then return end
  local key = generateKey(identifiers.identifier, identifiers.charid)
  SourceFromIdentifiers[key] = nil
  IdentifiersFromSource[source] = nil
end

local function addIdentifiersLink(source)
  dropIdentifiersLink(source)
  local identifiers = jo.framework:getUserIdentifiers(source)
  if not identifiers then return end
  local key = generateKey(identifiers.identifier, identifiers.charid)
  SourceFromIdentifiers[key] = source
  IdentifiersFromSource[source] = identifiers
end

jo.framework:onCharacterSelected(function(source)
  addIdentifiersLink(source)
end)

CreateThread(function()
  local players = GetPlayers()
  for i = 1, #players do
    addIdentifiersLink(tonumber(players[i]))
  end
end)

AddEventHandler("playerDropped", function()
  local source = source
  dropIdentifiersLink(source)
end)

--- Retrieves the source ID from identifiers
---@param identifier string (The identifier to search for)
---@param charid string (The character ID to search for)
---@return integer|boolean (Return the source ID if found, otherwise return false)
function jo.framework:getSourceFromIdentifiers(identifier, charid)
  local key = generateKey(identifier, charid)
  return SourceFromIdentifiers[key] or false
end

--- Merge inventory configuration
---@param ... table (The inventory configurations to merge)
---@return table (The merged inventory configuration)
function jo.framework:mergeInventoriesConfiguration(...)
  local configs = { ... }

  local inventoryConfig = {
    maxSlots = 0,
    maxWeight = 0,
    acceptWeapons = true,
    shared = true,
    ignoreStackLimit = true,
    whitelist = {},
    blacklist = {},
    weaponlist = {},
    permissions = {}
  }

  for c = 1, #configs do
    local config = configs[c]
    inventoryConfig.maxSlots += GetValue(config.maxSlots or 0)
    inventoryConfig.maxWeight += GetValue(config.maxWeight or 0)
    inventoryConfig.acceptWeapons = GetValue(config.acceptWeapons or true) and inventoryConfig.acceptWeapons
    inventoryConfig.shared = GetValue(config.shared or true) and inventoryConfig.shared
    inventoryConfig.ignoreStackLimit = GetValue(config.ignoreStackLimit or true) and inventoryConfig.ignoreStackLimit
    inventoryConfig.whitelist = table.merge(inventoryConfig.whitelist, config.whitelist)
    inventoryConfig.blacklist = table.merge(inventoryConfig.blacklist, config.blacklist)
    inventoryConfig.weaponlist = table.merge(inventoryConfig.weaponlist, config.weaponlist)
    inventoryConfig.permissions = table.merge(inventoryConfig.permissions, config.permissions)
  end
  return inventoryConfig
end

-- -----------
-- END LOAD CUSTOM FUNCTIONS
-- -----------
