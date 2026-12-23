jo.require("database")

-------------
-- FRAMEWORK CLASS
-------------
local Core = exports.vorp_core:GetCore()
jo.framework.core = Core

-------------
-- VARIABLES
-------------

local fromFrameworkToStandard = {
  ov_eyebrows = {
    [1] = { id = 0x07844317, standard = { sexe = "m", id = 012 } },
    [2] = { id = 0x0A83CA6E, standard = { sexe = "m", id = 006 } },
    [3] = { id = 0x139A5CA3, standard = { sexe = "m", id = 003 } },
    [4] = { id = 0x1832E474, standard = { sexe = "m", id = 011 } },
    [5] = { id = 0x216EF84C, standard = { sexe = "m", id = 002 } },
    [6] = { id = 0x2594304D, standard = { sexe = "f", id = 004 } },
    [7] = { id = 0x33C39BC5, standard = { sexe = "m", id = 013 } },
    [8] = { id = 0x443E3CBA, standard = { sexe = "m", id = 014 } },
    [9] = { id = 0x4F5052DE, standard = { sexe = "m", id = 015 } },
    [10] = { id = 0x5C049D35, standard = { sexe = "f", id = 001 } },
    [11] = { id = 0x77A1546E, standard = { sexe = "f", id = 003 } },
    [12] = { id = 0x8A4B79C2, standard = { sexe = "f", id = 002 } },
    [13] = { id = 0x9728137B, standard = { sexe = "f", id = 006 } },
    [14] = { id = 0xA6DE8325, standard = { sexe = "m", id = 008 } },
    [15] = { id = 0xA8CCB6C4, standard = { sexe = "f", id = 005 } },
    [16] = { id = 0xB3F74D19, standard = { sexe = "f", id = 007 } },
    [17] = { id = 0xBD38AFD9, standard = { sexe = "m", id = 007 } },
    [18] = { id = 0xCD0A4F7C, standard = { sexe = "m", id = 009 } },
    [19] = { id = 0xD0EC86FF, standard = { sexe = "f", id = 000 } },
    [20] = { id = 0xEB088A20, standard = { sexe = "m", id = 010 } },
    [21] = { id = 0xF0CA96FC, standard = { sexe = "m", id = 005 } },
    [22] = { id = 0xF3351BD9, standard = { sexe = "m", id = 001 } },
    [23] = { id = 0xF9052779, standard = { sexe = "m", id = 000 } },
    [24] = { id = 0xFE183197, standard = { sexe = "m", id = 004 } },
  },
  ov_scars = {
    [1] = { id = 0xC8E45B5B, standard = { id = 000 } },
    [2] = { id = 0x90D86B44, standard = { id = 001 } },
    [3] = { id = 0x23190FC3, standard = { id = 002 } },
    [4] = { id = 0x7574B47D, standard = { id = 003 } },
    [5] = { id = 0x7FE8C965, standard = { id = 004 } },
    [6] = { id = 0x083059FE, standard = { id = 005 } },
    [7] = { id = 0x19E9FD71, standard = { id = 006 } },
    [8] = { id = 0x4CAF62FB, standard = { id = 007 } },
    [9] = { id = 0xDE650668, standard = { id = 008 } },
    [10] = { id = 0xC648562B, standard = { id = 009 } },
    [11] = { id = 0x484BAEF8, standard = { id = 010 } },
    [12] = { id = 0x190F5080, standard = { id = 011 } },
    [13] = { id = 0x2B5DF51D, standard = { id = 012 } },
    [14] = { id = 0xE490E784, standard = { id = 013 } },
    [15] = { id = 0x0ED23C06, standard = { id = 014 } },
    [16] = { id = 0x5712CCB6, standard = { id = 015 } },
  },
  ov_eyeliners = {
    [1] = { id = 0x29A2E58F, standard = { id = 0 } },
  },
  ov_lipsticks = {
    [1] = { id = 0x887E11E0, standard = { id = 0 } },
  },
  ov_acne = {
    [1] = { id = 0x96DD8F42, standard = { id = 0 } },
  },
  ov_shadows = {
    [1] = { id = 0x47BD7289, standard = { id = 0 } },
  },
  ov_beardstabble = {
    [1] = { id = 0x375D4807, standard = { id = 0 } },
  },
  ov_paintedmasks = {
    [1] = { id = 0x5995AA6F, standard = { id = 0 } },
  },
  ov_ageing = {
    -- [1] = { id = 0x96DD8F42, standard = { id = 000 } },
    [2] = { id = 0x6D9DC405, standard = { id = 000 } },
    [3] = { id = 0x2761B792, standard = { id = 001 } },
    [4] = { id = 0x19009AD0, standard = { id = 002 } },
    [5] = { id = 0xC29F6E07, standard = { id = 003 } },
    [6] = { id = 0xA45F3187, standard = { id = 004 } },
    [7] = { id = 0x5E21250C, standard = { id = 005 } },
    [8] = { id = 0x4FFE08C6, standard = { id = 006 } },
    [9] = { id = 0x2DAD4485, standard = { id = 007 } },
    [10] = { id = 0x3F70680B, standard = { id = 008 } },
    [11] = { id = 0xD3310F8E, standard = { id = 009 } },
    [12] = { id = 0xF27A4C84, standard = { id = 010 } },
    [13] = { id = 0x0044E819, standard = { id = 011 } },
    [14] = { id = 0xA648348D, standard = { id = 012 } },
    [15] = { id = 0x94F991F0, standard = { id = 013 } },
    [16] = { id = 0xCAACFD56, standard = { id = 014 } },
    [17] = { id = 0xB9675ACB, standard = { id = 015 } },
    [18] = { id = 0x3C2CE03C, standard = { id = 016 } },
    [19] = { id = 0xF2D64D90, standard = { id = 017 } },
    [20] = { id = 0xE389AEF7, standard = { id = 018 } },
    [21] = { id = 0x89317A44, standard = { id = 019 } },
    [22] = { id = 0x64B3347C, standard = { id = 020 } },
    [23] = { id = 0x9FFDAB10, standard = { id = 021 } },
    [24] = { id = 0x91D40EBD, standard = { id = 022 } },
    [25] = { id = 0x6B94C23F, standard = { id = 023 } },
  },
  ov_blush = {
    [1] = { id = 0x6DB440FA, standard = { id = 000 } },
    [2] = { id = 0x47617455, standard = { id = 001 } },
    [3] = { id = 0x114D082D, standard = { id = 002 } },
    [4] = { id = 0xEC6F3E72, standard = { id = 003 } },
  },
  ov_complex = {
    [1] = { id = 0xF679EDE7, standard = { id = 000 } },
    [2] = { id = 0x3FFB80ED, standard = { id = 001 } },
    [3] = { id = 0x31C0E478, standard = { id = 002 } },
    [4] = { id = 0x2457C9A6, standard = { id = 003 } },
    [5] = { id = 0x16262D43, standard = { id = 004 } },
    [6] = { id = 0x88F312DB, standard = { id = 005 } },
    [7] = { id = 0x785C71AE, standard = { id = 006 } },
    [8] = { id = 0x6D7D5BF0, standard = { id = 007 } },
    [9] = { id = 0x5F2FBF55, standard = { id = 008 } },
    [10] = { id = 0xBF38FF6A, standard = { id = 009 } },
    [11] = { id = 0xF5656C26, standard = { id = 010 } },
    [12] = { id = 0x03A408A3, standard = { id = 011 } },
    [13] = { id = 0x293453C3, standard = { id = 012 } },
    [14] = { id = 0x43150800, standard = { id = 013 } },
  },
  ov_disc = {
    [1] = { id = 0xD44A5ABA, standard = { id = 000 } },
    [2] = { id = 0xE2CF77C4, standard = { id = 001 } },
    [3] = { id = 0xCF57D0E9, standard = { id = 002 } },
    [4] = { id = 0xE0A8738A, standard = { id = 003 } },
    [5] = { id = 0xABD109DC, standard = { id = 004 } },
    [6] = { id = 0xB91C2472, standard = { id = 005 } },
    [7] = { id = 0x894844B7, standard = { id = 006 } },
    [8] = { id = 0x96FAE01C, standard = { id = 007 } },
    [9] = { id = 0x86D3BFCE, standard = { id = 008 } },
    [10] = { id = 0x5488DB39, standard = { id = 009 } },
    [11] = { id = 0x7DA5A5AE, standard = { id = 010 } },
    [12] = { id = 0xE73778DC, standard = { id = 011 } },
    [13] = { id = 0xD83EDADF, standard = { id = 012 } },
    [14] = { id = 0xE380F163, standard = { id = 013 } },
    [15] = { id = 0xB4611324, standard = { id = 014 } },
    [16] = { id = 0xC6ABB7B9, standard = { id = 015 } },
  },
  ov_foundation = {
    [1] = { id = 0xEF5AB280, standard = { id = 000 } },
  },
  ov_freckles = {
    [1] = { id = 0x1B794C51, standard = { id = 000 } },
    [2] = { id = 0x29BFE8DE, standard = { id = 001 } },
    [3] = { id = 0x0EF6B34C, standard = { id = 002 } },
    [4] = { id = 0x64925E7E, standard = { id = 003 } },
    [5] = { id = 0xF5F280FC, standard = { id = 004 } },
    [6] = { id = 0x33B0FC78, standard = { id = 005 } },
    [7] = { id = 0x25675FE5, standard = { id = 006 } },
    [8] = { id = 0xD10F3736, standard = { id = 007 } },
    [9] = { id = 0x5126B75F, standard = { id = 008 } },
    [10] = { id = 0x6B8EEC2F, standard = { id = 009 } },
    [11] = { id = 0x0A9A26F7, standard = { id = 010 } },
    [12] = { id = 0xFDE40D8B, standard = { id = 011 } },
    [13] = { id = 0x7E338E44, standard = { id = 012 } },
    [14] = { id = 0x70F273C2, standard = { id = 013 } },
    [15] = { id = 0x61C7D56D, standard = { id = 014 } },
  },
  ov_grime = {
    [1] = { id = 0xA2F30923, standard = { id = 000 } },
    [2] = { id = 0xD5B1EEA0, standard = { id = 001 } },
    [3] = { id = 0x7EC740CC, standard = { id = 002 } },
    [4] = { id = 0xB08F245B, standard = { id = 003 } },
    [5] = { id = 0x1A5E77F8, standard = { id = 004 } },
    [6] = { id = 0xE81B9373, standard = { id = 005 } },
    [7] = { id = 0x3CFA3D2F, standard = { id = 006 } },
    [8] = { id = 0x0B865A48, standard = { id = 007 } },
    [9] = { id = 0x506DE416, standard = { id = 008 } },
    [10] = { id = 0x1F250185, standard = { id = 009 } },
    [11] = { id = 0xE71930B0, standard = { id = 010 } },
    [12] = { id = 0xDE571F2C, standard = { id = 011 } },
    [13] = { id = 0x0CA6FBCB, standard = { id = 012 } },
    [14] = { id = 0x21F62669, standard = { id = 013 } },
    [15] = { id = 0xFB09D881, standard = { id = 014 } },
    [16] = { id = 0x11530513, standard = { id = 015 } },
  },
  ov_hair = {
    [1] = { id = 0x39051515, standard = { id = 000 } },
    [2] = { id = 0x5E71DFEE, standard = { id = 002 } },
    [3] = { id = 0xDD735DEF, standard = { id = 009 } },
    -- [] = { id = 0x69622EAD, standard = {id =}},
  },
  ov_moles = {
    [1] = { id = 0x821FD077, standard = { id = 000 } },
    [2] = { id = 0xCD38E6A8, standard = { id = 001 } },
    [3] = { id = 0x9F9D8B72, standard = { id = 002 } },
    [4] = { id = 0xE7179A39, standard = { id = 003 } },
    [5] = { id = 0xBB094249, standard = { id = 004 } },
    [6] = { id = 0x03AC5362, standard = { id = 005 } },
    [7] = { id = 0x154FF6A9, standard = { id = 006 } },
    [8] = { id = 0x1E23084F, standard = { id = 007 } },
    [9] = { id = 0x31DBAFC0, standard = { id = 008 } },
    [10] = { id = 0x3AC5C194, standard = { id = 009 } },
    [11] = { id = 0x4500D516, standard = { id = 010 } },
    [12] = { id = 0x3695B840, standard = { id = 011 } },
    [13] = { id = 0x286C1BED, standard = { id = 012 } },
    [14] = { id = 0x934BF1AF, standard = { id = 013 } },
    [15] = { id = 0x84F55502, standard = { id = 014 } },
    [16] = { id = 0xBD9A464B, standard = { id = 015 } },
  },
  ov_spots = {
    [1] = { id = 0x5BBFF5F7, standard = { id = 000 } },
    [2] = { id = 0x65EC0A4F, standard = { id = 001 } },
    [3] = { id = 0x3F143CA0, standard = { id = 002 } },
    [4] = { id = 0x49675146, standard = { id = 003 } },
    [5] = { id = 0x07504D2D, standard = { id = 004 } },
    [6] = { id = 0xF161214F, standard = { id = 005 } },
    [7] = { id = 0xE43286F2, standard = { id = 006 } },
    [8] = { id = 0xDDDC7A46, standard = { id = 007 } },
    [9] = { id = 0xD086DF9B, standard = { id = 008 } },
    [10] = { id = 0xBA51B331, standard = { id = 009 } },
    [11] = { id = 0xE4CF097B, standard = { id = 010 } },
    [12] = { id = 0xF70CADF6, standard = { id = 011 } },
    [13] = { id = 0xC07F40DC, standard = { id = 012 } },
    [14] = { id = 0xD3B1E741, standard = { id = 013 } },
    [15] = { id = 0xB494A903, standard = { id = 014 } },
    [16] = { id = 0xC6EE4DB6, standard = { id = 015 } },
  },
}

