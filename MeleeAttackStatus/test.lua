-- Offline test with a fake client: lua MeleeAttackStatus/test.lua
local dir = arg[1] or arg[0]:match("^(.*)/") or "."
local function readf(p) local f = assert(io.open(p)) local s = f:read("a") f:close() return s end

local now = 100
local S -- fake world
local function reset()
  S = { combat = true, autoAttack = false, control = true, dead = false, stealth = false, channel = nil,
        target = { hostile = true, dead = false, debuffs = {} }, inMelee = true, speed = 2.6,
        threat = { player = { value = 500 } }, raid = false, party = 0, group = false }
end
reset()
local G = setmetatable({
  GetTime = function() return now end,
  UnitGUID = function(u) return u == "player" and "Player-1" or nil end,
  UnitClass = function() return "Rogue", "ROGUE" end,
  ERR_BADATTACKFACING = "You are facing the wrong way!",
  ERR_BADATTACKPOS = "You are too far away!",
  SPELL_FAILED_UNIT_NOT_INFRONT = "Target needs to be in front of you.",
  C_Spell = {
    IsCurrentSpell = function(id) return id == 6603 and S.autoAttack end,
    IsSpellInRange = function(spell, unit) if spell == "Sinister Strike" and S.target then return S.inMelee end end,
  },
  C_UnitAuras = { GetAuraDataByIndex = function(unit, i) local n = S.target and S.target.debuffs[i] return n and { name = n } end },
  GetActionInfo = function() return nil end,
  IsActionInRange = function() return nil end,
  UnitExists = function(u) if u == "target" then return S.target ~= nil end return S.threat[u] ~= nil end,
  UnitCanAttack = function(_, u) return u == "target" and S.target and S.target.hostile end,
  UnitIsDeadOrGhost = function(u) if u == "player" then return S.dead end return S.target and S.target.dead end,
  UnitAffectingCombat = function() return S.combat end,
  HasFullControl = function() return S.control end,
  UnitChannelInfo = function() return S.channel end,
  IsStealthed = function() return S.stealth end,
  UnitAttackSpeed = function() return S.speed end,
  IsInRaid = function() return S.raid end,
  IsInGroup = function() return S.group end,
  GetNumSubgroupMembers = function() return S.party end,
  GetNumGroupMembers = function() return 0 end,
  UnitIsUnit = function(a, b) return a == b end,
  UnitDetailedThreatSituation = function(u)
    local t = S.threat[u]
    if t then return t.tanking, 0, 0, 0, t.value end
  end,
}, { __index = _G })
G.aura_env = {}
local function compile(src) return assert(load(src, "=aura", "t", G)) end
local states = setmetatable({}, { __index = {
  Update = function(s, k, v) s[k] = v end, Remove = function(s, k) s[k] = nil end } })
