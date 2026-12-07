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
--   OUT OF RANGE      not in melee range: farther than ~10 yards (CheckInteractDistance), else out of range of
--                     your class's instant melee ability (Sinister Strike, Hamstring/Sunder Armor..., Wing Clip,
--                     Claw/Bash, Stormstrike), else of the Attack button on your bars, else the server's
--                     "You are too far away!" error
--   NOT FACING        the server said "You are facing the wrong way!" / "Target needs to be in front of you."
--                     (the game has no facing check for addons; it clears on your next swing or after one swing
--                     interval without the error)
--   EVADING / IMMUNE  your last swing was evaded / hit an immunity
-- Threat: your threat as % of the highest on your target, and a blinking TANKING in a group when you have aggro.
-- Voice (spoken once when it starts, like DBM; each can be switched off under Custom Options):
--   "Out of range"   auto-attacking in combat while out of melee range for 0.3 s
--   "Not facing"     auto-attacking while the server says you face the wrong way
--   "Stop attacking" BREAKING CC!
--   "Not attacking"  auto-attack stopped mid-fight and stayed off 1.5 s while the target is in melee range
--   "Tanking" / "Not tanking"  in a group, when you gain or lose aggro on your target (also "Tanking" when you
--                    already have aggro on the first target of a fight); switching targets is silent
-- No voice for the rest (NO TARGET, EVADING/IMMUNE, NO CONTROL, stealth, bandage, HOLD CC).
local e = aura_env

-- The game's own error feedback, which this aura replaces (each switch is under Custom Options, on by default;
-- applied every time the aura loads, i.e. at login and /reload):
--   hideGameErrors   the red error text in the middle of the screen ("Out of range", "Not enough rage"...).
--                    Only the game's own errors are stopped; addon messages and yellow quest progress still show,
--                    and this aura still sees the errors (it listens to the event itself).
--   muteErrorSpeech  your character's spoken error lines (game setting Sound_EnableErrorSpeech).
do
    local c = e.config or {}
    if c.hideGameErrors ~= false then
        UIErrorsFrame:UnregisterEvent("UI_ERROR_MESSAGE")
    else
        UIErrorsFrame:RegisterEvent("UI_ERROR_MESSAGE")
    end
    local setCVar = (C_CVar and C_CVar.SetCVar) or SetCVar
    if c.muteErrorSpeech ~= false then
        setCVar("Sound_EnableErrorSpeech", "0")
    else
        setCVar("Sound_EnableErrorSpeech", "1")
    end
end

