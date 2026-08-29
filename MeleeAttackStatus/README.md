# Melee Attack Status

In-combat text aura for WoW Classic Era, shown above screen center:

- **ATTACKING** (red) / **NOT ATTACKING** (green) — whether melee auto-attack is running, tracked via the `PLAYER_ENTER_COMBAT` / `PLAYER_LEAVE_COMBAT` events (which fire on auto-attack toggle, despite their names).
- **NN% THREAT** — your threat on the current target relative to the group's highest (`UnitDetailedThreatSituation` over player/pet/party/party pets). Colored by tier: green < 50%, yellow 50–79%, orange ≥ 80%, red when tanking.
- **TANKING** (purple) — appended while the target is aggroed on you.

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!vAvZUTXnq44606u1c0uxGCQhy2cxi1QOi5)sqrDawjV2wToYUsRYpOOqG7UCLy8kUli56yNFUy0d9SFe812tcOVa9jqiOpb9EVeGEVd5U6NvwUiLqql5Wzg(ndNz4SWol79l3(CmJ2hlPHSnBkKyUCNQYtJivzHmYFqWcsljNW6k7T0zQv2WEdV(B8I5Az6O4LliUHmpHJpLrf92z4IdV(W3FPHFa8zPH3OAFmLnlr(Ph47liYT)i(jjZw4m)qMSf9fKk8NflKu)tDQz1W2Q5arpSx4ZRfgeY)UfwyHfJUPlWqyFBYjY2rEyjXjw)XG6f9zpKeqiitPe7EeQLelJfxWjDb0QaFvji0zppK79yoo6ShNo5njNXttWYNFno2vzFInh(E5g(H5QcwMm3FHJHtfmC3ht9K9QAclpxqc8pmKYKd)K3c)t4mCWJaFci9Vxnie79OQIiI7TA2poqsZvvaw4TgE7CNhliDyKJj8EnDdWcHIOJehqys103ahwVq(brACKRPR28xegdWmxyN0dDGph3xDlHL4fFBYw7OiPSwNw1AAz14mjN2TlaQgF55XS0f54Pto2jXDEYs3XpMPT78aUyYc5qWG6J0RqBTfY4W9nFQvZo67Lo1o4HvnTnqYEeMMv1adHgDiSJlH13auwx0wijpMO5GeiiZtH7Bz(iR)hk0hdkkrJmVC6jbHU4aueeclagE5Rhb(5iFg9RL4hR8tGqgVY1hgRxE9YM22M1((6n29vCJXi)kLzDpF)n3SXb2Oll3i8nghsm7swbGZ2qiM1juHuK3ase7sKgfqyMNEJAywseDEJOa8PeUrr0eUMV)kgKt5kMHqih9s0uAjcurXXsRggkZ70k6nvZaoMSy1PjV6CLCTPzzYI1NM86gOxpw0KRozyuruFkJuenXfvUiIrdkoLRsn8bJOtrKYGqugIgHPCr(SgAbKxygWL1hR4zgpxw4qf2jOOO6Os(DmoiMaOsPNTjsmnG4z3JtWqHlzSUKOwXtD5CjTdWirnZ9SZWXdu(enF6jBLswfsDfYP9iQ8Q073R(qudLZEKwVsMMCxm2JmxENhQML20RNEoGCnwuH7kl9bOYxg5Pj4UGbMW9D18(vOkLlphg1fmZMGAmB8WiBBUEPmkW3FnyKvbPfZui6bBHUF53j1Cp)YL)VuZgVBQXRYLuZm(6KAuFrsbXVgPlwjGs(SULG0h4zS8gRiwXBLvq2710Y0(vQQb6tPOclzdCVZDq29iiBZgQABi17NiihdE7dIkq4Oi40jEiNtvGhL8Ecs9u7SAz0lmfrpVh1ThIhZeQNd4NI0pKPdb6JpIia9JCcOSJkLrhZPmQCMOYrEI5u6fqKwaNasjOPfxWlODqqcl8lXM5ezmNPZXn99jaCzDRf23r5XstRkKd0TJ(vmr0VM(gwtRDTA0z76TmRUV12OmuTAKH40VFIMZtGJOzB2Cxl7o12ZSXUG0TBu3UtYTvN9R3YUt7d32026BsQ1Kz7w1TBBAx)GgJ4jb5x4b9k57R6nGVN1(hUt79HoZU7GKBmD7CocDptnD7rCpQP2gRQkR4KOHbEuXZ0xIhtwfhee9Py9C7KMjEyOh53U2fYq3JtAc6gf)hhWt7t7MBaLLe5bKZP0JsJQM4mwX9cvlK0KEDwnM6n4K9AVnwEKcmPnN9KKMZw8cF6jepDly)8hxv11y0n3HtFb6hIXEQ2Gq22xmPdXO)ECxnfMQrH0qHSHgqgMHXLACyUvjs0Idy19u6zxI0M2NKVaAfu5s3h9TW)BSXyUhf4P(uQekFQCQGDiWtLsJxBTniK0emixuJLKTwZRY924(t2QqUPJYtdx1jBanEySeYAi8dABVF9gwll4BuA1kLQuz5J)ZNSC)L9(3d
```



## Regenerating



`generate.lua` builds the aura table and encodes a real `!WA:2!` string using the LibSerialize/LibDeflate copies inside the installed WeakAuras addon (paths at the top of the script), then round-trip-verifies it:



```bash

lua5.4 generate.lua /tmp/MeleeAttackStatus.txt

```



Then replace the code block above with the new string. The aura's `uid` is fixed, so importing a regenerated string offers **Update** on the existing aura instead of creating a duplicate.