local function getStandardValuefromFramework(category, id)
  if not fromFrameworkToStandard[category]?[id] then return false end
  return fromFrameworkToStandard[category][id].standard
end

local function getFrameworkValueFromStandard(category, data)
  if not fromFrameworkToStandard[category] then return false end
  if type(fromFrameworkToStandard[category]) ~= "table" then return false end
  if table.type(fromFrameworkToStandard[category]) ~= "hash" then return false end
  return table.find(fromFrameworkToStandard[category], function(value)
    return table.isEgal(value.standard, data, false, true, true)
  end)
end

-------------
-- USER CLASS
------------

---Init the jo.framework.UserClass
---@param source integer Player server ID
---@return any user jo.framework.UserClass if the user exists
function jo.framework.UserClass:get(source)
  if not tonumber(source) then
    return false, eprint("jo.framework.UserClass:get() -> source value is wrong:", GetValue(source, "nil"))
  end

  local user = {}
  setmetatable(user, self)
  self.__index = self
  self.source = tonumber(source)

  local data = Core.getUser(self.source)
  if not data then
    return false, eprint("User doesn't exist. source:", self.source)
  end

  self.data = data.getUsedCharacter
  return user
end

---Get the money of user
---@param moneyType? integer 0: money, 1: gold, 2: rol (default: 0)
---@return number amount the amount of money
function jo.framework.UserClass:getMoney(moneyType)
  moneyType = GetValue(moneyType, 0)
  if moneyType == 0 then
    return self.data.money
  elseif moneyType == 1 then
    return self.data.gold
  elseif moneyType == 2 then
    return self.data.rol
  end
  return 0
end

---@param amount number amount to add
---@param moneyType integer 0: money, 1: gold, 2: rol
function jo.framework.UserClass:addMoney(amount, moneyType)
  moneyType = GetValue(moneyType, 0)
  return self.data.addCurrency(moneyType, amount)
end

---Remove the amount of player's money
---@param amount number amount to remove
---@param moneyType? integer 0: money, 1: gold, 2: rol
function jo.framework.UserClass:removeMoney(amount, moneyType)
  moneyType = GetValue(moneyType, 0)
  return self.data.removeCurrency(moneyType, amount)
end

function jo.framework.UserClass:getIdentifiers()
  return {
    identifier = self.data.identifier,
    charid = self.data.charIdentifier
  }
end

---@return string job
function jo.framework.UserClass:getJob()
  return self.data.job
end

---@return number jobGrade
function jo.framework.UserClass:getJobGrade()
  return self.data.jobGrade
end

---@param job string
---@param grade number
---@return boolean result of job and grade assignment
function jo.framework.UserClass:setJob(job, grade)
  local a = self.data.setJob(job)
  local b = self.data.setJobGrade(grade)
  return a and b
end

---@return string name
function jo.framework.UserClass:getRPName()
  return ("%s %s"):format(self.data.firstname, self.data.lastname)
end

---@return table identity
function jo.framework.UserClass:getIdentity()
  local gender = type(self.data.gender) == "string" and self.data.gender:lower() or nil
  return {
    firstname = self.data.firstname,
    lastname = self.data.lastname,
    age = tonumber(self.data.age), -- VORP stores an age, no birth date
    gender = (gender == "male" or gender == "female") and gender or nil,
  }
end

-- Waiters resolved once vorp_core has inserted the new character in DB and set it as the used character
local newCharacterWaiters = {}
--players whose character is being created by createUser: their selection is reported once, as new
local creatingCharacter = {}

AddEventHandler("playerDropped", function()
  creatingCharacter[source] = nil
end)

AddEventHandler("vorp:SelectedCharacter", function(source, _character)
  local waiter = newCharacterWaiters[source]
  if not waiter then return end
  newCharacterWaiters[source] = nil
  -- Resolve on the next tick: vorp_core sets the player state bags right after firing this event
  Wait(0)
  waiter:resolve(true)
end)

