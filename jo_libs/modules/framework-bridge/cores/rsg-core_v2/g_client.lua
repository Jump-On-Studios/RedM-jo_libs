local RSGCore = exports["rsg-core"]:GetCoreObject()
jo.framework.core = RSGCore

AddEventHandler("RSGCore:Client:UpdateObject", function()
  RSGCore = exports["rsg-core"]:GetCoreObject()
  jo.framework.core = RSGCore
end)

RegisterNetEvent("rsg-appearance:client:ApplyClothes", function(clothes, ped, skin)
  ped = ped or PlayerPedId()
  if skin and not clothes then
    return TriggerServerEvent("jo_libs:server:applySkin", ped, skin)
  end
  if clothes and not skin then
    return TriggerServerEvent("jo_libs:server:applyClothes", ped, clothes)
  end
  TriggerServerEvent("jo_libs:server:applySkinAndClothes", ped, skin, clothes)
end)

--the components kept in the skin, by rsg-character key
local skinComponents = {
  hair = "hair",
  beard = "beards_complete",
  beards_chin = "beards_chin",
  beards_chops = "beards_chops",
  beards_mustache = "beards_mustache",
  beards = "beards",
  hair_bonnet = "hair_bonnet",
}

--rsg-character only puts on a hash: it knows neither a component without one nor a wearable state, and its ApplyClothes
--stops at the first custom color (rsg-character 3.1.2, missing NativeSetTextureOutfitTints)
local function isUnknownToRsg(component)
  return type(component) == "table" and (component.palette ~= nil or component.drawable ~= nil or component.wearableState ~= nil)
end

local function hasUnknownToRsg(components)
  for _, component in pairs(components) do
    if isUnknownToRsg(component) then return true end
  end
  return false
end

---Put on the clothes and the hair after rsg-character, when it cannot do it alone
local function dressAfterRsg(ped, clothes, skin)
  if not jo.isModuleLoaded("component", false) then return end
  clothes = type(clothes) == "table" and clothes or {}
  skin = type(skin) == "table" and skin or {}
  local redress = hasUnknownToRsg(clothes)
  local components = {}
  for key, category in pairs(skinComponents) do
    if isUnknownToRsg(skin[key]) then components[category] = skin[key] end
  end
  if not redress and table.count(components) == 0 then return end
  --rsg-character dresses the ped in a thread, in one go: done before this delay
  jo.timeout.delay("jo_libs:rsg:dress:" .. ped, 100, function()
    if not DoesEntityExist(ped) then return end
    jo.component.waitPedLoaded(ped)
    if redress then
      for i = 1, #jo.component.data.pedClothes do
        local category = jo.component.data.pedClothes[i]
        local component = clothes[category]
        if type(component) ~= "table" then component = { hash = component } end
        if (component.hash and component.hash ~= 0) or component.drawable then
          jo.component.apply(ped, category, component)
        end
      end
      for _, category in pairs({ "bodies_lower", "bodies_upper" }) do
        if type(clothes[category]) == "table" and clothes[category].wearableState then
          jo.component.apply(ped, category, { wearableState = clothes[category].wearableState })
        end
      end
    end
    for category, component in pairs(components) do
      jo.component.apply(ped, category, component)
    end
    jo.component.refreshPed(ped)
  end)
end

--rsg-character paints only some face layers (no acne, complexion, mottling nor foundation, one scar, at most two
--tints): jo_libs repaints the whole face texture after it, from the standard skin
RegisterNetEvent("rsg-character:client:ApplyClothes", function(clothes, ped, skin)
  ped = ped or PlayerPedId()
  dressAfterRsg(ped, clothes, skin)
  if not skin or not NetworkGetEntityIsNetworked(ped) then return end
  TriggerServerEvent("jo_libs:server:rsg:applyOverlays", PedToNet(ped), skin)
end)

RegisterNetEvent("jo_libs:client:rsg:applyOverlays", function(netId, overlays)
  if not jo.isModuleLoaded("pedTexture", false) or not jo.isModuleLoaded("component", false) then return end
  local ped = NetToPed(netId)
  if not DoesEntityExist(ped) then return end
  --painted by rsg-character alone: a later refresh must not paint the face of the previous character
  if not overlays then return jo.pedTexture.forget(ped, "heads") end
  jo.component.waitPedLoaded(ped)
  jo.pedTexture.overwriteBodyPart(ped, "heads", overlays, true)
end)
