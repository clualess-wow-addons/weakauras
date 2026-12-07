-- Threat Rank on Portrait: your place on your target's threat table (1 = you have aggro), drawn on the target
-- portrait. Ranked with ThreatClassic2 2.80's rules (core/core.lua), so the number matches its bar list:
--  * mob: your current target, only when it is hostile (ThreatClassic2 also falls back to your target's target;
--    left out here because the number sits on your target's portrait).
--  * units: in a raid raid1..N and their pets, otherwise party1..4 and their pets plus you and your pet
--    (CheckStatus). Pets count, like in ThreatClassic2's list.
--  * per unit: UnitDetailedThreatSituation(unit, mob); the unit holding aggro counts as 100 %
--    (UpdateThreatData).
--  * order: highest threat percent first, equal percent broken by higher raw threat value (Compare;
--    ThreatClassic2 default "raw percent" off, so the scaled percent).
-- Your rank is 1 + the number of units that sort above you. Nothing is shown while you are not on the mob's
-- threat table (out of combat, no hostile target).
local e = aura_env

local function hostile(unit)
    return UnitExists(unit) and (not UnitIsFriend("player", unit)
        or ((UnitReaction("player", unit) or 0) <= 4 and not UnitCanAssist("player", unit)))
end

function e.PickMob()
    if hostile("target") then return "target" end
end

local pcts, values = {}, {}
local n, me, mob

local function add(unit)
    if not UnitExists(unit) then return end
    local isTanking, _, pct, _, value = UnitDetailedThreatSituation(unit, mob)
    n = n + 1
    pcts[n] = isTanking and 100 or pct or 0
    values[n] = value or 0
    if UnitIsUnit(unit, "player") then
        me = value and n or false -- a nil threat value means you are not on the threat table
    end
end

local raid, raidpet, party, partypet = {}, {}, {}, {}
for i = 1, 40 do raid[i], raidpet[i] = "raid" .. i, "raidpet" .. i end
for i = 1, 4 do party[i], partypet[i] = "party" .. i, "partypet" .. i end

function e.Rank()
    mob = e.mob
    if not mob or not UnitExists(mob) then return nil end
    n, me = 0, nil
    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do
            add(raid[i])
            add(raidpet[i])
        end
    else
        for i = 1, GetNumSubgroupMembers() do
            add(party[i])
            add(partypet[i])
        end
        add("player")
        add("pet")
    end
    if not me then return nil end
    local rank, myPct, myValue = 1, pcts[me], values[me]
    for i = 1, n do
        if i ~= me and (pcts[i] > myPct or (pcts[i] == myPct and values[i] > myValue)) then
            rank = rank + 1
        end
    end
    return rank
end

-- 1 = you have aggro (red), 2 = next in line (orange), 3+ = white
function e.Text(rank)
    if rank == 1 then return "|cffff2020" .. rank .. "|r" end
    if rank == 2 then return "|cffff9900" .. rank .. "|r" end
    return tostring(rank)
end

e.mob = e.PickMob()
e.dirty = true
