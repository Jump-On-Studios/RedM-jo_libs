-------------
-- FRAMEWORK CLASS
-------------
local RSGCore = exports["rsg-core"]:GetCoreObject()

jo.framework.core = RSGCore

AddEventHandler("RSGCore:Server:UpdateObject", function()
  RSGCore = exports["rsg-core"]:GetCoreObject()
  jo.framework.core = RSGCore
end)

-------------
-- VARIABLES
-------------

local fromFrameworkToStandard = {
  skin_tone = { 1, 4, 3, 5, 2, 6 },
  heads = {
    mp_male = { [16] = 18, [17] = 21, [18] = 22, [19] = 25, [20] = 28 },
    mp_female = { [17] = 20, [18] = 22, [19] = 27, [20] = 28 }
  },
  bodies = { 2, 1, 3, 4, 5, 6 },
  --rsg-character stores the morphology and the waist as indexes of these metaped outfits (Data.Appearance)
  body_size = { -1241887289, 61606861, -369348190, -20262001, 32611963 },
  body_waist = {
    -2045421226, -1745814259, -325933489, -1065791927, -844699484, -1273449080, 927185840, 149872391, 399015098,
    -644349862, 1745919061, 1004225511, 1278600348, 502499352, -2093198664, -1837436619, 1736416063, 2040610690,
    -1173634986, -867801909, 1960266524,
  },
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
  ov_palette = {
    [1] = { standard = { palette = "metaped_tint_makeup", hash = 0x3F6E70FF } },
    [2] = { standard = { palette = "metaped_tint_skirt_clean", hash = 0x0105607B } },
    [3] = { standard = { palette = "metaped_tint_hat_worn", hash = 0x17CBCC83 } },
    [4] = { standard = { palette = "metaped_tint_swatch_002", hash = 0x29F81B2A } },
    [5] = { standard = { palette = "metaped_tint_hat_clean", hash = 0x3385C5DB } },
    [6] = { standard = { palette = "metaped_tint_swatch_003", hash = 0x37CD36D4 } },
    [7] = { standard = { palette = "metaped_tint_generic_clean", hash = 0x4101ED87 } },
    [8] = { standard = { palette = "metaped_tint_hat_weathered", hash = 0x63838A81 } },
    [9] = { standard = { palette = "metaped_tint_combined", hash = 0x6765BC15 } },
    [10] = { standard = { palette = "metaped_tint_horse_leather", hash = 0x8BA18876 } },
    [11] = { standard = { palette = "metaped_tint_animal", hash = 0x9AC34F34 } },
    [12] = { standard = { palette = "metaped_tint_swatch_001", hash = 0x9E4803A0 } },
    [13] = { standard = { palette = "metaped_tint_horse", hash = 0xA4041CEF } },
    [14] = { standard = { palette = "metaped_tint_eye", hash = 0xA4CFABD0 } },
    [15] = { standard = { palette = "metaped_tint_generic", hash = 0xAA65D8A3 } },
    [16] = { standard = { palette = "metaped_tint_generic_worn", hash = 0xB562025C } },
    [17] = { standard = { palette = "metaped_tint_skirt_weathered", hash = 0xB9E7F722 } },
    [18] = { standard = { palette = "metaped_tint_swatch_000", hash = 0xBBF43EF8 } },
    [19] = { standard = { palette = "metaped_tint_leather", hash = 0xD1476963 } },
    [20] = { standard = { palette = "metaped_tint_mpadv", hash = 0xD799E1C2 } },
    [21] = { standard = { palette = "metaped_tint_skirt_worn", hash = 0xDC6BC93B } },
    [22] = { standard = { palette = "metaped_tint_hair", hash = 0xDFB1F64C } },
    [23] = { standard = { palette = "metaped_tint_combined_leather", hash = 0xF509C745 } },
    [24] = { standard = { palette = "metaped_tint_generic_weathered", hash = 0xF93DB0C8 } },
    [25] = { standard = { palette = "metaped_tint_hat", hash = 0xFB71527B } },
  }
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
-------------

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

  local data = RSGCore.Functions.GetPlayer(self.source)
  if not data then
    return false, eprint("User doesn't exist. source:", self.source)
  end

  self.data = data
  return user
end

function jo.framework.UserClass:getMoney(moneyType)
  if moneyType == 0 then
    return self.data.Functions.GetMoney("cash")
  elseif moneyType == 1 then
    local gold = self.data.Functions.GetMoney("gold")
    if gold == nil then
      oprint("Gold is not supported by this RSG Core version")
      return 0
    end
    return gold
  elseif moneyType == 2 then
    oprint("Roll in not supported by your Framework")
    oprint("Please check jo_libs docs to edit jo.framework.UserClass:getMoney() function")
    return 0
  end
end

function jo.framework.UserClass:validateMoneyAmount(amount, moneyType)
  if moneyType ~= 1 then return true end
  if type(amount) ~= "number" then
    oprint("Gold amount must be a number")
    return false
  end
  if amount < 0 then
    oprint("Gold amount must not be negative")
    return false
  end
  if amount % 1 ~= 0 then
    oprint("Gold amount must be an integer")
    return false
  end
  if self.data.Functions.GetMoney("gold") == nil then
    oprint("Gold is not supported by this RSG Core version")
    return false
  end
  return true
end

function jo.framework.UserClass:removeMoney(amount, moneyType)
  if moneyType == 0 then
    return self.data.Functions.RemoveMoney("cash", amount)
  elseif moneyType == 1 then
    if not self:validateMoneyAmount(amount, moneyType) then return false end
    return self.data.Functions.RemoveMoney("gold", amount)
  elseif moneyType == 2 then
    oprint("The Roll was not removed - Roll in not supported by your Framework")
    oprint("Please check jo_libs docs to edit jo.framework.UserClass:removeMoney() function")
  end
  return false
end

function jo.framework.UserClass:addMoney(amount, moneyType)
  if moneyType == 0 then
    return self.data.Functions.AddMoney("cash", amount)
  elseif moneyType == 1 then
    if not self:validateMoneyAmount(amount, moneyType) then return false end
    return self.data.Functions.AddMoney("gold", amount)
  elseif moneyType == 2 then
    oprint("Roll in not supported by your Framework")
    oprint("Please check jo_libs docs to edit jo.framework.UserClass:addMoney() function")
  end
  return false
end

function jo.framework.UserClass:getIdentifiers()
  return {
    identifier = self.data.PlayerData.citizenid,
    charid = 0
  }
end

function jo.framework.UserClass:getJob()
  return self.data.PlayerData.job.name
end

---@return number jobGrade
function jo.framework.UserClass:getJobGrade()
  return self.data.PlayerData.job.grade.level
end

---@return boolean result of job and grade assignment
function jo.framework.UserClass:setJob(job, grade)
  return self.data.Functions.SetJob(job, grade)
end

function jo.framework.UserClass:getRPName()
  return ("%s %s"):format(self.data.PlayerData.charinfo.firstname, self.data.PlayerData.charinfo.lastname)
end

---@return table identity
function jo.framework.UserClass:getIdentity()
  local charinfo = self.data.PlayerData.charinfo or {}
  local gender = tonumber(charinfo.gender) -- 0: male, 1: female
  return {
    firstname = charinfo.firstname,
    lastname = charinfo.lastname,
    birthdate = charinfo.birthdate,
    gender = gender == 0 and "male" or gender == 1 and "female" or nil,
    nationality = charinfo.nationality,
  }
end


-------------
-- INVENTORY
-------------

function jo.framework:canUseItem(source, item, amount, meta, remove)
  local Player = self.UserClass:get(source)
  local itemData = Player.data.Functions.GetItemByName(item)
  if itemData and itemData.amount >= amount then
    if remove then
      Player.data.Functions.RemoveItem(item, amount)
    end
    return true
  end
end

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
      TriggerClientEvent("rsg-inventory:client:closeinv", source)
    end
  end)
