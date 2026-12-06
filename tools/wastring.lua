-- Shared helper for the per-aura generate.lua scripts: encodes an aura table into a real "!WA:2!" import string
-- with the LibSerialize/LibDeflate copies inside the installed WeakAuras (mirrors Transmission.lua), checks the
-- string decodes back, and writes it into the aura's README code block.
-- WeakAuras location: $WA_ADDON, else the default macOS Classic Era install below.
local M = {}
M.WA = os.getenv("WA_ADDON") or "/Applications/World of Warcraft/_classic_era_/Interface/AddOns/WeakAuras"

unpack = unpack or table.unpack
local libs = {}
LibStub = setmetatable({
  NewLibrary = function(_, name) libs[name] = libs[name] or {} return libs[name] end,
  GetLibrary = function(_, name) return libs[name] end,
}, { __call = function(_, name) return libs[name] end })
dofile(M.WA .. "/Libs/LibDeflate/LibDeflate.lua")
dofile(M.WA .. "/Libs/LibSerialize/LibSerialize.lua")
local LD, LS = assert(libs.LibDeflate), assert(libs.LibSerialize)

function M.read(path)
  local f = assert(io.open(path, "rb"))
  local s = f:read("a")
  f:close()
  return s
end

function M.write(path, text)
  local f = assert(io.open(path, "wb"))
  f:write(text)
  f:close()
end

M.waVersion = M.read(M.WA .. "/WeakAuras_Vanilla.toc"):match("## Version: ([%d%.]+)")
M.internalVersion = tonumber(M.read(M.WA .. "/WeakAuras.lua"):match("local internalVersion = (%d+)"))
M.tocversion = 11509

function M.encode(data)
  data.internalVersion = M.internalVersion
  data.tocversion = M.tocversion
  local transmit = { m = "d", d = data, v = 1421, s = M.waVersion }
  local str = "!WA:2!" .. LD:EncodeForPrint(LD:CompressDeflate(
    LS:SerializeEx({ errorOnUnserializableType = false }, transmit), { level = 9 }))
  local ok, back = LS:Deserialize(LD:DecompressDeflate(LD:DecodeForPrint(str:sub(7))))
  assert(ok and back.d.uid == data.uid and back.d.id == data.id, "import string does not decode back")
  return str, back.d
end

function M.decode(str)
  local ok, back = LS:Deserialize(LD:DecompressDeflate(LD:DecodeForPrint(str:sub(7))))
  assert(ok, "cannot decode")
  return back.d
end

-- replace the ``` block that holds the import string in README.md
function M.updateReadme(path, str)
  local readme = M.read(path)
  local new, n = readme:gsub("```\n!WA:2![^\n]*\n```", function() return "```\n" .. str .. "\n```" end, 1)
  assert(n == 1, path .. ": no ```!WA:2!...``` block found")
  M.write(path, new)
end

return M