--- Create a new user
---@param source integer (The source ID of the player)
---@param data table (The data of the user)
---@param spawnCoordinate vector4 (The spawn coordinate of the user)
---@param isDead boolean (Whether the user is dead)
---@return boolean created (`true` once vorp_core confirmed the creation, `false` after 5 s without confirmation)
function jo.framework:createUser(source, data, spawnCoordinate, isDead)
  isDead = GetValue(isDead, false)
  spawnCoordinate = GetValue(spawnCoordinate, vec4(2537.684, -1278.066, 49.218, 42.520))
  data = GetValue(data, {})
  data.firstname = GetValue(data.firstname, "")
  data.lastname = GetValue(data.lastname, "")
  local skin, clothes = data.skin or {}, table.copy(data.comps or {})
  local previousClothes = self:getUserClothes(source)
  data.skin = self:revertSkin(data.skin)
  data.comps = self:revertClothes(data.comps)

  local convertData = {
    firstname = GetValue(data.firstname, ""),
    lastname = GetValue(data.lastname, ""),
    skin = json.encode(GetValue(data.skin, {})),
    comps = json.encode(GetValue(data.comps, {})),
    compTints = "[]",
    age = GetValue(data.age, 30),
    gender = data.skin.sex == "mp_male" and "Male" or "Female",
    charDescription = GetValue(data.charDescription, ""),
    nickname = GetValue(data.nickname, "")
  }
  local waiter = promise.new()
  --a second creation for the same player answers the first one instead of leaving it waiting
  if newCharacterWaiters[source] then newCharacterWaiters[source]:resolve(false) end
  newCharacterWaiters[source] = waiter
  creatingCharacter[source] = true
  Core.getUser(source).addCharacter(convertData)
  SetTimeout(5000, function()
    if newCharacterWaiters[source] ~= waiter then return end
    newCharacterWaiters[source] = nil
    wprint("createUser: vorp_core did not confirm the character creation in time, continuing anyway")
    waiter:resolve(false)
  end)
  local created = Await(waiter)
  if created then
    --vorp_character saves the appearance kept by its client with each purchase: without this, the first one would
    --replace the new character's by the previous character's (or by nothing)
    self:updateUserSkin(source, skin, true)
    for i = 1, #jo.component.data.pedClothes do
      local category = jo.component.data.pedClothes[i]
      if previousClothes[category] and not clothes[category] then clothes[category] = { hash = 0 } end
    end
    self:updateUserClothes(source, clothes, true)
  end
  TriggerClientEvent("vorp:initCharacter", source, spawnCoordinate.xyz, spawnCoordinate.w, isDead)
  SetTimeout(3000, function()
    TriggerEvent("vorp_NewCharacter", source)
  end)
  return created
end

-- Existing character event (vorp_core also fires it for a character createUser just added: reported by vorp_NewCharacter)
AddEventHandler("vorp:SelectedCharacter", function(source)
  if creatingCharacter[source] then return end
  ExecCharacterSelectedCallback(source, false)
end)

-- New character event (server only: fired by createUser and vorp_character, never by a client)
AddEventHandler("vorp_NewCharacter", function(source)
  creatingCharacter[source] = nil
  ExecCharacterSelectedCallback(source, true)
end)


-------------
-- SKIN & CLOTHES
-------------

--the skin tone and the index are nil when they cannot be read back from the component
local function getHeadHash(sex, skin)
  --a hash-less component is defined by its drawable and its textures: no skin tone can be
  --read back from it, so it goes through untouched
  if type(skin.HeadType) == "table" then
    return skin.HeadType
  end
  if skin.HeadType == 0 then
    return skin.HeadType, 1, 1
  end
  local headType = math.toSigned(skin.HeadType)
  for skinTint = 1, 6 do
    for index = 1, 28 do
      local value = jo.component.getHeadFromSkinTone(sex, index, skinTint)
      local hash = joaat(value)
      if (headType == hash) then
        dprint("getHeadHash", value, skinTint, index)
        return hash, skinTint, index
      end
    end
  end
  dprint("No head found for:")
  dprint("HeadType:", skin.HeadType)
  return skin.HeadType, 1, 1
end

local function getBodyUpperHash(sex, skin)
  dprint("getBodyUpperHash", sex, skin.BodyType, skin.Torso)
  if type(skin.BodyType) == "table" then
    return skin.BodyType
  end
  if type(skin.Torso) == "table" then
    return skin.Torso
  end
  if skin.BodyType == 0 and skin.Torso == 0 then
    return skin.BodyType, 1, 1
  end
  local bodyType = math.toSigned(skin.BodyType)
  for skinTint = 1, 6 do
    for index = 0, 6 do
      local value = jo.component.getBodiesUpperFromSkinTone(sex, index, skinTint)
      local hash = joaat(value)
      if (bodyType == hash) then
        dprint("getBodyUpperHash", "BodyType", value, hash, skinTint, index)
        return hash, skinTint, index
      end
    end
  end
  local torso = math.toSigned(skin.Torso)
  for skinTint = 1, 6 do
    for index = 0, 6 do
      local value = jo.component.getBodiesUpperFromSkinTone(sex, index, skinTint)
      local hash = joaat(value)
      if (torso == hash) then
        dprint("getBodyUpperHash", "Torso", value, hash, skinTint, index)
        return hash, skinTint, index
      end
    end
  end
  dprint("No Upper body found for:")
  dprint("BodyType:", skin.BodyType)
  dprint("Torso:", skin.Torso)
  return skin.BodyType, 1, 1
end

local function getBodyLowerHash(sex, skin)
  dprint("getBodyLowerHash", sex, skin.LegsType, skin.Legs, skin.Body)
  if type(skin.LegsType) == "table" then
    return skin.LegsType
  end
  if type(skin.Legs) == "table" then
    return skin.Legs
  end
  if skin.LegsType == 0 and skin.Legs == 0 then
    return skin.LegsType, 1, 1
  end
  for skinTint = 1, 6 do
    for index = 0, 6 do
      local value = jo.component.getBodiesLowerFromSkinTone(sex, index, skinTint)
      local hash = joaat(value)
      if (skin.LegsType == hash) then
        dprint("getBodyLowerHash", "LegsType", value, hash, skinTint, index)
        return hash, skinTint, index
      end
    end
  end
  for skinTint = 1, 6 do
    for index = 0, 6 do
      local value = jo.component.getBodiesLowerFromSkinTone(sex, index, skinTint)
      local hash = joaat(value)
      if (skin.Legs == hash) then
        dprint("getBodyLowerHash", "Legs", value, hash, skinTint, index)
        return hash, skinTint, index
      end
    end
  end
  dprint("No Lower body found for:")
  dprint("LegsType:", skin.LegsType)
  dprint("Legs:", skin.Legs)
  return skin.LegsType, 1, 1
end