end

function jo.framework:giveItem(source, item, quantity, meta)
  local Player = self.UserClass:get(source)
  return Player.data.Functions.AddItem(item, quantity, false, meta)
end

function jo.framework:createInventory(id, name, invConfig)
  inventoriesCreated[id] = {
    id = id,
    name = name,
    config = table.copy(invConfig),
    inventory = {}
  }
  -------------
  -- RSG Inventory is defined in g, not kg
  -------------
  if inventoriesCreated[id].config.maxWeight then
    inventoriesCreated[id].config.maxWeight *= 1000
  end
end

function jo.framework:openInventory(source, id)
  local config = inventoriesCreated[id].config

  TriggerClientEvent("jo_libs:client:openInventory", source, id, config)
  return
end

function jo.framework:addItemInInventory(source, invId, item, quantity, metadata, needWait)
  local waiter = promise.new()
  MySQL.scalar("SELECT items FROM stashitems WHERE stash = ?", { invId }, function(items)
    items = UnJson(items)
    if not items then items = {} end
    local slot = 1
    repeat
      local doesSlotAvailable = true
      for _, item in pairs(items) do
        if item.slot == slot then
          slot = slot + 1
          doesSlotAvailable = false
          break
        end
      end
      Wait(100)
    until doesSlotAvailable
    items[#items + 1] = {
      amount = 1,
      name = item,
      info = metadata,
      slot = slot
    }
    MySQL.insert("INSERT INTO stashitems (stash,items) VALUES (@stash,@items) ON DUPLICATE KEY UPDATE items = @items", {
      stash = invId,
      items = json.encode(items)
    }, function()
      waiter:resolve(true)
    end)
    if needWait then
      return Citizen.Await(waiter)
    end
  end)
end

function jo.framework:getItemsFromInventory(invId)
  local items = {}

  local invItems = MySQL.scalar.await("SELECT items FROM stashitems WHERE stash = ?", { invId })
  invItems = UnJson(invItems)
  for i = 1, #invItems do
    items[i] = {
      metadata = invItems[i].info,
      amount = invItems[i].amount,
      item = invItems[i].name
    }
  end
  return items
end

-------------
-- SKIN & CLOTHES
-------------

---A function to standardize the clothes data
---@param clothes table standard clothes data
---@return table clothes framework clothes data
function jo.framework:standardizeClothesInternal(clothes)
  local standard = {}

  standard.boot_accessories = table.extract(clothes, "boot_accessories")
  standard.pants = table.extract(clothes, "pants")
  standard.cloaks = table.extract(clothes, "cloaks")
  standard.hats = table.extract(clothes, "hats")
  standard.vests = table.extract(clothes, "vests")
  standard.chaps = table.extract(clothes, "chaps")
  standard.shirts_full = table.extract(clothes, "shirts_full")
  standard.badges = table.extract(clothes, "badges")
  standard.masks = table.extract(clothes, "masks")
  standard.spats = table.extract(clothes, "spats")
  standard.neckwear = table.extract(clothes, "neckwear")
  standard.boots = table.extract(clothes, "boots")
  standard.accessories = table.extract(clothes, "accessories")
  standard.jewelry_rings_right = table.extract(clothes, "jewelry_rings_right")
  standard.jewelry_rings_left = table.extract(clothes, "jewelry_rings_left")
  standard.jewelry_bracelets = table.extract(clothes, "jewelry_bracelets")
  standard.gauntlets = table.extract(clothes, "gauntlets")
  standard.neckties = table.extract(clothes, "neckties")
  standard.holsters_knife = table.extract(clothes, "holsters_knife")
  standard.talisman_holster = table.extract(clothes, "talisman_holster")
  standard.loadouts = table.extract(clothes, "loadouts")
  standard.suspenders = table.extract(clothes, "suspenders")
  standard.talisman_satchel = table.extract(clothes, "talisman_satchel")
  standard.satchels = table.extract(clothes, "satchels")
  standard.gunbelts = table.extract(clothes, "gunbelts")
  standard.belts = table.extract(clothes, "belts")
  standard.belt_buckles = table.extract(clothes, "belt_buckles")
  standard.holsters_left = table.extract(clothes, "holsters_left")
  standard.holsters_right = table.extract(clothes, "holsters_right")
  standard.talisman_wrist = table.extract(clothes, "talisman_wrist")
  standard.coats = table.extract(clothes, "coats")
  standard.coats_closed = table.extract(clothes, "coats_closed")
  standard.ponchos = table.extract(clothes, "ponchos")
  standard.eyewear = table.extract(clothes, "eyewear")
  standard.gloves = table.extract(clothes, "gloves")
  standard.holsters_crossdraw = table.extract(clothes, "holsters_crossdraw")
  standard.aprons = table.extract(clothes, "aprons")
  standard.skirts = table.extract(clothes, "skirts")
  standard.hair_accessories = table.extract(clothes, "hair_accessories")
  standard.dresses = table.extract(clothes, "dresses")
  standard.armor = table.extract(clothes, "armor")

  return standard
end

