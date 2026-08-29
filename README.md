# weakauras

Custom WeakAuras for WoW Classic Era.

Each aura has its own directory containing the ready-to-paste import string
(`<Name>.txt`) and the `generate.lua` script that produced it.

## Melee Attack Status

`MeleeAttackStatus/MeleeAttackStatus.txt`

Shown only while in combat, above screen center:

- **ATTACKING** (green) / **NOT ATTACKING** (red) — whether melee auto-attack
  is running, tracked via the `PLAYER_ENTER_COMBAT` / `PLAYER_LEAVE_COMBAT`
  events (which fire on auto-attack toggle, despite their names).
- **NN% THREAT** — your threat on the current target relative to the group's
  highest (`UnitDetailedThreatSituation` over player/pet/party/party pets).
  Colored by tier: green < 50%, yellow 50–79%, orange ≥ 80%, red when tanking.
- **TANKING** (purple) — appended while the target is aggroed on you.

Import: copy the entire contents of the `.txt`, then `/wa` → Import in game.

## Regenerating

`generate.lua` builds the aura table and encodes a real `!WA:2!` string using
the LibSerialize/LibDeflate copies inside the installed WeakAuras addon
(paths at the top of the script), then round-trip-verifies it:

```bash
lua5.4 MeleeAttackStatus/generate.lua MeleeAttackStatus/MeleeAttackStatus.txt
```

The aura's `uid` is fixed, so importing a regenerated string offers **Update**
on the existing aura instead of creating a duplicate.
