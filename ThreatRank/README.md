# Threat Rank on Portrait

Your place on your target's threat table as a big number on the target portrait in WoW Classic Era:
**1** = you have aggro (red), **2** = next in line (orange), **3+** white. Nothing is shown while you are not on
your target's threat table (out of combat, friendly or no target).

Ranked like [ThreatClassic2](https://www.curseforge.com/wow/addons/threatclassic2) 2.80, so the number matches
your position in its bar list for the same mob:

- **Mob:** your current target, only when hostile. (ThreatClassic2 also falls back to your target's target when
  you target a friend; this aura doesn't, because the number sits on your target's portrait.)
- **Who counts:** raid members and their pets, or party members and pets plus you and your pet. Pets count,
  so a hunter pet holding aggro puts you at 2.
- **Order:** highest threat % first; equal % goes to the higher raw threat. The unit holding aggro counts as 100 %.
- **Updates:** every 0.2 s after a threat change (ThreatClassic2's default); target and combat changes at once.

Anchored to the Blizzard target frame portrait (`TargetFramePortrait`); with another unit-frame addon, move
it in `/wa`.

**Updating from the version on the player portrait:** in the import dialog tick **Size & Position**, otherwise
WeakAuras keeps your old anchor.

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!TI1tVnssvCgnslqZOvdHvdsaRujln7AZ61Kyw2LndbP4eNmb84yA7m)rRgzk3D1URnTRQ3QQojE)dhI4aNNd8biN5uK4la3rYAeIpa7P98kXDEVQ6UtBNmasSwY2Dv17F17979Qx13AV1o5F801MTw4AH)P7FPoMgkpDhzIu9BU1TU1TvYmtcxW(BJE4b78Bp8Or9oOF3x6O6PhgfPzMB)1CHHPe0KhZuAUu8xViqkc5g4rT35NkvHprrtp)j5p8cQGpJIR(((Advz27CgvZgnpL1ribvHJgAumXut83UJbMFXDEzyMYYZyCSsZqvO7mJYfF1RnjIl464V61EHMLenqc2ZKD62Fux)Cl9zol9N8TUmKRttOZhXoZu7(c1zUfULAE(dDIKct6D3tX)uYVlJgckLsgnsrdSBN3VdOjZBnjitBKZo779039DjJIvmQH4tfhtKcYaPYOOCZMK5Ymfb0wadN3oc2UtzM3wtmoMm0jjms9niBHRtIPNWi0PtvYgnjGUpvGCAIz5m6bQlnx(TSAKfsoLBIZnIDsOAnpOnPDRF56GwuzjmnPEGuX(z4pTsYOGK1sRmfzZMWueiweedKXnAYeQIKW1Mnrnr(PKzYj57JGmferm5gstWUsMtonMja(iCnjwQnCCVSILqtaTfrtsqHhCmXix1tyF4bwfsijSidbWCKyMIrMWcOzAwvRvJM51CNfoLgTYn8mimP3KWfekbwi0(ZgTA1NqfHO84qOHz0WgbgOoLdAjfWIZbAEVvObIHzAB8bN3fvDXc4t9DIzbhp0qnz6gTidq6dKzcWfLWpMHwWYEeWArpCHHcGzRXUj5i43Dzgk4fdDSmKBYSG(6ifnXOrJhyDg4yWLNeYftDagNs1eQMSX6RtUFH5DuAi1WCYBxamx6HGSrMAtsmFke8nfasWCcWWCexPbnY(KmAs5KtuYJHa(K5oUuGt90cgpHMKbr)DKZa3iRiCUcyiKfrZsmKAiJ5sTgrgfvIj1buy7xSMZyFg6Xvy6fGZ2G8ovHdYixOgMdmcnadi0jsilcctTi9HGl6Ha(0XsiB60yeJAdLa8sinf5xGR9T1OYwoXerIGkcKZMqb3HqwIZDqpWatKGjtyqgmfkrnMjoXlFUOmHTQrbp2Oydp0VOyMmLWgY7EgGg0U1SaS6OzHRCGgkdXeH1RHLSyQAnjxjb8JurQxhP0N5QpTkLifR3G8R2I4W0fsEhQyBiIOnRYqJgEGc98knDwRb8GJFKCsDNA5rL7MAoxqTgOduuSLkMLGYXklNZinat2SOen4R(SVOj8nFnbaTzw491CD0WWkUnq7fBHLCBvnauN2kjwbX1JaGdGbAsg3enc7)oW6w)pMYzfNaixayVnSJWDZhjEomxPcSoym1d85WYwxVLw3E2rTtXLlb7hxGg)nxJfre3UQmwpJvYUnsIcbkRcLTaqlLi4jlNjoJrf6BcPxfGBL(kbkSqzt7VPyDEBrX8)GjkdDfF9IadHdtVrtY7TojuAz9J4pVugWZWY1Wr1iTAr4nDdsruco2AbvfdkfRcTIPq15YXoSuqflwrsvbV4rK5ixiscSZAHOSkyjCAq1RaRWW(sOk0)wGSSWvqwR3eNUqyhOpq4dBR6Re4QSX2Nz6NnBFONQ0hXWYxAG4qzjP4heWN7bBCJl48exTwHvXaSWRwPdZMm9)QEl85nU5vEvAUGOsK7kZI1i8QYqHRN9kDXfqrXXGVE(amTD28hNN1Urtx(3m2ZlQOGp7TYgxuDlcQKt(dBH60wJ1kaaq9RDI3wkTyUT2kFsKYC5NtQ1eASse2wqhpEAl3Fffjwk6K)F(EfPZL0bzVxV7psDfleAuRnw0bAvf7Ia7choqc4Ckdw6N)oWAWXzgwv8o2xBDu4L1lDgg4qwUk9NhebFAVE71TzowQG)R95QAvdtfC3(M4(d)W1)pWDoTg40cfuEm3QS7zBsOnz8QdxyTc5agdM1OYyEViuo21K9VFXAEl886eY0bPFYZ()PN6LBMUSPXM2na01HTHTLBzP1xtfbXs1Ek6m7vuUCy3ED3z0E(B)OUNJxwyi)tzBL(9Rq2ak2PC8fr8ZyHpHhAI)J3PgK4(dFf3u4L0mdW7HPUBmLE3kYY(t6pyK1IDspNRVe4sI3JkWQIoBddVmcPaU7e0O339CWVpDkKS3)TEb0AOBGNk)H)5xQZMWobm0HzrGLE54D2E4OXdhTT)OfV(I38Iq2eybClREy3Ed27OENRtzjjheQ98dWME9TS3bp2AIl1VuMdumqM(dh0TxpFbytAVfFWKhYOjM4fV5z3(VxGzRJ3maAEMbnhy50bCXRv5Stc2AnJ4AJv1I0fjsVzbvd6T9Z66pgS697oA8opC7(73DxYr9py04rp0V72Jg37ayBD0GD3Eu3nZd877F4rdg7F4q4gI5lTI887UF3(J39GHB3PhiVLMTB)LM0EpZd6V)4NCOFVDjwGXkcT6CyVOaqvAmyFUWTHwVvBIE1RnbO5IELZS7CsKc6fNjcMdTCMl2ExhUUzEsW7IxXWw)sb5FGxmigRBODxBBgvD8s3PYanDBP2DxofC76zPzgWaLIcTzPhRf5mya3D8dkYKqwD9ixQOszqOyRhbSwvkSVu3Y5LASrFSwtTQURAlxQn)KJIIfvlk5AgQ6PHlj0xbKOgw5)kQUbKXkwWk1PkR)xXiU(XX3ubVLoDOuOxjGRoc0YyLozkQlVKDvMhTPlvPEnON(pZETNCBforKA7BP6XenXGFWX6IZU(Igx36Vs0(SzWDRar3yPohD5860)83uzJFZMgMExPO8AW2eVb3gaXx6oFX(cLU0UbDPAqTCO00jS8cqpsgY(l2xC0hBRzDcRn4qsVRJB0t6K9Ip4cfBkusZ(ISmW8P)4kVTPXqNjq16XI8hwCNlGIL(wo0)O7T41FjmeFdjyBAIWojsA4J7OHdxUN)mOoa3BcMLkm3BXHEVitZglaVUkUduuoaNZpaRbGpDjx40biAVjbsreFQ3LUdvSVCSfVH6JbRNhnFXB4hyFxF3g(CHrgCI7v49DA(VANXdVCuqBe4HN5SMEYVOv72T24Fd
```

## Files

- `init.lua`: target choice and ranking.
- `trigger.lua`: Trigger State Updater.
- `test.lua`: offline ranking test against a fake client: `lua ThreatRank/test.lua`.
- `generate.lua`: builds the import string and writes it into this README: `lua ThreatRank/generate.lua`.
