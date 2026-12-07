# weakauras

Custom WeakAuras for WoW Classic Era.

Each aura has its own directory with a README containing the description and
the ready-to-copy `!WA:2!` import string in a code block, the aura's Lua
code, an offline test, and the `generate.lua` script that builds the string
(shared encoder in `tools/wastring.lua`, which uses the libraries inside your
installed WeakAuras; set `WA_ADDON` if it is not in the default macOS path).

| Aura | What it shows |
|---|---|
| [Melee Attack Status](MeleeAttackStatus/) | Status line: ATTACKING / NOT ATTACKING, OUT OF RANGE, NOT FACING, NO TARGET, EVADING / IMMUNE, BREAKING CC! / HOLD CC, stealth, bandaging, lost control, plus threat % and TANKING |
| [Threat Rank on Portrait](ThreatRank/) | Your position on your target's threat table (1 = aggro) on the target portrait, ranked like ThreatClassic2 |

Import: open the aura's README, copy the code block (GitHub shows a copy
button on hover), then `/wa` → Import in game.
