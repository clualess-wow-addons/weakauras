# Melee Attack Status

One status line above screen center for melee in WoW Classic Era, shown while you are in combat or auto-attacking:
**what you are doing**, then **problems**, then **threat**. Styled like a DBM special warning (Friz Quadrata 35,
thick outline, drawn on the HIGH layer), and the important problems are spoken once when they start, like DBM's
voice pack.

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

- **OUT OF RANGE** (orange): farther than ~10 yards (the game's interact-distance check), otherwise out of range
  of your class's instant melee ability (Sinister Strike; Hamstring, Sunder Armor and other warrior strikes;
  Wing Clip; Claw/Rake/Bash; Stormstrike), otherwise the Attack button on your bars, otherwise the server's
  "You are too far away!" error. "On next swing" abilities (Heroic Strike, Cleave, Raptor Strike, Maul) are
  never used: Era reports them in range at any distance.
- **NOT FACING** (orange): the game gives addons no facing check, so this comes from the server's
  "You are facing the wrong way!" / "Target needs to be in front of you." errors. It clears on your next swing
  or after one swing interval without the error.
- **EVADING / IMMUNE** (yellow): your last swing was evaded or hit an immunity.

## Voice alerts

Spoken once when the problem starts (and flashing for 1.5 s), on the Master channel like DBM:

| Says | When |
|---|---|
| "Out of range" | Auto-attacking in combat while out of melee range for 0.3 s |
| "Not facing" | Auto-attacking while the server says you face the wrong way |
| "Stop attacking" | BREAKING CC! |
| "Not attacking" | Auto-attack stopped mid-fight (after Gouge, a dead target, a macro without `/startattack`...) and stayed off 1.5 s while the target is in melee range. Not at a pull where you haven't attacked yet. |
| "Tanking" / "Not tanking" | In a party or raid, when you gain or lose aggro on your target. Also "Tanking" when you already have aggro on the first target of a fight. Switching targets is silent; solo is silent (you always tank). |

The same line isn't repeated while the problem lasts, nor within 3 s of it last ending. Everything else is
silent. Each line (Tanking and Not tanking share one switch) can be switched off in `/wa` → the aura → **Custom Options**.

**Install the clips:** copy `sounds/*.mp3` into `Interface/AddOns/ClualessWeakAuras/sounds/` (create the folders)
and restart WoW once; the game only finds files that existed when it started. Without them, "Out of range" and
"Stop attacking" fall back to DBM's VEM voice pack lines ("move to melee", "stop attack") if it is installed.
The clips are macOS's Samantha voice (`say`), loudness-matched to DBM's VEM clips.

## Game error messages

The aura also switches off the game's own error feedback it replaces, every time it loads (login, /reload):
the **red error text** in the middle of the screen ("Out of range", "Not enough rage"...) and your character's
**spoken errors**. Addon messages, quest progress and this aura's own alerts are unaffected. Both are
switches under **Custom Options** (on by default); switching them off brings the game's feedback back after a
/reload.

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

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game. When updating an older
version, tick **Size & Position** in the import dialog to get the bigger DBM-style text (WeakAuras keeps your
old size and layer otherwise).

