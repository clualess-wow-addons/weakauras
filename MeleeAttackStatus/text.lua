function()
    -- Custom text (%c), runs every frame so alerts can blink: BREAKING CC! and TANKING for as long as they
    -- last, spoken alerts (OUT OF RANGE, NOT FACING, NOT ATTACKING) for their first 1.5 s like a DBM warning.
    local e = aura_env
    local n = e.segN or 0
    if n == 0 then return "" end
    local now = GetTime()
    local bright = now % 0.4 < 0.25
    local out = e.out or {}
    e.out = out
    for i = 1, n do
        local dim, untilTime = e.segDim[i], e.segUntil[i]
        local blink = dim and not bright and (not untilTime or now < untilTime)
        out[i] = "|cff" .. (blink and dim or e.segColor[i]) .. e.segText[i] .. "|r"
    end
    for i = n + 1, #out do out[i] = nil end
    return table.concat(out, ", ")
end
