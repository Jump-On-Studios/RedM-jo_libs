jo.require("emit", true)

local dispatchableEvents = {} -- [eventName] = { [resource] = true }
local warnedEvents = {}
local warnedCount = 0

exports("jo_emit_registerDispatch", function(eventName)
  local resource = GetInvokingResource() or GetCurrentResourceName()
  dispatchableEvents[eventName] = dispatchableEvents[eventName] or {}
  dispatchableEvents[eventName][resource] = true
end)

AddEventHandler("onResourceStop", function(resource)
  for eventName, resources in pairs(dispatchableEvents) do
    resources[resource] = nil
    if not next(resources) then
      dispatchableEvents[eventName] = nil
    end
  end
end)

-- the name comes from the client: keep only safe characters for the console
local function getSafeName(eventName)
  return (tostring(eventName):sub(1, 100):gsub("[^%w:_%-%.]", "?"))
end

-- capped: a client can send as many different names as it wants
local function warnUndeclared(eventName)
  if warnedEvents[eventName] or warnedCount >= 100 then return end
  warnedEvents[eventName] = true
  warnedCount = warnedCount + 1
  wprint(("Emit: event '%s' is not declared but relayed because jo_libs:emit:allowUndeclared is on. Declare it server side with jo.emit.registerDispatch()"):format(getSafeName(eventName)))
end

RegisterServerEvent("jo_libs:server:emit:dispatch", function(eventName, src, ...)
  -- the internal events can make the target trigger any server event: never relay them
  if type(eventName) ~= "string" or eventName:sub(1, 8) == "jo_libs:" then
    return eprint(("Emit: event '%s' from player %s refused"):format(getSafeName(eventName), source))
  end
  if not dispatchableEvents[eventName] then
    if GetConvar("jo_libs:emit:allowUndeclared", "off") ~= "on" then -- `on` to relay the events not declared with `jo.emit.registerDispatch` (unsafe, temporary compatibility)
      return eprint(("Emit: undeclared event '%s' from player %s refused. Declare it server side with jo.emit.registerDispatch()"):format(getSafeName(eventName), source))
    end
    warnUndeclared(eventName)
  end
  jo.emit.triggerClient(eventName, src, ...)
end)
