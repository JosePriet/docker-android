# Loot pity meters: changes (2026-12-30)

Owner request: thread "Limit unlucky loot streaks". Approved with "Yes A" (2026-12-30 05:46 UTC) on the final list.

## Asked
1. `ModLoot.java`: two hidden meters, legendary and exceptional, kept in the save (`modqol` settings: `pity_leg_fill`, `pity_leg_spot`, `pity_exc_fill`, `pity_exc_spot`). Test mode's separate profile already swaps this file, so it keeps its own meters.
2. Every enemy kill that uses the normal loot table (`drops()`) adds (drop chance x rarity odds) to each meter. Wrecks do not. When a meter passes its hidden spot, that kill drops an item of that rarity, even if the normal roll gives nothing.
3. Normal lucky rolls are unchanged. A lucky drop leaves the meter alone (pick A), which roughly doubles legendary and exceptional drops.
4. Legendary payout: always a legendary item, with no faction swap. Exceptional payout: today's 3 in 10 faction swap stays.
5. New players and existing saves start half full, with the hidden spot in the empty half.
6. Co-op: the guest already runs `drops()` on its own phone for every kill, so each phone keeps its own meters.
7. Test `work/dtest/.../VPity.java` (marker `VPITY VALUES-OK`), added to `build.sh` and to the marker gate in `scripts/check.sh`.

8. Owner 2026-12-31 (pick A, after the two-agent check): if no legendary fits the level, a legendary payout gives one of the closest legendaries above the level. The player keeps it until they can equip it, so the payout is never downgraded (`legendaryAbove()`). Exceptional payouts keep the usual fallback to a lower rarity.

## Not asked (made necessary by the work)
- The rarity odds were moved from `roll()` into a new `odds()` helper so the meters can use them. `roll()` gives exactly the same results as before.
- The meters do nothing during the prologue, because the prologue never writes anything to the save (its existing rule).
- `work/smali/.../ModLoot.smali` was refreshed by the build, as every build does.

## Unchanged
Bosses, police and wrecks; which item gets picked within a rarity; the fallback to a lower rarity when nothing fits the level.

## Checks
- `MODVER_NAME=v52-test bash scripts/check.sh 60`: PASS (all markers, including VPITY).
- VPity, 2,000,000 kills at the level 15 kill mix: plain rolls 1 per 484 (longest 4,206), meter alone 1 per 491, both 1 per 244 (longest 1,130). The meter never goes past two bags' worth of chance. With a half-full start, the first payout always came within 245 kills. Never more than one payout per kill.
- Not tested in game: how the loot feels, and the emulator.
