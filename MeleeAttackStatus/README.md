# Melee Attack Status

In-combat text aura for WoW Classic Era, shown above screen center:

- **ATTACKING** (green) / **NOT ATTACKING** (red) — whether melee auto-attack is running, tracked via the `PLAYER_ENTER_COMBAT` / `PLAYER_LEAVE_COMBAT` events (which fire on auto-attack toggle, despite their names).
- **NN% THREAT** — your threat on the current target relative to the group's highest (`UnitDetailedThreatSituation` over player/pet/party/party pets). Colored by tier: green < 50%, yellow 50–79%, orange ≥ 80%, red when tanking.
- **TANKING** (purple) — appended while the target is aggroed on you.

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!vA1YUTXnx4y4fPqnlsCbYQUGzsvGuJI(L8TguuhGrYJV06i7knkPbf)qGZmCKy8iodi5OyNlBm6IU2pcEB7kd0xG(eie0NGUVBcq33djhzRrwUiLWjIKZ58XVZnYZcBT0O)4hwA4sblf8Z3RTFCum)BxegNXj9PXm3JtinKKJK84uzeLr4731DVDB58EXaCq8REX(HHcI8ZVXYP0GZpANUBILhkKy5FItLXdXsQ)ZPbYbnSHLNkirHhetzsVMoTCDAFwi9isGwGF6wCSVeorX6nOmQSGxi8JyqH2aACzHgHXmzYT3ItFn67tXbCSeJCDppKJhs6ivlx8CdNAQnIfwyHf)aM5piMVLsgLL41PzBhNwFayaHZWrpJWfWr(BNOaVd91K6NB0qtYX36mzS)iJmFsL)(9GjbFB)ennlCoLfgZvMymRGfni5ZEkjIqq2sj2)quhWjKk88JzH0(fofZOgrxF8D269bPC9IEsGvCbbKkq87eSqzkewF5GBEIAL29ZIzqmaMnUyJHykBRX3BS147FZXFX4IJFa8VBp7o8xMkK0WJhFRgrX4GN1qKq8VB7HPrsAbpjoIWK3D8dl02pcleQzneG1RMCAQG0JraREqYT9byIh6cH)UjbyjXlv)d)ituFHtKCA)(Gb06bNMYYwuGNnzKNr)JU5Jctz6GBjayMSCbemOHi9k0gBGSoyp7x40UNoROxZ9FAdBxlKCaHPfvnWGlRhHnQkw7FPS(OnqsEkrlbjsqMhG75y)mN)dagIbGmiYckONef7JJqjqsOae4nVBc5NJ(5WxRXpw))dkz9w)WWvdcdxFDBxx7MF3UT2(TCRly(1QdOvTvR1AFx0v1Bc)UGhsm7kwbWZUq1KZruHuuYckL6tKwLrywG(dnXmt(AjRKi8XeUvf0LsnF)vkONYvmZgXC0BqtHscarLl0wnSuM3X11FundK4Yflp92lpxnxzArUCXQtV9QwO3DHQMqNmoPcAiC3vf0LUOAvqmAuLPCvQbuqJ6vbPmieLHOjykxukVHwgfeNJC59XkzMXZLNouHRHfvuhL5Vr4OucWkfoBsKyAejWDaNGHBLKP6Rk0apvW5kOd0WaZCp7Cs8eLprlNEYgzBRsPUg90EevDvw896pe1q5SNG61k0LXIl8iZv25XQz3B61tphyUMlQ0DLL(euTRY8ScCFWans))0Y(LO61Qnhb1VrMVO2A28Hj22C9s5aimCfyKhGSlZum6jBGECTpky(QWA1(3GzTpoycQFfyMXxBUJ6(MleFisFzLaUYN1VQ59Wswfffdkwe5UtBhB33QUnqFkvuCjFI7JEeYDab5A3sD3g6vX8aeuJb9jazfiCscC6KaK3XkYJmVNGu9JmlktEHPc6vdO(dq8uMq9Ca)yKUfbDkWq8HebGpYdAL5WQ5WyoxJkNjRCINyox9cmsRGxePk8yUp4f0oiOGf(ZyZCImLZ0142HHeGUS(nJh6P8yzLvLlay32FaX)W263YolaE0nmu1haFhN9oyRU7DUXlOBDWtO7YOHQ80ZGHNwprYVK9cyBNTDA1BZD7y3ypNnr521PvUnN(1x0CEaDYEU2T32XTxZDSBTnOD3w762ZeR7T3UDC719GnTDD(AZnv5(CNDD7A7U7(TMiJHZqplRNChv)FJiUMMhEACa5xVX5buXl1r2rKLXrrNDzhjj)1fnvuEQ3PZIe5JmqcUL1vE3EUfPgu8asmqHZ2ePlDiPuzuruTQpg9nW)V2Axi9K4U6NQvrLY0tLRbXDvffELvwJqYYVHsbnxmFALG6F1Ap(YpvUW0jzzzl6CDyp(XMEU28tZ68(hmRx8evnZZ54KtEE2KZuDtsZAsfCGkFSYJzv0FjbFTQlxVA96)Z
```



## Regenerating



`generate.lua` builds the aura table and encodes a real `!WA:2!` string using the LibSerialize/LibDeflate copies inside the installed WeakAuras addon (paths at the top of the script), then round-trip-verifies it:



```bash

lua5.4 generate.lua /tmp/MeleeAttackStatus.txt

```



Then replace the code block above with the new string. The aura's `uid` is fixed, so importing a regenerated string offers **Update** on the existing aura instead of creating a duplicate.