function jo.framework:revertClothesInternal(standard)
  local clothes = {}

  clothes.boot_accessories = table.extract(standard, "boot_accessories")
  clothes.pants = table.extract(standard, "pants")
  clothes.cloaks = table.extract(standard, "cloaks")
  clothes.hats = table.extract(standard, "hats")
  clothes.vests = table.extract(standard, "vests")
  clothes.chaps = table.extract(standard, "chaps")
  clothes.shirts_full = table.extract(standard, "shirts_full")
  clothes.badges = table.extract(standard, "badges")
  clothes.masks = table.extract(standard, "masks")
  clothes.spats = table.extract(standard, "spats")
  clothes.neckwear = table.extract(standard, "neckwear")
  clothes.boots = table.extract(standard, "boots")
  clothes.accessories = table.extract(standard, "accessories")
  clothes.jewelry_rings_right = table.extract(standard, "jewelry_rings_right")
  clothes.jewelry_rings_left = table.extract(standard, "jewelry_rings_left")
  clothes.jewelry_bracelets = table.extract(standard, "jewelry_bracelets")
  clothes.gauntlets = table.extract(standard, "gauntlets")
  clothes.neckties = table.extract(standard, "neckties")
  clothes.holsters_knife = table.extract(standard, "holsters_knife")
  clothes.talisman_holster = table.extract(standard, "talisman_holster")
  clothes.loadouts = table.extract(standard, "loadouts")
  clothes.suspenders = table.extract(standard, "suspenders")
  clothes.talisman_satchel = table.extract(standard, "talisman_satchel")
  clothes.satchels = table.extract(standard, "satchels")
  clothes.gunbelts = table.extract(standard, "gunbelts")
  clothes.belts = table.extract(standard, "belts")
  clothes.belt_buckles = table.extract(standard, "belt_buckles")
  clothes.holsters_left = table.extract(standard, "holsters_left")
  clothes.holsters_right = table.extract(standard, "holsters_right")
  clothes.talisman_wrist = table.extract(standard, "talisman_wrist")
  clothes.coats = table.extract(standard, "coats")
  clothes.coats_closed = table.extract(standard, "coats_closed")
  clothes.ponchos = table.extract(standard, "ponchos")
  clothes.eyewear = table.extract(standard, "eyewear")
  clothes.gloves = table.extract(standard, "gloves")
  clothes.holsters_crossdraw = table.extract(standard, "holsters_crossdraw")
  clothes.aprons = table.extract(standard, "aprons")
  clothes.skirts = table.extract(standard, "skirts")
  clothes.hair_accessories = table.extract(standard, "hair_accessories")
  clothes.dresses = table.extract(standard, "dresses")
  clothes.armor = table.extract(standard, "armor")

  -- RSG applies saved palettes directly to a native expecting a hash.
  for _, component in pairs(clothes) do
    if type(component) == "table" and type(component.palette) == "string" then
      component.palette = GetHashFromString(component.palette)
    end
  end

  return clothes
end