e.playerGUID = UnitGUID("player")
local _, class = UnitClass("player")
-- Instant melee abilities only: "on next swing" abilities (Heroic Strike, Cleave, Raptor Strike, Maul) report
-- in range at any distance on Era (seen in game 2026-12-07: Heroic Strike true at 10+ yards).
-- The first one the game answers for is used, so stance-locked ones are backed up by others.
e.meleeSpells = ({
    ROGUE = { "Sinister Strike", "Kick", "Gouge" },
    WARRIOR = { "Hamstring", "Sunder Armor", "Rend", "Overpower", "Pummel", "Bloodthirst", "Mortal Strike",
        "Shield Bash", "Revenge" },
    HUNTER = { "Wing Clip", "Mongoose Bite" },
    DRUID = { "Claw", "Rake", "Shred", "Bash" },
    SHAMAN = { "Stormstrike" },
    PALADIN = {},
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
    -- farther than ~10 yards is out of melee for sure (works on attackable targets in combat too)
    if CheckInteractDistance and CheckInteractDistance("target", 3) == false then return false end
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
e.InMelee = inMelee -- for the offline test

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

-- Voice alerts (DBM style: spoken once when the problem starts, on the Master channel like DBM).
-- Clips: Interface\AddOns\ClualessWeakAuras\sounds\*.mp3 (copied from this aura's sounds/ folder; WoW only
-- finds files that existed when the game started, so restart it once after copying). If a clip is missing,
-- the matching DBM VEM voice line plays instead when that voice pack is installed.
local SOUND_DIR = "Interface\\AddOns\\ClualessWeakAuras\\sounds\\"
local VOICE = {
    outofrange = { file = "outofrange.mp3", dbm = "movemelee" },  -- attacking in combat, target out of melee range
    notfacing = { file = "notfacing.mp3" },                        -- swings fail because you face the wrong way
    stopattacking = { file = "stopattacking.mp3", dbm = "stopattack" }, -- auto-attacking a CC'd target
    notattacking = { file = "notattacking.mp3" },                  -- auto-attack dropped in combat, target in melee range
    tanking = { file = "tanking.mp3", option = "tanking" },         -- you gained aggro on your target (group only)
    nottanking = { file = "nottanking.mp3", option = "tanking" },   -- you lost aggro on your target (group only)
}
local DELAY = { outofrange = 0.3, notfacing = 0, stopattacking = 0, notattacking = 1.5 }
local FLASH = 1.5 -- seconds an alert flashes after it starts, like a DBM special warning
local QUIET = 3   -- an alert that ended less than this many seconds ago is not spoken again

local function speak(key)
    local c = e.config or {}
    local v = VOICE[key]
    if c.voice == false or c[v.option or key] == false then return end
    local willPlay = PlaySoundFile(SOUND_DIR .. v.file, "Master")
    if not willPlay and v.dbm then
        PlaySoundFile("Interface\\AddOns\\DBM-VPVEM\\" .. v.dbm .. ".ogg", "Master")
    end
end

local since, spoken, endedAt = {}, {}, {}
-- Tracks one alert; speaks it once per occurrence and returns the time its flashing stops (nil when inactive).
local function alert(key, active, now)
    if not active then
        if since[key] then endedAt[key] = now end
        since[key], spoken[key] = nil, nil
        return nil
    end
    since[key] = since[key] or now
    local start = since[key] + DELAY[key]
    if now < start then return nil end
    if not spoken[key] then
        spoken[key] = true
        if not endedAt[key] or since[key] - endedAt[key] > QUIET then speak(key) end
    end
    return start + FLASH
end
e.Alert = alert -- for the offline test

-- colors (and the dark half of blinking ones). DBM look: big Friz Quadrata, thick outline.
local GREEN, RED, ORANGE, YELLOW, BLUE, PURPLE = "4dff66", "ff4040", "ff9900", "ffd100", "66ccff", "b380ff"
local DARK_RED, DARK_ORANGE = "5a1010", "5a3600"
e.segText, e.segColor, e.segDim, e.segUntil, e.segN = {}, {}, {}, {}, 0
-- dim: blink color; untilTime: blink only until then (nil = blink for as long as it is shown)
local function add(text, color, dim, untilTime)
    local n = e.segN + 1
    e.segN = n
    e.segText[n], e.segColor[n], e.segDim[n], e.segUntil[n] = text, color, dim or false, untilTime or false
end

function e.Refresh(allstates, now)
    if UnitIsDeadOrGhost("player")
        or not (UnitAffectingCombat("player") or e.attacking or e.shooting) then
        e.segN = 0
        for key in pairs(DELAY) do alert(key, false, now) end
        allstates:Remove("")
        return
    end
    e.segN = 0
    local inCombat = UnitAffectingCombat("player")
    local hostile = UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDeadOrGhost("target")
    local cc = hostile and targetCC() or nil

    local state
    if HasFullControl and not HasFullControl() then state = "nocontrol"
    elseif not hostile then state = e.shooting and "shooting" or "notarget"
    elseif e.attacking then state = cc and "breaking" or "attacking"
    elseif e.shooting then state = "shooting"
    elseif UnitChannelInfo("player") == "First Aid" then state = "bandaging"
    elseif IsStealthed() then state = "stealthed"
    elseif cc then state = "hold"
    else state = "notattacking" end

    local melee, outOfRange, notFacing = nil, false, false
    if state == "attacking" or state == "notattacking" then
        local speed = UnitAttackSpeed("player") or 2
        local window = math.max(1.5, speed + 0.6)
        melee = inMelee(now)
        outOfRange = melee == false or (melee == nil and e.rangeAt ~= nil and now - e.rangeAt < window)
        notFacing = not outOfRange and e.facingAt ~= nil and now - e.facingAt < window
    end

    alert("stopattacking", state == "breaking", now)
    local rangeFlash = alert("outofrange", state == "attacking" and inCombat and outOfRange, now)
    local facingFlash = alert("notfacing", state == "attacking" and notFacing, now)
    local droppedFlash = alert("notattacking",
        state == "notattacking" and inCombat and e.droppedAt ~= nil and melee == true, now)

    if state == "nocontrol" then add("NO CONTROL", PURPLE)
    elseif state == "notarget" then add("NO TARGET", ORANGE)
    elseif state == "breaking" then add("BREAKING CC!", RED, DARK_RED)
    elseif state == "attacking" then add("ATTACKING", GREEN)
    elseif state == "shooting" then add("SHOOTING", GREEN)
    elseif state == "bandaging" then add("BANDAGING", BLUE)
    elseif state == "stealthed" then add("STEALTHED", BLUE)
    elseif state == "hold" then add("HOLD CC", BLUE)
    else add("NOT ATTACKING", RED, droppedFlash and DARK_RED, droppedFlash) end

    if outOfRange then
        add("OUT OF RANGE", ORANGE, rangeFlash and DARK_ORANGE, rangeFlash)
    elseif notFacing then
        add("NOT FACING", ORANGE, facingFlash and DARK_ORANGE, facingFlash)
    end
    if state == "attacking" and e.missAt and now - e.missAt < 4 then
        add(e.missType == "IMMUNE" and "IMMUNE" or "EVADING", YELLOW)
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
        add(string.format("%d%% THREAT", math.floor(pct)), color)
        -- solo you always tank; the tag and the voice only mean something in a group or raid
        if e.tanking and IsInGroup() then add("TANKING", "a335ee", "3d1758") end
        if IsInGroup() then
            local guid = UnitGUID("target")
            if guid ~= e.tankGUID then
                -- new target: remember its state quietly, except aggro on the first target of the fight
                if not e.tankGUID and e.tanking then speak("tanking") end
                e.tankGUID, e.wasTanking = guid, e.tanking
            elseif e.tanking ~= e.wasTanking then
                e.wasTanking = e.tanking
                speak(e.tanking and "tanking" or "nottanking")
            end
        end
    end

    allstates:Update("", { show = true })
end

e.threatDirty = true
