jo.file.load("framework-bridge.cores._rsg-core.server")

-- rsg-character only accepts a skin at the end of its own creator: the new character is saved without it.
function jo.framework:saveNewUserSkinInternal(source, skin, clothes)
  local identifiers = self:getUserIdentifiers(source)
  if not identifiers then return end
  skin, clothes = json.encode(skin), json.encode(clothes)
  local updated = MySQL.update.await("UPDATE playerskins SET skin=?, clothes=? WHERE citizenid=?", { skin, clothes, identifiers.identifier })
  if updated and updated > 0 then return end
  MySQL.insert.await("INSERT INTO playerskins (citizenid, skin, clothes) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE skin=VALUES(skin), clothes=VALUES(clothes)", { identifiers.identifier, skin, clothes })
end

local pendingCharacterSelection = {}

-- New character event
AddEventHandler("rsg-character:server:characterCreated", function(source)
  pendingCharacterSelection[source] = true
end)

-- Existing character event
AddEventHandler("rsg-character:server:characterSelected", function(source)
  pendingCharacterSelection[source] = false
end)

RegisterNetEvent("RSGCore:Server:OnPlayerLoaded", function()
  local source = source
  local isNew = pendingCharacterSelection[source]
  -- characterSelected is not fired for a character without skin: the state of the previous one must not remain
  pendingCharacterSelection[source] = nil
  ExecCharacterSelectedCallback(source, isNew)
end)

AddEventHandler("playerDropped", function()
  local source = source
  pendingCharacterSelection[source] = nil
end)