---A function to standardize the skin data
---@param skin table skin data with framework keys
---@return table skin skin data with standard keys
function jo.framework:standardizeSkinInternal(skin)
  local standard = {}

  local function decrease(value)
    return GetValue(value, 1) - 1
  end

  standard.model = table.extract(skin, "sex") == 2 and "mp_female" or "mp_male"
  standard.bodiesIndex = GetValue(fromFrameworkToStandard.bodies[skin.body_size], skin.body_size)
  standard.bodyType = fromFrameworkToStandard.body_size[skin.body_size]
  skin.body_size = nil
  standard.eyesIndex = table.extract(skin, "eyes_color")
  local head = GetValue(skin.head, 1)
  skin.head = nil
  standard.headIndex = GetValue(fromFrameworkToStandard.heads[standard.model][math.ceil(head / 6)], math.ceil(head / 6))
  standard.skinTone = fromFrameworkToStandard.skin_tone[table.extract(skin, "skin_tone")]
  --rsg-character teeth 1 is TEETH_000
  local teeth = table.extract(skin, "teeth")
  standard.teethHash = table.extract(skin, "teethHash") or (teeth and joaat(jo.component.getTeethFromIndex(standard.model, teeth - 1)))
  standard.hair = table.extract(skin, "hair")
  if standard.model == "mp_male" then
    standard.beards_complete = table.extract(skin, "beard")
  end
  standard.bodyScale = self:convertToPercent(table.extract(skin, "height"))
  standard.bodyWeight = GetValue(fromFrameworkToStandard.body_waist[skin.body_waist], skin.body_waist)
  skin.body_waist = nil

  --the keys follow the feature hashes of rsg-character (data/features.lua), not their names
  standard.expressions = {
    arms = table.extract(skin, "arms_size"),
    calves = table.extract(skin, "calves_size"),
    cheekbonesDepth = table.extract(skin, "cheekbones_depth"),
    cheekbonesHeight = table.extract(skin, "cheekbones_height"),
    cheekbonesWidth = table.extract(skin, "cheekbones_width"),
    chest = table.extract(skin, "chest_size"),
    chinDepth = table.extract(skin, "chin_depth"),
    chinHeight = table.extract(skin, "chin_height"),
    chinWidth = table.extract(skin, "chin_width"),
    earlobes = table.extract(skin, "ears_size"),
    earsAngle = table.extract(skin, "ears_angle"),
    earsDepth = table.extract(skin, "ears_depth"),
    earsHeight = table.extract(skin, "ears_height"),
    earsWidth = table.extract(skin, "ears_width"),
    eyebrowDepth = table.extract(skin, "eyebrow_depth"),
    eyebrowHeight = table.extract(skin, "eyebrow_height"),
    eyebrowWidth = table.extract(skin, "eyebrow_width"),
    eyelidHeight = table.extract(skin, "eyelid_height"),
    eyelidLeft = table.extract(skin, "eyelid_left"),
    eyelidRight = table.extract(skin, "eyelid_right"),
    eyelidWidth = table.extract(skin, "eyelid_width"),
    eyesAngle = table.extract(skin, "eyes_angle"),
    eyesDepth = table.extract(skin, "eyes_depth"),
    eyesDistance = table.extract(skin, "eyes_distance"),
    eyesHeight = table.extract(skin, "eyes_height"),
    faceWidth = table.extract(skin, "face_width"),
    headWidth = table.extract(skin, "head_width"),
    hip = table.extract(skin, "hips_size"),
    jawDepth = table.extract(skin, "jaw_depth"),
    jawHeight = table.extract(skin, "jaw_height"),
    jawWidth = table.extract(skin, "jaw_width"),
    jawY = table.extract(skin, "jawY"),
    lowerLipDepth = table.extract(skin, "lower_lip_depth"),
    lowerLipHeight = table.extract(skin, "lower_lip_height"),
    lowerLipWidth = table.extract(skin, "lower_lip_width"),
    mouthConerLeftDepth = table.extract(skin, "mouth_corner_left_depth"),
    mouthConerLeftHeight = table.extract(skin, "mouth_corner_left_height"),
    mouthConerLeftLipsDistance = table.extract(skin, "mouth_corner_left_lips_distance"),
    mouthConerLeftWidth = table.extract(skin, "mouth_corner_left_width"),
    mouthConerRightDepth = table.extract(skin, "mouth_corner_right_lips_distance"),
    mouthConerRightHeight = table.extract(skin, "mouth_corner_right_depth"),
    mouthConerRightLipsDistance = table.extract(skin, "mouth_corner_right_width"),
    mouthConerRightWidth = table.extract(skin, "mouth_corner_right_height"),
    mouthDepth = table.extract(skin, "mouth_depth"),
    mouthWidth = table.extract(skin, "mouth_width"),
    mouthX = table.extract(skin, "mouth_y_pos"),
    mouthY = table.extract(skin, "mouth_x_pos"),
    neckDepth = table.extract(skin, "neck_depth"),
    neckWidth = table.extract(skin, "neck_width"),
    noseAngle = table.extract(skin, "nose_angle"),
    noseCurvature = table.extract(skin, "nose_curvature"),
    noseHeight = table.extract(skin, "nose_height"),
    noseSize = table.extract(skin, "nose_size"),
    noseWidth = table.extract(skin, "nose_width"),
    nostrilsDistance = table.extract(skin, "nostrils_distance"),
    shoulderBlades = table.extract(skin, "back_muscle"),
    shoulders = table.extract(skin, "uppr_shoulder_size"),
    shoulderThickness = table.extract(skin, "back_shoulder_thickness"),
    thighs = table.extract(skin, "tight_size"),
    upperLipDepth = table.extract(skin, "upper_lip_depth"),
    upperLipHeight = table.extract(skin, "upper_lip_height"),
    upperLipWidth = table.extract(skin, "upper_lip_width"),
    waist = table.extract(skin, "waist_width"),
  }
  table.extract(skin, "face_depth")    --Same hash than eyebrow_width
  table.extract(skin, "forehead_size") --Same hash than eyebrow_height
  --rsg-character stores percents: 1 is 1 %, which convertToPercent would read as 100 %
  for key, value in pairs(standard.expressions) do
    standard.expressions[key] = tonumber(value) and tonumber(value) / 100
  end

  --rsg-character stores the opacities in percents too
  local function fromPercent(value)
    --a layer without opacity is not painted by rsg-character
    return tonumber(value) and tonumber(value) / 100 or 0
  end

  standard.overlays = {}
  standard.overlays.ageing = skin.ageing_t and {
    id = getStandardValuefromFramework("ov_ageing", skin.ageing_t)?.id or 0,
    opacity = fromPercent(skin.ageing_op)
  }
  skin.ageing_t = nil
  skin.ageing_op = nil

  standard.overlays.hair = skin.hair_t and {
    id = skin.hair_t,
    opacity = fromPercent(skin.hair_op)
  }
  skin.hair_t = nil
  skin.hair_op = nil

  standard.overlays.beard = skin.beardstabble_t and {
    id = skin.beardstabble_t,
    opacity = fromPercent(skin.beardstabble_op)
  }
  skin.beardstabble_t = nil
  skin.beardstabble_op = nil

  standard.overlays.blush = skin.blush_t and {
    id = getStandardValuefromFramework("ov_blush", skin.blush_t)?.id or 0,
    palette = getStandardValuefromFramework("ov_palette", skin.blush_id)?.palette or skin.blush_id,
    tint0 = skin.blush_c1,
    opacity = fromPercent(skin.blush_op)
  }
  skin.blush_t = nil
  skin.blush_id = nil
  skin.blush_c1 = nil
  skin.blush_op = nil

  standard.overlays.eyebrow = skin.eyebrows_t and (function()
    local standardEyebrow = getStandardValuefromFramework("ov_eyebrows", skin.eyebrows_t)
    return {
      id = standardEyebrow?.id or 0,
      sexe = standardEyebrow?.sexe or "m",
      palette = getStandardValuefromFramework("ov_palette", skin.eyebrows_id)?.palette or skin.eyebrows_id,
      tint0 = skin.eyebrows_c1,
      opacity = fromPercent(skin.eyebrows_op)
    }
  end)()
  skin.eyebrows_t = nil
  skin.eyebrows_id = nil
  skin.eyebrows_c1 = nil
  skin.eyebrows_op = nil

  standard.overlays.eyeliner = skin.eyeliners_t and {
    id = 0,
    sheetGrid = skin.eyeliners_t,
    palette = getStandardValuefromFramework("ov_palette", skin.eyeliners_id)?.palette or skin.eyeliners_id,
    tint0 = skin.eyeliners_c1,
    opacity = fromPercent(skin.eyeliners_op)
  }
  skin.eyeliners_t = nil
  skin.eyeliners_id = nil
  skin.eyeliners_c1 = nil
  skin.eyeliners_op = nil

  standard.overlays.eyeshadow = skin.shadows_t and {
    id = 0,
    sheetGrid = skin.shadows_t,
    palette = getStandardValuefromFramework("ov_palette", skin.shadows_id)?.palette or skin.shadows_id,
    tint0 = skin.shadows_c1,
    tint1 = skin.shadows_c2,
    tint2 = skin.shadows_c3,
    opacity = fromPercent(skin.shadows_op)
  }
  skin.shadows_t = nil
  skin.shadows_id = nil
  skin.shadows_c1 = nil
  skin.shadows_c2 = nil
  skin.shadows_c3 = nil
  skin.shadows_op = nil

  standard.overlays.freckles = skin.freckles_t and {
    id = getStandardValuefromFramework("ov_freckles", skin.freckles_t)?.id or 0,
    opacity = fromPercent(skin.freckles_op)
  }
  skin.freckles_t = nil
  skin.freckles_op = nil

  standard.overlays.lipstick = skin.lipsticks_t and {
    id = 0,
    sheetGrid = skin.lipsticks_t,
    palette = getStandardValuefromFramework("ov_palette", skin.lipsticks_id)?.palette or skin.lipsticks_id,
    tint0 = skin.lipsticks_c1,
    tint1 = skin.lipsticks_c2,
    tint2 = skin.lipsticks_c3,
    opacity = fromPercent(skin.lipsticks_op)
  }
  skin.lipsticks_t = nil
  skin.lipsticks_id = nil
  skin.lipsticks_c1 = nil
  skin.lipsticks_c2 = nil
  skin.lipsticks_c3 = nil
  skin.lipsticks_op = nil

  standard.overlays.moles = skin.moles_t and {
    id = getStandardValuefromFramework("ov_moles", skin.moles_t)?.id or 0,
    opacity = fromPercent(skin.moles_op)
  }
  skin.moles_t = nil
  skin.moles_op = nil

  standard.overlays.scar = skin.scars_t and {
    id = getStandardValuefromFramework("ov_scars", skin.scars_t)?.id or 0,
    opacity = fromPercent(skin.scars_op)
  }
  skin.scars_t = nil
  skin.scars_op = nil
  --the scars after the first are kept in `overlays`: one list, the first scar ahead
  local otherScars = skin.overlays and table.type(skin.overlays.scar) == "array" and table.extract(skin.overlays, "scar")
  if otherScars then
    standard.overlays.scar = { standard.overlays.scar }
    for i = 1, #otherScars do
      table.insert(standard.overlays.scar, otherScars[i])
    end
  end

  standard.overlays.spots = skin.spots_t and {
    id = getStandardValuefromFramework("ov_spots", skin.spots_t)?.id or 0,
    opacity = fromPercent(skin.spots_op)
  }
  skin.spots_t = nil
  skin.spots_op = nil

  standard.overlays.acne = skin.acne_t and {
    id = getStandardValuefromFramework("ov_acne", skin.acne_t)?.id or 0,
    opacity = fromPercent(skin.acne_op)
  }
  skin.acne_t = nil
  skin.acne_op = nil

  standard.overlays.complex = skin.complex_t and {
    id = getStandardValuefromFramework("ov_complex", skin.complex_t)?.id or 0,
    opacity = fromPercent(skin.complex_op)
  }
  skin.complex_t = nil
  skin.complex_op = nil

  standard.overlays.disc = skin.disc_t and {
    id = getStandardValuefromFramework("ov_disc", skin.disc_t)?.id or 0,
    opacity = fromPercent(skin.disc_op)
  }
  skin.disc_t = nil
  skin.disc_op = nil

  standard.overlays.foundation = skin.foundation_id and {
    id = 0,
    palette = getStandardValuefromFramework("ov_palette", skin.foundation_id)?.palette or skin.foundation_id,
    tint0 = skin.foundation_c1,
    tint1 = skin.foundation_c2,
    tint2 = skin.foundation_c3,
    sheetGrid = skin.foundation_t,
    opacity = fromPercent(skin.foundation_op)
  }
  skin.foundation_id = nil
  skin.foundation_c1 = nil
  skin.foundation_c2 = nil
  skin.foundation_c3 = nil
  skin.foundation_t = nil
  skin.foundation_op = nil

  -- WORK
  -- standard.overlays.hair = {},
  -- standard.overlays.acne = {},
  -- standard.overlays.complex = {},
  -- standard.overlays.disc = {},

  -- NOT WORK
  -- standard.overlays.foundation = {},
  -- standard.overlays.grime = {},
  -- standard.overlays.masks = {},

  return standard