function jo.framework:standardizeSkinInternal(skin)
  local standard = {}

  --before M3, jo_libs stored the sheet grid + 1: the last variation of such a skin would be out of the sheet
  local function sheetGrid(value, max)
    value = tonumber(value)
    return value and math.min(value, max)
  end

  standard.model = table.extract(skin, "sex")
  local skinTint = 1
  local bodySkinTint = 1
  local bodyIndex = 1
  local headIndex = 1
  --a hash-less head or body carries no skin tone, so the tints must not be compared
  local headTinted, bodyTinted
  standard.headHash, skinTint, headIndex = getHeadHash(standard.model, skin)
  headTinted = skinTint ~= nil
  skinTint = skinTint or 1
  headIndex = headIndex or 1
  dprint("Head", standard.headHash, skinTint, headIndex)
  if standard.headHash == 0 then
    standard.headHash = jo.component.getHeadFromSkinTone(standard.model, 1, 1)
    skinTint = 1
    headIndex = 1
  end
  skin.HeadType = nil
  standard.bodyUpperHash, bodySkinTint, bodyIndex = getBodyUpperHash(standard.model, skin)
  bodyTinted = bodySkinTint ~= nil
  bodySkinTint = bodySkinTint or 1
  dprint("Head", standard.bodyUpperHash, bodySkinTint, bodyIndex)
  if bodyIndex == 6 then
    standard.bodyUpperHash = jo.component.getBodiesUpperFromSkinTone(standard.model, 5, skinTint)
  end
  if bodyIndex == 0 then
    standard.bodyUpperHash = jo.component.getBodiesUpperFromSkinTone(standard.model, 1, skinTint)
  end
  if standard.bodyUpperHash == 0 then
    standard.bodyUpperHash = jo.component.getBodiesUpperFromSkinTone(standard.model, 1, skinTint)
  end
  --Fixed the VORP head component issue
  if headTinted and bodyTinted and bodySkinTint ~= skinTint then
    dprint("Wrong head tint. Switch it")
    standard.headHash = jo.component.getHeadFromSkinTone(standard.model, headIndex, bodySkinTint)
  end
  skin.BodyType = nil
  skin.Torso = nil
  standard.bodyLowerHash, _, bodyIndex = getBodyLowerHash(standard.model, skin)
  if bodyIndex == 6 then
    standard.bodyLowerHash = jo.component.getBodiesLowerFromSkinTone(standard.model, 5, skinTint)
  end
  if bodyIndex == 0 then
    standard.bodyLowerHash = jo.component.getBodiesLowerFromSkinTone(standard.model, 1, skinTint)
  end
  if standard.bodyLowerHash == 0 then
    standard.bodyLowerHash = jo.component.getBodiesLowerFromSkinTone(standard.model, 1, skinTint)
  end
  skin.LegsType = nil
  skin.Legs = nil
  standard.eyesHash = table.extract(skin, "Eyes")
  standard.teethHash = table.extract(skin, "Teeth")
  standard.hair = table.extract(skin, "Hair")
  standard.beards_complete = table.extract(skin, "Beard")
  standard.bodyType = table.extract(skin, "Body")
  standard.bodyWeight = table.extract(skin, "Waist")
  standard.bodyScale = table.extract(skin, "Scale")

  standard.expressions = {
    arms = table.extract(skin, "ArmsS"),
    calves = table.extract(skin, "CalvesS"),
    cheekbonesDepth = table.extract(skin, "CheekBonesD"),
    cheekbonesHeight = table.extract(skin, "CheekBonesH"),
    cheekbonesWidth = table.extract(skin, "CheekBonesW"),
    chest = table.extract(skin, "ChestS"),
    chinDepth = table.extract(skin, "ChinD"),
    chinHeight = table.extract(skin, "ChinH"),
    chinWidth = table.extract(skin, "ChinW"),
    earlobes = table.extract(skin, "EarsD"),
    earsAngle = table.extract(skin, "EarsA"),
    earsDepth = table.extract(skin, "earsDepth"),
    earsHeight = table.extract(skin, "EarsH"),
    earsWidth = table.extract(skin, "EarsW"),
    eyebrowDepth = table.extract(skin, "EyeBrowD"),
    eyebrowHeight = table.extract(skin, "EyeBrowH"),
    eyebrowWidth = table.extract(skin, "EyeBrowW"),
    eyelidHeight = table.extract(skin, "EyeLidH"),
    eyelidLeft = table.extract(skin, "EyeLidL"),
    eyelidRight = table.extract(skin, "EyeLidR"),
    eyelidWidth = table.extract(skin, "EyeLidW"),
    eyesAngle = table.extract(skin, "EyeAng"),
    eyesDepth = table.extract(skin, "EyeD"),
    eyesDistance = table.extract(skin, "EyeDis"),
    eyesHeight = table.extract(skin, "EyeH"),
    faceWidth = table.extract(skin, "FaceW"),
    headWidth = table.extract(skin, "HeadSize"),
    hip = table.extract(skin, "HipsS"),
    jawDepth = table.extract(skin, "JawD"),
    jawHeight = table.extract(skin, "JawH"),
    jawWidth = table.extract(skin, "JawW"),
    jawY = table.extract(skin, "jawY"),
    lowerLipDepth = table.extract(skin, "LLiphD"),
    lowerLipHeight = table.extract(skin, "LLiphH"),
    lowerLipWidth = table.extract(skin, "LLiphW"),
    mouthConerLeftDepth = table.extract(skin, "MouthCLD"),
    mouthConerLeftHeight = table.extract(skin, "MouthCLH"),
    mouthConerLeftLipsDistance = table.extract(skin, "MouthCLLD"),
    mouthConerLeftWidth = table.extract(skin, "MouthCLW"),
    --the right corner keys follow the feature hashes of vorp_character, not their names
    mouthConerRightDepth = table.extract(skin, "MouthCRLD"),
    mouthConerRightHeight = table.extract(skin, "MouthCRD"),
    mouthConerRightLipsDistance = table.extract(skin, "MouthCRW"),
    mouthConerRightWidth = table.extract(skin, "MouthCRH"),
    mouthDepth = table.extract(skin, "MouthD"),
    mouthWidth = table.extract(skin, "MouthW"),
    mouthX = table.extract(skin, "MouthX"),
    mouthY = table.extract(skin, "MouthY"),
    neckDepth = table.extract(skin, "NeckD"),
    neckWidth = table.extract(skin, "NeckW"),
    noseAngle = table.extract(skin, "NoseAng"),
    noseCurvature = table.extract(skin, "NoseC"),
    noseHeight = table.extract(skin, "NoseH"),
    noseSize = table.extract(skin, "NoseS"),
    noseWidth = table.extract(skin, "NoseW"),
    nostrilsDistance = table.extract(skin, "NoseDis"),
    shoulderBlades = table.extract(skin, "ShouldersM"),
    shoulders = table.extract(skin, "ShouldersS"),
    shoulderThickness = table.extract(skin, "ShouldersT"),
    thighs = table.extract(skin, "LegsS"),
    upperLipDepth = table.extract(skin, "ULiphD"),
    upperLipHeight = table.extract(skin, "ULiphH"),
    upperLipWidth = table.extract(skin, "ULiphW"),
    waist = table.extract(skin, "WaistW"),
  }

  local function needOverlay(value)
    if not value then return nil end
    if value == 0 then return nil end
    return true
  end

  standard.overlays = {}

  standard.overlays.ageing = needOverlay(skin.ageing_visibility) and {
    id = getStandardValuefromFramework("ov_ageing", skin.ageing_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.ageing_opacity)
  }
  skin.ageing_tx_id = nil
  skin.ageing_opacity = nil
  skin.ageing_visibility = nil

  standard.overlays.beard = needOverlay(skin.beardstabble_visibility) and {
    id = 0,
    tint0 = skin.beardstabble_color_primary,
    opacity = self:convertToPercent(skin.beardstabble_opacity)
  }
  skin.beardstabble_color_primary = nil
  skin.beardstabble_opacity = nil
  skin.beardstabble_visibility = nil

  standard.overlays.blush = needOverlay(skin.blush_visibility) and {
    id = getStandardValuefromFramework("ov_blush", skin.blush_tx_id)?.id or 0,
    tint0 = skin.blush_palette_color_primary,
    opacity = self:convertToPercent(skin.blush_opacity)
  }
  skin.blush_tx_id = nil
  skin.blush_palette_color_primary = nil
  skin.blush_opacity = nil
  skin.blush_visibility = nil

  standard.overlays.eyebrow = needOverlay(skin.eyebrows_visibility) and (function()
    local standardEyebrow = getStandardValuefromFramework("ov_eyebrows", skin.eyebrows_tx_id)
    return {
      id = standardEyebrow?.id or 0,
      sexe = standardEyebrow?.sexe or "m",
      tint0 = skin.eyebrows_color,
      opacity = self:convertToPercent(skin.eyebrows_opacity)
    }
  end)()
  skin.eyebrows_tx_id = nil
  skin.eyebrows_color = nil
  skin.eyebrows_opacity = nil
  skin.eyebrows_visibility = nil

  standard.overlays.eyeliner = needOverlay(skin.eyeliner_visibility) and {
    id = getStandardValuefromFramework("ov_eyeliners", skin.eyeliner_tx_id)?.id or 0,
    sheetGrid = sheetGrid(skin.eyeliner_palette_id, 15),
    tint0 = skin.eyeliner_color_primary,
    opacity = self:convertToPercent(skin.eyeliner_opacity)
  }
  skin.eyeliner_tx_id = nil
  skin.eyeliner_palette_id = nil
  skin.eyeliner_color_primary = nil
  skin.eyeliner_opacity = nil
  skin.eyeliner_visibility = nil

  standard.overlays.eyeshadow = needOverlay(skin.shadows_visibility) and {
    id = 0,
    sheetGrid = sheetGrid(skin.shadows_palette_id, 5),
    tint0 = skin.shadows_palette_color_primary,
    tint1 = skin.shadows_palette_color_secondary,
    tint2 = skin.shadows_palette_color_tertiary,
    opacity = self:convertToPercent(skin.shadows_opacity)
  }
  skin.shadows_palette_id = nil
  skin.shadows_palette_color_primary = nil
  skin.shadows_palette_color_secondary = nil
  skin.shadows_palette_color_tertiary = nil
  skin.shadows_opacity = nil
  skin.shadows_visibility = nil

  standard.overlays.freckles = needOverlay(skin.freckles_visibility) and {
    id = getStandardValuefromFramework("ov_freckles", skin.freckles_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.freckles_opacity)
  }
  skin.freckles_tx_id = nil
  skin.freckles_opacity = nil
  skin.freckles_visibility = nil

  standard.overlays.lipstick = needOverlay(skin.lipsticks_visibility) and {
    id = 0,
    sheetGrid = sheetGrid(skin.lipsticks_palette_id, 7),
    tint0 = skin.lipsticks_palette_color_primary,
    tint1 = skin.lipsticks_palette_color_secondary,
    tint2 = skin.lipsticks_palette_color_tertiary,
    opacity = self:convertToPercent(skin.lipsticks_opacity)
  }
  skin.lipsticks_palette_id = nil
  skin.lipsticks_palette_color_primary = nil
  skin.lipsticks_palette_color_secondary = nil
  skin.lipsticks_palette_color_tertiary = nil
  skin.lipsticks_opacity = nil
  skin.lipsticks_visibility = nil

  standard.overlays.moles = needOverlay(skin.moles_visibility) and {
    id = getStandardValuefromFramework("ov_moles", skin.moles_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.moles_opacity)
  }
  skin.moles_tx_id = nil
  skin.moles_opacity = nil
  skin.moles_visibility = nil

  standard.overlays.scar = needOverlay(skin.scars_visibility) and {
    id = getStandardValuefromFramework("ov_scars", skin.scars_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.scars_opacity)
  }
  skin.scars_tx_id = nil
  skin.scars_opacity = nil
  skin.scars_visibility = nil
  --the scars after the first are kept in `overlays`: one list, the first scar ahead
  local otherScars = skin.overlays and table.type(skin.overlays.scar) == "array" and table.extract(skin.overlays, "scar")
  if otherScars then
    standard.overlays.scar = { standard.overlays.scar }
    for i = 1, #otherScars do
      table.insert(standard.overlays.scar, otherScars[i])
    end
  end

  standard.overlays.spots = needOverlay(skin.spots_visibility) and {
    id = getStandardValuefromFramework("ov_spots", skin.spots_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.spots_opacity)
  }
  skin.spots_tx_id = nil
  skin.spots_opacity = nil
  skin.spots_visibility = nil

  standard.overlays.acne = needOverlay(skin.acne_visibility) and {
    id = getStandardValuefromFramework("ov_acne", skin.acne_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.acne_opacity)
  }
  skin.acne_tx_id = nil
  skin.acne_opacity = nil
  skin.acne_visibility = nil

  standard.overlays.grime = needOverlay(skin.grime_visibility) and {
    id = getStandardValuefromFramework("ov_grime", skin.grime_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.grime_opacity)
  }
  skin.grime_tx_id = nil
  skin.grime_opacity = nil
  skin.grime_visibility = nil

  standard.overlays.hair = needOverlay(skin.hair_visibility) and {
    id = getStandardValuefromFramework("ov_hair", skin.hair_tx_id)?.id or 0,
    tint0 = skin.hair_color_primary,
    opacity = self:convertToPercent(skin.hair_opacity)
  }
  skin.hair_tx_id = nil
  skin.hair_color_primary = nil
  skin.hair_opacity = nil
  skin.hair_visibility = nil

  standard.overlays.complex = needOverlay(skin.complex_visibility) and {
    id = getStandardValuefromFramework("ov_complex", skin.complex_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.complex_opacity)
  }
  skin.complex_tx_id = nil
  skin.complex_opacity = nil
  skin.complex_visibility = nil

  standard.overlays.disc = needOverlay(skin.disc_visibility) and {
    id = getStandardValuefromFramework("ov_disc", skin.disc_tx_id)?.id or 0,
    opacity = self:convertToPercent(skin.disc_opacity)
  }
  skin.disc_tx_id = nil
  skin.disc_opacity = nil
  skin.disc_visibility = nil

  standard.overlays.foundation = needOverlay(skin.foundation_visibility) and {
    id = getStandardValuefromFramework("ov_foundation", skin.foundation_tx_id)?.id or 0,
    tint0 = skin.foundation_palette_color_primary,
    tint1 = skin.foundation_palette_color_secondary,
    tint2 = skin.foundation_palette_color_tertiary,
    sheetGrid = sheetGrid(skin.foundation_palette_id, 5),
    opacity = self:convertToPercent(skin.foundation_opacity)
  }
  skin.foundation_tx_id = nil
  skin.foundation_palette_color_primary = nil
  skin.foundation_palette_color_secondary = nil
  skin.foundation_palette_color_tertiary = nil
  skin.foundation_palette_id = nil
  skin.foundation_opacity = nil
  skin.foundation_visibility = nil

  standard.overlays.masks = needOverlay(skin.paintedmasks_visibility) and {
    id = getStandardValuefromFramework("ov_paintedmasks", skin.paintedmasks_tx_id)?.id or 0,
    tint0 = skin.paintedmasks_palette_color_primary,
    tint1 = skin.paintedmasks_palette_color_secondary,
    tint2 = skin.paintedmasks_palette_color_tertiary,
    sheetGrid = skin.paintedmasks_palette_id,
    opacity = self:convertToPercent(skin.paintedmasks_opacity)
  }
  skin.paintedmasks_tx_id = nil
  skin.paintedmasks_palette_color_primary = nil
  skin.paintedmasks_palette_color_secondary = nil
  skin.paintedmasks_palette_color_tertiary = nil
  skin.paintedmasks_palette_id = nil
  skin.paintedmasks_opacity = nil
  skin.paintedmasks_visibility = nil

  --Clear unneccessary keys
  table.extract(skin, "FaceD")              --Same hash than EyeBrowW
  table.extract(skin, "FaceS")              --Same hash than EyeBrowH
  table.extract(skin, "albedo")             --Useless
  table.extract(skin, "beardstabble_tx_id") --Unused by VORP
  table.extract(skin, "blush_palette_id")   --Unused by VORP
  table.extract(skin, "shadows_tx_id")      --Unused by VORP
  table.extract(skin, "lipsticks_tx_id")    --Unused by VORP

  return standard
