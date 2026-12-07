-- Offline test with a fake client: lua MeleeAttackStatus/test.lua
local dir = arg[1] or arg[0]:match("^(.*)/") or "."
local function readf(p) local f = assert(io.open(p)) local s = f:read("a") f:close() return s end

local now = 100
local played = {}
S_ui = { errors = true, cvars = {} }
local S -- fake world
local function reset()
  S = { combat = true, autoAttack = false, control = true, dead = false, stealth = false, channel = nil,
        target = { hostile = true, dead = false, debuffs = {} }, inMelee = true, speed = 2.6,
        threat = { player = { value = 500 } }, raid = false, party = 0, group = false }
end
reset()
local G = setmetatable({
  GetTime = function() return now end,
  UnitGUID = function(u)
    if u == "player" then return "Player-1" end
    if u == "target" and S.target then return S.target.guid or "Mob-1" end
  end,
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
  UIErrorsFrame = {
    RegisterEvent = function(_, ev) if ev == "UI_ERROR_MESSAGE" then S_ui.errors = true end end,
    UnregisterEvent = function(_, ev) if ev == "UI_ERROR_MESSAGE" then S_ui.errors = false end end,
  },
  C_CVar = { SetCVar = function(name, value) S_ui.cvars[name] = value end },
  CheckInteractDistance = function(unit, index) return S.target ~= nil and S.within10 ~= false end,
  PlaySoundFile = function(path, channel)
    local file = path:match("[^\\]+$")
    local exists = not (S.missingClips and path:find("ClualessWeakAuras", 1, true)) and (path:find("ClualessWeakAuras", 1, true) or S.dbmInstalled)
    if exists then played[#played + 1] = file .. "@" .. channel end
    return exists and true or false
  end,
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
assert(S_ui.errors == false, "game red errors should be unregistered by default")
assert(S_ui.cvars.Sound_EnableErrorSpeech == "0", "error speech should be muted by default")
print("game error text hidden and error speech muted at load                    ok")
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

-- ---- voice alerts ----
local function said(label, want)
  local got = table.concat(played, " ")
  local ok = got == want
  if not ok then fails = fails + 1 end
  print(("%-48s %-44s %s"):format("  voice: " .. label, got == "" and "(silent)" or got, ok and "ok" or ("FAIL, want: " .. (want == "" and "(silent)" or want))))
  for i = #played, 1, -1 do played[i] = nil end
end
said("earlier scenarios: facing, gouge, group aggro gained then lost", "notfacing.mp3@Master stopattacking.mp3@Master tanking.mp3@Master nottanking.mp3@Master")
reset()
S.dead = false
S.autoAttack = true
ev("STATUS")
ev("PLAYER_REGEN_DISABLED")
ev("PLAYER_ENTER_COMBAT")
said("start of fight, in melee", "")
S.inMelee = false
ev("FRAME_UPDATE")
said("just left melee range (waits 0.3 s)", "")
now = now + 0.35
check("out of range 0.35 s", "ATTACKING, OUT OF RANGE, 100% THREAT")
said("out of range for 0.35 s", "outofrange.mp3@Master")
now = now + 5
ev("FRAME_UPDATE")
said("still out of range 5 s later (no repeat)", "")
local seg = G.aura_env
assert(seg.segUntil[2] and seg.segUntil[2] < now, "flash should have ended")
S.inMelee = true
ev("FRAME_UPDATE")
now = now + 1
S.inMelee = false
ev("FRAME_UPDATE")
now = now + 0.4
ev("FRAME_UPDATE")
said("out again 1 s after coming back (quiet 3 s)", "")
S.inMelee = true
ev("FRAME_UPDATE")
now = now + 4
S.inMelee = false
ev("FRAME_UPDATE")
now = now + 0.4
ev("FRAME_UPDATE")
said("out again 4 s later", "outofrange.mp3@Master")
assert(seg.segUntil[2] and seg.segUntil[2] > now, "should flash right after the alert starts")
S.inMelee = true
ev("UI_ERROR_MESSAGE", 254, "You are facing the wrong way!")
said("facing the wrong way", "notfacing.mp3@Master")
ev("COMBAT_LOG_EVENT_UNFILTERED", now, "SWING_DAMAGE", false, "Player-1")
S.target.debuffs = { "Sap" }
ev("FRAME_UPDATE")
said("auto-attacking a sapped target", "stopattacking.mp3@Master")
S.target.debuffs = {}
S.autoAttack = false
ev("PLAYER_LEAVE_COMBAT")
now = now + 1
ev("FRAME_UPDATE")
said("auto-attack dropped, 1 s", "")
now = now + 0.6
check("auto-attack dropped, 1.6 s", "NOT ATTACKING, 100% THREAT")
said("auto-attack dropped, 1.6 s", "notattacking.mp3@Master")
S.inMelee = false
now = now + 5
ev("FRAME_UPDATE")
said("not attacking while out of range", "")
-- a fresh pull where you have not attacked yet: no nagging
S.combat = false
ev("PLAYER_REGEN_ENABLED")
S.combat, S.inMelee = true, true
ev("PLAYER_REGEN_DISABLED")
now = now + 5
ev("FRAME_UPDATE")
said("pull, waiting for the tank (never attacked)", "")
-- clip missing: DBM's voice pack stands in where it has a line
S.missingClips, S.dbmInstalled = true, true
S.autoAttack = true
ev("PLAYER_ENTER_COMBAT")
S.inMelee = false
now = now + 10
ev("FRAME_UPDATE")
now = now + 0.4
ev("FRAME_UPDATE")
said("clip missing -> DBM VEM line", "movemelee.ogg@Master")
S.missingClips = false
-- switched off in Custom Options
G.aura_env.config = { voice = true, notfacing = false }
S.inMelee = true
ev("FRAME_UPDATE")
ev("UI_ERROR_MESSAGE", 254, "You are facing the wrong way!")
said("\"Not facing\" switched off", "")
G.aura_env.config = { voice = false }
S.target.debuffs = { "Gouge" }
ev("FRAME_UPDATE")
said("all voice switched off", "")

-- ---- "Tanking" / "Not tanking" ----
G.aura_env.config = {}
reset()
S.autoAttack = true
S.group, S.party = true, 1
S.threat = { player = { value = 500 }, party1 = { value = 900, tanking = true } }
ev("PLAYER_REGEN_DISABLED")
ev("PLAYER_ENTER_COMBAT")
said("group fight starts, tank has aggro", "")
S.threat = { player = { value = 1000, tanking = true }, party1 = { value = 900 } }
ev("UNIT_THREAT_LIST_UPDATE", "target")
ev("FRAME_UPDATE")
said("I pull aggro", "tanking.mp3@Master")
ev("UNIT_THREAT_LIST_UPDATE", "target")
ev("FRAME_UPDATE")
said("still tanking", "")
S.threat = { player = { value = 1000 }, party1 = { value = 1200, tanking = true } }
ev("UNIT_THREAT_LIST_UPDATE", "target")
ev("FRAME_UPDATE")
said("tank taunts it back", "nottanking.mp3@Master")
S.target = { hostile = true, dead = false, debuffs = {}, guid = "Mob-2" }
S.threat = { player = { value = 300, tanking = true }, party1 = { value = 100 } }
ev("PLAYER_TARGET_CHANGED")
said("switch to a mob that is on me (quiet)", "")
S.target.guid = "Mob-1"
S.threat = { player = { value = 1000 }, party1 = { value = 1200, tanking = true } }
ev("PLAYER_TARGET_CHANGED")
said("switch back to the tank's mob (quiet)", "")
S.combat = false
ev("PLAYER_REGEN_ENABLED")
S.combat = true
S.threat = { player = { value = 50, tanking = true }, party1 = { value = 10 } }
ev("PLAYER_REGEN_DISABLED")
said("new fight, I have aggro on the first target", "tanking.mp3@Master")
G.aura_env.config = { tanking = false }
S.threat = { player = { value = 50 }, party1 = { value = 100, tanking = true } }
ev("UNIT_THREAT_LIST_UPDATE", "target")
ev("FRAME_UPDATE")
said("tanking voice switched off", "")
G.aura_env.config = {}
S.group, S.party = false, 0
S.threat = { player = { value = 50, tanking = true } }
S.combat = false
ev("PLAYER_REGEN_ENABLED")
S.combat = true
ev("PLAYER_REGEN_DISABLED")
said("solo (always tanking): quiet", "")

-- ---- warrior range: Heroic Strike lies (true at any distance, as seen in game) ----
local W = setmetatable({
  UnitClass = function() return "Warrior", "WARRIOR" end,
  C_Spell = {
    IsCurrentSpell = G.C_Spell.IsCurrentSpell,
    IsSpellInRange = function(spell)
      if spell == "Heroic Strike" then return true end
      if spell == "Hamstring" then if S.stance == "defensive" then return nil end return S.inMelee end
      if spell == "Sunder Armor" then return S.inMelee end
    end,
  },
}, { __index = G })
W.aura_env = {}
assert(load(readf(dir .. "/init.lua"), "=warrior", "t", W))()
local function range(label, want)
  local got = W.aura_env.InMelee(now)
  local ok = got == want
  if not ok then fails = fails + 1 end
  print(("%-48s %-44s %s"):format("  warrior: " .. label, tostring(got), ok and "ok" or ("FAIL, want: " .. tostring(want))))
end
reset()
S.inMelee, S.within10 = true, true
range("in melee", true)
S.inMelee, S.within10 = false, true
range("7 yards (Hamstring says out, HS would say in)", false)
S.inMelee, S.within10 = false, false
range("15 yards (10-yard check)", false)
S.stance, S.inMelee, S.within10 = "defensive", false, true
range("Hamstring unusable in stance -> Sunder Armor", false)
S.inMelee = true
range("defensive stance, in melee", true)
S.stance = nil
-- ---- both switched off in Custom Options: the game's own feedback comes back ----
local O = setmetatable({}, { __index = G })
O.aura_env = { config = { hideGameErrors = false, muteErrorSpeech = false } }
assert(load(readf(dir .. "/init.lua"), "=options-off", "t", O))()
if S_ui.errors ~= true or S_ui.cvars.Sound_EnableErrorSpeech ~= "1" then fails = fails + 1 print("FAIL: options off should restore red errors and error speech")
else print("options off: red errors and error speech restored                        ok") end
print(fails == 0 and "OK: all scenarios pass" or (fails .. " FAILED"))
os.exit(fails == 0 and 0 or 1)
