---The face layers of a rsg-character skin, in the jo_libs standard, sent back to paint the ped of the player; false when
---rsg-character paints it alone: the player forgets the layers of his previous character
RegisterNetEvent("jo_libs:server:rsg:applyOverlays", function(netId, skin)
  local source = source
  skin = UnJson(skin)
  if type(skin) ~= "table" then return end
  local overlays = jo.framework:getRepaintOverlays(skin)
  TriggerClientEvent("jo_libs:client:rsg:applyOverlays", source, netId, overlays or false)
end)
