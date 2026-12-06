# Melee Attack Status

One status line above screen center for melee in WoW Classic Era, shown while you are in combat or auto-attacking:
**what you are doing**, then **problems**, then **threat**.

## What you are doing

The first one that applies:

| Text | When |
|---|---|
| **NO CONTROL** (purple) | You are stunned, feared or charmed (`HasFullControl`) |
| **NO TARGET** (orange) | In combat without a living hostile target |
| **BREAKING CC!** (red, blinking) | Auto-attacking a target in crowd control that damage breaks (list below) |
| **ATTACKING** (green) | Auto-attack is on |
| **SHOOTING** (green) | Wand or Auto Shot is on |
| **BANDAGING** (blue) | Channeling First Aid |
| **STEALTHED** (blue) | Stealthed, e.g. after Vanish |
| **HOLD CC** (blue) | Not attacking a target in crowd control that damage breaks (correct) |
| **NOT ATTACKING** (red) | Auto-attack is off |

## Problems

Added after ATTACKING or NOT ATTACKING:

- **OUT OF RANGE** (orange): live check of your class's melee ability range (Sinister Strike, Heroic Strike,
  Raptor Strike, Claw/Maul, Stormstrike); otherwise the Attack button on your action bars; otherwise the server's
  "You are too far away!" error.
- **NOT FACING** (orange): the game gives addons no facing check, so this comes from the server's
  "You are facing the wrong way!" / "Target needs to be in front of you." errors. It clears on your next swing
  or after one swing interval without the error.
- **EVADING / IMMUNE** (yellow): your last swing was evaded or hit an immunity.

## Threat

Your threat as % of the highest on your target (raid, or party with pets), colored green < 50 %, yellow
50–79 %, orange ≥ 80 %, red when you have aggro, plus a blinking purple **TANKING** in a party or raid.

## Crowd control that counts

Checked against the Classic Era tooltips ("any damage breaks / may interrupt the effect"):

- Rogue: Sap, Gouge, Blind
- Mage: Polymorph (every rank, Pig, Turtle)
- Hunter: Freezing Trap, Wyvern Sting, Scatter Shot, Scare Beast
- Druid: Hibernate
- Priest: Shackle Undead, Psychic Scream
- Warlock: Seduction, Fear, Howl of Terror
- Paladin: Repentance, Turn Undead
- Warrior: Intimidating Shout
- Engineering: Rough Copper Bomb, Large Copper Bomb, Small Bronze Bomb, Big Bronze Bomb, Iron Grenade,
  Big Iron Bomb, Hi-Explosive Bomb, Thorium Grenade, Dark Iron Bomb, The Big One, Goblin Rocket Helmet
  (Reckless Charge)