end

function jo.framework:revertSkinInternal(standard)
  local reverted = {}

  --VORP stores hashes: the index form (headIndex, bodiesIndex, skinTone, eyesIndex, teethIndex) is converted
  --when no hash is given. Only with a model: a partial update (one key) must not invent a head or a body
  local model = standard.model
  local headIndex = table.extract(standard, "headIndex")
  local bodiesIndex = table.extract(standard, "bodiesIndex")
  local skinTone = table.extract(standard, "skinTone")
  local eyesIndex = table.extract(standard, "eyesIndex")
  local teethIndex = table.extract(standard, "teethIndex")
  if model then
    if not standard.headHash and (headIndex or skinTone) then
      standard.headHash = joaat(jo.component.getHeadFromSkinTone(model, headIndex, skinTone))
    end
    if not standard.bodyUpperHash and (bodiesIndex or skinTone) then
      standard.bodyUpperHash = joaat(jo.component.getBodiesUpperFromSkinTone(model, bodiesIndex, skinTone))
    end
    if not standard.bodyLowerHash and (bodiesIndex or skinTone) then
      standard.bodyLowerHash = joaat(jo.component.getBodiesLowerFromSkinTone(model, bodiesIndex, skinTone))
    end
    if not standard.eyesHash and eyesIndex then
      standard.eyesHash = joaat(jo.component.getEyesFromIndex(model, eyesIndex))
    end
    if not standard.teethHash and teethIndex then
      standard.teethHash = joaat(jo.component.getTeethFromIndex(model, teethIndex))
    end
  end

  reverted.sex = table.extract(standard, "model")
  reverted.HeadType = table.extract(standard, "headHash")
  reverted.Torso = standard.bodyUpperHash
  reverted.BodyType = standard.bodyUpperHash
  standard.bodyUpperHash = nil
  reverted.Legs = standard.bodyLowerHash
  reverted.LegsType = standard.bodyLowerHash
  standard.bodyLowerHash = nil
  reverted.Eyes = table.extract(standard, "eyesHash")
  --vorp_character applies these as numbers (ApplyShopItemToPed): shop item names become their hash
  local function toHash(value)
    return type(value) == "string" and joaat(value) or value
  end
  reverted.Teeth = toHash(table.extract(standard, "teethHash"))
  reverted.Hair = toHash(self:extractComponentHashIfAlone(table.extract(standard, "hair")))
  reverted.Beard = toHash(self:extractComponentHashIfAlone(table.extract(standard, "beards_complete")))
  reverted.Body = table.extract(standard, "bodyType")
  reverted.Waist = table.extract(standard, "bodyWeight")
  reverted.Scale = table.extract(standard, "bodyScale")

  reverted.ArmsS = table.extract(standard.expressions, "arms")
  reverted.CalvesS = table.extract(standard.expressions, "calves")
  reverted.CheekBonesD = table.extract(standard.expressions, "cheekbonesDepth")
  reverted.CheekBonesH = table.extract(standard.expressions, "cheekbonesHeight")
  reverted.CheekBonesW = table.extract(standard.expressions, "cheekbonesWidth")
  reverted.ChestS = table.extract(standard.expressions, "chest")
  reverted.ChinD = table.extract(standard.expressions, "chinDepth")
  reverted.ChinH = table.extract(standard.expressions, "chinHeight")
  reverted.ChinW = table.extract(standard.expressions, "chinWidth")
  reverted.EarsD = table.extract(standard.expressions, "earlobes")
  reverted.EarsA = table.extract(standard.expressions, "earsAngle")
  reverted.earsDepth = table.extract(standard.expressions, "earsDepth")
  reverted.EarsH = table.extract(standard.expressions, "earsHeight")
  reverted.EarsW = table.extract(standard.expressions, "earsWidth")
  reverted.EyeBrowD = table.extract(standard.expressions, "eyebrowDepth")
  reverted.EyeBrowH = table.extract(standard.expressions, "eyebrowHeight")
  reverted.EyeBrowW = table.extract(standard.expressions, "eyebrowWidth")
  reverted.EyeLidH = table.extract(standard.expressions, "eyelidHeight")
  reverted.EyeLidL = table.extract(standard.expressions, "eyelidLeft")
  reverted.EyeLidR = table.extract(standard.expressions, "eyelidRight")
  reverted.EyeLidW = table.extract(standard.expressions, "eyelidWidth")
  reverted.EyeAng = table.extract(standard.expressions, "eyesAngle")
  reverted.EyeD = table.extract(standard.expressions, "eyesDepth")
  reverted.EyeDis = table.extract(standard.expressions, "eyesDistance")
  reverted.EyeH = table.extract(standard.expressions, "eyesHeight")
  reverted.FaceW = table.extract(standard.expressions, "faceWidth")
  reverted.HeadSize = table.extract(standard.expressions, "headWidth")
  reverted.HipsS = table.extract(standard.expressions, "hip")
  reverted.JawD = table.extract(standard.expressions, "jawDepth")
  reverted.JawH = table.extract(standard.expressions, "jawHeight")
  reverted.JawW = table.extract(standard.expressions, "jawWidth")
  reverted.jawY = table.extract(standard.expressions, "jawY")
  reverted.LLiphD = table.extract(standard.expressions, "lowerLipDepth")
  reverted.LLiphH = table.extract(standard.expressions, "lowerLipHeight")
  reverted.LLiphW = table.extract(standard.expressions, "lowerLipWidth")
  reverted.MouthCLD = table.extract(standard.expressions, "mouthConerLeftDepth")
  reverted.MouthCLH = table.extract(standard.expressions, "mouthConerLeftHeight")
  reverted.MouthCLLD = table.extract(standard.expressions, "mouthConerLeftLipsDistance")
  reverted.MouthCLW = table.extract(standard.expressions, "mouthConerLeftWidth")
  reverted.MouthCRD = table.extract(standard.expressions, "mouthConerRightHeight")
  reverted.MouthCRH = table.extract(standard.expressions, "mouthConerRightWidth")
  reverted.MouthCRLD = table.extract(standard.expressions, "mouthConerRightDepth")
  reverted.MouthCRW = table.extract(standard.expressions, "mouthConerRightLipsDistance")
  reverted.MouthD = table.extract(standard.expressions, "mouthDepth")
  reverted.MouthW = table.extract(standard.expressions, "mouthWidth")
  reverted.MouthX = table.extract(standard.expressions, "mouthX")
  reverted.MouthY = table.extract(standard.expressions, "mouthY")
  reverted.NeckD = table.extract(standard.expressions, "neckDepth")
  reverted.NeckW = table.extract(standard.expressions, "neckWidth")
  reverted.NoseAng = table.extract(standard.expressions, "noseAngle")
  reverted.NoseC = table.extract(standard.expressions, "noseCurvature")
  reverted.NoseH = table.extract(standard.expressions, "noseHeight")
  reverted.NoseS = table.extract(standard.expressions, "noseSize")
  reverted.NoseW = table.extract(standard.expressions, "noseWidth")
  reverted.NoseDis = table.extract(standard.expressions, "nostrilsDistance")
  reverted.ShouldersM = table.extract(standard.expressions, "shoulderBlades")
  reverted.ShouldersS = table.extract(standard.expressions, "shoulders")
  reverted.ShouldersT = table.extract(standard.expressions, "shoulderThickness")
  reverted.LegsS = table.extract(standard.expressions, "thighs")
  reverted.ULiphD = table.extract(standard.expressions, "upperLipDepth")
  reverted.ULiphH = table.extract(standard.expressions, "upperLipHeight")
  reverted.ULiphW = table.extract(standard.expressions, "upperLipWidth")
  reverted.WaistW = table.extract(standard.expressions, "waist")

  if standard.overlays.ageing then
    local _, tx_id = getFrameworkValueFromStandard("ov_ageing", standard.overlays.ageing)
    if tx_id then
      reverted.ageing_visibility = 1
      reverted.ageing_tx_id = tx_id
      reverted.ageing_opacity = standard.overlays.ageing.opacity
      standard.overlays.ageing.id = nil
      standard.overlays.ageing.opacity = nil
    end
  end
  if standard.overlays.beard then
    reverted.beardstabble_visibility = 1
    reverted.beardstabble_color_primary = standard.overlays.beard.tint0
    reverted.beardstabble_opacity = standard.overlays.beard.opacity
    standard.overlays.beard.tint0 = nil
    standard.overlays.beard.opacity = nil
    standard.overlays.beard.id = nil
  end
  if standard.overlays.blush then
    local _, tx_id = getFrameworkValueFromStandard("ov_blush", standard.overlays.blush)
    if tx_id then
      reverted.blush_visibility = 1
      reverted.blush_tx_id = tx_id
      reverted.blush_palette_color_primary = standard.overlays.blush.tint0
      reverted.blush_opacity = standard.overlays.blush.opacity
      standard.overlays.blush.id = nil
      standard.overlays.blush.tint0 = nil
      standard.overlays.blush.opacity = nil
    end
  end
  if standard.overlays.eyebrow then
    local _, tx_id = getFrameworkValueFromStandard("ov_eyebrows", standard.overlays.eyebrow)
    if tx_id then
      reverted.eyebrows_visibility = 1
      reverted.eyebrows_tx_id = tx_id
      reverted.eyebrows_color = standard.overlays.eyebrow.tint0
      reverted.eyebrows_opacity = standard.overlays.eyebrow.opacity
      standard.overlays.eyebrow.id = nil
      standard.overlays.eyebrow.sexe = nil
      standard.overlays.eyebrow.tint0 = nil
      standard.overlays.eyebrow.opacity = nil
    end
  end
  if standard.overlays.eyeliner then
    local _, tx_id = getFrameworkValueFromStandard("ov_eyeliners", standard.overlays.eyeliner)
    if tx_id then
      reverted.eyeliner_visibility = 1
      reverted.eyeliner_tx_id = tx_id
      reverted.eyeliner_palette_id = standard.overlays.eyeliner.sheetGrid
      reverted.eyeliner_color_primary = standard.overlays.eyeliner.tint0
      reverted.eyeliner_opacity = standard.overlays.eyeliner.opacity
      standard.overlays.eyeliner.id = nil
      standard.overlays.eyeliner.sheetGrid = nil
      standard.overlays.eyeliner.tint0 = nil
      standard.overlays.eyeliner.opacity = nil
    end
  end
  if standard.overlays.eyeshadow then
    local _, tx_id = getFrameworkValueFromStandard("ov_shadows", standard.overlays.eyeshadow)
    if tx_id then
      reverted.shadows_visibility = 1
      reverted.shadows_tx_id = tx_id
      reverted.shadows_palette_id = standard.overlays.eyeshadow.sheetGrid
      reverted.shadows_palette_color_primary = standard.overlays.eyeshadow.tint0
      reverted.shadows_palette_color_secondary = standard.overlays.eyeshadow.tint1
      reverted.shadows_palette_color_tertiary = standard.overlays.eyeshadow.tint2
      reverted.shadows_opacity = standard.overlays.eyeshadow.opacity
      standard.overlays.eyeshadow.id = nil
      standard.overlays.eyeshadow.sheetGrid = nil
      standard.overlays.eyeshadow.tint0 = nil
      standard.overlays.eyeshadow.tint1 = nil
      standard.overlays.eyeshadow.tint2 = nil
      standard.overlays.eyeshadow.opacity = nil
    end
  end
  if standard.overlays.freckles then
    local _, tx_id = getFrameworkValueFromStandard("ov_freckles", standard.overlays.freckles)
    if tx_id then
      reverted.freckles_visibility = 1
      reverted.freckles_tx_id = tx_id
      reverted.freckles_opacity = standard.overlays.freckles.opacity
      standard.overlays.freckles.id = nil
      standard.overlays.freckles.opacity = nil
    end
  end
  if standard.overlays.lipstick then
    local _, tx_id = getFrameworkValueFromStandard("ov_lipsticks", standard.overlays.lipstick)
    if tx_id then
      reverted.lipsticks_visibility = 1
      reverted.lipsticks_tx_id = tx_id
      reverted.lipsticks_palette_id = standard.overlays.lipstick.sheetGrid
      reverted.lipsticks_palette_color_primary = standard.overlays.lipstick.tint0
      reverted.lipsticks_palette_color_secondary = standard.overlays.lipstick.tint1
      reverted.lipsticks_palette_color_tertiary = standard.overlays.lipstick.tint2
      reverted.lipsticks_opacity = standard.overlays.lipstick.opacity
      standard.overlays.lipstick.id = nil
      standard.overlays.lipstick.sheetGrid = nil
      standard.overlays.lipstick.tint0 = nil
      standard.overlays.lipstick.tint1 = nil
      standard.overlays.lipstick.tint2 = nil
      standard.overlays.lipstick.opacity = nil
    end
  end
  if standard.overlays.moles then
    local _, tx_id = getFrameworkValueFromStandard("ov_moles", standard.overlays.moles)
    if tx_id then
      reverted.moles_visibility = 1
      reverted.moles_tx_id = tx_id
      reverted.moles_opacity = standard.overlays.moles.opacity
      standard.overlays.moles.id = nil
      standard.overlays.moles.opacity = nil
    end
  end
  if standard.overlays.scar then
    --VORP holds one scar: the first of a list goes in its keys, the others stay in `overlays`
    local scars = standard.overlays.scar
    local isList = table.type(scars) == "array"
    local scar = isList and scars[1] or scars
    local _, tx_id = getFrameworkValueFromStandard("ov_scars", scar)
    if tx_id then
      reverted.scars_visibility = 1
      reverted.scars_tx_id = tx_id
      reverted.scars_opacity = scar.opacity
      if isList then
        table.remove(scars, 1)
      else
        scar.id = nil
        scar.opacity = nil
      end
    end
  end
  if standard.overlays.spots then
    local _, tx_id = getFrameworkValueFromStandard("ov_spots", standard.overlays.spots)
    if tx_id then
      reverted.spots_visibility = 1
      reverted.spots_tx_id = tx_id
      reverted.spots_opacity = standard.overlays.spots.opacity
      standard.overlays.spots.id = nil
      standard.overlays.spots.opacity = nil
    end
  end
  if standard.overlays.acne then
    local _, tx_id = getFrameworkValueFromStandard("ov_acne", standard.overlays.acne)
    if tx_id then
      reverted.acne_visibility = 1
      reverted.acne_tx_id = tx_id
      reverted.acne_opacity = standard.overlays.acne.opacity
      standard.overlays.acne.id = nil
      standard.overlays.acne.opacity = nil
    end
  end
  if standard.overlays.grime then
    local _, tx_id = getFrameworkValueFromStandard("ov_grime", standard.overlays.grime)
    if tx_id then
      reverted.grime_visibility = 1
      reverted.grime_tx_id = tx_id
      reverted.grime_opacity = standard.overlays.grime.opacity
      standard.overlays.grime.id = nil
      standard.overlays.grime.opacity = nil
    end
  end
  if standard.overlays.hair then
    local _, tx_id = getFrameworkValueFromStandard("ov_hair", standard.overlays.hair)
    if tx_id then
      reverted.hair_visibility = 1
      reverted.hair_tx_id = tx_id
      reverted.hair_color_primary = standard.overlays.hair.tint0
      reverted.hair_opacity = standard.overlays.hair.opacity
      standard.overlays.hair.id = nil
      standard.overlays.hair.tint0 = nil
      standard.overlays.hair.opacity = nil
    end
  end
  if standard.overlays.complex then
    local _, tx_id = getFrameworkValueFromStandard("ov_complex", standard.overlays.complex)
    if tx_id then
      reverted.complex_visibility = 1
      reverted.complex_tx_id = tx_id
      reverted.complex_opacity = standard.overlays.complex.opacity
      standard.overlays.complex.id = nil
      standard.overlays.complex.opacity = nil
    end
  end
  if standard.overlays.disc then
    local _, tx_id = getFrameworkValueFromStandard("ov_disc", standard.overlays.disc)
    if tx_id then
      reverted.disc_visibility = 1
      reverted.disc_tx_id = tx_id
      reverted.disc_opacity = standard.overlays.disc.opacity
      standard.overlays.disc.id = nil
      standard.overlays.disc.opacity = nil
    end
  end
  if standard.overlays.foundation then
    local _, tx_id = getFrameworkValueFromStandard("ov_foundation", standard.overlays.foundation)
    if tx_id then
      reverted.foundation_visibility = 1
      reverted.foundation_tx_id = tx_id
      reverted.foundation_palette_color_primary = standard.overlays.foundation.tint0
      reverted.foundation_palette_color_secondary = standard.overlays.foundation.tint1
      reverted.foundation_palette_color_tertiary = standard.overlays.foundation.tint2
      reverted.foundation_palette_id = standard.overlays.foundation.sheetGrid
      reverted.foundation_opacity = standard.overlays.foundation.opacity
      standard.overlays.foundation.id = nil
      standard.overlays.foundation.tint0 = nil
      standard.overlays.foundation.tint1 = nil
      standard.overlays.foundation.tint2 = nil
      standard.overlays.foundation.sheetGrid = nil
      standard.overlays.foundation.opacity = nil
    end
  end

  reverted.overlays = standard.overlays

  return reverted