end

function jo.framework:revertSkinInternal(standard)
  local reverted = {}

  local function increase(value)
    return GetValue(value, 0) + 1
  end

  --the `ov_palette` row of a layer palette; with none, the one jo.pedTexture paints face layers with
  local function getPaletteId(layer)
    local palette = layer.palette or "metaped_tint_makeup"
    local _, id = getFrameworkValueFromStandard("ov_palette", { palette = palette })
    return id or palette
  end

  local function revertPercent(value)
    if not value then return nil end
    return math.floor(value * 100 + 0.5)
  end

  --a partial update (one key, the hairdresser) has no model: the sex is left as saved
  reverted.sex = standard.model and (standard.model == "mp_female" and 2 or 1)
  _, reverted.body_size = table.find(fromFrameworkToStandard.bodies, function(value) return value == standard.bodiesIndex end)
  standard.bodiesIndex = nil
  --the morphology chooses the bodies in rsg-character: it wins over bodiesIndex
  local bodyType = table.extract(standard, "bodyType")
  local _, bodySize = table.find(fromFrameworkToStandard.body_size, function(value) return value == math.toSigned(bodyType or 0) end)
  reverted.body_size = GetValue(bodySize, reverted.body_size)
  reverted.eyes_color = table.extract(standard, "eyesIndex")
  if standard.headIndex then
    _, reverted.head = table.find(fromFrameworkToStandard.heads[standard.model] or {}, function(value) return value == standard.headIndex end)
    reverted.head = GetValue(reverted.head, standard.headIndex) * 6
  end
  standard.headIndex = nil
  _, reverted.skin_tone = table.find(fromFrameworkToStandard.skin_tone, function(value, i) return value == standard.skinTone end)
  standard.skinTone = nil
  -- rsg-character only saves numbers in the skin: shop item names become their hash
  local function toHash(value)
    return type(value) == "string" and joaat(value) or value
  end
  --jo_libs teeth index i is TEETH_00i, rsg-character teeth i + 1
  local teethIndex = table.extract(standard, "teethIndex")
  reverted.teeth = teethIndex and teethIndex + 1
  local teethHash = toHash(table.extract(standard, "teethHash"))
  --a partial update has no model: teeth hashes differ by sex, both lists can be searched
  local teethModels = standard.model and { standard.model } or { "mp_male", "mp_female" }
  for m = 1, #teethModels do
    for index = 0, 6 do
      if teethHash and math.toSigned(teethHash) == math.toSigned(joaat(jo.component.getTeethFromIndex(teethModels[m], index))) then
        reverted.teeth = index + 1
      end
    end
  end
  reverted.hair = toHash(table.extract(standard, "hair"))
  --without a model (partial update) the beard is kept: women have none to send
  if standard.model ~= "mp_female" then
    reverted.beard = toHash(table.extract(standard, "beards_complete"))
  end
  reverted.height = revertPercent(table.extract(standard, "bodyScale"))
  local bodyWeight = table.extract(standard, "bodyWeight")
  local _, bodyWaist = table.find(fromFrameworkToStandard.body_waist, function(value) return value == math.toSigned(bodyWeight or 0) end)
  reverted.body_waist = GetValue(bodyWaist, bodyWeight)
  standard.model = nil

  reverted.arms_size = revertPercent(table.extract(standard.expressions, "arms"))
  reverted.calves_size = revertPercent(table.extract(standard.expressions, "calves"))
  reverted.cheekbones_depth = revertPercent(table.extract(standard.expressions, "cheekbonesDepth"))
  reverted.cheekbones_height = revertPercent(table.extract(standard.expressions, "cheekbonesHeight"))
  reverted.cheekbones_width = revertPercent(table.extract(standard.expressions, "cheekbonesWidth"))
  reverted.chest_size = revertPercent(table.extract(standard.expressions, "chest"))
  reverted.chin_depth = revertPercent(table.extract(standard.expressions, "chinDepth"))
  reverted.chin_height = revertPercent(table.extract(standard.expressions, "chinHeight"))
  reverted.chin_width = revertPercent(table.extract(standard.expressions, "chinWidth"))
  reverted.ears_size = revertPercent(table.extract(standard.expressions, "earlobes"))
  reverted.ears_angle = revertPercent(table.extract(standard.expressions, "earsAngle"))
  reverted.ears_depth = revertPercent(table.extract(standard.expressions, "earsDepth"))
  reverted.ears_height = revertPercent(table.extract(standard.expressions, "earsHeight"))
  reverted.ears_width = revertPercent(table.extract(standard.expressions, "earsWidth"))
  reverted.eyebrow_depth = revertPercent(table.extract(standard.expressions, "eyebrowDepth"))
  reverted.eyebrow_height = revertPercent(table.extract(standard.expressions, "eyebrowHeight"))
  reverted.eyebrow_width = revertPercent(table.extract(standard.expressions, "eyebrowWidth"))
  reverted.eyelid_height = revertPercent(table.extract(standard.expressions, "eyelidHeight"))
  reverted.eyelid_left = revertPercent(table.extract(standard.expressions, "eyelidLeft"))
  reverted.eyelid_right = revertPercent(table.extract(standard.expressions, "eyelidRight"))
  reverted.eyelid_width = revertPercent(table.extract(standard.expressions, "eyelidWidth"))
  reverted.eyes_angle = revertPercent(table.extract(standard.expressions, "eyesAngle"))
  reverted.eyes_depth = revertPercent(table.extract(standard.expressions, "eyesDepth"))
  reverted.eyes_distance = revertPercent(table.extract(standard.expressions, "eyesDistance"))
  reverted.eyes_height = revertPercent(table.extract(standard.expressions, "eyesHeight"))
  reverted.face_width = revertPercent(table.extract(standard.expressions, "faceWidth"))
  reverted.head_width = revertPercent(table.extract(standard.expressions, "headWidth"))
  reverted.hips_size = revertPercent(table.extract(standard.expressions, "hip"))
  reverted.jaw_depth = revertPercent(table.extract(standard.expressions, "jawDepth"))
  reverted.jaw_height = revertPercent(table.extract(standard.expressions, "jawHeight"))
  reverted.jaw_width = revertPercent(table.extract(standard.expressions, "jawWidth"))
  reverted.jawY = revertPercent(table.extract(standard.expressions, "jawY"))
  reverted.lower_lip_depth = revertPercent(table.extract(standard.expressions, "lowerLipDepth"))
  reverted.lower_lip_height = revertPercent(table.extract(standard.expressions, "lowerLipHeight"))
  reverted.lower_lip_width = revertPercent(table.extract(standard.expressions, "lowerLipWidth"))
  reverted.mouth_corner_left_depth = revertPercent(table.extract(standard.expressions, "mouthConerLeftDepth"))
  reverted.mouth_corner_left_height = revertPercent(table.extract(standard.expressions, "mouthConerLeftHeight"))
  reverted.mouth_corner_left_lips_distance = revertPercent(table.extract(standard.expressions, "mouthConerLeftLipsDistance"))
  reverted.mouth_corner_left_width = revertPercent(table.extract(standard.expressions, "mouthConerLeftWidth"))
  reverted.mouth_corner_right_depth = revertPercent(table.extract(standard.expressions, "mouthConerRightHeight"))
  reverted.mouth_corner_right_height = revertPercent(table.extract(standard.expressions, "mouthConerRightWidth"))
  reverted.mouth_corner_right_lips_distance = revertPercent(table.extract(standard.expressions, "mouthConerRightDepth"))
  reverted.mouth_corner_right_width = revertPercent(table.extract(standard.expressions, "mouthConerRightLipsDistance"))
  reverted.mouth_depth = revertPercent(table.extract(standard.expressions, "mouthDepth"))
  reverted.mouth_width = revertPercent(table.extract(standard.expressions, "mouthWidth"))
  reverted.mouth_x_pos = revertPercent(table.extract(standard.expressions, "mouthY"))
  reverted.mouth_y_pos = revertPercent(table.extract(standard.expressions, "mouthX"))
  reverted.neck_depth = revertPercent(table.extract(standard.expressions, "neckDepth"))
  reverted.neck_width = revertPercent(table.extract(standard.expressions, "neckWidth"))
  reverted.nose_angle = revertPercent(table.extract(standard.expressions, "noseAngle"))
  reverted.nose_curvature = revertPercent(table.extract(standard.expressions, "noseCurvature"))
  reverted.nose_height = revertPercent(table.extract(standard.expressions, "noseHeight"))
  reverted.nose_size = revertPercent(table.extract(standard.expressions, "noseSize"))
  reverted.nose_width = revertPercent(table.extract(standard.expressions, "noseWidth"))
  reverted.nostrils_distance = revertPercent(table.extract(standard.expressions, "nostrilsDistance"))
  reverted.back_muscle = revertPercent(table.extract(standard.expressions, "shoulderBlades"))
  reverted.uppr_shoulder_size = revertPercent(table.extract(standard.expressions, "shoulders"))
  reverted.back_shoulder_thickness = revertPercent(table.extract(standard.expressions, "shoulderThickness"))
  reverted.tight_size = revertPercent(table.extract(standard.expressions, "thighs"))
  reverted.upper_lip_depth = revertPercent(table.extract(standard.expressions, "upperLipDepth"))
  reverted.upper_lip_height = revertPercent(table.extract(standard.expressions, "upperLipHeight"))
  reverted.upper_lip_width = revertPercent(table.extract(standard.expressions, "upperLipWidth"))
  reverted.waist_width = revertPercent(table.extract(standard.expressions, "waist"))

  if standard.overlays.ageing then
    local _, id = getFrameworkValueFromStandard("ov_ageing", standard.overlays.ageing)
    if id then
      reverted.ageing_t = id
      reverted.ageing_op = revertPercent(standard.overlays.ageing.opacity)
      standard.overlays.ageing.id = nil
      standard.overlays.ageing.opacity = nil
    end
  end
  if standard.overlays.hair then
    reverted.hair_t = standard.overlays.hair.id
    reverted.hair_op = revertPercent(standard.overlays.hair.opacity)
    standard.overlays.hair.id = nil
    standard.overlays.hair.opacity = nil
  end
  if standard.overlays.beard then
    reverted.beardstabble_t = standard.overlays.beard.id
    reverted.beardstabble_op = revertPercent(standard.overlays.beard.opacity)
    standard.overlays.beard.id = nil
    standard.overlays.beard.opacity = nil
  end
  if standard.overlays.blush then
    local _, id = getFrameworkValueFromStandard("ov_blush", standard.overlays.blush)
    if id then
      reverted.blush_t = id
      reverted.blush_id = getPaletteId(standard.overlays.blush)
      reverted.blush_c1 = standard.overlays.blush.tint0
      reverted.blush_op = revertPercent(standard.overlays.blush.opacity)
      standard.overlays.blush.id = nil
      standard.overlays.blush.palette = nil
      standard.overlays.blush.tint0 = nil
      standard.overlays.blush.opacity = nil
    end
  end
  if standard.overlays.eyebrow then
    local _, id = getFrameworkValueFromStandard("ov_eyebrows", standard.overlays.eyebrow)
    if id then
      reverted.eyebrows_t = id
      reverted.eyebrows_id = getPaletteId(standard.overlays.eyebrow)
      reverted.eyebrows_c1 = standard.overlays.eyebrow.tint0
      reverted.eyebrows_op = revertPercent(standard.overlays.eyebrow.opacity)
      standard.overlays.eyebrow.id = nil
      standard.overlays.eyebrow.palette = nil
      standard.overlays.eyebrow.tint0 = nil
      standard.overlays.eyebrow.opacity = nil
      standard.overlays.eyebrow.sexe = nil
    end
  end
  if standard.overlays.eyeliner then
    reverted.eyeliners_t = standard.overlays.eyeliner.sheetGrid
    reverted.eyeliners_id = getPaletteId(standard.overlays.eyeliner)
    reverted.eyeliners_c1 = standard.overlays.eyeliner.tint0
    reverted.eyeliners_op = revertPercent(standard.overlays.eyeliner.opacity)
    standard.overlays.eyeliner.sheetGrid = nil
    standard.overlays.eyeliner.palette = nil
    standard.overlays.eyeliner.tint0 = nil
    standard.overlays.eyeliner.opacity = nil
  end
  if standard.overlays.eyeshadow then
    reverted.shadows_t = standard.overlays.eyeshadow.sheetGrid
    reverted.shadows_id = getPaletteId(standard.overlays.eyeshadow)
    reverted.shadows_c1 = standard.overlays.eyeshadow.tint0
    reverted.shadows_c2 = standard.overlays.eyeshadow.tint1
    reverted.shadows_c3 = standard.overlays.eyeshadow.tint2
    reverted.shadows_op = revertPercent(standard.overlays.eyeshadow.opacity)
    standard.overlays.eyeshadow.sheetGrid = nil
    standard.overlays.eyeshadow.palette = nil
    standard.overlays.eyeshadow.tint0 = nil
    standard.overlays.eyeshadow.tint1 = nil
    standard.overlays.eyeshadow.tint2 = nil
    standard.overlays.eyeshadow.opacity = nil
  end
  if standard.overlays.freckles then
    local _, id = getFrameworkValueFromStandard("ov_freckles", standard.overlays.freckles)
    if id then
      reverted.freckles_t = id
      reverted.freckles_op = revertPercent(standard.overlays.freckles.opacity)
      standard.overlays.freckles.id = nil
      standard.overlays.freckles.opacity = nil
    end
  end
  if standard.overlays.lipstick then
    reverted.lipsticks_t = standard.overlays.lipstick.sheetGrid
    reverted.lipsticks_id = getPaletteId(standard.overlays.lipstick)
    reverted.lipsticks_c1 = standard.overlays.lipstick.tint0
    reverted.lipsticks_c2 = standard.overlays.lipstick.tint1
    reverted.lipsticks_c3 = standard.overlays.lipstick.tint2
    reverted.lipsticks_op = revertPercent(standard.overlays.lipstick.opacity)
    standard.overlays.lipstick.sheetGrid = nil
    standard.overlays.lipstick.palette = nil
    standard.overlays.lipstick.tint0 = nil
    standard.overlays.lipstick.tint1 = nil
    standard.overlays.lipstick.tint2 = nil
    standard.overlays.lipstick.opacity = nil
  end
  if standard.overlays.foundation then
    reverted.foundation_t = standard.overlays.foundation.sheetGrid
    reverted.foundation_id = getPaletteId(standard.overlays.foundation)
    reverted.foundation_c1 = standard.overlays.foundation.tint0
    reverted.foundation_c2 = standard.overlays.foundation.tint1
    reverted.foundation_c3 = standard.overlays.foundation.tint2
    reverted.foundation_op = revertPercent(standard.overlays.foundation.opacity)
    standard.overlays.foundation.sheetGrid = nil
    standard.overlays.foundation.palette = nil
    standard.overlays.foundation.tint0 = nil
    standard.overlays.foundation.tint1 = nil
    standard.overlays.foundation.tint2 = nil
    standard.overlays.foundation.opacity = nil
  end
  if standard.overlays.moles then
    local _, id = getFrameworkValueFromStandard("ov_moles", standard.overlays.moles)
    if id then
      reverted.moles_t = id
      reverted.moles_op = revertPercent(standard.overlays.moles.opacity)
      standard.overlays.moles.id = nil
      standard.overlays.moles.opacity = nil
    end
  end
  if standard.overlays.scar then
    --rsg-character holds one scar: the first of a list goes in its keys, the others stay in `overlays`
    local scars = standard.overlays.scar
    local isList = table.type(scars) == "array"
    local scar = isList and scars[1] or scars
    local _, id = getFrameworkValueFromStandard("ov_scars", scar)
    if id then
      reverted.scars_t = id
      reverted.scars_op = revertPercent(scar.opacity)
      if isList then
        table.remove(scars, 1)
      else
        scar.id = nil
        scar.opacity = nil
      end
    end
  end
  if standard.overlays.spots then
    local _, id = getFrameworkValueFromStandard("ov_spots", standard.overlays.spots)
    if id then
      reverted.spots_t = id
      reverted.spots_op = revertPercent(standard.overlays.spots.opacity)
      standard.overlays.spots.id = nil
      standard.overlays.spots.opacity = nil
    end
  end
  if standard.overlays.acne then
    local _, id = getFrameworkValueFromStandard("ov_acne", standard.overlays.acne)
    if id then
      reverted.acne_t = id
      reverted.acne_op = revertPercent(standard.overlays.acne.opacity)
      standard.overlays.acne.id = nil
      standard.overlays.acne.opacity = nil
    end
  end
  if standard.overlays.complex then
    local _, id = getFrameworkValueFromStandard("ov_complex", standard.overlays.complex)
    if id then
      reverted.complex_t = id
      reverted.complex_op = revertPercent(standard.overlays.complex.opacity)
      standard.overlays.complex.id = nil
      standard.overlays.complex.opacity = nil
    end
  end
  if standard.overlays.disc then
    local _, id = getFrameworkValueFromStandard("ov_disc", standard.overlays.disc)
    if id then
      reverted.disc_t = id
      reverted.disc_op = revertPercent(standard.overlays.disc.opacity)
      standard.overlays.disc.id = nil
      standard.overlays.disc.opacity = nil
    end
  end
  --what rsg-character has no key for (scars after the first, tints it does not paint) is kept with the skin
  reverted.overlays = standard.overlays

  return reverted