```
!WA:2!9YttpoYX1zfbdhm2a2rbWbj2jUmTxlsV9YzMD1UYAwnBahsoZWOzgoMFSRfKu42KDrY2tZUP7U5WHsw6GGrqqoQFc75CAbYHCv)ciecYpaFY3cGbY98(O6URQzZDxzKKfs72D1v9QQE1773R4RD8Ben8(vV7DRU)B48p)tdx1E84izCJV9NVmi05jH2Z)8NOE4iVaBNhFuK7hl)(DMTWl2DNJIMlh99x)T2zySTN0pgF8lwejh4lVwgoTZip7OiSXN74gn3ZEvp5nXLU1OJgh4hp)7DCO7hl(LlSDcTJTf961zuGxq4)WRd)55rtTDcwwNA41G)8SXU3iDEIRt80F335pA7pAAq4XH2ZK9wnxoSB9onBEXZgTikoygoj38N9FnEH)Oy3a)Yv2ra)5o3ruN(Sig(UO8TgvXseUWpsGR1vIXiWerbcyNeghjgz7lg656F1bIJ60S2716Ite1R)Jf2(oIE1UGEFCqOWos4f4pb)34PYvjZfSZJTerZdUs6NaYYT73t0(yrNAxCstlXfT7joUwDaq8Z161RwDeUviadqZnum2nmkwSF17lG5X9kPWw04OZflTd9D9NuLMoVGr2EcP4qH9Iq7bs)R1A2hAwwnso5cba09OV4ogB(qXE4K4lcLXlc9fLkjK(o6dnyjm4tKX9CNjvOr(lddDNmng(i2LBj2R6BjEx4VV7916tWIyAQX)fM5p5tPVXVFi(v6DCN6cVVVfSKCcO2YGHJ7mlXc)yxpCjKStA4o7dC)il(L(4xHxZns6Odgaab6iZpiozvJVwgFpdWWIa3jVBwtvsHhSsbWdGQ0VD04XLevRkkZqhbecFy00sHOwH(wb7d1cskIdgEV0VnSeJbu44KDUV424U)NG4fNGSPZ31lTVQtOy7HEYQJc8hzhxg6OLOe8Fv2b72ZzEIldC9JhwV5f9A25lS9DNzJ8apOtuSDy8XFP0os2nou6pjE636ZX3q(NJ8d8LFLdq8GDEqm0uyKeMhNOJWxw)dpAMTR)F47oCSRVB00)W3n0M4TIEWrqdX)SHmN3nh(XaP)5spPuulo2E0vIUX2Xlas)q5Yq34yGA7U7D3hCN9V7D27bvQkA7lbYAFjWQmnyPVy5uxpPyvWcHDOu46lgfmBOnrazVio4o2eubk)d2bMjH4Dxof(As)DGn)KhzjE35HbaMAwe(C80qPD8JW()Kn6SOmZGbOPrtflD9JQOG8fTf1BFrVoTplHqizGrXl89LoIDfJLW74dJMAhodEQ8P2rhVWZRoiFlmWRskO6vRZjn7LajTn2s34P4jVnGgUgxqtdIIrCaCEnrgZaWqae9htKbmAU7eGddw6aGNwbadomjo2ZSNib6FP9vWzHNlSJhk9cwQwGPsEsxGAWx4gjc85o2902T7P3pqqKpIaQb9x0DkWuP17JQDrJANO3DapbOopCjFmH3R56OGCVM1oR3PnBK23OyPThiFcWQYQtQkShhldfp2gjavR7tBFwdaNKTAi28)urltccCspX6LdPKhHmEm2Zlv0zIY2ooWkLxJzJC3Cc2v0w66bYw3WICgX6eA7prEGymWXovIkcavrF2(7jwzh6atv9PYrx1YhMjGjSbCwcC(sqzM0lsssDdgZGaEGNVn)dqlhki1ZVzemXimIvZU9qxp34vIYDrEDC)acmanpwItTNfbp6pz3Ul8DWnA4SGWQvRAjEcIUR75o3ABZyDp7L7EKD0ulaEbHeKUkBzpgvfLi0y4I44aFGoIxNdTdJu9d7uKme0y)MrBBMk9(kg14GaejkSxAV6hdk3cddcZoFzvVjdkdWIiBxNmGm2EeU3WVVmev0ZaBxrPEmTLVucNka5)qsG1yOt0raS0RwABRXYi8MGwCmfmCWpizAgHNTSDfooG81hkCJHZjqotuk6WhTFjAj2DSFejhi)MBABtOlsVCnOymrGdUaimIIKV5JR1GjzBD(59VOPIgbTJrnzlTrBLSDijEtDrfPc3zZwakawHWOhjO9aECSux0QOBLC4of0(kbOLSpyEtlsnQnRWgNMeJRaCPTysyWI5GwbjngazDnqGobATkoJpoWDKuuwzLfOwuYDfwBK(oGQHSzcSy6HcPniHNSQJqvG8EyJa8XcMwwzCy75KETeo1sT14NkTPGxnb5KMlf7NgFmDyUx17ju0RLUay15t7sfjkNHJb54QiAZddsAshQGiWpnptQxjd1fAtQwpmeNb775ZbCXmxN7mo1cjabUsHGyRpZwyjcvJYjYsnx9S95zzxEEJtEx7i1k7mDcyzbsi7fePoBZrHacx9a7YZGBYq3cTUThq65SsJybbiUWzD9kOcht2cA)w5HkccIrN(AeU7ICrNAWz5IaX1eTMYWCWGmaqLtvSBLW(SlZ8yPz(GvIMmlqqMVdOXXkrXvLQ7uGT7mVelEaKoJMfrmQG5gsNHWjgI8CbI54PWIehgSCaVRgjbLdevoVBWTqr02wi6y4kHJCSn4g3dX5ZE(Cpx44M9fkgTjg3MeWr)(Gb5wvckHJHxNGNJOA)qj(TeELPUoYtG1CtCXgPKPI2hXREYTlx(Gai1C8sL6hnkucNOLnz2SyQhPFWIjtH2GMavnvQULt92(EReXfG2IugTre5pKLRcuTrraeJO9XkPhylK43SapubthNaNUWPpygMhzw620PHJn7mq1FPmkt2kCGaYIq7TK(Koc6lxduvGmQiP34KTZSfXmER7CPeo6ukObZkbD8OYUexjzCjAYmAXc5YQmogjC7gah2dA6J(iObkyguUvXKAJiVOa7GasFn)Yaxchvn3j4NDiiZrP11p1FO(T4ptEFFqF)q5eYmHM42QCP(Tg0StN2DgCEZUDRDsZsSNuO27TaIoVAaWW1uytx)XGQ9dbZHgqpHhg8Jv7YFScU9upNThZJPlEtQGF5sBbRIuN7v0w7vzG7RTLW)Fhzvm4iYWt63QbSL6dAuXhlxIBg6oVRhyX2SP6tD8zTobusTkWuoxjA7G3QdeLak)mRhkP99YNkdbbCPM6vhm54A4F7yppoiZcWZbbgvqPnbHKCrGDMvYHQ69brkkRrrjmnbEIYriJn0lIsn1ZV3(aHX8jIdxqWy)9UnBLlZx0lvMnAFtQjt2(rlbhuzpObzCrshlmYn8CFhaxDfQ5czrqwFuKj8oyhbi0lanPoQkGYjueCO45H4ZYFcDK0P9j9BcV(jGwvtZFXdU3ZD0v4)EciscSg4tTOX8KAD60QDhEuP2iJ9t3mz89oWPn(VTbPSZdG9a(YLlMblf8PJ8apqabkWggF9Cajdh6jtFkjwPUtDLEoc0yAgQaJJ2650(OZ)8Yj1UCgG(GpoaP(rUXzDVrhMQd6nAJobrBE)2fmIJwW0uLmGUNw78AxOqszMYN(9lRDgQle7a0YNw5diA2psjSrrkNeDoKHPmkxxJ5oMgA(WdbIlLJa5d)eybHdyZOfHNJQE5Y9jTdaRFehSR4picJUcrXLitjFywiUszv2knLWWdPvkizAWr1AWE0Le8UUx28SZgCCTwN1SXG(x0Q3aW)IbTU44oGfamo5L4oH1RM3evGffXVT910LT7ATnpGQqMwu)L6imjxbyoroyacEXUZJypti2kXtcalWSD0JKZbAED7sMgAdk5bgsqQboPtd8CihwaZjHpsbIRQ4YaVvaRX8POjEEOOKRadnU0DILO3IWypzfSZuSzGzg4E9r2)5HYXU3WbWGetGRtNvW3aYAr5oO9c7wpaCzsU7PGySv72nWZ1z3gGoyqgwZp(oGNkbvizIGrqGWFfcGeIWRE0FCqqHefuqOfumUcFNeI3sKepduNBmhJVsDTNNjOGyTDjw)x(FaadwGSG1Ou6yWYOpM8kk0EUO54XaXncVNSceH4dYgsK0mcW)OSQPbX80Gi9fOtFmGo1Dima7y5R0Ii3cYjCHRJAJnfoLburFqYMTZxhGbWzEiORjwbiPZcscWFklOL2HOuEr0IrJwmCredYoY5GfeOoGVUWexB2E2ajAcKWnjOOT(uKT8Rb4aiDsa6lROdQgkgu05ntQ2ZePPOoAjAO4iWVr8O7mCgY3y3zidXra3)hltB8iWITCn1cEvCsO0hClxPIG6g1EsNo19onVzo4FL71zJS30Gq3fZYgSOud7WRmhjQagbxBFSdWEdu0aMEkrfCjSbyqqJaBluCcJSr9Xat7koMdHlMRc2at8QORHbrlTGLEO4TEKDTK6WOvGJyGLbGtb2ZO9Op4pIRJnBLlg8cffpiG7iPnRSShk4wrucY5svViR2kcdozTeXtg5XWnQ(IWq0CCYqsYAaLLK0ZWGvDGELSO0SjD9gzqdbr6BLFWd27EvyVfqToONCOfNSTF5uhYUFwVUAzQP)7T2BtnE2WNQpaTfSg4csu1tK0dnSJTpAvlaBCt5smebCKlIVR158J7FwjdnJuqtnsfKEUhmtLKDvugSXO5eQOjN8d8jL9(hmge6vU0)yQy(svQyongAG1qhSYKUEby4H4Nhz7xlMtlcqjU)E5rC4CvlDyL9XGBRwHzqZ0iFL1gaMXHZZvncuT8hhuoBmgOQymTzLIWt(s8PSd2cEcBSZ0MsD8OwZ0oXW6d6KyP4oM743vC)TE0Kh1eSmLOjIjA2)Ufq1u8oo6R3g1yReLS6I28eferqK97Yu9wePbSjOO4aKEuuxW4YfJSt5ovD9PSjLDCIcCkoU4yu51J(gHfwaYikVmi8kk8P8AMuLNgMN0a4bw6KsXuyi2zbdf9fnMmGr)qDpktqmCl5CIfXUDi)NouuS0h6FB5tDk9SDGfpuCX7o3g8xOSH7mfyACOHLWzZRb)ajkdpnt)Ez6rqUHA)LrIGo9cGYCfUj44z)AaOM9C7awTgVgDmhjtyKikF(AeZUps(qpHevvm4U0FgarOji4ZHWnm6xDwWeYVaPirBr(bV5syKu7U8YnUUO1sbBOT5sckRGDkPfZratQI3GyjuHLemVgdneWkbMzrCECy4Zhq1qBxhIrCoWlTsCBXCKx42yNsI1a3f8VNJbPN6O6FGgyN70()DYRPIgkLMEfmujrhFJsIoQos9j(DApRdgek0esGjzQvWHEnfqjFudskzDbZTaprWmmRIdDErm2ooCMlkJzYOYoAkfrfRnVbyYJ4VzC6zs)4gPcpTfYEY)312ElKQy10qgB76jvtvx34fuU2j4MNnaPxOHAqTL26JWnLYzw4HdvnNJ6hN0wr4FNmhjXjIhQbojbiwz7JneKNdTTyoyrMuH5uXZQktUD5OyS4mYGnPZMT5rd7wwd9MIai5FuWTqLAiJyAaU0qtfFsS5znm37zvW03kc5uDDkxXehRr9bkhVyXStWKvCUCg48uuzuUQg5IIaVsUMys0mjtgHhCJjO7IHtEbZrc5FL8TLFwiZbs7swmbl6BPeAAwEGOn2evGK6rQkdktYA2jlS4P(Ul1ZFUy)92tVBP49KN20S38whWzXlPgPWQBkkELN8aXg51dfXPkTJ0e8PsTZ52uS6ufyqAA)44iIbadCrHuBJzr7dR5402p6dR7TWgDZ7jGHRKb0Fyeg12Op8NxD287jkpkyoMuKXHyvJLeOFmw8uVadAc8CKHpu8KGNqrtaNludse83EuEaazVsKchGs6oGJApU8vXTetMe8gg6bAVYP0fM8vacSsvrlmtvJG9afne3OiumdlDxYrhbr0iI7XnpxLOksnasfWP3hdxJAbaljUlZv1YaL(Fpq2us2O62U)fng0OfgdXsziTeSwbOTe82hwsbIh3UvDkoQ7OkHQGXHkdD(ec5GGoRzeDd83odNHTpl4AjzodgsrYKVcs4QvAE82iLR7OQOcvS20NY0wPzKa)w9JNcsoCucYTfdLKFTBlpSC9QempBDQpPgFXCRM9jAXGB18v2t96VPts1aP2yfpn6Fy7BpZPq4eYj)Dt8AUC7scyt5UZMvvBQTvaLIrT2nweWCNKXxSyzkmxVCg)rUPkjB3IM2SMFjZSAo9cIIFfMXpvr)2O5z1EFAcnOD3R69SmOS2ZAJZ99SYFeH5ppbWhFwTUNQAdPX4QSdlLcsaOySND0umXfKmG8fYax8Nyv36ILYbxeOki)l73QzpaY3tDiNarwiKpw2guiTi3MiPzZWayMUcMeKe4ZKQwfpN2mE9ZbU(Yxjxv5LNuXmdKj5bFamQpkltCSuOuVLGHn6dUUQ6CeEd7DXotzA61sxpVlbjDW0G)dL4TJbYKYzYXaJcVUks6GzbH0uuYWqVuqGARUUkYCAO)ZeUfjteoxUZJVeK)cYa5Pdbcw3NvdMqHO1yEZfVdqI(izs5cBXNw1mnYMYhg40j5jRsD5d5tJOunhyiedgnII7KYHvgLX5KMYRVlOLLOYqItK4fu6M6pURpwyNxltRmHmZKXjep3TeCxqY8LgyrU9nSAL2C0zpFiQ2DClCjeRBftw3tqiP9eTJljQj5Cos3CgTj8q9x4Q8v3PpsTRrFUnZ6BqQYLgm35TfkgfkqFbBMqzJDcAqu(iWzGwWyxKTOUJ5hFKIxNwlz8JBZ3rEHFBw0JYlYAKOHdvIiErEqs1KpwGJuXoifoyqINA7ngv6Mw0wyYwblvqPtEbbxDGyiiiWO((TqzoGchqEkobj0xNGfUVLOtZgwI2QcJ)9BE2zTFIL4OZ6dVDz)oxEgAlrP3Yz84h8aKxA843AV3Ap(P35D2t9KZ(8tp4bJWk1gEA49(f7bpLiuVwN3Bant0t80Ha((27V3(0qVV99EaaKDsREBlTs72kT8Z1R9CRKYRpVlXwI9qeOJ7SduLJoHlFywrMN0oLjkQv(mL4hpu9XCxYao)uu1sxPaxzlhtl6r861S(5Ru81c42I9vUVP2g(zVsfWU)hPJfYEfRdFFZ6W3NOUZTesn93YSK71IcUw867ihdgepfZiiq5c0HMcAy)ABag02o8eSyPlWzhIrx5GznkTdanADY8MSEZLTFMEAUk(NgeGDUsE)FuOM9m8Kd46qZK4qWrYny33YevQ224gW0vTKn3bDKO5ULlPT8z(wdw5Clavmh859KkedBDNQnKKQl)qXF6oFNEFkk4OWiogkBdqJdsMxsksAkouHcEhtrYXPUPBwn9PZRzZkF45rYMgQsUDPD0IujLr3KARxV)zh60euk5Ts4QJmQM2s6WsNSXawWELGbLkKuyKv4LMajDEnx)Pla9EtNkSZTu06ZiJX40Nwm9LYblUIdZdSwrDtkU(nWEPLDVXiGnMz3We6N1dDKFSwDMs82zhUK)ewOkG2JPaLsMkFCIX0zXPjx4Auq)qDujPImTDZPTGO0cQjLojmkCaEXwmfhC3CdcCa0HUduGt2tRoZ(MYGz7wkyDBWBGhKX0oZmQSzHow5aSAhJaJ7PMDVLtBcf8JuqQ68aSb8ZYAKZou2NEx1cmBEmWMbX6Zldv2XLIbB63sGBQeioztKuntNzlzPDgKs0RjWojwYWk4y0MZetokR58Vbq0ofPSoLiIdFXKUXyg41EUPi1rTx0mKIY2aMkxJ3eOAB)m772cP4gBczvfCnpesPaqtdvlLnj)ZeTPschOWVuwPgxkXAPk68UMlnsyM5O5AyUuIbyBzWzY0YgSELMxszfxIvwBbm5ytz4KEdzaGqweULbNjBoBSj3jPxYqZKeQV(tUHsLyRn320MktuFEtUXsV4Xsck1gMQ0V3yqjNgAxxOemQbHisSKziR(NQKXRcRanwFdXH00OFbKkLz4TgFA60S53QKtT6XPL0wUzj7w2Onh6CQBmjAFCJiuVvoyzvmMO1IneMPA6DfV1Mlm(R4fFKahxY(mSsFb1BRQP)sjEKuXuGiPdNJlEdxmnAfgYC(thQPqd)trzpjBRQBTKEO3lqV28r8TSnTt5(ozfoMRFK1q3LZSy1t0Mj9dCJ6EWFkLprV488Odf)I92O7V9y0HPI7(9Z1DgpMpPfL5kMTkys9m0U1B5CRBj6DkiBbfkr6EhdEvgwgGALkkplYu6HHrdAHVFMElXqEJBThQURkQuqapZbCIC2AM0gmMjyMKl)aT7AeSoXS4umQcHeM7ikTqjMor06QBTeANS99U39LubvDpN9F77)lkvjFU5YdIcsz(KfUogLc(2suo1Xp7q1IKQG8naPcl5lxQm((aWhJzugNOWbXSw)MfUYypWPf5nJKZJFXxDgUTjtJ3yIscNr26rrgRtUXrTinuTMyiZ0jHGa9XCPDAQjpK21A5y0yOP2xNmJe2rB4fIFYnbfdAoso4s3KMilMZkFgs3yMRSckwbn7RsCjSpjCaCj0s8jKN(j1R8Nwj5(cykBHcN0x4emGVg2pD9F9oR)X78v8VHc)k(N0Hx)5U(mdg4M9opdV1gb(0L)gDx)Ua(853CA)g2XxHRINfhm6Azye0N)CR)7ph)9AOR7hlp5ps10NVT3J5p(V9SOfd7qWk6V57V(h9vWRy92J8s(oh5iJgn)MAgx2m6(GJHasVMH3fPzSmU9QKVbknc4ZP3xq6oiUlDZdXBQqDIXFzWcphUmCTuv9q1sUoZ)ll42O)v2lINgeQUou)lxFxWv9oKWH13D(x2fpFfUZW74aEvkujM0ilKR4GQLD9cRkUGlCBGTaZuhvyrVY5BKUNeGU(AnoVzLhIQk8IORTawi4a0FZiTm7rPTBjwCYySGWRpQDwsaPqR1zj(ZKX3muDbVE6ryj79L6PzD9pAyCWKjWZlIKnGdPNoE9dEwMj5RFNxF9bpD9d)9MxjR1)O1hU(rtH((fP2wN01Vu)InM1XVYWFHKop)VBJlTy5e7lX7fx24)sDZPth(TYFHglxqoT0GsOIFmfa)STFlflNPmibcxV(b)EZ7gfqO8V3LIDEURCw29Dl9kM9QDV2sVFLj3Nm3i6M3jDQkQT5DwBRxwTQIE2xbDIl3w8s1GRq6w)OUVEvx)oFt1PWPWMsFhyEB94D)tHD)Fm3TMc2()UEuAfWc6FJ7QgdISerN)QQrqsKC)0eDZU8Lt57wVinNfZy(aQ49Eb7K)2ZHfO(or)6YfP2id5eu9pTU(txF2tx)3)011E66wpD9jpDDZNU(TF6ZWmH5scf253JeuOWYr0V5mhHYW(CWmLjtabFx8Z(If(Qx2ju9W)5q6I9fDZR9dU8SAVFZodOFeoguV95hvRNq12znR94M5ARtZtAEXGgT6w7OZA2WS1Mxy0i7Q2G6NI2lN2knrG1hdEs7oG3fDHE1BqT(9A3P5LGrudOlOc0C7l3S18x3or9ZA2)GUpbbxJANdTOE58wD7ctjD)wyJZgCwRU9g0)Yg1618aLPbN0PD)lh0PDxCRZFsCCNAN3u9YryXinKd6shuUu0oR)P3SZ3j9xRhTW(s4tTlYdLbmcxtcYLcwrzyvbD1bJoiPx))f(VO57)Logs)nl6)tpnsMf92qbpGcuWggpjwoqI9QUVG)HiiuEh6AafLOHUE9nVDZK4jvykEv(9jQGFKHqR3Oljl6EwbhMk)PZvkdzxQFDVW0teVrA30deJwXyRmEm)0Rt38YM(XJ3Y8B6di63Ygx9(Y0vgkTimCCXAecvWpcSfp53UHDjRpyiJChhSXf8hV(fKHQ5ljWTNoeo3SMifTuZUneJjZdza8w6JIvQuE)Kl6y4Ly(FsMGPZaYVgg7XflHYXpUZQ7TpwcxrJcr7K2Ql6PKhBSxlMvEJDsAa9FXWQa()xeO0QAU8WAJ7kDrHiWEFGc6UaGasLCFAweTwbVakBF3kQyDfMgzfyuyYh330zy9Rf5haq4J20HkTGjNDTem8nt7AmUvyKeN7nbHzjRRvH9B6EvEugZcp4S2NmO5JbHkd6FXXTodKTSbLz6DUg8PPjRkcFbm2zKKPkhu0)LfBjdeogbR0HYUKQDPV3(vfiPMTu)iSm1g4v8vfoi54J08wLQeCWXDwR2TmpwSmrV5lScCXQ20mnRMohM0OSri0WiLXbnROiRvPOdxoaDwc9GXHNZziWTFINgEVCcm22z(w0sMtyvbkll9IJPNH(Knid3MettBi2ykk4iYk3o2AZtSVwYY61VBXcQnTGzJLMUUSTDX6EXlM00zVTS8J94ZPlhslhWkCGkKwKxs353oKSY0g7Uym04ZhuVgCKsIO7qMNqxi(41dhEkzzY8VxGF)K4TsM1C5Rd208Coyj0V2DpNwdCqzbNf(PpZroeaosfgEAZZU84(NH)ew(RjJuVwExyvp)VGl3jLfPNh4i)x)gFb(B6b9tW36)QWB4aV8ApN(PLSBmwfmFBvqzEF(B)WVr4VgwfUJxb9xvzmFzVtBv)9A3V3zTUO58Vx2VPL8EyiVkN)d0(j1CahyNbJupS(h(gZEdN346)JF1)d
```

## Files

- `init.lua`: the logic (range, CC, threat, status line).
- `trigger.lua`: Trigger State Updater, reacts to auto-attack, error, swing and threat events; re-checks
  every 0.1 s.
- `text.lua`: custom text, runs every frame so BREAKING CC! and TANKING blink.
- `test.lua`: offline scenario test against a fake client: `lua MeleeAttackStatus/test.lua`.
- `sounds/`: the voice clips.
- `generate.lua`: builds the import string and writes it into this README: `lua MeleeAttackStatus/generate.lua`.
  The uid is fixed, so importing a regenerated string offers **Update** and keeps your position.