end

function jo.framework:standardizeClothesInternal(clothes)
  local standard = {
    accessories = table.extract(clothes, "Accessories"),
    armor = table.extract(clothes, "Armor"),
    badges = table.extract(clothes, "Badge"),
    beards_complete = table.extract(clothes, "Beard"),
    belts = table.extract(clothes, "Belt"),
    boots = table.extract(clothes, "Boots"),
    hair_accessories = table.extract(clothes, "Bow"),
    jewelry_bracelets = table.extract(clothes, "Bracelet"),
    chaps = table.extract(clothes, "Chap"),
    belt_buckles = table.extract(clothes, "Buckle"),
    cloaks = table.extract(clothes, "Cloak"),
    coats = table.extract(clothes, "Coat"),
    coats_closed = table.extract(clothes, "CoatClosed"),
    dresses = table.extract(clothes, "Dress"),
    eyewear = table.extract(clothes, "EyeWear"),
    gauntlets = table.extract(clothes, "Gauntlets"),
    gloves = table.extract(clothes, "Glove"),
    gunbelts = table.extract(clothes, "Gunbelt"),
    gunbelt_accs = table.extract(clothes, "GunbeltAccs"),
    hair = table.extract(clothes, "Hair"),
    hats = table.extract(clothes, "Hat"),
    holsters_left = table.extract(clothes, "Holster"),
    loadouts = table.extract(clothes, "Loadouts"),
    masks = table.extract(clothes, "Mask"),
    neckties = table.extract(clothes, "NeckTies"),
    neckwear = table.extract(clothes, "NeckWear"),
    pants = table.extract(clothes, "Pant"),
    ponchos = table.extract(clothes, "Poncho"),
    jewelry_rings_left = table.extract(clothes, "RingLh"),
    jewelry_rings_right = table.extract(clothes, "RingRh"),
    satchels = table.extract(clothes, "Satchels"),
    shirts_full = table.extract(clothes, "Shirt"),
    skirts = table.extract(clothes, "Skirt"),
    spats = table.extract(clothes, "Spats"),
    boot_accessories = table.extract(clothes, "Spurs"),
    suspenders = table.extract(clothes, "Suspender"),
    teeth = table.extract(clothes, "Teeth"),
    vests = table.extract(clothes, "Vest"),
  }
  return standard