Not counted: stuns and roots (damage doesn't break them) and dynamite, which only does damage in Era.
Matching uses English debuff names.

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!9UttVTrs2TodWKfmblM4GmhMDputVXBiZqtrjBRDwVwgGF0sIBOevAsAVdmCyk2DrYEDZUj6QBjrp7ShmYHCE(j4Z5KbYFG8lWyqq(bShc2ZlqaYX8EVQ6pzl7zgKeHzK6U6x9EV6vVVRY364BV(2o325F(VEZp2XvUXJVDI46OzlccxZJMzRFORFGVWW1zZF5zcpHG1jkIB)c24iEuS8pY9TxfeECiFTyY2nI5J7zzAE(Rx4ETW5PUorR(N(Z38r2XYOG1iYNUXHhjMht)5nlWPnokKhX)G52b(lCxwRRJqAV56oXrb3LRiLKifZZ1x8qMAmx)LS9y(brnzbXrSGfSqU)srtCi2cUn8D8zwepCPaasCj3rSN761X(aq96X2geZUki2ZHnpuWFrtw0k4VrTEJAbDrGRF08EMNpX06nU(kjHBGFTUlc8J28rhh6(s2FFm3b5D2Kj)EoWVii20IUlY(Fn33vnRdTGLqy0XFJtCinWSiqwfkfWA2r(Vj4suki8xgT6p9v4BOO8T)jDJu)zn31)p8HZx467kx9h(WWTJwSqkI6)N9nYvCNGR(1Q3)GxNjNV(w)3lI9TrAvVrng8ZDVlRh9zwe8Dw97y3Ojlm2xcYgr4wgTxWKbSUwMD(7gC(jSh1R3J)ug33HnPZ50i2CF2CyB4fTiu6fyZ9yc2rmoSUMj8Vm3W(WWIwsXYZzbHS20xCxGdFeRniTf(SqruCOpZWGj8DYn15HUlxfbZ)er0e31I6ny3H1U1NZEe87h8GCqI79iziDGq2x(v03uVFe(v6Dy3J5cVVpOsWCcOXYWHJ76ewTV76N5(80VdZhEf(OXV1EXcdwRwS61rWrzcQOPy0g0744aDi80lWlieMAdCk0i4EcIl4DJFBOHIn1l6e2ZN9zil(trM3jiJ6(UEPWQfzr85EIwG2JnpQoaytMb8FnQHG9kudDS7lf7Rvp(cL6Xp5h8QiGFxc6DN)Z(6yF9l1c1p8FS5Jc8v2Ntwfgef5jU4dA3AFl7vc7xybAj(r)Ez8C6HlcfGjU14lmhounI86B9JVyyNVW0Agz1mR3OZ62zctp2qZopXS0ywMNyE(S(dg3P7qZ(fh188cdoPJ1jMtM170oNFs2OeHafZzpDK1W(SXautM1z6KrwMxy2zYmI9GHhDXUJoDWmtlRrwZoZC84oNyY6n0C6dh)ueD97CgmI(LZgmEmqYPNpyYSjNAHyy4GXtMn9I(DMy(qLhg2jwJMEXmRrJXLU6tSJT6CMP(L3OSnjd)3Go0ekFGDJ9DJMJ(EfHV2b8mUybA8hEQ5WloE6Wxj3i88g4iR92pzUcfw(GHQSw6wXyykUx)Mz96amfjcEB95Nk4ErRE79V(hoj1pa3ZJiSeDhctSjOn2k15WeLwa5xxWu6bHTyM0E7dtG6)V2HRIE)V0gDQ3W)pD)oHk5hJ5kXWmKPLdlka8MTpt(lzUrGD9DjZmzsCSE9AcX9ODXMS5Gdg(sb5Nbm6Jcd8(24bo4Q8(qt8at79OxyJk2mnuEMbgNNpa8vUra75WGaGjohfTYIeFelkmwOCQ5jfvrK8AhVpISyXnqLfCa7vtMQvjuukh2KRccIEFSCL6rVlu9o4RYAFLqJANIdU95haicmil9P1sIxbxc15h0GqPeCy7V0G0gGzbrp47NolK4TujazgggekFgGHNxKOk(xbuhmqjOPKTW0RGwKI47bhemvIIcaQJALjMYh(BhrMsjz2WrNmZ8jGY5SPNF8GHGoQz)kLEZalL45MkxA4lbXH2ItMoOp96U)3AxPeDYwsGdmr2uz)omNaLFz698zSqlK0fG2sNJAWG6Wk(MncFHdYiQ0mfHcDoPiw05KsBFU(k79A7UT0SO411Rj(RcmRErR0zZ57sPAupBzcF38jD6dkFGYsHHhC2ztp30OrvBUiGk(iNad2NZeG38oEYSvS(7Fp)g82smCguv40DhZsvE89DdJ2M3iVs1WBYzvXyr7qIk2IAwAf3C3DSBK1QYx2KPJlT2Rms4oSwEVLIwdKyDiDsgthd4DZmj7qTSelcfYv5tBa28v5yU5VGd5uCPqN0WzboI)LFWBGIi)nuYgxkoaM1RJcSHslKqUh)WM)xVrLmkLA8V6w36wFqiNslrE4B)RQ1fkTj6N91obZu548pczUy8FcgvvuYjREO4Qq3OiWE8G2hC4D3)G72(WgTyJ8funIGH3QGR8zxTY1tqwGCWaem1SdwpNtfkKlUdixEynGsm2JUAf81e4DGkax(4MShTjmas2ETeFwj0Emc)t3byw9fUHYiguZN9kg4lq2qJ5ZhX6n68jwJgMi)tMOmk2h8va1YUqaVJpyVIhUgEQ(PC5XXEE9ub8BKIkL2zQPw2cdcGUclEGdIHljxrbYiugO84OqqA5D969PkeuuyaZw7GcrCyWvPPCa6AarC4RXurOQMH9cpxyfpx4HAge(7mzsNEebs(jFqEidiihccWXNoA0K8WXUcDBThd1zzJxb1xLd6UDoVFNtYdoiNarNhYYhtY9oUoAmpXSZWjNcjXL8JotkuQkATSfJVasUL9eowqTMVpDeKyzVE58HHv499vSSmiWjDhBsjHszbcKVdMQRwpJvN74aCQIhZM5EfXuIU1OPtyJoMzHUQY4BGjxtMoK)PhQ(d2MeqXlKz7XLY)gPge(CxpxWlq9XydgIOAacDFbyhDQimW1o5vf929hl(MOGSj1ZJF1ENXJb3FJHXxlPXB0K8ZHSagduBrppokkWh2Kv81CEOudha0nrpPieCRaSVXxOTIIccaV6Gz9v8TFQbtGjTKj8pUtVC6ni1vyGj5Uozijxe6RcdGNuiBpMXe1gVVq4iX02NtEtwaafPfPTmUjMToIVLyRvwXLyhP0KHY2Nk9h2TbVGuva2EGtazQ4WhBuJkPceosFiaCYrdDte01ha7siTOeVbidqseT(iMjGsFsf8NPigOsKqSR4svdZqRXvUyQkmQ1zGwcIJjKxWhQMNYLidMYDs2Cx5UCLaWwY6iPjCucRQgiHKjPRsGSKZwggeVbCzlO5acRlbfZLWOTQvrro1kKA2rSPaRHpw3qnSrJAP5gsk7Ay6HpNdiiOnAcmglYgHP(xsb)SgDYut41VeIfx0MWG9vnjqEAhlRbJSuavWojfKtNIXQvquWgb7vZtrjqpp3nPG33sTwaOrtiei0kk97JpfQs9CnxLzyrF)RA8mAz(CDxW0R(Ks)bf(O6Pf7R(gMOIUFz56pMeeh2r1n(PgQUdSB7YqXKgk3CDqijNuvEYrpt(CDwfzzuuQfwuIefRvHqDuDOGPzD70x5Qtz9c(sWIWMDCNbdn7pJsxeSTNn48JTGiRkj07XuU53olzuRixTpvXtxmACZBY7tJAOjsV3BecsveuAmd5ig8IC3ivEfO6Szpnamg4o5tXjFZVDPOJCmv8iU258QaphYzXIf4hPMt2IDrG321bHBwXWu5WibVaCYEH7YMSjXHrEIgiWuslaLNVLH9xITHAWNkYEle5iF6Sf(MBKGv3kiE5Q96faURe7DQGF529gh456SxFHVeccy(Y7InrSbSs82YCGOVsTaGklsX9yGQvqXrTajojwWUAQL3j9pXG7VTKOZns1)uJX8n4M6jaVq2uDbploWdV)FaehgSuNYRXXHcXljpsH8nmZflaLBYgDleLWhmAXYTH3hBdYF0vaKBIImOqpgD4Qq0PUZHja5k)TIjkXqoHXUo6f2kyxgeft9bjNZ3fKb4ztOl48vJiHtm5b47ddDfpem5FbuNPTD88yPcLwcO62iUV935fjYBCpoOIMGjCrc(M7Tcnl)oGoatNeGXrywadcg0Nk8wl0Rzs1K1laQcpK1fYmg36gIuO8GJxJgeDbR)xkshSR7YYdnaELDsOWhcjAOD1GGrJNa0PU3186nEbsO6N0bNSki0nED2Kzg95HVO4mNaUPq0b1VaVcRnH)sOmgb2LNeZaS6a5dzgAlbBESemwxZ3QI3hgVrhOxP8Q1RHjrSwWvEO7TjuAa4ixi3AVcJyzdMuRP1OFK7Axho1rRXyIdAnEWbxxbKBaXPOJBTsj4Nln8YnvPPkIHRSxCyivhl42BgfSLYfq)mmzna0RnWyyfhkFCJmSrnqj5T6hEy77PojgkQdGdvD(yuMYHdvjK0RNMnZf)7(T3nIhh(uVzy6dDG8pKTorqp0NhX7UDainUUUHcJGmYfL3DSo74PdnkezKQMOqxKYFUofp3mEl0hCHzRAPto)KpZNc27)WfGtV6g)dPU5nA0OizkeboN4qfmzShEiQ6NT5(zDW4U73USGdPvN0PvN6hGMdZWwv9OdibKRn1n6oeQg4ViOE2CkiQun8Go5dvRSWPEed3HlSYYrY8YXCdN19PeaODIRy3T4k(rShCJBnLfn6gDIknsLsZ(huHwt1Ry53TfAHLImH7K7UJcUii1(9uA9njvdyrqjudQEROAoG84JqZPs7QU(uBwY2o1z6H8Lfv44rSQTBP)oW3kThMOubBblbl4F2DdhQnVEH8SRiPYWc5qMr3D6kzikhs)ED6rWItB(1OCxSlYH7Iof1VeqAriVzeR5XlX(dJcyLwd6z7sCRBFuWtpHBhnkOxM)zafHfrHARnCN0L17fkvG3H9N8gS8ulUevq9QRSf3LvXlvSGUPK5rRSu9qvbHfl(Jvpek2Mul3WXwo(zSnIij8haOKI1uGG)EdwUibO(pWau9knZ9)1k73MM6ZCFEko0NEp(gD69OZz9NuVtRJ8ObXcrqcnjKwJh61ueL8XCysB5hSbBro2isipjmCyzdoOKFvn01XAQBulxicmmJ51qs9s13kSJuuNWvorH(ChTbu4FSqxSBFre31tOj1y3Oy6UNq4TSQnQdqtTGgu6Opgxu6s7GhospCjnAKOdK4VtOrsH2QPwqMKGKMzRJDCRvsSfNC5eqjxJA57J9f2ul4ZWnfblRt)APB9CI3uba5tJ6oa6IhnUs7qqoXu17e7Uxd0UDZki)ajA956uV0zTKt7dcvCE86tWoHCMynukHSo6RmN6IwbVrPHuQOnkC8k3mbghpF57GgjQ)nkpwzQqbhtbjRPkv9TufTCXHrXMkHnqL6X6lf0oNqbSZcmpb7EeK)TS9B3opyPY9KN2njWYXkTXtHa70kcjK2mE5DwX9wGzjN2FQaFHmX10j4TARjZYSFt2iQxRnzFH5WHJEAtw3HtH3UyQ1fdXMgzCFNflo8qu3zXI73((Tvp9l(fT1p5SV6Pdp0gVwrWtZV3N3gEQw6vfQzU7ruZ07MuZKluvrpHTRW9s9icl2kealVgvF1S(m2(A7inI9ZELUZs(pppVK9kEvP8PE8uIqLY8oxnc30bkvW7rFO2IrHNGNCrfQuywnjMXDOsDGnQE0PFKbT6AyL1Qe1TYsFA9n25y8vR7mnQu27HwI1bxkQBKJbuM)LoPScOqjIto5LJyF)94KEnZQqYuW5TIK22a1sOlPyNwLJoBWCaVj0DnpCBISV4rnLs4Idx2ZfQMzKD0wgj2anYFQMupEsogQsXwYDhkuz7Iim5yHa0rgDnuNhqcXuh(LrIvyJDos5CB8LPhiH2jdqcV5ptmdTvUXd473E)2LYPC35MEGmPmCby0c6Yhf9oCDbjrrr8osK8ZK0IuNegvGrMvawAr6bJzubEtpsndLpSc4fYho5mZQCFp9m2QAYLf00m0hW2oWxwFk3zCP2lYeOvimjNm693KpxrwWq(8chT1OobACKIonoO0KUcY2MUdvR5rRATMFD99B9GMAC9zS2ToSr5BRdDGAhTBfvfUYQJwKuvLgE9nic5H6PdHPJJgIzxdeLzjw8A2ypsZLfsNphnQwHp)HgMzlT7Dak9ocLN0PdMq7BGizN9wvKOyQJ5nBvlA9TPipH1d9iin9kPy(lQs2DBHqr6lGi2qFcygjHW3LRYRvv8Qs8oVTjfVGtvLUAw2p59uNpxNkuE3yRULZPav67uWxSvdO3HIs1KuIi)RjWb5GCp4hJY73iDE8rSpV9oG)ZxaPSCdG)GsGRKPLZsSU6wR1sDt6RBChN7ChM6c)a7daQAOtIOr(7uLegrDxj8UIVvsz49l1xIQLQZwyTG7lbaxlun5i3PjcSdMDC1seuUJ5KtPBRDXP0B1NljgkMFV79ab12275S)p)bFUrJDvrYYxqDPzH8fG8YO7GsYrG9vQBntTkV1nV9Nu7n5(NFHXDSFTmEULyjE5y(Kp(TFY3aVohSnWfLVZ3WJJwfeoAdD5zQ11lG78KUs3xk(yR1XErU16coOS)43oO2xhlfZ8XR3)kl64bXbNhX9e(r4JH)MyqhCX23(J(JuxK95EprDFD(xdVwDPXV1xlfElO)1q82F0RX)5k4QO7RUki05PH8nV6P6hSOTVF1ha)CqSRZBU(0P95rVaLnaJhH3mNqWVZWbNB(6qA1HwQDX8hVTC(dADWbT2)2x(V)R)F(
```

## Files

- `init.lua`: the logic (range, CC, threat, status line).
- `trigger.lua`: Trigger State Updater, reacts to auto-attack, error, swing and threat events; re-checks
  every 0.1 s.
- `text.lua`: custom text, runs every frame so BREAKING CC! and TANKING blink.
- `test.lua`: offline scenario test against a fake client: `lua MeleeAttackStatus/test.lua`.
- `generate.lua`: builds the import string and writes it into this README: `lua MeleeAttackStatus/generate.lua`.
  The uid is fixed, so importing a regenerated string offers **Update** and keeps your position.
