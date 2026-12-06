-- Melee Attack Status (rewritten 2026-12-06). One line, shown while you are in combat or auto-attacking:
--   <what you are doing>, <problems>, <threat>
-- What you are doing (first match wins):
--   NO CONTROL        you are stunned / feared / charmed (HasFullControl)
--   NO TARGET         in combat without a living hostile target
--   BREAKING CC!      auto-attacking a target in crowd control that damage breaks (list below)
--   ATTACKING         auto-attack is on
--   SHOOTING          wand / Auto Shot is on
--   BANDAGING         channeling First Aid
--   STEALTHED         stealthed (e.g. after Vanish)
--   HOLD CC           not attacking a target in crowd control that damage breaks (good)
--   NOT ATTACKING     auto-attack is off
-- Problems (added after ATTACKING / NOT ATTACKING):
--   OUT OF RANGE      not in melee range: range of your class's melee ability (Sinister Strike, Heroic Strike,
--                     Raptor Strike, Claw/Maul, Stormstrike), else of the Attack button on your bars, else the
--                     server's "You are too far away!" error
--   NOT FACING        the server said "You are facing the wrong way!" / "Target needs to be in front of you."
--                     (the game has no facing check for addons; it clears on your next swing or after one swing
--                     interval without the error)
--   EVADING / IMMUNE  your last swing was evaded / hit an immunity
-- Threat: your threat as % of the highest on your target, and a blinking TANKING in a group when you have aggro.
local e = aura_env

e.playerGUID = UnitGUID("player")
local _, class = UnitClass("player")
e.meleeSpells = ({
    ROGUE = { "Sinister Strike" },
    WARRIOR = { "Heroic Strike" },
    HUNTER = { "Raptor Strike", "Wing Clip" },
    DRUID = { "Claw", "Maul" },
    SHAMAN = { "Stormstrike" },
})[class] or {}

local function set(...)
    local t = {}
    for i = 1, select("#", ...) do
        local s = select(i, ...)
        if s then t[s] = true end
    end
    return t
end
e.facingErrors = set(ERR_BADATTACKFACING, SPELL_FAILED_UNIT_NOT_INFRONT,
    "You are facing the wrong way!", "Target needs to be in front of you.")
e.rangeErrors = set(ERR_BADATTACKPOS, "You are too far away!")

-- Crowd control that damage breaks (Classic Era tooltips checked on Wowhead 2026-12-06): attacking it is a mistake,
-- holding off is right. Polymorph (all ranks, Pig, Turtle) is matched by name prefix below.
-- Era dynamite (Rough/Coarse/Heavy/Solid/Dense, Ez-Thro) only deals damage, so it is not here.
e.breakable = set(
    -- "any damage breaks it"
    "Sap", "Gouge", "Blind",                                   -- rogue
    "Freezing Trap Effect", "Wyvern Sting", "Scatter Shot",    -- hunter
    "Hibernate",                                               -- druid
    "Shackle Undead",                                          -- priest
    "Seduction",                                               -- warlock succubus
    "Repentance",                                              -- paladin
    "Reckless Charge",                                         -- Goblin Rocket Helmet
    "Rough Copper Bomb", "Large Copper Bomb", "Small Bronze Bomb", "Big Bronze Bomb", "Iron Grenade",
    "Big Iron Bomb", "Hi-Explosive Bomb", "Thorium Grenade", "Dark Iron Bomb", "The Big One", -- engineering
    -- fears: "damage caused may interrupt the effect"
    "Fear", "Howl of Terror", "Psychic Scream", "Intimidating Shout", "Scare Beast", "Turn Undead")

function e.IsAutoAttacking()
    local isCurrent = (C_Spell and C_Spell.IsCurrentSpell) or IsCurrentSpell
    return isCurrent and isCurrent(6603) and true or false
end

local function targetCC()
    for i = 1, 40 do
        local a = C_UnitAuras.GetAuraDataByIndex("target", i, "HARMFUL")
        if not a then return nil end
        local n = a.name
        if n and (e.breakable[n] or n:find("^Polymorph")) then return n end
    end
end

local attackSlot, attackScanAt = nil, -10
local function findAttackSlot(now)
    if attackSlot then
        local t, id = GetActionInfo(attackSlot)
        if t == "spell" and id == 6603 then return attackSlot end
        attackSlot = nil
    end
    if now - attackScanAt < 5 then return nil end
    attackScanAt = now
    for s = 1, 120 do
        local t, id = GetActionInfo(s)
        if t == "spell" and id == 6603 then attackSlot = s return s end
    end
end