end

function jo.framework:getUserClothesInternal(source)
  local user = self:getUserIdentifiers(source)
  local clothes = MySQL.scalar.await("SELECT clothes FROM playerskins WHERE citizenid=?", { user.identifier })
  return UnJson(clothes)
end

function jo.framework:updateUserClothesInternal(source, clothes, overwrite)
  local identifiers = self:getUserIdentifiers(source)
  if overwrite then
    MySQL.update("UPDATE playerskins SET clothes=? WHERE citizenid=?", { json.encode(clothes), identifiers.identifier })
  else
    MySQL.scalar("SELECT clothes FROM playerskins WHERE citizenid=? ", { identifiers.identifier }, function(oldClothes)
      local decoded = UnJson(oldClothes)
      table.merge(false, decoded, clothes)
      MySQL.update("UPDATE playerskins SET clothes=? WHERE citizenid=?", { json.encode(decoded), identifiers.identifier })
    end)
  end
end

function jo.framework:getUserSkinInternal(source)
  local user = self.UserClass:get(source)
  local identifiers = user:getIdentifiers()

  local skin = MySQL.scalar.await("SELECT skin FROM playerskins WHERE citizenid=?", { identifiers.identifier })

  return UnJson(skin)
end

function jo.framework:updateUserSkinInternal(source, skin, overwrite)
  local identifiers = self:getUserIdentifiers(source)
  if overwrite then
    MySQL.update("UPDATE playerskins SET skin=? WHERE citizenid=?", { json.encode(skin), identifiers.identifier })
  else
    MySQL.scalar("SELECT skin FROM playerskins WHERE citizenid=?", { identifiers.identifier }, function(oldSkin)
      local decoded = UnJson(oldSkin)
      table.merge(decoded, skin)
      MySQL.update("UPDATE playerskins SET skin=? WHERE citizenid=?", { json.encode(decoded), identifiers.identifier })
    end)
  end
