-- Offline test with a fake client: lua ThreatRank/test.lua
local dir = arg[1] or arg[0]:match("^(.*)/") or "."
local function readf(p) local f = assert(io.open(p)) local s = f:read("a") f:close() return s end
local W = {}                      -- fake world: units[token] = {exists, friend, threat = {pct, value, tanking}}
local raid, combat = false, true
local G = setmetatable({
  UnitExists = function(u) return W[u] ~= nil end,
  UnitIsFriend = function(_, u) return W[u] and W[u].friend or false end,
  UnitReaction = function(_, u) return W[u] and (W[u].friend and 5 or 2) end,
  UnitCanAssist = function(_, u) return W[u] and W[u].friend or false end,
  UnitIsUnit = function(a, b) return a == b or (W[a] and W[a].me and b == "player") end,
  UnitAffectingCombat = function() return combat end,
  IsInRaid = function() return raid end,
  GetNumGroupMembers = function() local n = 0 for i = 1, 40 do if W["raid" .. i] then n = i end end return n end,
  GetNumSubgroupMembers = function() local n = 0 for i = 1, 4 do if W["party" .. i] then n = i end end return n end,
  UnitDetailedThreatSituation = function(u, mob)
    local t = W[u] and W[u].threat
    if not t or not W[mob] or W[mob].friend then return nil end
    return t.tanking, 3, t.pct, t.pct, t.value
  end,
}, { __index = _G })
G.aura_env = {}
local function compile(src) return assert(load(src, "=aura", "t", G)) end
local states = setmetatable({}, { __index = {
  Update = function(s, k, v) s[k] = v end, Remove = function(s, k) s[k] = nil end } })
compile(readf(dir .. "/init.lua"))()
local trigger = compile("return " .. readf(dir .. "/trigger.lua"))()
local function rank(ev) trigger(states, ev or "PLAYER_TARGET_CHANGED") return states[""] and states[""].stacks end
local function check(label, want, ev)
  local got = rank(ev)
  print(("%-55s want %-4s got %-4s %s"):format(label, tostring(want), tostring(got), got == want and "ok" or "FAIL"))
  assert(got == want)
end

local mob = { friend = false }
W = { player = { me = true, threat = { pct = 100, value = 5000, tanking = true } }, target = mob }
check("solo, tanking", 1)
W.pet = { threat = { pct = 100, value = 9000, tanking = true } }
W.player.threat = { pct = 70, value = 5000 }
check("solo, pet tanking (pets count, like TC2)", 2)
W = { player = { me = true, threat = { pct = 80, value = 4000 } }, target = mob,
      party1 = { threat = { pct = 100, value = 6000, tanking = true } }, party2 = { threat = { pct = 90, value = 5000 } },
      party3 = { threat = { pct = 20, value = 900 } } }
check("party: tank 100, p2 90, me 80, p3 20", 3)
W.party2.threat = { pct = 80, value = 3000 }
check("tie on percent, I have more raw threat", 2)
W.player.threat = nil
check("not on the threat table -> hidden", nil)
W.player.threat = { pct = 80, value = 4000 }
W.target = { friend = true }; W.targettarget = mob
check("friendly target, hostile targettarget -> hidden (target only)", nil)
W.target = { friend = true }; W.targettarget = nil
check("friendly target, no hostile targettarget -> hidden", nil)
raid = true
W = { target = mob, raid1 = { threat = { pct = 100, value = 9e5, tanking = true } }, raid2 = { threat = { pct = 95, value = 8e5 } },
      raid7 = { me = true, threat = { pct = 96, value = 8.1e5 } }, raidpet2 = { threat = { pct = 99, value = 8.9e5 } } }
for i = 3, 6 do W["raid" .. i] = { threat = { pct = 10 * i, value = 1e4 * i } } end
check("raid: tank, hunter pet 99, me 96, raid2 95", 3)
-- threat-list updates only mark it stale; the next 0.2 s tick recomputes
W.raid2.threat = { pct = 98, value = 8.5e5 }
trigger(states, "UNIT_THREAT_LIST_UPDATE", "target")
assert(states[""].stacks == 3, "recomputed too early")
check("after threat update + tick: raid2 passed me", 4, "FRAME_UPDATE")
combat = false
W.raid7.threat = nil
check("combat ends -> hidden", nil, "PLAYER_REGEN_ENABLED")
print("colors:", G.aura_env.Text(1), G.aura_env.Text(2), G.aura_env.Text(5))
print("OK")
