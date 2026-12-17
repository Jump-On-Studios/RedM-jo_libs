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

--rsg-character paints only some face layers (no acne, complexion, mottling nor foundation, one scar, at most two
--tints): jo_libs repaints the whole face texture after it, from the standard skin
RegisterNetEvent("rsg-character:client:ApplyClothes", function(clothes, ped, skin)
  ped = ped or PlayerPedId()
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