end

--rsg-character keys only jo_libs writes: a skin without any was saved by rsg-character, which paints it all itself
local jolibsOnlyKeys = { "overlays", "acne_t", "complex_t", "disc_t", "foundation_id", "foundation_t", "shadows_c2", "shadows_c3", "lipsticks_c3" }

---The face layers jo_libs repaints after rsg-character, painted as rsg-character would
---@param skin table (A rsg-character skin)
---@return table|nil overlays (`nil` when rsg-character painted them all)
function jo.framework:getRepaintOverlays(skin)
  local needed = false
  for i = 1, #jolibsOnlyKeys do
    if skin[jolibsOnlyKeys[i]] ~= nil then needed = true end
  end
  if not needed then return nil end
  skin = table.copy(skin)
  --rsg-character paints its default eyebrow when the skin has none
  if tonumber(skin.eyebrows_t) == nil or tonumber(skin.eyebrows_op) == nil then
    skin.eyebrows_t, skin.eyebrows_id, skin.eyebrows_c1, skin.eyebrows_op = 1, 10, 0, 100
  end
  return self:standardizeSkin(skin).overlays or {}
end

-- Players whose character is being created through jo.framework:createUser
local pendingCharacterSelection = {}
-- Waiters resolved once rsg-core has created the player (RSGCore:Server:PlayerLoaded)
local newPlayerWaiters = {}

