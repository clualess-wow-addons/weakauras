function(allstates, event)
    -- Trigger State Updater. Events:
    -- PLAYER_TARGET_CHANGED UNIT_TARGET:target UNIT_THREAT_LIST_UPDATE:target GROUP_ROSTER_UPDATE
    -- PLAYER_REGEN_DISABLED PLAYER_REGEN_ENABLED PLAYER_ENTERING_WORLD FRAME_UPDATE
    -- FRAME_UPDATE is throttled to 0.2 s (ThreatClassic2's default update frequency).
    -- Like ThreatClassic2: threat-list and roster changes only mark the number stale and it is recomputed on
    -- the next 0.2 s tick; while the mob is your target's target (the client sends no threat events for that
    -- unit) it is recomputed every tick in combat; target and combat changes recompute at once.
    local e = aura_env
    if event == "FRAME_UPDATE" then
        if not (e.dirty or (e.mob == "targettarget" and UnitAffectingCombat("player"))) then
            return false
        end
    elseif event == "UNIT_THREAT_LIST_UPDATE" or event == "GROUP_ROSTER_UPDATE" then
        e.dirty = true
        return false
    else
        e.mob = e.PickMob()
    end
    e.dirty = false
    local rank = e.Rank()
    if rank then
        allstates:Update("", { show = true, name = e.Text(rank), stacks = rank })
    else
        allstates:Remove("")
    end
end
