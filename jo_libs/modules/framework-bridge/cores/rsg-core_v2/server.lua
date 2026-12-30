jo.file.load("framework-bridge.cores._rsg-core.server")

function jo.framework:saveNewUserSkinInternal(source, skin, clothes)
  jo.triggerEvent.server(source, "rsg-appearance:server:SaveSkin", skin, clothes)
end

local pendingCharacterSelection = {}

-- New character event
RegisterNetEvent("rsg-multicharacter:server:createCharacter", function()
  local source = source
  pendingCharacterSelection[source] = true
end)

-- Existing character event
RegisterNetEvent("rsg-multicharacter:server:loadUserData", function()
  local source = source
  pendingCharacterSelection[source] = false
end)

RegisterNetEvent("RSGCore:Server:OnPlayerLoaded", function()
  local source = source
  ExecCharacterSelectedCallback(source, pendingCharacterSelection[source])
end)

AddEventHandler("playerDropped", function(source)
  pendingCharacterSelection[source] = nil
end)
