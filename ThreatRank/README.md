# Threat Rank on Portrait

Your place on the threat table as a big number on the player portrait in WoW Classic Era:
**1** = you have aggro (red), **2** = next in line (orange), **3+** white. Nothing is shown while you are not on
the mob's threat table (out of combat, no hostile target).

Ranked exactly like [ThreatClassic2](https://www.curseforge.com/wow/addons/threatclassic2) 2.80, so the
number matches your position in its bar list:

- **Mob:** your target if hostile, else your target's target if hostile (healers see the mob they heal against).
- **Who counts:** raid members and their pets, or party members and pets plus you and your pet. Pets count,
  so a hunter pet holding aggro puts you at 2.
- **Order:** highest threat % first; equal % goes to the higher raw threat. The unit holding aggro counts as 100 %.
- **Updates:** every 0.2 s after a threat change (ThreatClassic2's default); target and combat changes at once.

Anchored to the Blizzard player frame portrait (`PlayerPortrait`); with another unit-frame addon, move it
in `/wa`.

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!1E1tVnssv8D0GeGhomBoeKaouYsZU2SEmoMLvmziiz74KjGhhtBNz2rRgzQU7QTRnTRQPQQtI3)WHioW55JqUHeNIeN42(jiAeIpaZP98kT359QQBN2oodGeyLy3DvV693FVx9E3zVnc)Zp48tLQWNROjN)8ShEdn1iNrn8GNZdntB3cE9IaPiKB4sHU0L6P0q5PDKXs1V5o35o39sUisQWtifLkZdt(HJMQyudXJkoMifKbsLrr5Ml0P(ESjix(rB22mpH9AyfFAWXtuYur4fr8ZyHwP(N(bxOSuocOQTHDM5B4cdtjOXpJP0Wg)n18dJI0mZDuFAQ2WJM73PB)rD9(gQiyQuTNIoJHN(YHD71TZO98A90Uj)4qUojMoFeWXXoTESi7H2cPGbkIjMlyF1ONCqNF7HhnQ3b976dMFeFsPxdUgG1hMK5jIqzmeSnd973oKPdsM8czQIasiGHwUzkd(36mmu)ygPYwKDiZLPKP0tye6eWWRMtiQxm4WzERAef4)yHKy(XmIZL2jMQ18GM1VWidoX5i(E1(2xrfCN))J8J4cUE6EVomvzxzm6NvAggb1xv6Qn)kgvJkntmXm97Eo(g6MUAtpTHQmF99ApJYfF99sE3coYbuGEZ0K7ha(A5m09Dusi1W8yNaB8AhM4JDrK72owsdF2Rs1SXcyF1026ewWMEZsJn8sT18pJT5v1l5fGMd(KVHgdSbFSDKuysU)Ek(Nr(DP0q05sgnQzkp8YrbnrmLdpfydcFuBWEnV3RcLJDQ2V3397z370h(qYTGe3gJb)3gNQraL5uXTeUQxce3qWvruPXmnHQxjMrAw)x2GujqQy)m8R6XPuGNAPLBI0z(a3GOyWu40o1tQT5Ceo8Nrt8PkamOnBJII8tjZK(zgce4MWmeEeqhHRjtLqgrmRgHfRzfj591fO1mL(2P2khcPIlupWAWJS7uTEMoKcEF92Ogsb8kp0(1w1R3NqfHOLXb7Gz01is4f1PCqcjamBoqZhUcnGln1A621DUGRvIotzbhp0qnP6Q1jdq6dGQgqEInbb0GL93GPIoRCffscSk72KJGV3LzOGjh6oYqUj1MSubPOg6yR(yBybFh8pXHCXehmWjuB8DRgnipyzFKJF7cy2fEiOSktTnzkFceyn5WmqDcaepjIR0Gez)HuA8If9vYJzcI)C3PuGt908dEcnofWNDKZa3i7XzIFfOwilIc5AKY4bZ4AzImkAbEthazCH575uwBTlSOdck2I8bfbMYixO2bA0aONq9LNyHl1j9HGl6HGZPNkHCKtNcExxOub8qAYZAax77RrHTC6gu1ffrGCMpfChczoOmdjckySeuzcdYlPqPTXmXjLYwlkvylgKFgBuSAj0VOyMuLWgY7EgGg0U9SaSkOAH7CGgQ2WeHvk7YPlxJCnhWpsfPsfKspMRSZQuIu0Ok5xTdXHPZ5ChQOfer0Mvpq1QLabwQ0cvNvFap44Nk9R4elKEMBnLDUGYvrhOi3KYxLG8z9N4TDUvp9kC1PDo3BsaM(AXDAW7)5Fzn4)S9eqYcZMWCJGbnmSqGa0UCNYsbIIQwUU4yexpcGIaQQgzCnujS)6G)78FysSLDcGCbGM3Y(gAnFI4LWAleGnKHjZque22gmT06Szh1obVylWECqh87mjMhJDw1c0Zm2IJBXgitIOyPwinGse84LZTNXOc96YDkMYy5o6WkeOWsV1SFdLnR5kZM9dSWIqx()LG2EiCy5TQr(WgKqP9OFc)Ll4b8mSDz8TYK61j8AUxsqKd(UvdkYgKlwbAztUOZ4J91fmkFZcCQy6aELDwUaejHJZQJ)cYAbgD94kmUVeScDW5qllEfywJA4Y5C4a9bcpWUQSsKRGLTpZ0pD2(q7HjpLHve1aXHYfKIFqeFMlS6A3W5kUEVCTcV392f6Wu)j)BLBUtV66352KCorlGURSkw(OuXdK5VNXUvxCowuCm4RNpaZBNn)zzPTBvZLaoJ9Y8sk4ZLwXWffnrSRgYFChuM2Y2wgaiQFTJ92QZ5RTZozlIuMX)msTQq1vIW2sF4nE74(jVkXsrNLlrI05Y6G03B2MiPIIfc911eR6aTjJnMGdua3XbNCcd26N)bWEWnKgwrap2tDfK5lky6umWHSCb8Viic(0SrZg2uhlvWVL)c1sxgKF6MR70p6rnElNoJwdCDIcQpMPvwB2LfUZs3xXQhYbmgSQrLYkD1dkDfbAU3oG4DHpzth8c30b)K35CSf)HWqa7CzHXXk)aH6SSr6ELMfhnqcJ8D1gx6gdj7TK7xyQe7xVX1xAER9NdQ8KjqEs)37vqJAUxkPYE4F(gyIt7ildumyCtVHd62Rhmw0Johgrjo(GqDPlcz(Prr4qrQN0T3G9oQNxa285vvVQQ)ty0yZ0fSziqj)Slh3P1WrJhoQL3OlDZFyN76syKkdl12A4vp6SVZFppExHghB3dUz1YhxqhNyXPOeStxgX1vPQoPlsKE7CQg0R1l66ngK3(DhnUZtA1F)U7soQ)bJYwB7S28Dl9eVUTgnU3bGoE0GDBnQB(277D4rdg7D4qyW5STwreED3VB)X7EWWwT7bIyPv72FPfTJFFq)9h)8d96TlXoX9kmT4Ay3IWvAsJb7e1ijnQ3KOjvUrB85DZ68JKif0TmtemhAkmJT9U5iYBNDD5dXHaSLduaCgCSbtX0qnCPA8CyEl1XfBZvJdIAP2niLcMBEwsQbuqPixAw6XuBNcBGeHhN1XBwlU4rx7uxvqccI5yx(AiHsJT6MDVUfhOTLbXMSZLMRpPBOo4C1ZTYgRW4AC(X5Ibna3slm3fhLqXgkcy1luTEPUQZQFyvhSas5IbTYlx)m76Gk5LaWAXzLi2z1wnrLcVNUvuedscet6y1WRV7zTfNDLIS9lT27nxstVf0EzuVUMQ1a6xXSwPI2TQmlDX96knUK2UGPxZGRVS0EWcn9KxbFj9ArvJTDfgQuggO4ZTZCLPRWDNuBhofVqPgIRdowNFl3xw9MA)1S2JndgSdyD1LAY0dzSUuBep67czUsG6K)Y)hlh9)26qj3xkwmPUTYZG7czXjVlox3jSSIVpvgY(RVdE50NARxFcRj4E2q7)lQ3Sz9T24K)XhVXSnc)xp
```

## Files

- `init.lua`: target choice and ranking.
- `trigger.lua`: Trigger State Updater.
- `test.lua`: offline ranking test against a fake client: `lua ThreatRank/test.lua`.
- `generate.lua`: builds the import string and writes it into this README: `lua ThreatRank/generate.lua`.