AddEventHandler("RSGCore:Server:PlayerLoaded", function(Player)
  local source = Player.PlayerData.source
  local waiter = newPlayerWaiters[source]
  if not waiter then return end
  newPlayerWaiters[source] = nil
  -- Next tick: rsg-core sends the player data to the client right after firing this event
  Wait(0)
  waiter:resolve(true)
end)

--- Get the first free character slot (cid) of the player
---@param source integer (The source ID of the player)
---@return integer cid (The first slot without character)
local function getFreeCharacterSlot(source)
  local license = RSGCore.Functions.GetIdentifier(source, "license")
  local rows = MySQL.query.await("SELECT cid FROM players WHERE license = ?", { license })
  local used = {}
  for r = 1, #rows do
    used[tonumber(rows[r].cid)] = true
  end
  local cid = 0
  repeat
    cid = cid + 1
  until not used[cid]
  return cid
end

--- Create a new user
---@param source integer (The source ID of the player)
---@param data table (The data of the user)
---@param spawnCoordinate vector4 (Unused on RSG: rsg-spawn handles the spawn of new characters)
---@param isDead boolean (Unused on RSG: rsg-spawn revives new characters)
---@return boolean created (`true` once rsg-core logged the new player in)
function jo.framework:createUser(source, data, spawnCoordinate, isDead)
  data = GetValue(data, {})
  data.skin = self:revertSkin(data.skin)
  data.comps = self:revertClothes(data.comps)
  data.cid = data.cid or getFreeCharacterSlot(source)

  local charinfo = {
    firstname = GetValue(data.firstname, ""),
    lastname = GetValue(data.lastname, ""),
    nationality = data.nationality,
    birthdate = data.birthdate,
    gender = data.skin.sex == 2 and 1 or 0,
    cid = data.cid,
  }

  local waiter = promise.new()
  --a second creation for the same player answers the first one instead of leaving it waiting
  if newPlayerWaiters[source] then newPlayerWaiters[source]:resolve(false) end
  newPlayerWaiters[source] = waiter
  pendingCharacterSelection[source] = true

  -- rsg-character 3.x merged rsg-multicharacter and rsg-appearance and kept their event names: it checks the
  -- creator session it opened, the slot and the identity, logs the player in, then SaveSkin closes the session
  local rsgCharacter = GetResourceState("rsg-character") == "started"
  if rsgCharacter or GetResourceState("rsg-multicharacter") == "started" then
    jo.emit.triggerServerWithSource(source, "rsg-multicharacter:server:createCharacter", charinfo)
  else
    RSGCore.Player.Login(source, false, { cid = data.cid, charinfo = charinfo })
  end

  -- The creation goes through the client and back (emit), rsg-character's checks and the database: be patient, a
  -- false negative leaves the new character without skin. Late, the player may still have been logged in.
  SetTimeout(15000, function()
    if newPlayerWaiters[source] ~= waiter then return end
    newPlayerWaiters[source] = nil
    local loggedIn = RSGCore.Functions.GetPlayer(source) ~= nil
    wprint(("createUser: rsg-core did not confirm the player creation in time, player logged in: %s"):format(loggedIn))
    waiter:resolve(loggedIn)
  end)
  local created = Await(waiter)
  if not created then
    --a newer createUser of this player may be pending: its flag stays
    if not newPlayerWaiters[source] then pendingCharacterSelection[source] = nil end
    return false
  end

  -- Saves the skin and clothes of the new player, gives the routing bucket back and opens the spawn selection
  --rsg-character's SaveSkin only takes numbers: `overlays` (what has no rsg-character key) is added once it saved
  local overlays = table.extract(data.skin, "overlays")
  jo.emit.triggerServerWithSource(source, rsgCharacter and "rsg-character:server:SaveSkin" or "rsg-appearance:server:SaveSkin", data.skin, data.comps)
  if overlays then
    local citizenid = RSGCore.Functions.GetPlayer(source)?.PlayerData.citizenid
    local skin
    --SaveSkin answers within a second; it refuses a skin silently: do not hold the creation for long
    local deadline = GetGameTimer() + 5000
    repeat
      Wait(250)
      skin = MySQL.scalar.await("SELECT skin FROM playerskins WHERE citizenid = ? ORDER BY id DESC LIMIT 1", { citizenid })
    until skin or GetGameTimer() > deadline
    if skin then
      skin = UnJson(skin)
      skin.overlays = overlays
      MySQL.update.await("UPDATE playerskins SET skin = ? WHERE citizenid = ?", { json.encode(skin), citizenid })
    else
      wprint("createUser: the skin was not saved in time, the overlays without framework key are lost")
    end
  end
  return created
end

-------------
-- END SKIN & CLOTHES
-------------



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

AddEventHandler("playerDropped", function()
  --the argument is the drop reason: the player is the global source
  pendingCharacterSelection[source] = nil
end)