-- true / false, or nil when nothing can tell
local function inMelee(now)
    local spellRange = C_Spell and C_Spell.IsSpellInRange
    for _, spell in ipairs(e.meleeSpells) do
        local r
        if spellRange then
            r = spellRange(spell, "target")
        elseif IsSpellInRange then
            local v = IsSpellInRange(spell, "target")
            if v ~= nil then r = (v == 1 or v == true) end
        end
        if r ~= nil then return r end
    end
    local slot = findAttackSlot(now)
    if slot then
        local v = IsActionInRange(slot)
        if v ~= nil then return v == 1 or v == true end
    end
    return nil
end

-- threat on your target (raid, or party + pets + you)
local raid, raidpet, party, partypet = {}, {}, {}, {}
for i = 1, 40 do raid[i], raidpet[i] = "raid" .. i, "raidpet" .. i end
for i = 1, 4 do party[i], partypet[i] = "party" .. i, "partypet" .. i end
local top, mine, tanking
local function addThreat(unit)
    if not UnitExists(unit) then return end
    local isTanking, _, _, _, value = UnitDetailedThreatSituation(unit, "target")
    if value then
        if value > top then top = value end
        if UnitIsUnit(unit, "player") then mine, tanking = value, isTanking end
    end
end
local function updateThreat()
    e.threatPct, e.tanking = nil, false
    if not (UnitExists("target") and UnitCanAttack("player", "target")) then return end
    top, mine, tanking = 0, nil, false
    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do addThreat(raid[i]) addThreat(raidpet[i]) end
    else
        for i = 1, GetNumSubgroupMembers() do addThreat(party[i]) addThreat(partypet[i]) end
        addThreat("player")
        addThreat("pet")
    end
    if mine and top > 0 then
        e.threatPct = mine / top * 100
        e.tanking = tanking and true or false
    end
end

-- colors (and the dim half of blinking ones)
local GREEN, RED, ORANGE, YELLOW, BLUE, PURPLE = "4dff66", "ff4040", "ff9900", "ffd100", "66ccff", "b380ff"
e.segText, e.segColor, e.segDim, e.segN = {}, {}, {}, 0
local function add(text, color, dim)
    local n = e.segN + 1
    e.segN = n
    e.segText[n], e.segColor[n], e.segDim[n] = text, color, dim or false
end

function e.Refresh(allstates, now)
    if UnitIsDeadOrGhost("player")
        or not (UnitAffectingCombat("player") or e.attacking or e.shooting) then
        e.segN = 0
        allstates:Remove("")
        return
    end
    e.segN = 0
    local hostile = UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDeadOrGhost("target")
    local cc = hostile and targetCC() or nil
    local primary
    if HasFullControl and not HasFullControl() then
        add("NO CONTROL", PURPLE)
    elseif not hostile then
        if e.shooting then add("SHOOTING", GREEN) else add("NO TARGET", ORANGE) end
    elseif e.attacking then
        if cc then
            add("BREAKING CC!", RED, "5a1010")
        else
            add("ATTACKING", GREEN)
            primary = true
        end
    elseif e.shooting then
        add("SHOOTING", GREEN)
    elseif UnitChannelInfo("player") == "First Aid" then
        add("BANDAGING", BLUE)
    elseif IsStealthed() then
        add("STEALTHED", BLUE)
    elseif cc then
        add("HOLD CC", BLUE)
    else
        add("NOT ATTACKING", RED)
        primary = true
    end

    if primary then
        local speed = UnitAttackSpeed("player") or 2
        local window = math.max(1.5, speed + 0.6)
        local melee = inMelee(now)
        local outOfRange = melee == false or (melee == nil and e.rangeAt and now - e.rangeAt < window)
        if outOfRange then
            add("OUT OF RANGE", ORANGE)
        elseif e.facingAt and now - e.facingAt < window then
            add("NOT FACING", ORANGE)
        end
        if e.attacking and e.missAt and now - e.missAt < 4 then
            add(e.missType == "IMMUNE" and "IMMUNE" or "EVADING", YELLOW)
        end
    end

    if e.threatDirty then
        e.threatDirty = false
        updateThreat()
    end
    if hostile and e.threatPct then
        local pct = e.threatPct
        local color = GREEN
        if e.tanking then color = "ff3333"
        elseif pct >= 80 then color = "ff7f00"
        elseif pct >= 50 then color = YELLOW end
        add(string.format("%d%% THREAT", pct), color)
        -- solo you always tank; the tag only means something in a group or raid
        if e.tanking and IsInGroup() then add("TANKING", "a335ee", "3d1758") end
    end

    allstates:Update("", { show = true })
end

e.threatDirty = true
