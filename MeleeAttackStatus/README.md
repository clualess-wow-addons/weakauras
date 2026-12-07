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
!WA:2!9YttZnYX1zffh7q7dokPSvStC1ECwlaVdb)y1sBZDPQceaKewKe0aGlTQvkyhGPbWyoygKzgqqizPdQYHKR6NWEoN2QYFa9lGLQu5hGo5BPkxvUN3h9mt3da2vYv5WsA5m9hVx3V(9D)g(Ah9g38F9BFJjVH7B4(V9pfDBRHdJLjV2lC9IN67SOR82eR7nO)GWGHEJg(fXjHtDssCgCTxWON9zbHjdDgGp(8WzjHdJCcgjF2NdnNpO23e6nq(SOeNa69pDyyqshVpuE8ZbO66L4fgeVXxep2XnC(VLX)R)8bZaunbr)T)f)pdNfmahwPYBiGF2CtrnQBrc0VO09gu2wenliwiVrgTqalJjsrCOWXxgLelg4ei677fC9(IdB3O67288Jf1Q9teobUIUvpNEFyyKWjw4hgmc)DYy5IuC57eNylINgETmifKLADzxrRJeTRE(XnSfN3QR4OQ1aaXpxTB3Q1q4wMamanViXqVO4eXovEOaWJ31sHJO(HNjM7efa0Lke68dh44lKIdeoZIC6jdUrR5aOzzLy5OZfaq3M6XBi28bITrKeiIKjZIcewwczGR(udNdt(yzsxVjsfzK7PFK3OXjqN4qUNy7kVT4XW)U7d1gdC2sOg)nG5p6JP(43pa7LEh3PEW77ydlj3qQTCy46nXwmliXZhxcP7K6EtEQ3hyZVCj2l8AHzshDWeaiqhza3v6QgFTe(EoGHfbUtECEtLZGhSsbWdGY63py4qlrLkIsm0raHWhMnTuQf6hgbJTmogQfKveNm8U1VpYIPakAC6opqCFC3)tr6IByo6c88ZgR6ekXPVVSciamWjPemqBHf8FL3ah2HOeY0V3rrEFO43mZXnYjXr0T7UZ8CFXTNCzDNKRJbbSOFhie4nCr)AnoVBJ2)rNGbJdJocz(7UyQSFNATB048VWzwc0CRPKC2V7MdtW(schnYxU71Yf39TBp3Znz83mAwSSUmEWZICLdDM5N8Sddaq95pbfFv89h6cdy6N3zQ05AH3KPHOuDsQqbSzKI5iBik(iG1yeSViwDGrVI4CP0LeTed89Mgl8cendsKrGke57x11Tvq87xZFgaT44RamufebIF)4WzbW0kflLcq6T(znk)iXqhF)yrFqfJijeH(BflEsJZeKUgXuSDyHejfEjIXG8SJyItYGXGCgSEcKvgE3BE3F)D)Ox)U)HX39p(S7(XFPvlK3EOG0GzD3p8U)QId5ZTohy0y1D4a(MfhW0FSvhq9Oit1NfWDfb7deR1QvgMZF5sZ5Eeu1NcCEfUj3GWnkC6uPlo1V1st9Nz1LvPAj2sqGjj99saP1rmkkC2uCU)1VGuj2jb5K(oppjCaONmg4h(22)Vh6h64(K(javpi573EcCW7TXNb8c9cqTPJBpa0)f)9V7(BCy8u5a(bq7n(WDIP3wvB5ICLZIjk8(57jy1bIO2KwKukSnjfZet8zyPhnscdsEJJRClVjtMfadQwnXIWzI5HZ8DfeT0g4FGFNu55d9Uv6EfY6(V(DBpaLx)1Vo8JLN70)2ZK(a3svEv1HwvFMtGhWdaB69oCIJxWr39Mhgegi)cxGldBUhkyeflrJsXFU0jgPxYGrjJ)wFk(gktD3ETjU6)WpO)qVaV4X)HFWlydxKcJF9Rb)8h9qE6ah)NW04)ZVeprrupGwThIuSNhpRFB5iuK8h(9V7n)c4vKzgpXcCFHxaOrHxSBe5qM(I37qaHj)SpZnShBB8z95FF7V6FhmsTIDSOuKCEKxsciqU727U3M7S7MBVx5kIwbs6mcmQnoCEaiP45ljcTdkXeigeoPVdPQxJzeoP2FdatcXJNpg6nD8UHqpVJT4XtJcbDAtIXN5dP3bh)vlnyrj2uijskM7fexwb5ZBjQ168UTBDAQk70jgNmliq6c8sdLW74ddg7enbEQ0joXhnZ3VgO1mk0VCgO6wT9Xn6McjTn2CpqLiWn6aKHBWf04qqtkqdyUqgagUkq)ysmGzZdNaCu4Cxa80kayrbK46mXzKK5AHZcFpyh3x6hoxTaZ8riBbQl57HQt5b25KwT6QpoWLHaKaGmsIoJbbjTrFy1ZRx9y9Hd0jG05Jl5Ji6EvpxfK72O6PDpPr9SXgNiD8bn0avvwzufHZqGxw8ehKxxTUpP1P1rbZ8Fc01G91KSmkm0n7eRBbIsrcYWH4iVqXNbQkDDHvkVgZN5wfCbtXBP7Xw(6gwKtirhsT0(GkPiy7JUSbon(j7STyHteA9P2y5GRjRvG8yD4SeS2kb3oL(XsdnBWdm(w(hGxosqQtFl04xmz7KXUtFpFVKfIsDq1k4(bu(agoTfN4mjgEmy0wDavd4gnAsyuLkvSfxrgwatP2RdJ18DMV1HoXJTb4bQuIjGMTShsgJvkn6pljjma4J41zFNOy14WbflJaRbVv86WK17PeutcdrIOWzUZIFc4gAuuyu(5l7KC6KYbSi2XZnhiSHbQ)5rOl5mWaZCDzERa2vIqqIcpchcdIocGLEfR1TglHWBegBa6sqqykAgGNTCeaUUGQ2hHEnmWh0ZeNrocWinINJdhhhXYbwp4Mwhcjlb3aUWMQWbxaefrXY34jvRZSSnp7SlpVHIhbJ4qHS5oXSnruGFSh6YRGSocClim6skA3NNhR1fJF5EPhUJb)KLa0s3hP2zrnioSR1iAsddk3Vb2rou97yNBag0rqRvqmY(dwsfpuUpFWAJSngN7Y3Jeshqdpf)frQa99WgbKJfmVSkmoLZPPsQM(ITSIxnf5KLlL4NMCmDyUDLhiu8R6UUTkv5mCmyhxetBE03ut(qfel6QNU5cnKQncd1zyG0GNDIjEUBomlwgGaUqrG44eZxyPkvJlOYsHR16kO2rQD(z6iWdiKr2pmwD2wGdbuU6drqNd30PUgEDhFG1ZDHgZccqCHZ26vqfoMCe0(fCINziibDQ3yC3f7HoIIy58qL78QqOHqNaavkZWUDQ4ZwSWJTM7d2PwYSbfzbUoOhNkdxLRSXkIYEdzfmFhYOJVSzDOJlbbm8XswCZqOz8S6zZQWvJPg(S2GG1DZvOz3tIQs8xSVWcil5ktS06V0jYiy)MP5VgOb6g43TDMc6UZA(mi2SYaTad(crhCqY88OKFWcimw24es)Be5qbofGJI08L5i4VyFHb(ejrZiySZ23Nn6vUcRGj9iev3LPb1jiEo4Flh6BSaIxW1gt5cJ7nbA11iJCaSVqf6OZTW7GAL(leHOf24kajNirq0KyWChik9rueYTBD8LnGx)iqiZ0AigI876n4A83hhodvo8X20CUQA72nB1MNvMjtCC6wnX3BdryJ)UfiMpne2d4lxmBcSuWNGWHcbN0Xnm(6zyeU(zOpltcwDg7jHysqBRmuVrgOTEo5smKCE5KzMMbya4Ydi0DOxs(WR3M56GrJMSji6W73oGoDAbtOkDcDoP6zvpxrKYTSN1)fvpffnWbaT8XLFkXZ(bQS3OyLttRgO0lPe4rHEAHsOPwmVoXW51GKsw)uybHty508GNJQr5XJjBaEdfXCwQsEAmMweIJlnVifZpcLjeiqDsPDd0Mjd6KsnA3U3HvRZo4LM1Tox040t7Du1MN2OEVlpVz3EG7g9AE(rTbfcmn5v4DH9xnNlkdlksEB9RPlA1XEDoevEduOQ2R0VysVciCIsWaeGGYNgZoQqIvIRcbfYoU6b2PhYThzPWbmVacKGwdePJd9Dj)xaRlqNug0QiUi0FbiAmDmQX3hvLCnyb)cpiS8UZIs8LLXbtHQbygKEXKcjMgjH4V54zi1e460Db0hWwlk1geohVvTqWdk5wNaQXwSvNqFp3TQldIbDyn(Wnbhxclt6efUGM6yfbGuIWRE09CmhoOIcISGPmtrVtZnRfPXZG05LWjNZQJZ0CffKOThj6)Q)baCu4OzsgohfjLFi5KuKZurJHdbMBeExTauHea6gs10maO)OUkiImgnirFg6didOt86Jjgir(vAruyb5gnZZvTXgdNYaP4sqZMJ7xhGbWzAeyRjrbiP7msdWFklO5orOwEr8SbdM1FwmdY2YPG5B0gWxxyIRnhFhGfnfs4Mem0wBmkw(1aCaKooeDTv0gndLag68Niv7zI1uud9(ksCi4gjE0DkIHIn2zckqCii9)HYSgp0BuXMAcVkoosgaEPRmrqdJApDqN4TzJBNcUB5Dt(m7oomYB2K8jlSQ7eDT5mrdWi4AfGda2BGHgpqffAGlvmaZjsm4BHssyGdApgeAxWHGenBQk2dM5vXxdtIwAHZ9r1BDPitiZHXla)YapdgaIutO9yqIh4QQdYRJm4ZsuC8GcUdLoSXYUOIBftjONlZ8ISsZymxfvtvpzCbeEX1Mfbea0ItPA9iVbiNHvpdtwna61YOnmZM0TBKdneezVvAV92(bLP2iRoamgckDKKvMIMdzVrRvtTm1S)92BVSfphORA9qFbP8vx5yj9qDNeNdx0eOg3wYIHiqJ8q6D12ND0LNAzyzKYHIXD4OFPbM3bKtfuhSXS5Bcrtp5tdiJ9b7peu6vY6FotnVv5YMOXWcSg5GnM0XhtDR6ziqUQj89zaCI7SDrchIRQztRuaMRl1kmhAe2lSRauaH)txqvvcundggwkFogKQe8(USIXtEl(u2fBbpHn2zAOuNoQ1mTtm8(GojMl20Ch)yXdx7rtrst48mMMyMPzNDxbxZQ3XXF92OgBL40vx8YNOGkcITFlMR3MynGnbfuhW6rbHHHPNGItfov9cOKlNFCIkCwDAYWK0PhmorfMb6iknpm6AkBk8AMmLNf1xw88GNozCmRmJBSIHv1JMqgiOdKjANACSXTyEXOe1Tnf)0bIvR9H(DZaAqzNT9S5PIlEVPoq8cLmcNzfUghz4jCoEnKhivz4Pzw)LOhb9gQ9xolcMCoauMRWLbhJ9BaGAoY1dy1A8gXNW3Djter9Z3Gu2Dq2h6jKPQSH0L(ZaiImbbFoeTKt)QZcMr(LOfjEn6p4nxQGKA3vuVXnRATSIn06cjb1vWbL0KLiaKQKnircvwka3RXlxbeLa3SijpoRCfZVsKJNljiofKLwiUVykklCFCqP5AGhc(VtXC2rdu9lObo4oT)FJIwQOPs3VUcgQB)gFJU9B0CKQl(DApRdgekecjWKIAfCOxZauANAqsPRlCQnejcEHtQ0svufJJRlNiZsyInlVHMrr0WAJBbH8yUpJtpt(hVyv2QSrXt()UXXFMuLRM6YehpFPcvD8sMrxXgb3IIbi)cnvdUTSwFhCtPcMfE4avZf4(rK2mg)3uCKMNiEQg0KuGyNVpwsrEbY2SPGhzsfLRSQOmy2TlgGxMALCyt2SzFE0OUL0iVzeas)hLCl0OgkiMLGlnY0Qpjw(SgW922Ra9nJrjvp3sLnPXACFGXXZNn5ym3LNjNabpfxc1RQXUOyWlxOjMfnxZKmfVRebDM1F0lbhPS)Ll2wrSqUdKnK8CcUQ(Yy0088ajBSlQal17OkPNCnR5NSWINg7w0i)5ID2EB9HLr3tFAz3El6DGErEikHLLuCYcF5(ILsZpQItDtVz57xLP3ZCOC1PUVXSBbGZJiMamieLVYf8X7)ZRmz6deLgeo1dILzyewUxJXKAad6TIf8OahAc9DLrpsCv4vu2eqCHwqIH)fGlNCfjYHdqjBhq5WKw(Q8wI5wgEdt9aTx5B4bq(cGawUIOjM4ASSvOSH4fhJQzyT7Y8AlbjC5LHczga5c4B7dtxJAbaljTkvXtDBG(GUP0Kt3P1LNxVx9MyoeTYjAPuTvq2sPBVVLcepPvZAuEu3qv7tQ6ZJYAisCqqN3msUb5B3(tW2NeEJKCNbtPi5Y3kU)f7S06V0nWSH6cwv5AthLzTsyKa)AJJNssoCuc6Tf9LuCTR7Az4RVwR8enqQrpMB18UOfdUvlEr)1Q9wUPfhGAJTA0O3X63EMOiTkFwbDTWv9qkyZKUZXQQn12kKUnnT2nweaUtVai8UZx5v)WxaiknvoD7Uk0M38RaZkC6hgN8vaJFSI)TEJtR(Eecn4D3UYdSn4S22EPZ9TTlEeHxNwkGp60QDor1gYJXL8dEZQKcqXqFN4X4fxq6akEVMCvBI1cLhEZUC1BQG8V5YMn6cq(bQd5uiYkHcWBXLsPff2ePnBcMaZSvWOW0eFMwUP450Y5RhR)UsxlxONhLbunvYfQRwvAM7GmPp4PWS(GudodQWAHYIwcM2GNEtf15i8go6vhmLPRxZ989Va00bOb)vhuv0raBsPC9yGtH3ubzDWBbHSuyz4OxgiqRv3ubfonS)zc3vPteox28jxa6FbDGm6qGGfSzLWrukAnWBH8DaA0hitRZxB(0QQPt209HbbDsrYQmx(i(0ioZYbMcXWbdO8oPcyLjzCPpMGfPQhyLL4YqMtK5fm6MfpUxawYx3iZUOYC3KreIN72cEiiB(CdQi3(sETsBo6SNpev7oUfU2F19IjF4PeKSrI(XLM1KcbhP7oJgcpq)fU8C1d6Jm7AmM7ZI(gSQCn9YdEDPIrrc0xWg0bZDc6quXmWzqwWCxKVO20SZ3rjRtRLC5X1f7iVWVpR6rffzvs1WbkveVSiiPQBeR3j0poyaUysIh74pen6Mvdh4LTcEQGAN8ddVEFrFqrGrreJfpPhyWb0NsvbRI)6ySoHTfTBu3w0svr7VxJtpT1v2Idp9s4TlUS9fNI(sy92UdhU3EOS0WHV92V928t)QF12QNC3HFAV9gGLyn8u)h8l3gEkvPE12VBpct0tm6qa)qND2EhAQp05b7bazJSYU2wRMSTZQBC9Ig3oTU4lgsSTyBKa66nzFvDKt0YhLxD4PTt3ef1kFMsYJhO6SWxhaF)uuXtwEfHYwkHw0d41RzHVxE11Z)9f7OcFtTncYFLQ88GpqNkK)kwa9bMfqFaXDxyjK56VTzTYRLfCT813woeCiEmEJGyn9kJnv0WX1whCOTv0XyTtUIGDibDvaMvPRDa4rRrU3KpAUE7ZTtZLF)4WqCWLlg)JI0STrKCGuh6MeNcosVbh(wUQs12g3aMHQLU52VTeD3TKL2YNLBneLlSau5CiG3tQumS2DQ2usl20de)Ph8D2hcXkokmYJHY3a05Gu8sArYUIdvQG3WuLCswy6MfxBgEnBwfdppt21q1LBBTHwMkPB0nTuB1hF(HoHaR03SWvh5unTL0HLoBJbSG9kbJ0sVNHrEDyzcKm8AU(Zwa6JMov4GBPS1NZgJ5PpR2ATkalUaKkcSMXDsR12LOEzvHRXmGnM5WWl0pFe6e)eTYoJKTZpCP4jOIXV1W2zLI)rPotNNNMcPRrb9d0jLKjYS2nr7kYslyMu6MkOWj4fBXuDWUfMeeaOl9XlbbzpUYeNBlbUTBRG19HOb2lxODIzwzZtDSkay1ogbgpsn)ElL1eQ4h5Gu15b4d4NK3iF7q5D9y1cmhpguZWeD8YqLdCz1GnRVu4MPbIVSjsRMzWSw2ANbzm9AkStZLmScoc95m1LJsAb)BaeTtr6wNsvXHVyY3yGbETxafzbQ9YWqgjBjyQcnEzGQT9Z9VBnSIlTjKvuW18qiJdaDnuTuwM9px1M6s4ad(w5vEOvQ3sL1LDnxAKYmZzZL0OvQdyRzY560YNSEHNAP8Il1lR1aMcIPmCYkyEaiKhHRzY56MZNB6NOWRyQ5Ac1x)PFWcwS3MRdTz6e1XB6hWWlFUKIsTPPQe0LMu6PH2xpqkf1GrezwYDKvVRY5YQWkqt03qDiHg9VhbRChV1KtZqZY9vUGz1JYkPTcyjVO71WHUK6sirRZLYq9ALGLvWCIwnXqzMQPhlE7LxyCV43ufboUcEzyL9cA3wvIVwPrKu2uHizdNZlEDp8A0wzkZ5UoqZGg(ZQU9K8TQU3s6PEFf21MoG)8yZguH(jVWX76hfn0d5mpx9eVz64GWOEa8JvXl6fXZ7CG4xU9sd)xmedyA1d)HfgothlEPfL4kMTc)HNvY6EU37EIUNa6wqLsKT3HquLrLaOwUSkYICJEyA0Gw4pxl)5ykVXT2JuLUU6kiGN5eorbBnr6aoZeorYLFG2NEaSoXBXz1Kkes4DhrxluQRteVU6Jya9t25bp4HsQGQEG7o)Ih(lTkx8U5kcIvCL5JM55Auk4R7IYPb(jhOwKufKVeivuPa5CLZ37dXymHUXjkDqSO1)YmpzIpe0I82bYPjV8kPNBB04KLquA6mYxpk2yD2noRfzPQ1KczEDsiiWymN7KD1Khq7AT7y0yQz(xNIrI6On9vsFkGGvdAoto4s3KNipNZQygY2yMRSvuScA(xLgs4LKYbiKqBXhrr6NwVYFm)nAVrrDlu6KU7rBC3J34tbrPrJKrXN)ZIup(FF3BE3XurIN0)eYq2ZDL9NnCiQbm6KgNEXrxEABSSUI3OnvMV39UFz8S(0m6aJZ72x0Rw1oD71b8uO7NsLUrt34nYg0fuf52MQd6xWFzO0x06lOneRR7q8wO7ZEBF3X3UX3n7pScAb6tqtR0TPCEsBc67kvkystufrdCKX7NoQlGyVB0Uh9XO3RwRZoSA302oTr1N0OqBTBCCJZ7vVzNQhEAJ6MT24CJgzNJ6v7e0cv9vHpqSV3vTAdM1j6tVQx2Tv7gxaAV6rueO5wxSCRx2SxJ2TB1U3zn60P6XnY(ZlXPnUC)oxHqTE1ZGouVCwZoDGLfvF5SYXEN2eouU8I6v72yFLO5XTBD5f9A3Qdsi4Ueh1U6znuVKIf92WekbmuaxRVeVayiWMDe8xIwKCtIJio9tNUwTL)8wiraLJPFv(tjXk(7bbkVEdvhMGnLvCyQ8GQWLxL)vDPB3v)Qxms0QUR3ALFNsDrr0RZ38Qq)WHRb)Mw9rlvl9TxvIks8SRDZ1dVvy8VzadaTVPF8EBrjXLHmkDS)sFHxyb3sQMkweiRpbyC24njkAjJFDegtHhsL3AgJsuYQONrR6y4vOWpn3)0zazjJPE81JPm1Zdw9HBHxAF8Gi86XxRtzzShlTxxTO8s7KSu48YH1kK)FzGsRojkcRIAnwzYoC2b4G2faeWQuORjX0AfuoxYz3YQOBIY8LgMfMU5DmD)r)dH5Pae(GLnHQL(G8cr1WAS2hUYAHrAMnwgeMfPOwnvUSb1IKmweU3PToUxJNakv6D55h18uq3YsCMzFLDGHTgSPi8LWzrdKmxzVv9F5rtyqWXywYMk7eI2N536lo00BPx9v4o2bKvcuLkc9xKcP53rKsXbNPbTBR38yX2K8w8Q0WfRAtZ8SA2CywJsgbnHXgXHjTQyPkVQdxoKmBHE4x45CobC9N4zb0vqHX6oZxJvYckRwHXsRxEuCg2twInCDAmn9HyjuSIJi7c7y7LpX(APlR7LDwTIAtpywAPPBlBDFkfV8ft2fySU71bhb7gz8TV2p6)VCK7phEW9Nzx3M(9cdUmnVbKZAx86GNAF2SaLJ(BG)Lt73rUvFJCxGop9VHVsELp0Nf6k)p(grl4)oNv)78zXs)Hxe6fKC3F3l4)coPE75r0FFyqzYdXBZt9xiT3JN5)W34tNhg5EvKZ0p9k1drQ719Z7EsZAVBRl7EAZZBm9hP9NYTEC499gOE4U9M(9Y)lTgVX6ZXk8gX9FyLD3TYo)F)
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