end

function jo.framework:revertClothesInternal(standard)
  local reverted = {
    Accessories = table.extract(standard, "accessories"),
    Armor = table.extract(standard, "armor"),
    Badge = table.extract(standard, "badges"),
    Beard = table.extract(standard, "beards_complete"),
    Belt = table.extract(standard, "belts"),
    Boots = table.extract(standard, "boots"),
    Bow = table.extract(standard, "hair_accessories"),
    Bracelet = table.extract(standard, "jewelry_bracelets"),
    Buckle = table.extract(standard, "belt_buckles"),
    Chap = table.extract(standard, "chaps"),
    Cloak = table.extract(standard, "cloaks"),
    Coat = table.extract(standard, "coats"),
    CoatClosed = table.extract(standard, "coats_closed"),
    Dress = table.extract(standard, "dresses"),
    EyeWear = table.extract(standard, "eyewear"),
    Gauntlets = table.extract(standard, "gauntlets"),
    Glove = table.extract(standard, "gloves"),
    Gunbelt = table.extract(standard, "gunbelts"),
    GunbeltAccs = table.extract(standard, "gunbelt_accs"),
    Hair = table.extract(standard, "hair"),
    Hat = table.extract(standard, "hats"),
    Holster = table.extract(standard, "holsters_left"),
    Loadouts = table.extract(standard, "loadouts"),
    Mask = table.extract(standard, "masks"),
    NeckTies = table.extract(standard, "neckties"),
    NeckWear = table.extract(standard, "neckwear"),
    Pant = table.extract(standard, "pants"),
    Poncho = table.extract(standard, "ponchos"),
    RingLh = table.extract(standard, "jewelry_rings_left"),
    RingRh = table.extract(standard, "jewelry_rings_right"),
    Satchels = table.extract(standard, "satchels"),
    Shirt = table.extract(standard, "shirts_full"),
    Skirt = table.extract(standard, "skirts"),
    Spats = table.extract(standard, "spats"),
    Spurs = table.extract(standard, "boot_accessories"),
    Suspender = table.extract(standard, "suspenders"),
    Teeth = table.extract(standard, "teeth"),
    Vest = table.extract(standard, "vests")
  }
  return reverted
end

-------------
-- EXTENDED COMPONENTS
-------------
--`compPlayer` holds one integer per category and `compTints` is keyed by the component
--hash: hash-less components and wearable states have no place there

local extraComponentsColumn = "jo_compExtra"

--the `skinPlayer` keys holding a component, so the only ones that can be a table.
--`Torso`/`BodyType` and `Legs`/`LegsType` name the same component: vorp reads either one.
local skinComponents = {
  "Hair",
  "Beard",
  "Eyes",
  "HeadType",
  "BodyType",
  "Torso",
  "LegsType",
  "Legs",
  "beards_chin",
  "beards_chops",
  "beards_mustache",
  "beards",
  "hair_bonnet",
}

---`vorp_character` writes `compPlayer` and `skinPlayer` from its own menus: an entry that no
---longer matches them describes a component the player took off
local function isExtraUpToDate(data, current)
  if type(data) ~= "table" then return false end
  if type(current) == "table" then current = current.hash end

  return GetHashFromString(data.hash) == GetHashFromString(current)
end

--a hash-less component is defined by these
local extraClothesKeys = { "drawable", "albedo", "normal", "material", "palette", "tint0", "tint1", "tint2" }

---What `compPlayer` and `compTints` cannot hold: the wearable state, and the definition of a
---hash-less component. With a hash, `compTints` stays authoritative for the tint
local function extractClothesComponent(value, hash)
  local extra = {
    --legacy: the wearable state used to be written under the `state` key
    wearableState = GetValue(value.wearableState, value.state)
  }

  if hash == 0 then
    for i = 1, #extraClothesKeys do
      extra[extraClothesKeys[i]] = value[extraClothesKeys[i]]
    end
  end

  if table.count(extra) == 0 then return nil end
  extra.hash = hash

  return extra
end

---Flatten the component tables held by a skin: `skinPlayer` only stores integers.
---`dropStale` clears the entries whose key now holds a plain hash
local function extractSkinComponents(skin, extraSkin, dropStale)
  local changed = false

  for i = 1, #skinComponents do
    local key = skinComponents[i]
    local value = skin[key]
    if value ~= nil then
      if type(value) == "table" then
        changed = true
        skin[key] = GetHashFromString(value.hash)
        extraSkin[key] = table.copy(value)
        extraSkin[key].hash = skin[key]
      elseif dropStale and extraSkin[key] ~= nil then
        changed = true
        extraSkin[key] = nil
      end
    end
  end

  return changed
end

