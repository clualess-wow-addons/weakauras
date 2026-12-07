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

- **OUT OF RANGE** (orange): live check of your class's melee ability range (Sinister Strike, Heroic Strike,
  Raptor Strike, Claw/Maul, Stormstrike); otherwise the Attack button on your action bars; otherwise the server's
  "You are too far away!" error.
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
!WA:2!9YttZnYX1zfvPskADWrXLpyNkP94S2aEhc(XQDTn3LkfiaijSjjyaa31QKuW2atdGX7GzqMzajHKLpOkhYz9typNtBv5pG(fWsvQ8dWN8TuLRk3Z7JEMP7baAx5QCyjTCME6(96(1VVFDZ364317F)F8pkdhnnk(4y5mv)LZvd71OBRwx8kp)K5bYL9v3M6CVrVC0IK0Oz4B3(x8)mEr4Ou)OWkv3sa)S92Ig0NfPW3fvU3OQUI4fHjc11Q4LIXiSfjrczGkonrmsgkgg4h(Ideh1Tv9Fv7lor0OXpuid9e9RFb9(4OyHmreefob)D6u1YmCfitsDfjZJEHkmdKv6CvFrNJfDRFXjTCfx0PV446naaXpxVF)6nq4wLaman)yXy)4KuXE1EOaWJ)lucPO5rNlUrgh6hoPgHUGOrYaHsCOqUiwoqfETrZHqZQAjQjxiaGUl9f)XyZhk2frsOiwLUiou44iuHEMdn6gyWNOs77ptPjJ8xgg7pzAk8rSl3tSBT3t8e4F3)Hg9jArkHA83aM)0pJ(g)(H4xP3XvQp8(EUWuYlIARagE(ZCflct9dWPq2kPP)Sp0)JD5xUc)k8APrsBDWaaiqBzHrPzZA81k47fagMe4k5jfnvnhEWmfapakNF7OXJDe1QjQWqhbecFy00uPruqum03QyFOwqwrCWW7o)2yhMcOPXzR8qX9Xv)pcPlErfOl0piVV6DOu5WavTrrHJKPvGo6kCG)R6wy3EzSAcWTJshhHC4XW3HzP6l7FA7g)kGZ7S2x06vexEV0yzQ8B)YKfd7sdk57)9okfg4xbTmuo6ftGbh695Pa9AIko5IFCS(X)75FNOWRM7jtv9NghLMgOU8T3T2EDdbWMS1VhgpinfMEzSAS)TD7DzRZoBilvE7wVtUePmiijfGrIRG6UlqGQLlM2NXLOh2fbJT4AIwyptoiRxxEw9pOv3bTUOp8Vn6C(r17N12zTQ)0wLARBRtADXGMT7v)OZA10U1wxy1y)6DpPv)bnofftBUo8bYOdEwNUN1u0d6C)b1VQFNUTUSv9(dOLm0CNlxT1RApOv3UD6o48w96v)Kw56LoR1vh07ziuBw)C4d6xoVDVEW06QlA3Fq)t7Ia6S296p4QlBwVFRdsLXtuPIt625Qlh0TtpKqWFsCC36N3s)sgwmBt4JAR4nqprAei7UNi5Xc)uGvB7rtvJErIiwgor5ck9a9yPkzq6uxXqGNxorrS(aFiWLf8MOdAnksaDq0EpQhYznBMoSUjyIlxKgTTmnfymfj34NctppruyUaQQg)rqFiGL04fkJp5fhnFUYREklrXsGbjQ1HEt(Mxh6hpEd4FSeGE(3GXdm)4mqmZ3B7XKcOkNeTaPS6nqpFLNlOxFMCuCKaWWuuvWoGesCkdzu64aHZfGoRCu5a9FjyGrjFro2Gf1vH(P1hpwbcAHGcPzdbnfoOnsvStvEnvIOa7nzQz2eHXw4XHu4T((OfLyQ3RzBG)sQm8fNCv7MO68BKj9Hxzcj0nxsjiUhicv3iyQhrxiJTIuDNVoYFKcSGdg3tgb62gn1ebtJvY0M(XPlnzpwzTUEr5vwjjtJIslXQTgyTg5)VoqvW1ScSkR1OeyyjmjybrUpaiGvP0NMLqZvq9Ef5(vjqMaQZroiukggf6fZEMmrQAJLJGE0kooko5dbi8X2iLN)CNY4Ikwy6vqnsbYRbguFwliS6O2aOTW1gzBzr4bN15KbTEkOuzWvxCC7ZaDlRWzYKObGgUfdBXMIWxIwepsXCLdw3)nZpjbT0wIGdtIIHk(DO7kSOh9UPVw0cjFbO1uir9la7WujiReIkfa3rxgTqCJkgyVjQTMVNuCGBF(HSE6TwDBX1M8QfNSMS6fnZZAyZHznQuSmHV36P1B2IK9TAU95NF1fT06wkT5IDKNhgemyFUGaU5D8SrxwHXM2Z3GvYskRwJXYvel3GcJ1YgUjnM2(qSckwZwKBPvS7Q7yFJ0L1)QERxrTThmRm1mTLPQ1oPoy(REwBvQ(gmzY2HQ1vnowLm10DpyZNDx9vSxHdq9sVI(6cYrp2)XKBFRFW)F5G3Fo8S7pZU0D37C33n3x7Elgd(A)QbnQdWHM1Fo4vqqqBVKToAb4oWqwhuxQ3dpL8KRl5J3D)dV0tnegpkkgFARZU84Ro7lGyGypW3A(FJe8J4AL2J8ZJ8u)hFlmO7Fd5j)1Q9HT2xMgncIGobCS)V29)93JUlntM6p6z(EPtpczF(kOni69oZrN)t(nx39g8t)L39odtJMmjqDeg9Wx(uYiohQ8rEQKrZ)YEO3nc)zZJapHaUyDC0q8pkXnO2umIB2Haxo6yi24AIlukp2bHrb(ZtqDKTdHyiaPo1hv3ZRtyYh1iybaTKKNbyOo4XAYhLGX8abPNOucyJP55TQ(yuspirGXeHEjdq)NKiEARZ1ECmhBhMiG2zWZ5PYeYloW9du8bd(Qw8IevtyT88yp1y5IG0NV)lul7sdF8DUVnStU9D1(9oDWGKhZQYDUB)P39GNF379sWpWOXuBf99lj3azfi598lGWz5Mk648)ENEGRNMEmwziiXsY2nAunBSFf6GAENmg)9k7WzftxH1E0LdMVeMcRdk)yhTlDoIDyxytZEVcSXifyWMZZbtS(RXskuXKhDKpWc)J)cVObSgJNF3392hnbSwEUka2PyvtuSIlGnVy1nX(PPaRX(7U)J2EV93E3hvTMOtOI2palQtJUje2Z8duKPvjU3fcXYGEktEcvSgHPXbBbysiEYntHVM1FVi4lVVR4jZJJGaYNLGpZAdFFS)pBLolQW5XHyoax8dtQQH8fDen6Cr)UDoltXA2atsxecobauTXk4D8HrtLXZGNQCQm54fbbn4iWQMdkwZwUn0IfwwufsGmCn5JrusksdynomaSYZf9JnXagTwbfc44OBYJbee2aK4jNHXgsmzWErGpSIhQcqv(e8ZtWv(e0KHYhfS5o270oD6B2pXnO)i7iqTjIEtbMiJEFu9lAw)eZUd0jG0fGt5Jj6EDFpnK73Q(z9pfubN9Jo0wKQQQnPMqog0uiEQm0pzQEEFAhWEqJggoNeAky8nKSmjkYlFhRFjIszcceMjM7bnFgib65bZuEowmYDkL)qnVLz6glM3WKCgj6qkwoG)fQ8by8IbnMYKeqjh3f5q)aFW8ELEGuyskLuMyqpRR4uvmOdl7vgFR(tx580OIb1iqEZoNdQbDHMIINLqTx1LCGbNcOoBTe9WfPPrHWMmpVgkJt09d60MWxIkgmfbtFNpqlfLgfbklbX6BKl)HocfgnsbXNt)A2OrSZqqKi99kaIHR33eJj7LbgOpRpVXhYwCIa2DK(crIgMQjP1C20KTccVjywNrlhHrzOHmnZ5w2ZdubsPLzuaOeijNCeI5WMJwa7hXpebk5OM2ec9rJGxdX7KPnaNaefrZpIU4Z8tSx9cgzyUS1idIqh8Ou6rQJM6JXGa2NNHUzSeHrFsl4b84yvIyMXVx2M7uieEfaTS1bl44YrIYjTfrtwc2lmqW27rDJtLxdmMtGwRHyKDBOIot7fUg4NLPGcpdESqjb1VuM9vw5YraM(bkOUabAhvYeJSnoVQwrdTSKzLiU7gcz0M5U1EGirdrdt4Rtpldhl2XLj0IhDHXMpudXYM6n1LBGuJEyNyRvssfUJaeWLAcexbIIjwMgVKs6t04AJ28n2sDl2tNiHMbAuquIEVTehcO5lacgUaUzdDd86YaG1ZBPbZccqCIZgI1qf2MKCALaF9ygcsqN(AcU6sGfCizF8IOS8mXfNbcgeauLCRUUzIp7WcpUg22xndQUzwvQwBR1K70TSYCWHuA9WhlYL3w5PUGuzR7td8zJobXuI7n9WacW(u5tPyZ625KRAbV(PaJJTMDhXN5sD5z172TDNUCNS02N3LtVcdzI7HLMESQepJCZe8)oV7n7YRfO3OHaStOTG8V37uisPl0ZQcZd03)SQFiTm)yDPK0R(SkkaYjPvYRHa)nmoADrNmkYucqogLwX5h5WfDy1AoHKjDV8nkmrwkt404K(HjFSoO3IaElvSgkox7uPrGoTceR4GJQ3KnyNvcqksYbhxVneP6akarWc1G2xCCxGhIPqVgdsUVz2JqUcJuZTU50LD65UjBOv3cLgA8A9ZHyfbMMwXsecbPyOyKTnk99INfbYWspth1pWWPkFs5IeZuuQu7IX0OapYKhOqc(ivoVAIlJcwolkE(uujraQg6fGs)l9N4k6Vionqvf7m56nG5Hlfy4MI5ujQy)tjdj480Bj8n)uWEs3OftMUtJiWORAhiM5RxUtVOaFVDAQctaP3wFY2yfWQcRKGLcpq4ortaOS2XZE0Dlm6WAafNily97007SYY4idxwI05NYvk0PNCoUPsLlaF4iW(Oh8WR)haWXrt0zKX54yL6ti7QXY5Iwu5biz0LGXLqqOfvPcV3Beq)rvbGh2mAqI(c0TbgqN6pegGmv9gnjknH8Ix47PxytHDzGuCfy2v69nbyaCMh7dAE1as5TG0a8NYe6gzmiYdg)wmA0IHlsyq2vnh04lbhj(MctCUjdKalAgKWfjOBUXuuS8Ba4aiDse6nKOlmbbb6tvbZu61mXAkAGgSJfhbEEGBDNHyOCJ9MHcehbs)FIkVXJ8NuUP2WRItIvHGJDoAvny3O2Z60P(B3625GfA)Rlgz)PrX(lMvmyHttz8lShzFqnfcoikC4vyTPcNabJRWIqKjgGX4MCGWrljmsUibDhrUK9AnEXCT7QmZRMVggen1IUjavV1NCMfB5YKLGPCWI1iqKAgTgdt9bVBKubx6HU)Q54bfChPapCPzkQ4wZuc65YnVSPeHYwm8tASioMsZkO2BazSL8Fs)mmyDhOxRI2WSBY0Urb0O87N9wLh9ODFqvQnYQdadon0OvMYMdzhyA0qpnnS)9E7UQfpj8PgdOkhIzcR2jk6HMYu5rlBduJBR4WqeOr(i9UE3Zp(QZCSSmsXeBvKdZtWG9bsrwd1bBnAUIdg6j)WqYyF4bJbLEvC(xYvZ7uTQnASSaBqoyJj9cIWam4NbF)lsW(27TBzchIR65dRcLUA9mSaARResakGigPICxNav7WXrvkgJfPIZhpLLwUsl4qpuG7WwRmduAshnA2OO26oq7e3i22Ef)eXd34wtzsJUoCittcZ0S3(RHRz9R4KVzluRLss2Slz1DuqfbX2VdZ17sSgWIGIday9i)2Xi7srXPs7Q(HuYcl2o1E6HZRUuaAhkwVCl972HDZlXgsvWkes9f0p7pxcbuuXYp714uzSLpKf4DLIMfJ0H8VxHEeK40IFvlxKv7z4QGJX(1aqT75MbSEoEnw(sKaZCnOMTRXTU9qcp9eUDu1IV08zaeX2GG3AJxXDz9EbZc81i)LSbjpEXLXcQxDLL4UEDZL1SG2KZ8OuwoFiNwJYbOgl99i2Y5sSIy3xmhdH8(yNYcwJ7c(VZXKEqDu)lObkEfxJ)FRY6TPHsh9nnm0hmn8n6GPHkN1FIFNwhMGbHcHqcmzOwdh61CaL9rdiPL8JMJvWnKoclu84Lf4KEECMGQGzgQ6wgMiqZmTUfCQpH)M1oInpHF2PbXOY7xldwO0b72uLkHWZ1OQNF6cjD8Yq4wM1g5bOHAXbL367JlkDODWdhQBUehnI02j4)MHd7twJfnjdiUfRJvuRvISTi7K1HuUQBzwM1lhrvio1(4XuuiAn1TIb5nNaq60OSdGQ4rHR8meyqMw)oXQ71aU31DnOVDck957vP0rbWG7dmvCXIzNGj)5C1miuIKkOUsd2fndE1snXSOvTQ()MrqVfdN81GJm2)QLBRmwiJJ5DPiPkR7B5mAg2HrYg7WgWs9(6tB7kfqh2zHjp13DOE(tf7T7ULoHu6dCK(PvDcSSTsZIPkQGNy4K0LbQdeRKNu0PADDSYtyQovzNlPedPRMsEAuRsHlJP2bCy)nUWQF0pT2S5pquzu0CFWZE6WAbwTtOCE9tseCVaZ7qm(Q4hlEw0ZOyRrCHwfsG)fGlNQbfYHdqjFfqPrNM(6JndMCo4nmqCATYPihq(sGawTMOnM5pS8WuUb8tsq1mS2DvrnCrcxr5EXkikqUamPNyc9YNaWuYOIW(83HyVuEzz3RxNRUO5GMTX0L5uq0YOARHSLr3(ihniEAN2nOK2TL(yjRRnmLXmK4GGUOzKCdY3EdNHTpl6Af5IcMon(0gTAcSZpsIRMc7T0LpsN5jtuM3kHrc8BmQwQkcWwjO3wmurr5TP8AZfNZO00wi16l2l1Iprtg7JWjxVUgn(jEzL(uVWwpAm)WMxELoLO6sJVg6APCLtkyZLUlWQUn9YkIkhHr7wtca3zzqhRm4AZDoxbfuAQA2YDDOTO5xdM14mikj9naJFMM)TzRZQ)becT4D3T2dCT4S21DL99DDlVfH1JidWhFw9ENQBd5XuJIq9fs9fVqmoqMmfuDW6akxyi(cva(dpYhlngFXk0q(F(Q2T6dq(b6n5miYkHcXYGrj4bEpK1MndtNx(mysuwAaZUji4(0QzVgpNlvEHAPz0jJOdGfaOX(tmUaffo9s6d(qyuFCMbNr1yTqhQpqP4Wg9HxxtVpcVH9U4ZB21RB8dcUe00bOb)vpuv0XaBsLc9yGtHxxdzDO84JwkCSC0lheO1QRRHcNw2)SH760jc7lB)0lb9VGoqgDiqW7srTOjtCkJ3sr)dA0hPYUcoU8UvDBNSPkwglXd7ow8uAV9X8UrsULdmHArJgrzHzeBpNjz6ZGmE)r8bRSexgYCImVGr38Ot9d5trvELEkCtgriUV7k4UOpGCMzuHAFfVwPfhT3Rpt38QJBX(qDt6rZ7EgbjVNLpKHgb8y6oJbcp08f(MZygihz21Qp3Nf9Tyv5RBd35nLycnjWCcBrhSxjwhut9qTily(mkMuBB)X3xlRtZLc5XnfpipXVpR6rxON6KQHd1Qiq3w0fkmA8yY1HumT1ip3i8IcHNMd0poOdEyktNkdgJgDZlcoWsMaEQGANcIIEXbIHGIGJJ9)eX)8cPhEfECrDoGbh9v9jJ)6e8UX5k62QPROJ(YM9bTo7SopZvC0zxbVD5vDV8m0xcN3ZB84h9iuwA843B33Bx(PFXVyx9tE7Xp9OhncV9tWtdFWpFx4PmL617(RgqyIEIrhc4hk3B39OH(q5dEeaKTYVruUgxxk38R0L595Yn7kRvoKyxXUib0ZF2b6R4frlFCXf3kRDQUmuR8EkjpEO(JLU4EC1AOJgw11ekBLuAspINV23jTQR)Q2DFXE6W30lJWIxPlfw4hBsfkEfVBBH23TTqI7U0ui31Fx7RXMroHnYE9MojUwX12eCOTt8j4jdBnb7qc66am38fmHUkCf2P5BgN(AouDL7)atA21ksoqQdDtItRgP3GdFRqvPEzJla7q1YwCh0vHU7wXXy6ZYTLoGYwtaDohc51KofdBCLAmKSJs3HI)0d(o)okUMTcR8yO9naDoidVKwK8e(Rtm6w2QKtZdt3(OdMJx7M1XWZJKDnuxQxhZdCovFZSdsOz)nUBlicCYEJor6Kt10sY6WRBW2yblyTsWi7SRYWO4GSydKC8Ap)ZNaM9M2v4GBPCxxWgJzTo)Kd6ucw8j4OmWAN0l7KeUc1l)mgAncyHz3nS82f9WK4NACUDizBJR3dgpHlAcOZ4U8n2d6)XzotxKNMsPRrd9dnjLKjY82Tr7AY8kyMu5LjOWjTfBXwDW(LgeeaOhDDaHGSNwBM82kGB7UAyDFiAGhvi0YXkD4Q5VxhaSEfJaJ7PHFVvYBcv8JCqf3gMFxrJCTsk(0t0tWc8yrnJsnXld18Rb1AaB(3YGBUgiU0lKwn7GzDCn2dYz6nuyNLlzygCm6ZzMlhvmc(3cig7I8vgsRIdFXMVXcd8CVekYdu7Rdd5KSvGPo04vbQXYVW)UnWkUYIW8(fASjKZbGUgQNkRY(xOAtxskWGVtXr3YjZBPQMYU2tnszM9O5ZeMtMdyByWf60kgS5j3Zr7fxMxwBamLetz4KFCGbGqEeUHbxOBUySzha7xZql0eAo)Zoo2oS3MBcT56enXB2XZ(RFSKIsJHPpkDRmOSDdJZgDgf1IrezwkCK18tvlKvHzGHOVL6qcnMN2ANchVnKtZrZQFRAjZQhNFaVkHLItTSbomLuxbjgFCLmuVrj487IMPYmDtpr8ERoXmVIFf3kq2YD2lODB9zK0jlIKQ2kejB4MxSSV27MN91bDDvpPyPA6TKzQ3xJDT5J4)YvK3PsFN8chR8nkAyFVzZsRgXBM1pimQha)4uU4TiEE)df)8DxP7)SXyatRV7pSu3z6y5IwuHVJV1axQNH(TEpV7DpbFJZaApz7DmevzCfaQvRQJSOQ19whAHVmkb3GP8gxApwF2F1LGaEMt4efS1mLeCMjAMIlgVXz3gMNyvCwpPcHew7iQSqzUor866tbo6NS8bp4Hk64f9aV9(zp8N7uTCT5kdI1ug8jl89SolTBQ43uhPRVB2TtFvqQPs49sNbZbqmgZOkorPdIfT(xx4RsdGGwu3osnp9R)OiZTnzA6kiklDgfZhnBSj7gN1I8u1AtHEdUW94Q2OgJ23g3m)RZWirDmg(APpLqW6bnNjhCQBZtuKZzDmd5lm7z2Aoacg(xLfsi)NreiKqxXNsr6ND6D)m((OU1AVpRdhJNo6PB1LY3ZwZ)bg)bhAalAnyK(HJcJcvVI)dv0Lr(HPdBqxP0VkzQeC87x3z84ev6B)YX(3Q8Olh5)27C0yW1J5FhRK6i633X3B(F7AUFBXlzG08B)53ef79Sy58p)z6hI)nlafCJxEx7x5hYZii2)TgYjqE8Dp8539ZE(Dp(539p987o8539lE(R45fL)HF5Bb)8fYqFEup6Uwh)Lkzc(xkgv4K0P)v39o3DYx5TiM(mDPDJ1j5(ZX(H69V7K7A(h((hnt6h(h((3T78BRBD)cO7NhMLkZd57oiBTBw5MIZdFrB0cFo)kIqx7KDOlBc9xLe(MXhTiWJp3SU6dMrTJcIKEp9lwKOgeI)TDAAx6OJ)96oBrqQ)wdtL4r6)7D3Z36Oe)prXpmxncFqVz9bmD(V7BfFl)0B1Luq(lFB4NVirfmM2HVR9(GmZRU90RAktFbUgFjst8PRpYwZ)of)9OIz)gYMO(CCxVhG6t(J0HBmug8u(c0(F(UZExV396)RF97Mm8H12F)A79)9d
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
