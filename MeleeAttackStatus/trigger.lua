function(allstates, event, ...)
    -- Trigger State Updater. Events:
    -- PLAYER_ENTER_COMBAT PLAYER_LEAVE_COMBAT PLAYER_REGEN_DISABLED PLAYER_REGEN_ENABLED PLAYER_TARGET_CHANGED
    -- PLAYER_ENTERING_WORLD START_AUTOREPEAT_SPELL STOP_AUTOREPEAT_SPELL UI_ERROR_MESSAGE
    -- CLEU:SWING_DAMAGE:SWING_MISSED UNIT_THREAT_LIST_UPDATE:target GROUP_ROSTER_UPDATE FRAME_UPDATE
    -- FRAME_UPDATE is throttled to 0.1 s; it re-checks range, CC, stealth, bandage and control.
    local e = aura_env
    local now = GetTime()
    if event == "PLAYER_ENTER_COMBAT" then -- auto-attack switched on
        e.attacking = true
        e.droppedAt = nil
    elseif event == "PLAYER_LEAVE_COMBAT" then -- auto-attack switched off
        e.attacking = false
        -- stopped mid-fight (Gouge, target died, a macro without /startattack...): "Not attacking" may speak
        if UnitAffectingCombat("player") then e.droppedAt = now end
    elseif event == "PLAYER_REGEN_DISABLED" or event == "PLAYER_REGEN_ENABLED" then
        e.droppedAt = nil
        e.tankGUID, e.wasTanking = nil, nil -- a new fight starts the tanking voice from scratch
        e.threatDirty = true
    elseif event == "START_AUTOREPEAT_SPELL" then
        e.shooting = true
    elseif event == "STOP_AUTOREPEAT_SPELL" then
        e.shooting = false
    elseif event == "UI_ERROR_MESSAGE" then
        local a1, a2 = ...
        local msg = type(a2) == "string" and a2 or a1
        if e.facingErrors[msg] then
            e.facingAt = now
        elseif e.rangeErrors[msg] then
            e.rangeAt = now
        else
            return false
        end
    elseif event == "COMBAT_LOG_EVENT_UNFILTERED" then
        local _, subEvent, _, sourceGUID, _, _, _, _, _, _, _, missType = ...
        if sourceGUID ~= e.playerGUID then return false end
        -- a swing happened, so you were facing the target and in range
        e.facingAt, e.rangeAt = nil, nil
        if subEvent == "SWING_MISSED" and (missType == "EVADE" or missType == "IMMUNE") then
            e.missAt, e.missType = now, missType
        else
            e.missAt = nil
        end
    elseif event == "UNIT_THREAT_LIST_UPDATE" or event == "GROUP_ROSTER_UPDATE" then
        e.threatDirty = true
        return false
    elseif event == "PLAYER_TARGET_CHANGED" then
        e.facingAt, e.rangeAt, e.missAt = nil, nil, nil
        e.threatDirty = true
    elseif event == "STATUS" or event == "PLAYER_ENTERING_WORLD" then
        e.attacking = e.IsAutoAttacking()
        e.threatDirty = true
    end
    e.Refresh(allstates, now)
end