local function getExtraComponents(charid)
  local extra = UnJson(MySQL.scalar.await(("SELECT `%s` FROM characters WHERE charidentifier = ?"):format(extraComponentsColumn), { charid }))
  extra.clothes = extra.clothes or {}
  extra.skin = extra.skin or {}

  return extra
end

--awaited: `updateUserSkinInternal` writes the teeth through the clothes, then reads back
local function setExtraComponents(charid, extra)
  MySQL.update.await(("UPDATE characters SET `%s` = ? WHERE charidentifier = ?"):format(extraComponentsColumn),
    { json.encode(extra), charid })
end

---Build the clothes table from the raw `compPlayer`, `compTints` and extended values
local function buildClothes(clothes, compTints, extra)
  clothes = UnJson(clothes) or {}
  compTints = UnJson(compTints) or {}

  for category, data in pairs(compTints) do
    for hash, data2 in pairs(data) do
      if tonumber(clothes[category]) == tonumber(hash) then
        clothes[category] = {
          hash = clothes[category]
        }
        table.merge(clothes[category], data2)
        --legacy: the wearable state used to be written under the `state` key
        if clothes[category].state and not clothes[category].wearableState then
          clothes[category].wearableState = clothes[category].state
        end
      end
    end
  end

  --hash-less components and wearable states: the dedicated column wins
  for category, data in pairs(extra) do
    if isExtraUpToDate(data, clothes[category]) then
      if type(clothes[category]) ~= "table" then
        clothes[category] = { hash = GetHashFromString(clothes[category]) }
      end
      table.merge(clothes[category], data)
    end
  end

  return clothes
end

---Build the skin table from the raw `skinPlayer` and extended values
local function buildSkin(skin, extra)
  skin = UnJson(skin)

  --hash-less components and wearable states: the dedicated column is their only home
  for key, data in pairs(extra) do
    if isExtraUpToDate(data, skin[key]) then
      if type(skin[key]) ~= "table" then
        skin[key] = { hash = GetHashFromString(skin[key]) }
      end
      table.merge(skin[key], data)
    end
  end

  return skin
end

function jo.framework:getUserClothesInternal(source)
  local user = self.UserClass:get(source)
  --`data` is the used character: nil on the multicharacter screen
  if not user or not user.data then return {} end

  local extra = getExtraComponents(user.data.charIdentifier)

  return buildClothes(user.data.comps, user.data.compTints, extra.clothes)
end

function jo.framework:updateUserClothesInternal(source, clothes, overwrite)
  local newClothes = {}
  if overwrite then
    newClothes = self:getUserClothes(source)
    newClothes.bodies_upper = nil
    newClothes.bodies_lower = nil
    --the teeth are bought at the hairdresser: an outfit does not replace them
    newClothes.teeth = nil
    for _, data in pairs(newClothes) do
      data.hash = 0
    end
    newClothes = self:revertClothes(newClothes)
  end
  for category, value in pairs(clothes) do
    newClothes[category] = table.copy(value)
    if type(value) == "table" then
      --`comp` has to stay an integer: 0xD3A7B003ED343FD9 rejects tables since mr-947
      newClothes[category].comp = GetHashFromString(value?.hash)
    end
  end
  local user = self.UserClass:get(source)
  if not user or not user.data then return end
  local tints = overwrite and {} or UnJson(user.data.compTints)
  local extra = getExtraComponents(user.data.charIdentifier)
  if overwrite then extra.clothes = {} end
  for category, value in pairs(clothes) do
    if type(value) ~= "table" then
      --a plain hash carries nothing to extend, and the previous entry would be merged on top
      extra.clothes[category] = nil
    else
      local hash = GetHashFromString(value?.hash)
      extra.clothes[category] = extractClothesComponent(value, hash)

      if hash ~= 0 then
        local tint = {}
        if value.palette and value.palette ~= 0 then
          tint.tint0 = GetValue(value.tint0, 0)
          tint.tint1 = GetValue(value.tint1, 0)
          tint.tint2 = GetValue(value.tint2, 0)
          tint.palette = GetValue(value.palette, 0)
        end
        tints[category] = { [hash] = tint }
      end
    end
  end
  for _, value in pairs(tints) do
    if table.count(value) == 0 then
      value = nil
    end
  end

  TriggerClientEvent("vorpcharacter:updateCache", source, nil, newClothes)
  user.data.updateCompTints(json.encode(tints))
  setExtraComponents(user.data.charIdentifier, extra)
end

function jo.framework:getUserSkinInternal(source)
  local user = self.UserClass:get(source)
  if not user or not user.data then return {} end

  local extra = getExtraComponents(user.data.charIdentifier)

  return buildSkin(user.data.skin, extra.skin)
end

function jo.framework:updateUserSkinInternal(source, skin, overwrite)
  for cat, data in pairs(skin) do
    if cat == "Teeth" then
      self:updateUserClothesInternal(source, { Teeth = { hash = self:extractComponentHashIfAlone(data) } })
      skin[cat] = nil
    end
  end

  local user = self.UserClass:get(source)
  if user and user.data then
    local extra = getExtraComponents(user.data.charIdentifier)
    if overwrite then extra.skin = {} end
    --most skin updates carry no component at all: do not write the column for nothing
    if extractSkinComponents(skin, extra.skin, true) or overwrite then
      setExtraComponents(user.data.charIdentifier, extra)
    end
  end

  if overwrite then
    TriggerClientEvent("vorpcharacter:updateCache", source, skin)
  else
    TriggerClientEvent("vorpcharacter:savenew", source, false, skin)
  end
end

-------------
-- JO_LIBS ONLY
-------------
if jo.resourceName == "jo_libs" then
  MySQL.ready(function()
    jo.database.addColumn("characters", extraComponentsColumn, "LONGTEXT NULL DEFAULT NULL")
  end)

  --Move the table-shaped entries of `compPlayer` and `skinPlayer` into the extended column:
  --they make 0xD3A7B003ED343FD9 fail since mr-947. Idempotent, but rewrites `characters`,
  --so it is left to the server owner instead of running on its own
  RegisterCommand("jo_migrate_components", function(source)
    if source > 0 then return print("This command can only be run from the server console.") end
    if #GetPlayers() > 0 then return print("This command can only be run when no players are connected.") end

    local skinFilters = {}
    for i = 1, #skinComponents do
      skinFilters[i] = ([[skinPlayer LIKE '%%"%s":{%%']]):format(skinComponents[i])
    end

    local rows = MySQL.query.await(([[
      SELECT charidentifier, compPlayer, skinPlayer, `%s` AS extra FROM characters
      WHERE compPlayer LIKE '%%{%%{%%' OR %s
    ]]):format(extraComponentsColumn, table.concat(skinFilters, " OR ")), {}) or {}

    ---Returns the values to write back, nil when the row is already converted
    local function convertRow(row)
      local comps = UnJson(row.compPlayer)
      local skin = UnJson(row.skinPlayer)
      --the command can run on a character already holding extended data: keep it
      local extra = UnJson(row.extra)
      extra.clothes = extra.clothes or {}
      extra.skin = extra.skin or {}
      local dirty = false

      for category, value in pairs(comps) do
        if type(value) == "table" then
          dirty = true
          comps[category] = GetHashFromString(value.hash)
          extra.clothes[category] = extractClothesComponent(value, comps[category])
        end
      end

      dirty = extractSkinComponents(skin, extra.skin) or dirty
      if not dirty then return nil end

      return { json.encode(comps), json.encode(skin), json.encode(extra), row.charidentifier }
    end

    local migrated = 0
    local failed = 0

    for i = 1, #rows do
      local row = rows[i]
      --one malformed row must not leave the others in the legacy format
      local success, values = pcall(convertRow, row)

      if not success then
        failed = failed + 1
        eprint(("jo_migrate_components -> character %s skipped: %s"):format(row.charidentifier, values))
      elseif values then
        MySQL.update.await(("UPDATE characters SET compPlayer = ?, skinPlayer = ?, `%s` = ? WHERE charidentifier = ?"):format(extraComponentsColumn), values)
        migrated = migrated + 1
      end
    end

    gprint(("%d character(s) migrated from the legacy format, %d skipped"):format(migrated, failed))
  end, true)

  ---Read a character appearance straight from the database, bypassing the user object.
  ---Returns nil when the character does not belong to `identifier`
  local function getCharacterAppearanceFromDatabase(charid, identifier)
    local row = MySQL.single.await([[
    SELECT skinPlayer, compPlayer, compTints FROM characters WHERE charidentifier = ? AND identifier = ?
  ]], { charid, identifier })
    if not row then return nil, nil end

    local extra = getExtraComponents(charid)

    return buildSkin(row.skinPlayer, extra.skin),
        buildClothes(row.compPlayer, row.compTints, extra.clothes)
  end

  ---Preview a character on the multicharacter screen, where none is used yet.
  ---`charid` comes from the client, so it is checked against the player identifier
  RegisterNetEvent("jo_libs:server:vorp:applySkinAndClothes", function(charid, ped)
    local source = source
    charid = tonumber(charid)
    if not charid then return end

    local user = jo.framework.core.getUser(source)
    if not user then return end

    local skin, clothes = getCharacterAppearanceFromDatabase(charid, user.getIdentifier())
    if not skin then
      return eprint(("jo_libs:server:vorp:applySkinAndClothes -> character %s does not belong to source %s"):format(charid, source))
    end

    jo.framework:sendSkinAndClothes(source, ped, skin, clothes)
  end)
end
