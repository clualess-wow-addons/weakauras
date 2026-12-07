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

The same line isn't repeated while the problem lasts, nor within 3 s of it last ending. Everything else is
silent. Each line can be switched off in `/wa` → the aura → **Custom Options**.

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
!WA:2!9YZ2YnYX1zfvo2IopOO4YjvKRuThN1cWAi4LvlTn3LBv4gjHnjbnUqA5vkyBmtdGX7GzqnZaccjl)Ww5H8uEy)e2NZtBv5hqFbSuLkFa(j)wQYvL3Z5C6EMP7baRUujHL0Yz6lNt3N(CVpdFJJFN4HpOY(7xzV35M)JFZ7m9DCFh3)L)X)SxqIikG7FLik2lm4F)lINWDdx8HThnkwK8d)wdDcdg5n(Qo3e65iE6NheMWts4opZly8t)I4KWz5V(cOZrCh8XxgopjCuepyS4PVmj05gj4)U2)31gfgKm7TpoY7ty)65C3iEcN1R3lDMdaBApXTj3(x8FnAEGtcm(sL3Ib)S92S6u3SeOFwP75u2MfnpiMjaaVKbiAQGfhY4(IOKyMdpGn03l4zhYQ1Pz1FvRloHvV(pIXdCz9QEb9(OWigpM5hgmg)DYeXYuC5ZJtSzXZcFMiifKLA3VhR9XSovV4KM2SlA3JDC16aGKpxTxVQ1r4wMamanVi2iVO4e2EvEadWJ3ZemoRrTZzl4rbanQcHo)qhUptWoIXNhXhicUrR5aOzrLyX4lyaq3L6XBe28rSDrKeWIejZJcywwmrGR(udxat(erspVPcfzu2ZWiVXtsGoXHCp2Uv(a2JG)D)hOng40Jqn(BaZF6Nr9jF)iSx6DCN6bVVNnSKCdP2YHHR3uB28GepFCjKUtA4n9jEFST8L(yVWRfMjD0btaGaDKbSvPRA81s475agwe4o5r5nvodEWkfapakRFVZOrwSkvyLKqhbecFy20sPEOFyem2Y4yOwqwrCYW7w)(iljfqrJt35bS3h39)yKU4gMJUap)SXQoHs4d9fvaPjhEsjyG2ml4)kVfoSx56fpZNVerP19CQ5kIDMDBvqeABP0flgK6MJCrbIdzzsCSDqAJnDCfoIrIB2e5skgIpdioASagK4gURyhVPtNhadQED2YW5SfHZ9DbIRG)mBGHc(DsLioj7fFqnVaVKFYqPK5T7)PGOX5cFHGvvUO6kxuLIelI8ssaUX93D)d2EV93E3dkxH1oqqlyquAs4Ia2IjE(ccR8ibZlG5eoDiNyW45BvyzF4waMyShTyc0B64DdHEESn7rZIcbk50y8z5k(X44VELbZkjfaNYtCMWw4fexwb5lAZQ3(IEDAFwkJs6eJtMheiCbc7ib8o(GZeE0u4PsNYJpEUVFDq)vuOF5mq1RANtA2lfsABSfEjtWJgoqgUbxqtcJtqAG8ircadfu0pMedy2YHtaokCHlaEAfaNxasC5t5JfYJq4SW3d2Xdf(HlulWmntzlqn4Z8IzHbYb2902T7Ppoqrvasaq(qw3jaxL2ORv9IgvprF4aDciD(4s(yIUx1Zvb5EnREwVtB2iBSXjcUpO)cOQIkJRW4JaRqSR4bEXtuR7tBFwdKln)hKV(BkzzCyOB2jwVceLIeKrJWrEPIpJvI76cRu5AmFM7uqXVI3s3or(6gwKtjrhsg9q5VqzwGXlI5awCIFVy1q4d989swYk1fK)IrK2njcmFyZovebwHtFvIVv)PdFwsy(KQ7ZxSZ585(2qtHrtJP2bdOc)yAjaNdPs0dNNKegahYY11qEuSACWG2e(IfrGvyy5B9HkPOKWqqdeiwVGV8hbwMIIcJYj(s7MPZgXUecSyUNBoqKQWO(xeHwPLaBhMvp5bFGq4cgUdb2DK(ocguIIKwXAtl2si8gJUlmbS6heMIgNjcy)tof46ck)EiZlboxaLaXzKJa05J4f4WXXr8dHGsoQPnHqYbRBaRAPAdWfarru8JnVQAdj)uRZpV)fnzsKHoHOq2cESu7nknoXdTcYi94axccJEKwWdLZtQseDP5EPhUtatNcaAP7JulcO4nxATfrtQNraTKZghfoFgOYwqZbiw3amMJHwRGy8k0zqwjLlsGnnHCOWAdSub(lzlD4bC35Hmbhu)sUKrKkqzmSraHmWGTlqbvE21Egz0jvmYQTMnnRv1kQPLLmROmbQjKrhM7w5(SyfeViZUO160ZkHJb74YyAZdtsyYhQGiipnlxLKLHUCnKQncdDnO3ZZaAXup3ThL5EdqaxQiqsxhZxyPA8IlOpbX1fHmYf9u)pb)oGJ8sz2NStz02rYMzRzf0ovHSniYh4YrViu6Ft9kOCLTwJRQBjQG(TiIoPFRgqh9bws8XswYMb)BKZAGTujNAm1XN1gKOcTB6ot47JJP0NsUo1P9j9BcV(PaP2uxOf7ZSPHCD1oDA1UJCqg6hZgYP9VOxt1im0nIoGDnE0x33Bw2WB0rUxGrJQoXbHApZ6V7PvpV6fQvvUcvQ)pR8tOT5hR8AwT7tdNb4SskvPsfD3XrhQv(xR5pDmqoCskz9Jb0Jtyv3RrYKAuEYXKnaieHyz0bjpjgDhnjAUiZF0I(LsEGkQiLmAIkMKGoPuZoDguRAdPjU0OD6EzZZoBWXvBDwZgd6FrREdaD6dADXXDaEjjf6lrfU9xnn4ixbXDV510LT7AVjRoL3cLkQ)L6zaXkcmnnJ4ie8t8MflTgGcHbSRdbnBCxDxB19a3Jeh5Gmmi3Qmkpj03LmsaIWqNuKlvyxg6VCAy0SjGdf((OG7Za1Kx6bEP3BEuIVOmoyYzvaZdxYcqRuZIeJ8Uv6rhP6fxNUlH(8sanWDcNpEYo1dbZuIDovWVz5oDd99C3PHiigKIB(jBdwhcld7e)LmxqipwraSX4LLRE0bLjIirfGItKfmuff9onMylEWYcKoVezqrwD5ZWd1tG1cjtvdSO4cp8L)da4OWXZfs4CCKq8jKLOi(mwZrJaMBsgDjOooaeArvOW7DHqOivbGpPs0Ge95OHwjGo1BiMuJeXxPfrHfKB0Cpx1gBcCkdKI(GHkU7xhGbWzwKhObwbiH7CsdW3Kf0cEeiYdMlM74mF48yji7iMjcs4GP3VUWexBCFoWIMcjCtc6MRpbfl)AaoasNeI(pW6alqqG(uH)uHAptSMS6OjUiwnWwnE0DgIHIn2DkkqudK()erwJ18gxSPwWRStIebGRqwkvn4WO2th0PEB382z(HXE3KpZEtcJ8MpnFYmRg8ONzoZEGAkeCqCRWRWEtemgcFveHE3P2UyuHXhYSusco85XObC(sPFErZNPCWtY8Q4RHjrlTWf(O6TEK7FylxgV0zcAXYbePMs7XGepWFaoYRJm4ZtuC8GcUAcWNqALIkUvmLGEUmZlIkTIXO1QMQEYiXpEX1Nhbea0ItP6diJTKhhQNHjRga9Az0gMzt62nYHgcIS3kDWb7E)YuBKvhagJaLocYktrZHs)zQxxTm1S)9b7UQfpo0v9bO7dvb)pIRCIGEObpHxBzlGACBjljebAKhsVR258J7FMLHLrkksJCNPNSgZCVXRG6GnMTmduA6jFsazSp4WrGsVsw)tzQ5Tkx2engwG1ihsJjD9Xm5OEg8wUAImpsaN4E7wKWH4QA20kfGr7RwH5qJWEHDfGciglkXGvjq1kyuyP85yqQsW8mAfJN8wYtzxSf8e2yNPHsD6OwZ0oXW7d6KybBBZD8JypyJhnfjnHlYyAILmn7T)A4Aw)oo(R3g1yReNU6Ix9efurqS97i56TjwdytqrhbSEtOynHyHsqXPcNQEbu61YpovE6HRRouinhXwVCl97wb0GYOkdSLtfDTYBg3lkUKHF2RXPYidFiZXRbNePeaPdz9xIEeK4uIF5exm3baOmxHRcoj2VbaQ5i3mGvRXBy)bz2wLCnOMTBWJU9qcp9eECu2GVu)zaerMGqE0gTI7YQZcjlWRr(lEdsEYnxklOA3vuI7M1TwwZgAtoZJszz8HYebyg0pRue3ZLylNbXPVK9(SzIKy4xWGsdwtoe8FNHPjGgO6xqdu8k2A))wf1BttLYYVcgQCWJVr5GhvoR6s(oTp0bdcfcHeysrTco0RzakTtniPK8dNzd(LJjGg8tcnhwuGJ76kZDsjmxkL3sZebAMP5TGt9XY(morm5j8I7jbVnkYj)VB4(ZfQGDBis4qe8ku11lzoNUBleUfzTrEaAQgCqzT(yCtPcTdE4ivZf4OrK2kg)3uCKgOTCQg0KuGyNVpwrTwbY28zG)jcfLRS6QHKSBx6G30qLCytwWKEaOrDlPrEZiaKonk7aOkEu4kldbAKP1FsS6znG7DTxd6BfJsFEULkBsJ14(atfxmF6jygWoxmfcLiUeQRuJDrXGxUqtsw0CTnIu8Uwe0D(WXVgCKY(xUyBfXczCmBi5jvzD9LXOPzhgjBsh2awQhRUyXCTL5NSWINg7o0i)PS92Dx9HLr3tFAvNalARuMhX0RyfVC04KL(IdzRKzr0PA1n)KLIXqzZNZPedPU)HSepwMcxgtTd4WEl07CmpEFuvx32bXFuD)5CmONRb34i3j)O4W5bUXF0pTY0z3NvYjCMh4z)Oi8sNNGH4dd69IzYrbM3Hy8frpKDD41uS1iUqRcXW)cWvMQbbYHdqjBhqjEMw(cxkaCmjDWByG40EvMuza5lbcy5kSwGdDmhypq5gWlogvZi1UlK5kaj0iH7QMNRsaiENBmKlattiMyVSfaSKKdzM6QoW(HyVeUPz3RB7(x0yqJwy6YSYjAPuT1q2sPBFKLcex1UvDkPDBPUbwvDaqzmdjoiOZBgj3G8T7WPy7tdVrqUOGPtJI4AnP81o1y2Qj9Dl1fUOY8KokZALWib(ngvlL3D4Oe0BZgkOO82uMGLxNLwzqyGuJEm3Q5DrlgCRw8I)Qx)9CtVSq1gB9OrVJnV9mrbZnsM(5vPRfYU8NPozB08SQFiHxJt1DRCFBdA(U2Rqr21U4IhZTDkGp(SQDpv1gs9foHOKexv9fSr(84jGqLu6O4LmiRQcWtrhp8AwKvxHcY)6(TA2dG89vB)uikfpdWRuHs9b8EGuoFkMORSvW4W0eKLwoiJ5EbRMx3zG8qPNjwQ73UdvZdY6NrRkkanUovKIHG3CKErSxNNat)JZBAZ(BGEsscz0m06yHNV)LGCp0p(RUOG5XahsPCPAWfPBQGCnuwTr9MwgU9Kbcu39nvqwvdRbMWDDAiGZITV6sqBeOrqIoeiyruujC8yRI4TqSWG(nhrAT3ylpHQA6YjDJxraFumD5B055dLNaXz6rX0lf64q5KWrADtslJLxKcw4iEGnhIZczirgwWeuwSAEbyvqCJi7EpYDAeriEwdrRtdbzTxyqfLTVIpC0MtEmtNUQDN6GNIhw3ME(WtjizJe9QjnI6cU)RBCxdHhP)ISKz0dRHmczmM3xkUNZJPIy)rQbVPW0vKa9fSbDWCNGUhum7mgKfm6(8f12MD(yL8nTwYLb3u0rYf(7lv3OU2JQK6GJuQfqJ4QRplC0iYqAcMexKNZbRqiSAaqVAGb4IjqCc3FeAck7subwYyWUnQrYpm8zhYgcc)gf7gEJAEG6xqhkIGu(Rt60S5f2SonByZARQYSpS5zN1(ABwTZ6dVDz)oxEgAz16dChn6GdqzPrJ(GD)GDLp9l(f7QEYDp5thCGdw2tWtdV)pFx4Puf5v78RgqyIEsIoeWpGV3U7rt9b87FaaKTYkfkBT6KYoRwU0lKl70AvRyaI2SDrcOR30dv12frlFyEfBL2oDlfuRYZusE8ivNfQyp5DxqLwu51eyxPeAr7ixVMfJw51xJDVpBpvWmQTrq(Ru1Gf8X6uH8xXIAlWSO2ciU7clHmhHTnRFnTmKQLl3oIrG7HtWBlcl)lrSPIgzuEna37AhDcwzrRX1FsqxfUvvkL0apADYyF(OL1axUTzzjXnjmehC5IrdOin7Aexdi1HonitYezBsgmtUQs12g3aMbUKU5oSJaD(RKL2Yxk3AikxybOIapqUNubCVXDQ2uslfRJyFZdfnR4exZrHru9k)bqhcsXlPfjl93Q0eULPk5KSGwnl9Sm8A2SkIw5mLEfQU4tRT0YfhDBFPfIM(4Zp0jeyL(MfU6ixmPTKoS0zBmGfSxjyqPjpdg5fcHjqYWR56pBbOpA6urgQhLj3C2ymhUzvEMvbyjRRHIaRvC30krBfQxwnQzmdyJzom8YEZhHoXprRUpiz78dxY7AQUnBpQtwvBECQd05zTOqYluq)iDsjzImRDt0UM8qcMjfUPckYuyITyQoy)ctcchYLkOyiKZjvMYVTe4QUTcwVpebWb5cTYihoA1SzRchuTJrGjhPMtWLYAcv8JCqQAaa8b8pK3O8MdY76rQfyoEmOMHj64vcvzWkRhSz9Lc3mnqYlIG0QzgANLT2zqgtVMc70mRcRGJrFotD5OKwOWgar7uKUrIuvC4lM8ngyqU2lGISGZEDyiJKTcmvbkUkq12(5(3TbwXv2eIkk4AEiKXbGUgQwkRY(NRAtDbnGbFR8cAYk1BPY6YUMlnszM5SLvkLvQdyByY560YNSELFzP8Il1lRnaMcIPs4KvoPaqipc3WKZ1nNp30c49lzQ5Ac1x)PLZRL0BZnH2mDI64nT8EF9ZLuuQnnvbMTYKspn0QT2ukQbJiYSK7iRExLZLvHvGMOVH6qcn6vRRvUJ3AYPzOz1(kxWS6XzL7ubSKx1RA4qxsDfKO15k5RDJsWIkygcRMyOmt10JyFWQlmzV9wotcozHbkHv2lODBvLdALgrsztfIKnCzwIB4HxQ0AtGSSRJ0mOH)SU7siFRQ7TKEIOxJDTzoYpzLSbvOFYlC8EGrrd9qoZZCnXBMooimQ7d)yv8Qmr884Jy)8Dxz4)SryatRF4pOWWL0XIPWVewkHbJRaUupf9B9EU37ESENc6wqLsaOkRIMi3qhMUmOf5hWG)cmPV425HQ6fDSmKQPcEaM76Pc5nqRvIVWYbV6I1trq6oEHj0DHK6HeXsRkwy0Dy(9V)deun1CF39(zp4NBzga(wMU53NoWb38HidPO3sRpXpt(TWSvr(fkfbVWnCG87q5PdhHLc6KT6qHZV1l4bEtPlu7G7(Bp(Zf8yr3KirW4KjFNA4LLulaIj)lCNhrdAa2uKk)EphhnY(F3pS2uUxWF6TU7V7p9w)rmjPiiDU2ZnzsnSIAEoCWmEmmXl(jVacDt(YwrQh(pV7DV77puCJiij(234DV8SQFyZodAILD6G6TpVw1EmvBN1S6vnl0wNMN08IbnA1TATZA2WS1Mxy0O0a1G6NIAjYALqeCym462DaDQDHr1Bq1(9A3P5LaRZaQKnHMBF5QT2V1GMD60UZGZB2TB1tAYQFwZ(h29AeCnQEo0I6LZB1TlGsQIpLSKdoRv3Ed6FzJQ9AEOkZXN0PD)lh0PDxCRl7IDCNQN3u9YFmEUKoDjvxJDOfXlDfdNpAeEqeDAZZU84(N9k5HnDA9kIZrQOOgEHMdLUQ2Ha0WtjtspNQuGwUXBLHIUam9U9vdQxfwMerPdwopXBD33)236Fn7tmul8AAAAftlLPr6eM(wNemjZBufwt6S(W0r9)xN4RdF)V0bF2hA5)NE(NIf92W04aI8Hjj(c8siHWj2Jj)amIeBtLIBC632gwq6fRvDslLYDWVkFuLR5lJev6DdvzCGM81CyQ8BPWfOK)XmOBTt)somsVPUdVAfeLki4IOxNV5ld9JgTb8BARfTvSYNCqjQSDZU6hxp8Mj5qGEorHzFZk7q6ALqgLooCLpSbSeiPmWwSqe2CANK5a3KOOLc8nrymfEihu2WyuIswf9h5R0XW6fMwbwzPUq7WEnWAnsGVoqPDB5fHvr521gKpFp4mCFaqWHvHUMgtRvqVAj((LvE1hL5djmlmnR7z6pG(hhWtai8XRwcxAHnNxCEgz5rRy(3imsJOFvqyw(zYe6BYEVrghPq0GZAFYGMxbI1d6FXXTodKUxH3i7JvbSH0uAmaFjCEKJa)Uw0QWh9)l3lAdco6RE2uXyCn(Az0Vafzcq09geL1vF(xt4a3AGQGbOpAxH53wHs0vgHT29GBESyBsElEfs4IvTPL8SAA9LSgLmcwaJjqgEW6IHO86oCLHIyZ0d7apNZjGB(eplqMJmw1B8mFd2PkOUynMRSE9rVyOrFf2WnPZY0k(kOynhr2f2X2REITXL260L1RF31RQ00hIvwA6wt2u5L)6xmzjUFt3NboIzVDyq)0qbjpbU8nb3a6qw)VBx8dK)3roSDJyFy(Z(RLxXQY7SZdDf)BFR9N75(QBpTFdEYZqe8k6pleqWa8e(3lsDDBFEVtBv)xbH9FwlGn1ZD2FZA(K2Fo(3OIUEFI4KxcYeDeJXVmX)(FWDV7xaVoeghg6uG7RK)TYGUmOF5Ba)m7TZ)RyHC3mu62A0VdA3B0YH1jY9R8cKH4bWDRA(HC3R6qF3y)GotN7N4TvTya5)G7ohEyMWbF4fZJfdcW)Cxmzyc3hoeXwFzeT2qrNA4Ln9sWHxHlf2Y)8F1xaolmjms9Hv(BV5U3Dys44X(I9FMy5DF7ixXioGTNE3Bp7Z7IMUzEtNfcM5XA6xwswg1F1s5fOM)PDwHDH8d4c0bH1Oe9zj(vUsRyLIb6oiG248MLFike5hZqIl6cia93lwRMMOcwAb(rkHUfIF6U88YFIUg1iGa1qe780AOt(FUELL1zbsq(2JGO0U6URV7TU73807(TtU7j)rZpY07(43mDiF30H856F1OAd47KoGz)dR8vGwknbHG3QL1MZFz2CUxrVNkTM6YbN6FMh4ahHhJmY4H8WU1X0x8sm6vp6yDROLY)uT047fDR8P34fXc)rxg6fKCxRxjHG6n1FDx(nYb(MDOKj8lFt4NNVimY96i(SNFT6HzVR2Fvkgi5xh4OE4UF4)Zd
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
