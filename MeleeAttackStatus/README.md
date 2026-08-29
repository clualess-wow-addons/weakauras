# Melee Attack Status

In-combat text aura for WoW Classic Era, shown above screen center:

- **ATTACKING** (green) / **NOT ATTACKING** (red) — whether melee auto-attack is running, tracked via the `PLAYER_ENTER_COMBAT` / `PLAYER_LEAVE_COMBAT` events (which fire on auto-attack toggle, despite their names).
- **NN% THREAT** — your threat on the current target relative to the group's highest (`UnitDetailedThreatSituation` over player/pet/party/party pets). Colored by tier: green < 50%, yellow 50–79%, orange ≥ 80%, red when tanking.
- **TANKING** (purple) — appended while the target is aggroed on you.

## Import

Copy the block below (hover it for GitHub's copy button), then `/wa` → Import in game:

```
!WA:2!vA1tVTrru8gfjkY0dLGuprlt3sqjGjyN)bcPe0ANnjgCDc2R7FecznE3zTN21ZUAMzDtAtVeXboNpc(kCYs8fajUVQIpb8rOsCN3mJJJxhNQWihL3m7797935nV52Db)F9(d8seYOEUKJKXFzqcZtsJylTCoeS4ezcNHWjCClcR)ksGjuehzzLJW8h6tfXH4JvIATO3Qju)HhTFZDWYNlKyjpkrgsze(bnDRwPMZGa6re)ht9LD)LB12lIfq7K7nIUy)Ox80dccee5hFJZeKWGdJOmz7Yo1CDQhF7lSVMX(yjPDI(F19IcJ4F)8WAeipXaY8VfKMWz4Whr4cWz(JHMVxwlWCZn38NgeXKnOVKu8n4ez3i(bXkVwK70xeX9FmhhF6JhrWpYG6C8Jne78bdKrE9nq)(5)3HuwqeVhwbqUZWmQHCZs9Wu2ULKhhtkXIyKtjybXf2LEV34dbuftTuFLliqWWx8NkgAi5ewhz3B2oGYOIU7ME307L(jWFO07NADZ6qKLlN(0bkaOgxyaN0biuAQKkFvs5RX3Exo9LOFmb7dAgJCD5pdcR0GJtVfhRt5InlbAuMl9b5s)0Cwu)4p6HKqcbzlLyVNJAaP0eXBXmpiETlh3t7mTBuUUJtTsHry)hDwIG0IrGyt36EHyH4o17LekP5kjIjE3jDnGac6kI2sCiHjvKNk50oDGWqTpJpISFPeWuARkUi8b(qkpiqPn((ovpC3MvBd6GjfX)2HvTFQt9w1D2ZPwRDQ0WUuvNDqzo1PwMd1fvTkFWdlz7E(zvDSFKZuN5AxFph3wL33U2EG0nRvXTL7(1DSDBvTsd3wnpChBxNVfYgDiYmFUrf3M2UvoO258yCJ0722ujx3RlX7511UWqZr66G2cDeo97o69(RX3d1CzUmsdq6DOT2czndVXcj7syAwvRXxAX68hL1bTfsYtiAoiHcYSaCYqX1bWamaKbrMFonryKhoefdLPcGHx96Zn(ziFg81s8tf)zqiRt8ccw3piyZnTDDTl)dvQT3jCRXw(vkdivH1lu7ax0LL7C7dmLMq1LZruHuSKLjdATmcZ81FOmMzk5xYYK5SYJUGRzhsuLRkVDQdGwLVcnbkXae5hlTAzP8GJlQ)OIc44InRo5XRotjxBswUyZ6tE86wOxpwut2rgfNh1dAoNhjXSr5Yc5rmAy(jYPQf0Cd1kps5qikdrJXuUyPSo6Yi)Omgx2ySINPICznhQW1yf5vQY8RpomHawLcNDismnK472LtWqJBzIU9Pg4jsoxcDWmmWmtDNHJTvXenFAITgDSQQ5kKthruxDgLFVALOwQG95OELmDrUyCezM8olRA6ZMC)K0GLRTfv5UYt3gv4Yw(O7WEGdA4(R08(5OIfkmdg1pfN9ER101dN7BZmkLbGGG1Gvwag1VszrBVf6BkCTG5Rdku4DbZgxpy8lEjyMkwBAd9atpVVaP7hjG3YyDwXmBWswlkw0FXfrM3ior1nqRL8kBz5)xXQzPmTLIxBTniex7At227DvomULy2b8GNjWTdjRadv4bMUwrWTm4xMPcvxmTdciWdvSoLJ61w5MJUlSSA(WZsyJEppx8hQgYOpX1S)Hr(KF)gQ5hFM(HU(KvXHH)dmlwKA6jp9qILSHTddutAatfbtTm)qZWh6XdtV1c9wWFH()9twqW3yLvlUsXI)3p
```



## Regenerating



`generate.lua` builds the aura table and encodes a real `!WA:2!` string using the LibSerialize/LibDeflate copies inside the installed WeakAuras addon (paths at the top of the script), then round-trip-verifies it:



```bash

lua5.4 generate.lua /tmp/MeleeAttackStatus.txt

```



Then replace the code block above with the new string. The aura's `uid` is fixed, so importing a regenerated string offers **Update** on the existing aura instead of creating a duplicate.
