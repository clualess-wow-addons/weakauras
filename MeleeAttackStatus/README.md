# Melee Attack Status

In-combat text aura for WoW Classic Era, shown above screen center:

- **ATTACKING** (red) / **NOT ATTACKING** (green) — whether melee auto-attack is running, tracked via the `PLAYER_ENTER_COMBAT` / `PLAYER_LEAVE_COMBAT` events (which fire on auto-attack toggle, despite their names).
- **NN% THREAT** — your threat on the current target relative to the group's highest (`UnitDetailedThreatSituation` over player/pet/party/party pets). Colored by tier: green < 50%, yellow 50–79%, orange ≥ 80%, red when tanking.
- **TANKING** (purple) — appended while the target is aggroed on you; only shown in a party or raid (solo you always tank).

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!nAvZVTXnw8y4dPqnhY6cKt7bUtHdKAvuL8xjyBDagjn2wDDKDLgLpqrHaNz4iX4rCgqYr2kFCXyp0Z(pbFD7jd0)bkqVleS)fS37La077JKsYAKLlcHShYhFVF89fF8TYERnyTG1g(FF5Ac(2L2OsPkvwl4N)hxj6JdIpTwCum)7xzLvw98tJ5bVGJto)ftMCjN0JgZChLqQkjNj)aov2pMFuIeOkY1Yxl7QWWIgK8fpJeriiBPe7FcQTeltfvJIXbp3tIJim5dAninssZDrQG0Lrgs49Rksi(py89YvvqFdrnPLFewiuZ2iLgC1zh0PowEIaq7s)ywa1C0FWO8V8OWqbrUk)1PcjnCKxnNMUoTUqqIcpoMYKJFWvuwymFawjxUpcKiCgo65eUai8Rxfqfjr4rUG1zTU)5soTxpyVMp8Iu2Kf54tMm8YaIxAyOYFWpW5WJ3RZHEGzWKIK)ZXhA)kNwDB5SVtZU1B02U6Ho1rzO60mdrTQ2T2rpRQT7uAh6y)CNfO5A3AFh3U1oWU5(G0DA2WTR7bTCSD7EyJ2UD7CCDBxN)PeZ7rKz2UDd3o2UnoQ5uEuMkH75dER4bND3FpmL5RCm51wrHCiyqdr6vOD3fzTev1cj7tyAwvdCkh3LWgwcRJ7uwp0UijpLO5GejildW5TZpfadXaqgezb50tII9XrOemxkagE77NQ8lr(m4RL4hR8tGqwVZpegBvERY2UU21(xnAU)74wZ08BvMTccd3zNMh5IUPCt1Vz6HeZUHva6zhgv6Cgvif5TmXoRcimlqVrnmZCpkVLjMzveDnxl3FLcYPCflqiMJElAousaikotA1WszEJQO3und446fBmp5nwQKBoplxVyR5jVLf69Ze1e6KXjfrdOmsr01UOYfrmAuX5CvQbCdg1TiszqikdrtWuUiFwdTakioJYL1hR4zbpxw1HkCnArr1rz(nehLsaTsHtDIetJibU95eSSnvMQRPObEUGZnqhuddml9SZWXtv(enF6j7oHSkL6wKt7ru3RMeFV9drnuo7POERmDDSyMhzP8UmTArAZVE(5GMR1fv6UYsFkQ8n18jxW9bd0W93O59RqvkxEjmQFmk7fuRfZhMABl1lLbGWWnHrwaMumtPrpDx0tk)jbZJdlx(VcMT)0GjOYnGzbFTPg1xAki(1iDXkb8YfRxjZdG5TwxSEW6RJmVo8ov1a9PuuPlztCF0JqU9jix7MQABivNbi4og8SkKvGWjjWPtcqEJukpY8Ecs1IWIOm9fMIOt7t97J4PmH65a(iuihpWKcmaFcra4J8IOStkHAdA1IankofHJofpsOJIFR(GL4EOyw0i0acgWvepGi7RcWqrcmQhponzrCaNkhtdq5BiAW2xXb4ea9rG8IL9lukd)lPgE(Ptvk(mmYxOGc5SvTMgHwYtcGNs9mj2lIucARXhIo6ahuib(zIfCImLZ01ESddjGBK1Rw8apvKCY19c5aSRQkc4zOuvvSDSvl)(e)tAPF29kt0PRAhpHURSK)ggqBiX10xZZIdi)YDuTc9AD0AizdCu0)dA2lw13K)lObY(vTHLFeZ8Hga3tf5uDb51UwlhNMCSogl2PkfuLCEHWhr)CTGtJlZvnmMjtU)EC6Bq)qkoGJLyKR7LYy)HM2W(SI)Ph4fcP9YXpZ0s3k8rMj1)8ldPNrc0kX)(ExPZAAlvGSAY9n2MQ7Tojbyj0EM(ZK2dFLbI)(DUaZOMwa3z8w79HaioOwO9jCbr1yPy8dRYIzKZjyH22gx)3utHJIW6j7F3QdWu2EJRoU24hoU(yh4V9U74TxKYLxRsj)XS(Rkmxlltc(ztgGKhlRB0cZsRxzqXdID9v4Spr6shqYxaToQCPNG(o4)BV9mUNMQP(uQek)e5uzVqQMQ4cEZn3MqMCvhQkO1fZwBgu5XB)KR3QqU5ZRNKGQV2d0oxfNBdTXxbUriHBYe(rDCpSrtNRmPnt6i)))d
```



## Regenerating



`generate.lua` builds the aura table and encodes a real `!WA:2!` string using the LibSerialize/LibDeflate copies inside the installed WeakAuras addon (paths at the top of the script), then round-trip-verifies it:



```bash

lua5.4 generate.lua /tmp/MeleeAttackStatus.txt

```



Then replace the code block above with the new string. The aura's `uid` is fixed, so importing a regenerated string offers **Update** on the existing aura instead of creating a duplicate.