compile(readf(dir .. "/init.lua"))()
local trigger = compile("return " .. readf(dir .. "/trigger.lua"))()
local text = compile("return " .. readf(dir .. "/text.lua"))()
local function plain(s) return (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end

local fails = 0
local function check(label, want, event, ...)
  trigger(states, event or "FRAME_UPDATE", ...)
  local got = states[""] and plain(text()) or "(hidden)"
  local ok = got == want
  if not ok then fails = fails + 1 end
  print(("%-48s %-44s %s"):format(label, got, ok and "ok" or ("FAIL, want: " .. want)))
end
local function ev(event, ...) trigger(states, event, ...) end

trigger(states, "STATUS")
check("in combat, auto-attack off", "NOT ATTACKING, 100% THREAT")
S.combat = false
check("out of combat, auto-attack off", "(hidden)", "PLAYER_REGEN_ENABLED")
S.inMelee = false
S.autoAttack = true
check("start attacking while running in (out of combat)", "ATTACKING, OUT OF RANGE, 100% THREAT", "PLAYER_ENTER_COMBAT")
S.inMelee, S.combat = true, true
check("in melee, swinging", "ATTACKING, 100% THREAT", "PLAYER_REGEN_DISABLED")
ev("UI_ERROR_MESSAGE", 254, "You are facing the wrong way!")
check("server says facing the wrong way", "ATTACKING, NOT FACING, 100% THREAT")
now = now + 2
check("still within one swing interval", "ATTACKING, NOT FACING, 100% THREAT")
ev("COMBAT_LOG_EVENT_UNFILTERED", now, "SWING_DAMAGE", false, "Player-1")
check("turned around, swing landed", "ATTACKING, 100% THREAT")
ev("UI_ERROR_MESSAGE", 254, "Target needs to be in front of you.")
now = now + 3.3
check("facing error expires after 2.6 s + 0.6", "ATTACKING, 100% THREAT")
ev("COMBAT_LOG_EVENT_UNFILTERED", now, "SWING_MISSED", false, "Player-1", "", 0, 0, "Mob-1", "", 0, 0, "EVADE")
check("target evading", "ATTACKING, EVADING, 100% THREAT")
ev("COMBAT_LOG_EVENT_UNFILTERED", now, "SWING_MISSED", false, "Player-1", "", 0, 0, "Mob-1", "", 0, 0, "IMMUNE")
check("target immune", "ATTACKING, IMMUNE, 100% THREAT")
ev("COMBAT_LOG_EVENT_UNFILTERED", now, "SWING_DAMAGE", false, "Other-2")
check("someone else's swing does not clear it", "ATTACKING, IMMUNE, 100% THREAT")
now = now + 5
check("immune note expires", "ATTACKING, 100% THREAT")
S.target.debuffs = { "Crippling Poison", "Gouge" }
check("attacking a gouged target", "BREAKING CC!, 100% THREAT")
for _, cc in ipairs({ "Sap", "Iron Grenade", "Thorium Grenade", "Shackle Undead", "Repentance", "Fear", "Polymorph: Turtle" }) do
  S.target.debuffs = { "Sunder Armor", cc }
  check("attacking a target in " .. cc, "BREAKING CC!, 100% THREAT")
end
for _, notCC in ipairs({ "Kidney Shot", "Cheap Shot", "Frost Nova", "Dense Dynamite", "Entangling Roots" }) do
  S.target.debuffs = { notCC }
  check("not breakable: " .. notCC, "ATTACKING, 100% THREAT")
end
S.target.debuffs = { "Gouge" }
S.autoAttack = false
check("stopped attacking, target gouged", "HOLD CC, 100% THREAT", "PLAYER_LEAVE_COMBAT")
S.target.debuffs = { "Polymorph: Pig" }
check("target sheeped by a mage", "HOLD CC, 100% THREAT")
S.target.debuffs = {}
S.inMelee = false
check("not attacking, out of range", "NOT ATTACKING, OUT OF RANGE, 100% THREAT")
S.inMelee = true
S.channel = "First Aid"
check("bandaging", "BANDAGING, 100% THREAT")
S.channel = nil
S.stealth = true
check("vanished, still in combat", "STEALTHED, 100% THREAT")
S.stealth = false
S.control = false
check("stunned", "NO CONTROL, 100% THREAT")
S.control = true
S.target.dead = true
check("target died, in combat", "NO TARGET", "PLAYER_TARGET_CHANGED")
S.target = { hostile = false, dead = false, debuffs = {} }
check("friendly target in combat", "NO TARGET", "PLAYER_TARGET_CHANGED")
S.target = nil
check("no target in combat", "NO TARGET", "PLAYER_TARGET_CHANGED")
S.target = { hostile = true, dead = false, debuffs = {} }
S.group, S.party = true, 2
S.threat = { player = { value = 900, tanking = true }, party1 = { value = 600 }, party2 = { value = 300 } }
S.autoAttack = true
ev("PLAYER_TARGET_CHANGED")
check("group: I have aggro", "ATTACKING, 100% THREAT, TANKING", "PLAYER_ENTER_COMBAT")
S.threat.player = { value = 540 }
S.threat.party1 = { value = 600, tanking = true }
check("threat only refreshes on a threat update", "ATTACKING, 100% THREAT, TANKING")
ev("UNIT_THREAT_LIST_UPDATE", "target")
check("threat update, next 0.1 s tick: 90% of tank", "ATTACKING, 90% THREAT")
S.dead = true
check("I died", "(hidden)")
print(fails == 0 and "OK: all scenarios pass" or (fails .. " FAILED"))
os.exit(fails == 0 and 0 or 1)
