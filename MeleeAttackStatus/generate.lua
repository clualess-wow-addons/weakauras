-- Generates a WeakAuras import string for "Melee Attack Status" using the
-- LibSerialize/LibDeflate copies shipped inside the installed WeakAuras,
-- mirroring Transmission.lua's DisplayToString exactly (v5.21.11, iv 90).

local WA = "/Applications/World of Warcraft/_classic_era_/Interface/AddOns/WeakAuras"

-- Lua 5.1/WoW compat for the libs under Lua 5.4.
unpack = unpack or table.unpack
loadstring = loadstring or load

-- Minimal LibStub shim so the libs register somewhere we can reach.
local libs = {}
LibStub = setmetatable({}, {
    __call = function(_, name) return libs[name] end,
})
function LibStub:NewLibrary(name, _)
    libs[name] = libs[name] or {}
    return libs[name]
end
function LibStub:GetLibrary(name) return libs[name] end

local function load(path)
    local chunk = assert(loadfile(path))
    local ret = chunk()
    return ret
end

local LibDeflate = load(WA .. "/Libs/LibDeflate/LibDeflate.lua") or libs["LibDeflate"]
local LibSerialize = load(WA .. "/Libs/LibSerialize/LibSerialize.lua") or libs["LibSerialize"]
assert(LibDeflate and LibDeflate.CompressDeflate, "LibDeflate not loaded")
assert(LibSerialize and LibSerialize.SerializeEx, "LibSerialize not loaded")

-- One status trigger does everything: PLAYER_ENTER_COMBAT/_LEAVE_COMBAT
-- fire exactly when melee auto-attack toggles (despite their names), the
-- threat events re-run this on every threat change, and the show/hide
-- gate is plain in-combat. Threat is computed the way the xHUD meter
-- does it: my UnitDetailedThreatSituation value against the group's top.
local TRIGGER_MAIN = [=[function(event)
    if event == "PLAYER_ENTER_COMBAT" then
        aura_env.attacking = true
    elseif event == "PLAYER_LEAVE_COMBAT" then
        aura_env.attacking = false
    end

    local parts = {}
    if aura_env.attacking then
        parts[1] = "|cff4dff66ATTACKING|r"
    else
        parts[1] = "|cffff4040NOT ATTACKING|r"
    end

    if UnitExists("target") and UnitCanAttack("player", "target") then
        aura_env.units = aura_env.units or { "player", "pet",
            "party1", "partypet1", "party2", "partypet2",
            "party3", "partypet3", "party4", "partypet4" }
        local top, mine, tanking = 0, nil, false
        for _, unit in ipairs(aura_env.units) do
            if UnitExists(unit) then
                local isTanking, _, _, _, value = UnitDetailedThreatSituation(unit, "target")
                if value then
                    if value > top then top = value end
                    if unit == "player" then
                        mine = value
                        tanking = isTanking
                    end
                end
            end
        end
        if mine and top > 0 then
            local pct = mine / top * 100
            local color = "|cff4dff66"
            if tanking then
                color = "|cffff3333"
            elseif pct >= 80 then
                color = "|cffff7f00"
            elseif pct >= 50 then
                color = "|cffffd100"
            end
            parts[#parts + 1] = string.format("%s%d%% THREAT|r", color, pct)
            if tanking then
                parts[#parts + 1] = "|cffa335eeTANKING|r"
            end
        end
    end

    aura_env.text = table.concat(parts, ", ")
    return UnitAffectingCombat("player")
end]=]

local CUSTOM_TEXT = [=[function()
    return aura_env.text or ""
end]=]

local data = {
    id = "Melee Attack Status",
    uid = "xHUDatkstat",
    internalVersion = 90,
    regionType = "text",

    displayText = "%c",
    customText = CUSTOM_TEXT,
    outline = "OUTLINE",
    color = { 1, 1, 1, 1 },
    justify = "CENTER",
    selfPoint = "CENTER",
    anchorPoint = "CENTER",
    anchorFrameType = "SCREEN",
    xOffset = 0,
    yOffset = 180,
    font = "Friz Quadrata TT",
    fontSize = 24,
    frameStrata = 1,
    -- "update": re-render the text every frame; it only reads the string
    -- the trigger cached in aura_env, so it stays cheap.
    customTextUpdate = "update",
    automaticWidth = "Auto",
    fixedWidth = 200,
    wordWrap = "WordWrap",
    shadowColor = { 0, 0, 0, 1 },
    shadowXOffset = 1,
    shadowYOffset = -1,

    triggers = {
        [1] = {
            trigger = {
                type = "custom",
                custom_type = "status",
                check = "event",
                events = "PLAYER_REGEN_DISABLED PLAYER_REGEN_ENABLED"
                    .. " PLAYER_ENTER_COMBAT PLAYER_LEAVE_COMBAT PLAYER_TARGET_CHANGED"
                    .. " UNIT_THREAT_LIST_UPDATE:target UNIT_THREAT_SITUATION_UPDATE:player",
                custom = TRIGGER_MAIN,
                unit = "player",
                debuffType = "HELPFUL",
            },
            untrigger = {},
        },
        disjunctive = "all",
        activeTriggerMode = -10,
    },

    conditions = {},

    load = {
        use_never = false,
        talent = { multi = {} },
        class = { multi = {} },
        spec = { multi = {} },
        size = { multi = {} },
    },

    actions = { init = {}, start = {}, finish = {} },
    animation = {
        start = { type = "none", duration_type = "seconds", easeType = "none", easeStrength = 3 },
        main = { type = "none", duration_type = "seconds", easeType = "none", easeStrength = 3 },
        finish = { type = "none", duration_type = "seconds", easeType = "none", easeStrength = 3 },
    },
    information = {},
    config = {},
    authorOptions = {},

    tocversion = 11509, -- CompressDisplay stamps WeakAuras.BuildInfo here
}

local transmit = {
    m = "d",
    d = data,
    v = 1421,
    s = "5.21.11",
}

local serialized = LibSerialize:SerializeEx({ errorOnUnserializableType = false }, transmit)
local compressed = LibDeflate:CompressDeflate(serialized, { level = 9 })
local encoded = "!WA:2!" .. LibDeflate:EncodeForPrint(compressed)

-- Roundtrip verification: decode the way WA's StringToTable does.
local body = encoded:match("^!WA:2!(.+)$")
local decoded = assert(LibDeflate:DecodeForPrint(body), "DecodeForPrint failed")
local decompressed = assert(LibDeflate:DecompressDeflate(decoded), "Decompress failed")
local ok, tbl = LibSerialize:Deserialize(decompressed)
assert(ok, "Deserialize failed")
assert(tbl.m == "d" and tbl.v == 1421 and tbl.s == "5.21.11", "envelope mismatch")
assert(tbl.d.id == "Melee Attack Status", "id mismatch")
assert(tbl.d.regionType == "text", "regionType mismatch")
assert(tbl.d.triggers[1].trigger.custom == TRIGGER_MAIN, "trigger code mismatch")
assert(tbl.d.triggers[2] == nil, "unexpected second trigger")
assert(tbl.d.customText == CUSTOM_TEXT, "custom text mismatch")
assert(tbl.d.displayText == "%c", "displayText mismatch")
assert(tbl.d.triggers[1].trigger.events:find("UNIT_THREAT_LIST_UPDATE:target", 1, true), "threat events missing")
assert(tbl.d.tocversion == 11509 and tbl.d.internalVersion == 90, "version mismatch")

local out = assert(io.open(arg[1] or "wa_attack_string.txt", "w"))
out:write(encoded, "\n")
out:close()
print("verified roundtrip OK; length " .. #encoded)
