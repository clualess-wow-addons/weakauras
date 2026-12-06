function()
    -- Custom text (%c), runs every frame so BREAKING <CC>! and TANKING can blink.
    local e = aura_env
    local n = e.segN or 0
    if n == 0 then return "" end
    local bright = GetTime() % 0.8 < 0.55
    local out = e.out or {}
    e.out = out
    for i = 1, n do
        local dim = e.segDim[i]
        out[i] = "|cff" .. ((dim and not bright) and dim or e.segColor[i]) .. e.segText[i] .. "|r"
    end
    for i = n + 1, #out do out[i] = nil end
    return table.concat(out, ", ")
end
