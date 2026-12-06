-- Builds the "Threat Rank on Portrait" import string from init.lua and trigger.lua, writes it into README.md
-- (and to the optional output file), and checks it decodes back:
--   lua ThreatRank/generate.lua [out.txt]
-- The uid is fixed, so importing a regenerated string offers Update on the existing aura (your position is kept).
local DIR = arg[0]:match("^(.*)/") or "."
local W = dofile(DIR .. "/../tools/wastring.lua")

local none = { duration_type = "seconds", easeStrength = 3, easeType = "none", type = "none" }
local data = {
  id = "Threat Rank on Portrait",
  uid = "Tc2RankPort",
  regionType = "text",
  desc = "Your place on the threat table (1 = you have aggro) on the player portrait, ranked like ThreatClassic2.",
  displayText = "%n",
  displayText_format_n_format = "none",
  customTextUpdate = "event",
  font = "Friz Quadrata TT",
  fontSize = 30,
  outline = "THICKOUTLINE",
  justify = "CENTER",
  automaticWidth = "Auto",
  fixedWidth = 200,
  wordWrap = "WordWrap",
  color = { 1, 1, 1, 1 },
  shadowColor = { 0, 0, 0, 1 },
  shadowXOffset = 1,
  shadowYOffset = -1,
  anchorFrameType = "SELECTFRAME",
  anchorFrameFrame = "PlayerPortrait",
  anchorFrameParent = false,
  selfPoint = "CENTER",
  anchorPoint = "CENTER",
  xOffset = 0,
  yOffset = 0,
  frameStrata = 4, -- MEDIUM: above the player frame (LOW)
  triggers = {
    {
      trigger = {
        type = "custom",
        custom_type = "stateupdate",
        check = "event",
        events = "PLAYER_TARGET_CHANGED UNIT_TARGET:target UNIT_THREAT_LIST_UPDATE:target GROUP_ROSTER_UPDATE "
          .. "PLAYER_REGEN_DISABLED PLAYER_REGEN_ENABLED PLAYER_ENTERING_WORLD FRAME_UPDATE",
        onUpdateThrottle = 0.2,
        custom = W.read(DIR .. "/trigger.lua"),
        debuffType = "HELPFUL",
        event = "Health",
        names = {},
        spellIds = {},
        subeventPrefix = "SPELL",
        subeventSuffix = "_CAST_START",
        unit = "player",
      },
      untrigger = {},
    },
    activeTriggerMode = -10,
    disjunctive = "all",
  },
  load = { class = { multi = {} }, size = { multi = {} }, spec = { multi = {} }, talent = { multi = {} }, use_never = false },
  actions = { init = { do_custom = true, custom = W.read(DIR .. "/init.lua") }, start = {}, finish = {} },
  animation = { start = none, main = none, finish = none },
  conditions = {},
  config = {},
  authorOptions = {},
  information = {},
  subRegions = { { type = "subbackground" } },
}

local str = W.encode(data)
W.updateReadme(DIR .. "/README.md", str)
if arg[1] then W.write(arg[1], str) end
print(("%s (%s): %d chars, WeakAuras %s"):format(data.id, data.uid, #str, W.waVersion))
