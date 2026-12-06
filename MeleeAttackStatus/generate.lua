-- Builds the "Melee Attack Status" import string from init.lua, trigger.lua and text.lua, writes it into README.md
-- (and to the optional output file), and checks it decodes back:
--   lua MeleeAttackStatus/generate.lua [out.txt]
-- The uid is fixed, so importing a regenerated string offers Update on the existing aura (your position is kept).
local DIR = arg[0]:match("^(.*)/") or "."
local W = dofile(DIR .. "/../tools/wastring.lua")

local none = { duration_type = "seconds", easeStrength = 3, easeType = "none", type = "none" }
local data = {
  id = "Melee Attack Status",
  uid = "xHUDatkstat",
  regionType = "text",
  desc = "Auto-attack status line: attacking / not, out of range, not facing, no target, evade/immune, CC you would break, threat.",
  displayText = "%c",
  displayText_format_c_format = "none",
  customText = W.read(DIR .. "/text.lua"),
  customTextUpdate = "update",
  font = "Friz Quadrata TT",
  fontSize = 24,
  outline = "OUTLINE",
  justify = "CENTER",
  automaticWidth = "Auto",
  fixedWidth = 200,
  wordWrap = "WordWrap",
  color = { 1, 1, 1, 1 },
  shadowColor = { 0, 0, 0, 1 },
  shadowXOffset = 1,
  shadowYOffset = -1,
  anchorFrameType = "SCREEN",
  anchorPoint = "CENTER",
  selfPoint = "CENTER",
  xOffset = 0,
  yOffset = 180,
  frameStrata = 1,
  triggers = {
    {
      trigger = {
        type = "custom",
        custom_type = "stateupdate",
        check = "event",
        events = "PLAYER_ENTER_COMBAT PLAYER_LEAVE_COMBAT PLAYER_REGEN_DISABLED PLAYER_REGEN_ENABLED PLAYER_TARGET_CHANGED "
          .. "PLAYER_ENTERING_WORLD START_AUTOREPEAT_SPELL STOP_AUTOREPEAT_SPELL UI_ERROR_MESSAGE CLEU:SWING_DAMAGE:SWING_MISSED "
          .. "UNIT_THREAT_LIST_UPDATE:target GROUP_ROSTER_UPDATE FRAME_UPDATE",
        onUpdateThrottle = 0.1,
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
