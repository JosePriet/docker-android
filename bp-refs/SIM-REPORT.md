# Space Corsair • Combat and feature checks

**Start with the class gap.** The draft's 1.50 class step and K35 = 330 left all 64 equal-level titan → frigate one-hit kills intact. At the same K, 1.35 reduced single hits across ±5 from 1,216 unarmoured to 1,088. If keeping 1.50, try **K35 = 165–247.5** for a modest reduction across the window. A global cut deep enough to save that equal-level frigate made many other fights unwinnable within 90 seconds. Track single hits and volleys separately. Several impacts can look like one hit on a phone.

**Scope.** Local integration of [sc-mod-workspace at 551e375](https://github.com/JosePriet/docker-android/commit/551e375df9c3a58b383cd26335fdef291a6d5570) and [PR 95 at 5125152](https://github.com/JosePriet/docker-android/commit/51251521ca36b39003cdb3dd1702aa4387d4a452). The PR commit has that base as its sole parent, so the integration fast-forwards to the exact PR tree. Used the 02:06 UTC rating decision in [OWNER-DECISIONS-2026-12-19.md](OWNER-DECISIONS-2026-12-19.md). This report covers combat and the test sweep only. Gameplay, prices, progression and both game branches are unchanged by this review.

## What matters in play

* **The high-risk case is a titan firing into lighter classes with a faction advantage.** Across 45,056 L35 advantage fights, 1,216 targets died to one projectile (2.70%) and 8,449 to one volley (18.75%). The titan accounted for 1,024 of the 1,216 single hits. At equal level all 64 single-hit kills were titan → frigate. No single hit killed a higher-level L35-run target. In neutral fights the corresponding counts were 0 and 2,048 (4.55% for volleys).
* **The early game is different.** The L10 destroyer killed a neutral frigate in a single hit at gaps −5 and −4. With the favourable multiplier this extended through +1. The L25 cruiser had no neutral single-hit kills, yet 141 of 704 neutral trials ended in one volley. Test an early route and a late route separately.
* **Movement buys time.** In the L35 neutral set, orbiting cut deaths from 11,487 to 6,815 out of 22,528 per arm. It also produced 6,568 timeouts. The slower moving-pilot win median hides a change in which fights the pilot survives. In the 5,879 neutral seed pairs won both ways, both medians were 5.40 s. In the 9,936 favourable pairs won both ways they were 2.25 s holding and 2.15 s orbiting.
* **Watch the cost of more protection.** Without added rating, 13 of 64 neutral class pairs had no win in either arm across the full gap range. Viper, Nebula Moth and Mule each failed against battlecruiser through titan. Mule also failed against frigate. The slow off-faction artillery, small hitboxes, fleeing AI and 90 s limit matter here. No-win samples describe these fits only. The favourable moving pilot won at least once in every pair.

## Armour sensitivity

### Using the current draft's class ratings

The [parallel draft at ee65e20](https://github.com/JosePriet/docker-android/blob/ee65e2077f9ebf34f99cc403da9bd39872cc473b/bp-refs/SPEC-DRAFT.md) supplied trial numbers during this review. I ran them separately. No draft feature is enabled in PR 95. I kept the branch's hull pools, used a single damage type per loadout, applied no penetration or percentage buffs, and changed only the target's hull mitigation. For a fixed rating, consuming unchanged shield plus `hull × (1 + R_eff / K)` damage is equivalent to applying the owner's multiplier on exposed hull. Player armour and the proposed low-hull save are off.

For ordinary targets the trial uses `0.90 × (120 + 6 × defender level) × t/(1−t)` with t = 10/15/20/25/30/35/40% from frigate through titan, industrial at 15%. Multiply by `step^(defender rank − attacker rank)`. For the first run step = 1.50 and `K = 120 + 6 × attacker level`. Keep all defender budgets fixed when varying K. Scaling both together would cancel the experiment. In each row K at other levels is `(K35 / 330) × (120 + 6 × attacker level)`.

Read the four level columns as **one-hit / one-volley counts** with the advantage multiplier. L35 has 45,056 starts, its equal-level subset 4,096, and each lower-level profile 704. W, D, T and median kill seconds cover L35 advantage fights. Neutral W and T use the 45,056 neutral starts. Escapes are the remaining outcomes. Changing which fights end in victory can move a median even if every hit became weaker.

| Step | K35 | L35 | Equal L35 | L10 | L25 | W | D | T | Neutral W | Neutral T | Kill s |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Off | — | 1,216 / 8,449 | 64 / 693 | 448 / 494 | 192 / 431 | 22934 | 13484 | 4421 | 14317 | 6568 | 2.8 |
| 1.50 | 330 | 1,152 / 7,979 | 64 / 630 | 384 / 453 | 128 / 421 | 21105 | 14820 | 4851 | 13633 | 6869 | 2.75 |
| 1.35 | 330 | 1,088 / 7,776 | 64 / 630 | 384 / 453 | 128 / 402 | 21142 | 14689 | 4812 | 13756 | 6817 | 2.8 |
| 1.15 | 330 | 960 / 7,619 | 64 / 630 | 384 / 453 | 128 / 402 | 21166 | 14506 | 4815 | 13744 | 6757 | 2.8 |
| 1.50 | 247.5 | 1,088 / 7,785 | 64 / 630 | 384 / 453 | 128 / 402 | 20394 | 15125 | 5049 | 13468 | 6887 | 2.75 |
| 1.50 | 165 | 1,024 / 7,554 | 64 / 609 | 384 / 430 | 128 / 402 | 19904 | 15477 | 5148 | 13019 | 7035 | 2.8 |
| 1.50 | 82.5 | 960 / 6,944 | 64 / 599 | 384 / 430 | 128 / 402 | 18739 | 16504 | 5432 | 12241 | 7313 | 2.85 |
| 1.50 | 49.5 | 768 / 6,128 | 64 / 420 | 320 / 385 | 64 / 357 | 17237 | 17252 | 5953 | 11259 | 7623 | 3.8 |
| 1.50 | 33 | 768 / 5,507 | 64 / 374 | 320 / 362 | 64 / 347 | 16375 | 18020 | 6196 | 10481 | 7851 | 4.05 |
| 1.50 | 13.2 | 576 / 3,754 | 0 / 289 | 192 / 249 | 0 / 233 | 13651 | 19758 | 7068 | 8724 | 8944 | 4.95 |

**What changes the outcome?** K35 = 165–247.5 cuts single-hit kills by 11–16% relative to no rating, with the draft's 1.50 step. Those values correspond to K10 = 90–135 and K25 = 135–202.5. In this sample, using 1.35 at 330 achieved the same 1,088 singles as 1.50 at 247.5 and retained 748 more advantage wins. A 1.15 step at 330 reached 960 singles, the same as quartering K at 1.50. A shallower slope also changes small-ship damage against large hulls. Test that trade-off before adopting it.

**Why a global K cut is expensive.** The L35 frigate has 33 rating before the six-class gap. Against the titan it keeps just 2.90 effective rating at 1.50. The 2,398-damage shot against 2,032 hull needs K below about **16.05**, compared with the draft's 330. At gap −5, killing a L30 frigate takes only 1,448 damage and K must fall below **1.18** to stop the 4,689-damage hit. Even K35 = 13.2 leaves 576 single-hit kills across the window while neutral wins drop from 14,317 to 8,724. The L10 destroyer versus equal-level frigate needs K10 below 32.40 against the favourable shot. The decisive controls are the effective light-hull rating after the gap and the 3.25× outgoing multiplier. Any tuning should preserve ordinary fights that already need multiple hits.

### Independent check with fixed base rating

This second experiment isolates K from the draft's much wider class spread. Its numbers use **different rating units and slope**. Do not transplant its K values into the draft. For comparison, K35 = 100–200 with 100 base rating and a gentler gap factor removed all equal-level L35 single hits while leaving 273–443 one-volley kills.

* Set a reference rating of 100 for that type. Use `K(L) = K35 × attacker level / 35` for the tested positive levels. Apply `R_eff = 100 × 1.12^(defender rank − attacker rank) × (1 − penetration)`. Rank runs from 0 frigate through 6 titan. Industrial uses destroyer rank. The 12% step and zero penetration are test inputs. Rescale K and all ratings together if the rating units change.
* Incoming hull damage is `D × K / (K + R_eff)`. The display shows `100 × R / (R + K)%` before matchup adjustments. An equal-class 100 rating shows 33.3% at K=200 or 50% at K=100. Temporary percentage effects are off. No additive cap, random penetration roll or per-shot subtraction.
* Only the target hull changes in this experiment. The exact equivalent for constant rating and type is `shield + hull × (1 + R_eff / K)`. Initial shield is consumed at face value. No regeneration. This isolates the price the pilot pays in longer exposure. Giving the pilot armour as well could change survival.
* A full-health target survives a hit exceeding its unarmoured health when `K < R_eff × hull / (D − shield − hull)`. Equality still kills. Substitute the sum of connected shots for a volley. At L35, titan → frigate with advantage gives about 2,398 damage versus 2,032 hull, effective rating 50.66. K must be **below about 280.6**. At gap −5 the same shot gives 4,689 versus 1,448 hull, requiring **below 22.65**. That extreme would impose a large penalty elsewhere. With 25% penetration those thresholds fall by 25%.

Each row has 45,056 L35 fights per matchup condition, including 4,096 equal-level fights. Columns through HTK use advantage. The last three columns show the neutral cost. UI values are for the equal-rank L35 example.

| K35 | UI at R100 | 1 hit | 1 volley | Equal 1 hit | Equal volley | W | D | T | Kill s | HTK | Neutral volley | Neutral W | Neutral T |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Off | 0% | 1,216 | 8,449 | 64 | 693 | 22,934 | 13,484 | 4,421 | 2.8 | 6 | 2,048 | 14,317 | 6,568 |
| 400 | 20.0% | 832 | 7,325 | 64 | 515 | 21,363 | 14,259 | 4,802 | 3.8 | 7 | 1,579 | 13,680 | 6,824 |
| 200 | 33.3% | 704 | 6,569 | 0 | 443 | 20,167 | 14,905 | 5,136 | 4.05 | 8 | 1,487 | 12,881 | 7,016 |
| 100 | 50.0% | 512 | 5,176 | 0 | 273 | 18,492 | 15,774 | 5,570 | 4.25 | 10 | 1,220 | 11,777 | 7,371 |
| 50 | 66.7% | 192 | 3,415 | 0 | 250 | 16,137 | 17,155 | 6,179 | 5.3 | 12 | 842 | 9,969 | 7,892 |
| 25 | 80.0% | 64 | 1,939 | 0 | 166 | 13,745 | 18,932 | 6,813 | 8.05 | 18 | 390 | 8,045 | 8,849 |

At 200, single-hit kills fell 42.1% and volleys fell 22.3% in the advantage set. At 100 the reductions were 57.9% and 38.7%. At 25, 64 single-hit kills remained and neutral wins fell from 14,317 to 8,045. A blanket reduction that far would make weak fits worse. As a check, applying the 200 row only to F, D, C and I targets and keeping the other target rows unchanged preserves the same 704 single-hit kills with 13,366 neutral wins instead of 12,881. This is a recombination of independently simulated cells.

For early and middle levels, each cell gives **one-hit kills / one-volley kills / wins** in 704 fights. K35 100–200 corresponds to K10 28.6–57.1 and K25 71.4–142.9. At 200 the L25 advantage run loses all its single-hit kills but retains 328 one-volley kills.

| K35 | L10 neutral | L10 advantage | L25 neutral | L25 advantage |
|---|---:|---:|---:|---:|
| Off | 128 / 185 / 650 | 448 / 494 / 700 | 0 / 141 / 285 | 192 / 431 / 543 |
| 400 | 0 / 38 / 609 | 256 / 317 / 674 | 0 / 81 / 226 | 64 / 357 / 464 |
| 200 | 0 / 19 / 574 | 192 / 249 / 663 | 0 / 37 / 169 | 0 / 328 / 462 |
| 100 | 0 / 0 / 514 | 64 / 121 / 637 | 0 / 17 / 136 | 0 / 233 / 365 |
| 50 | 0 / 0 / 420 | 0 / 19 / 589 | 0 / 0 / 79 | 0 / 141 / 285 |
| 25 | 0 / 0 / 302 | 0 / 0 / 512 | 0 / 0 / 12 | 0 / 37 / 171 |

## Combat results

A **hit** is one landed projectile. A **volley** is one firing action across all mounts. All damaging projectiles must belong to that same action, even if earlier actions missed. One-hit kills are a subset. The raw appendix also separates kills on the first trigger pulled. All rates use fights started. Kill seconds and hits to kill (HTK) are medians over wins. Death seconds are medians over pilot deaths. A dash means the event never occurred. W, D, E and T count wins, pilot deaths, enemy escapes and timeouts. Death takes priority on a simultaneous ending.

**P/E** means pilot then enemy. Range is each side's time within its gun range divided by total combat time, pooled across fights. Hits are mean landed projectiles per start, including incomplete fights. Range alone says nothing about aim, reload or impact. Zero pilot single-hit deaths were recorded in the ordinary class matrix. Flagships are a separate case below.

### Hold position versus orbit

L10 and L25 each have 352 starts per row against a frigate. L35 has 22,528 per row across all classes. These rows use the existing damage factors without the proposed armour.

| Pilot | Wheel | Flight | In range % P/E | Hits P/E | Kill s | HTK | Death s | W | D | E | T | 1 hit | 1 volley |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | Neutral | Hold | 97.9 / 65.08 | 3.89 / 5.14 | 2.55 | 2 | 5.32 | 298 | 50 | 4 | 0 | 64 | 91 |
| 10 | Neutral | Orbit | 100 / 68.65 | 4.91 / 0.87 | 2.85 | 3 | — | 352 | 0 | 0 | 0 | 64 | 94 |
| 10 | Advantage | Hold | 98.79 / 48.69 | 1.8 / 1.61 | 0.5 | 1 | 4.65 | 348 | 3 | 1 | 0 | 224 | 248 |
| 10 | Advantage | Orbit | 100 / 58.19 | 1.82 / 0.17 | 0.5 | 1 | — | 352 | 0 | 0 | 0 | 224 | 246 |
| 25 | Neutral | Hold | 72.18 / 59.29 | 9.64 / 28.06 | 5.05 | 4 | 21.9 | 133 | 31 | 188 | 0 | 0 | 68 |
| 25 | Neutral | Orbit | 100 / 39.41 | 6.91 / 9.76 | 5.1 | 4 | 42.42 | 152 | 12 | 0 | 188 | 0 | 73 |
| 25 | Advantage | Hold | 72.35 / 53.31 | 3.55 / 8.34 | 1.45 | 2 | — | 267 | 0 | 85 | 0 | 96 | 214 |
| 25 | Advantage | Orbit | 100 / 40.53 | 3.19 / 4.59 | 1.35 | 2 | 41.95 | 276 | 9 | 0 | 67 | 96 | 217 |
| 35 | Neutral | Hold | 88.41 / 78.48 | 19.82 / 87.59 | 6.25 | 14 | 9.4 | 6,498 | 11,487 | 4,543 | 0 | 0 | 1,008 |
| 35 | Neutral | Orbit | 94.55 / 68.09 | 29.68 / 52.01 | 8.3 | 18 | 20.45 | 7,819 | 6,815 | 1,326 | 6,568 | 0 | 1,040 |
| 35 | Advantage | Hold | 85.23 / 71.87 | 10.64 / 47.02 | 2.6 | 6 | 6.7 | 10,802 | 8,517 | 3,209 | 0 | 608 | 4,205 |
| 35 | Advantage | Orbit | 94.32 / 61.39 | 16.09 / 28.01 | 3.95 | 7 | 15.65 | 12,132 | 4,967 | 1,008 | 4,421 | 608 | 4,244 |

### All eleven level gaps

Gap = target level minus pilot level. The L35 pilot tests L30 through L40. Each cell gives **median kill seconds / median HTK / one-hit count / one-volley count** from 2,048 starts.

| Gap | Neutral hold | Neutral orbit | Advantage hold | Advantage orbit |
|---|---:|---:|---:|---:|
| -5 | 3.05 / 7 / 0 / 247 | 4.1 / 7 / 0 / 266 | 1.35 / 3 / 224 / 794 | 1.45 / 3 / 224 / 797 |
| -4 | 5.05 / 10 / 0 / 149 | 5.15 / 10 / 0 / 155 | 1.55 / 4 / 128 / 727 | 1.6 / 4 / 128 / 727 |
| -3 | 5.15 / 11 / 0 / 133 | 6.45 / 11 / 0 / 140 | 1.45 / 4 / 96 / 706 | 1.55 / 4 / 96 / 706 |
| -2 | 5.05 / 10 / 0 / 129 | 7.65 / 13 / 0 / 129 | 1.5 / 4 / 96 / 583 | 1.6 / 5 / 96 / 581 |
| -1 | 5.25 / 12 / 0 / 117 | 8.95 / 16 / 0 / 117 | 1.6 / 5 / 32 / 512 | 2.15 / 6 / 32 / 519 |
| +0 | 8.05 / 15 / 0 / 108 | 10.2 / 20 / 0 / 108 | 2.55 / 6 / 32 / 344 | 2.8 / 6 / 32 / 349 |
| +1 | 8.1 / 19 / 0 / 70 | 9.95 / 19 / 0 / 70 | 3.82 / 8 / 0 / 215 | 4.9 / 8 / 0 / 234 |
| +2 | 10 / 26 / 0 / 51 | 10.5 / 26 / 0 / 51 | 4.05 / 8 / 0 / 133 | 5.15 / 11 / 0 / 140 |
| +3 | 12.3 / 36 / 0 / 4 | 16.05 / 36 / 0 / 4 | 4.95 / 12 / 0 / 117 | 6.18 / 15 / 0 / 117 |
| +4 | 6.25 / 29 / 0 / 0 | 20.05 / 57 / 0 / 0 | 8.05 / 18 / 0 / 70 | 8.25 / 18 / 0 / 70 |
| +5 | 12.7 / 36 / 0 / 0 | 26.45 / 66 / 0 / 0 | 10.05 / 34 / 0 / 4 | 12.3 / 34 / 0 / 4 |

### All 64 ordered class pairs

Each cell uses the same four measures over **352 starts** across the eleven gaps. Each hull represents its class. The appendix gives each pair at each gap, separately for each movement and matchup condition.

| Pilot → target | Neutral hold | Neutral orbit | Advantage hold | Advantage orbit |
|---|---:|---:|---:|---:|
| F → F | 36.05 / 18 / 0 / 0 | 72.65 / 7 / 0 / 0 | 9.2 / 4 / 0 / 12 | 9.5 / 2 / 0 / 13 |
| F → D | 36.05 / 19 / 0 / 0 | 86.55 / 11 / 0 / 0 | 12.05 / 6 / 0 / 0 | 27.8 / 4 / 0 / 0 |
| F → C | 32.05 / 17 / 0 / 0 | 81.42 / 19 / 0 / 0 | 12.05 / 8 / 0 / 0 | 56.3 / 8 / 0 / 0 |
| F → BC | — / — / 0 / 0 | — / — / 0 / 0 | 28.05 / 15 / 0 / 0 | 64.5 / 22 / 0 / 0 |
| F → BS | — / — / 0 / 0 | — / — / 0 / 0 | 36.05 / 20 / 0 / 0 | 64.43 / 28 / 0 / 0 |
| F → Cap | — / — / 0 / 0 | — / — / 0 / 0 | — / — / 0 / 0 | 84.1 / 36 / 0 / 0 |
| F → T | — / — / 0 / 0 | — / — / 0 / 0 | — / — / 0 / 0 | 88.48 / 45 / 0 / 0 |
| F → I | 28.05 / 16 / 0 / 0 | 64.35 / 16 / 0 / 0 | 8.05 / 6 / 0 / 0 | 40.3 / 6 / 0 / 0 |
| D → F | 9.15 / 8 / 0 / 0 | 14.12 / 12 / 0 / 0 | 3.1 / 4 / 0 / 42 | 4.05 / 4 / 0 / 45 |
| D → D | 9.4 / 13 / 0 / 0 | 13.05 / 16 / 0 / 0 | 2.75 / 5 / 0 / 0 | 3.95 / 6 / 0 / 0 |
| D → C | 10.05 / 17 / 0 / 0 | 15.2 / 25 / 0 / 0 | 3.8 / 7 / 0 / 0 | 4.62 / 8 / 0 / 0 |
| D → BC | 22.5 / 33 / 0 / 0 | 29.22 / 47 / 0 / 0 | 8.8 / 15 / 0 / 0 | 12.6 / 22 / 0 / 0 |
| D → BS | 30.05 / 50 / 0 / 0 | 36.5 / 60 / 0 / 0 | 11.3 / 19 / 0 / 0 | 16.33 / 28 / 0 / 0 |
| D → Cap | 38.8 / 64 / 0 / 0 | 46.7 / 76 / 0 / 0 | 11.55 / 20 / 0 / 0 | 21.35 / 35 / 0 / 0 |
| D → T | — / — / 0 / 0 | 71.35 / 116 / 0 / 0 | 17.55 / 30 / 0 / 0 | 26.35 / 43 / 0 / 0 |
| D → I | 7.55 / 13 / 0 / 0 | 10.2 / 16 / 0 / 0 | 2.55 / 5 / 0 / 0 | 2.75 / 6 / 0 / 0 |
| C → F | 9.1 / 7 / 0 / 4 | 9.15 / 7 / 0 / 7 | 1.45 / 3 / 0 / 146 | 1.4 / 3 / 0 / 150 |
| C → D | 9.1 / 11 / 0 / 0 | 13 / 11 / 0 / 0 | 5.05 / 5 / 0 / 117 | 1.45 / 4 / 0 / 133 |
| C → C | 9 / 12 / 0 / 0 | 26.45 / 14 / 0 / 0 | 1.25 / 5 / 0 / 90 | 1.5 / 5 / 0 / 88 |
| C → BC | — / — / 0 / 0 | 78.5 / 39 / 0 / 0 | 5.1 / 12 / 0 / 0 | 9.3 / 15 / 0 / 0 |
| C → BS | 36.05 / 60 / 0 / 0 | 61.3 / 73 / 0 / 0 | 12.05 / 23 / 0 / 0 | 28.35 / 28 / 0 / 0 |
| C → Cap | — / — / 0 / 0 | 71.25 / 92 / 0 / 0 | 16.05 / 29 / 0 / 0 | 29.38 / 35 / 0 / 0 |
| C → T | — / — / 0 / 0 | 76.3 / 117 / 0 / 0 | — / — / 0 / 0 | 33.85 / 44 / 0 / 0 |
| C → I | 12.05 / 20 / 0 / 0 | 34.7 / 16 / 0 / 0 | 1.4 / 6 / 0 / 183 | 1.4 / 5 / 0 / 160 |
| BC → F | 9.05 / 5 / 0 / 22 | 5.05 / 5 / 0 / 33 | 1.35 / 2 / 32 / 178 | 1.25 / 2 / 32 / 182 |
| BC → D | 9.05 / 9 / 0 / 6 | 5.12 / 8 / 0 / 12 | 1.35 / 3 / 0 / 156 | 1.2 / 3 / 0 / 172 |
| BC → C | 5.1 / 11 / 0 / 0 | 5.1 / 11 / 0 / 0 | 1.15 / 5 / 0 / 147 | 1.2 / 5 / 0 / 153 |
| BC → BC | — / — / 0 / 0 | 44.25 / 67 / 0 / 0 | 5.05 / 11 / 0 / 0 | 5.05 / 11 / 0 / 0 |
| BC → BS | 44.05 / 68 / 0 / 0 | 50.32 / 77 / 0 / 0 | 5 / 12 / 0 / 0 | 12.48 / 17 / 0 / 0 |
| BC → Cap | 36.05 / 58 / 0 / 0 | 48.35 / 76.5 / 0 / 0 | 14.7 / 22 / 0 / 0 | 16.4 / 26 / 0 / 0 |
| BC → T | 48.05 / 74 / 0 / 0 | 62.4 / 88 / 0 / 0 | 18.55 / 27 / 0 / 0 | 24.22 / 33 / 0 / 0 |
| BC → I | 8.05 / 15 / 0 / 26 | 16.6 / 15 / 0 / 26 | 1.35 / 5 / 0 / 216 | 1.3 / 5 / 0 / 214 |
| BS → F | 4 / 7 / 0 / 6 | 4.75 / 9 / 0 / 6 | 1.55 / 3 / 32 / 123 | 1.55 / 3 / 32 / 125 |
| BS → D | 4.05 / 12 / 0 / 0 | 5.3 / 15 / 0 / 0 | 1.55 / 5 / 0 / 135 | 1.5 / 5 / 0 / 135 |
| BS → C | 5.25 / 19 / 0 / 0 | 5.3 / 19 / 0 / 0 | 1.6 / 7 / 0 / 86 | 1.55 / 8 / 0 / 86 |
| BS → BC | 10.4 / 35 / 0 / 0 | 12.95 / 43 / 0 / 0 | 5.4 / 17 / 0 / 0 | 5.4 / 17 / 0 / 0 |
| BS → BS | 14.6 / 45 / 0 / 0 | 16.65 / 55 / 0 / 0 | 6.85 / 21 / 0 / 0 | 6.6 / 21 / 0 / 0 |
| BS → Cap | 18.55 / 57 / 0 / 0 | 21.6 / 69 / 0 / 0 | 6.55 / 22 / 0 / 0 | 7.8 / 26 / 0 / 0 |
| BS → T | 26.3 / 87 / 0 / 0 | 26.35 / 87 / 0 / 0 | 10.05 / 33 / 0 / 0 | 10.1 / 33 / 0 / 0 |
| BS → I | 3.8 / 15 / 0 / 0 | 3.9 / 15 / 0 / 0 | 1.35 / 5 / 0 / 148 | 1.45 / 5 / 0 / 148 |
| Cap → F | 9.05 / 5 / 0 / 22 | 5.05 / 5 / 0 / 30 | 1.35 / 2 / 32 / 178 | 1.25 / 2 / 32 / 174 |
| Cap → D | 9.05 / 9 / 0 / 6 | 5.05 / 8 / 0 / 9 | 1.27 / 3 / 0 / 156 | 1.2 / 3 / 0 / 166 |
| Cap → C | 5.1 / 11 / 0 / 0 | 5.05 / 11 / 0 / 0 | 1.15 / 5 / 0 / 147 | 1.15 / 5 / 0 / 153 |
| Cap → BC | — / — / 0 / 0 | — / — / 0 / 0 | 5 / 11 / 0 / 0 | 5 / 10 / 0 / 0 |
| Cap → BS | — / — / 0 / 0 | — / — / 0 / 0 | 4.9 / 11 / 0 / 0 | 4.9 / 11 / 0 / 0 |
| Cap → Cap | — / — / 0 / 0 | — / — / 0 / 0 | 8.85 / 18 / 0 / 0 | 8.85 / 18 / 0 / 0 |
| Cap → T | — / — / 0 / 0 | — / — / 0 / 0 | 24.05 / 40 / 0 / 0 | 24.08 / 40 / 0 / 0 |
| Cap → I | 8.05 / 15 / 0 / 26 | 12.4 / 15 / 0 / 27 | 1.35 / 5 / 0 / 216 | 1.35 / 5 / 0 / 215 |
| T → F | 0.5 / 3 / 0 / 206 | 0.5 / 3 / 0 / 206 | 0.4 / 1 / 192 / 299 | 0.4 / 1 / 192 / 299 |
| T → D | 0.45 / 5 / 0 / 222 | 0.45 / 5 / 0 / 222 | 0.35 / 2 / 128 / 309 | 0.35 / 2 / 128 / 309 |
| T → C | 0.5 / 8 / 0 / 184 | 0.5 / 8 / 0 / 184 | 0.35 / 3 / 64 / 287 | 0.35 / 3 / 64 / 287 |
| T → BC | 4.2 / 17 / 0 / 32 | 4.3 / 22 / 0 / 32 | 0.5 / 7 / 0 / 192 | 0.5 / 7 / 0 / 192 |
| T → BS | 4.22 / 22 / 0 / 0 | 6.1 / 28 / 0 / 0 | 2.2 / 9 / 0 / 160 | 2.15 / 9 / 0 / 160 |
| T → Cap | 8.35 / 34 / 0 / 0 | 8.2 / 34 / 0 / 0 | 2.25 / 11 / 0 / 96 | 2.25 / 11 / 0 / 96 |
| T → T | 10.3 / 41 / 0 / 0 | 10.15 / 41 / 0 / 0 | 2.25 / 14.5 / 0 / 32 | 2.2 / 16 / 0 / 32 |
| T → I | 0.4 / 5 / 0 / 246 | 0.4 / 5 / 0 / 246 | 0.35 / 2 / 128 / 318 | 0.35 / 2 / 128 / 318 |
| I → F | — / — / 0 / 0 | — / — / 0 / 0 | 9.1 / 2 / 0 / 36 | 5.15 / 2 / 0 / 39 |
| I → D | — / — / 0 / 0 | 54.7 / 7 / 0 / 0 | 9.1 / 4 / 0 / 0 | 9.4 / 4 / 0 / 0 |
| I → C | — / — / 0 / 0 | 86.7 / 14 / 0 / 0 | 5.1 / 4 / 0 / 0 | 14.65 / 5 / 0 / 0 |
| I → BC | — / — / 0 / 0 | — / — / 0 / 0 | — / — / 0 / 0 | 78.35 / 12 / 0 / 0 |
| I → BS | — / — / 0 / 0 | — / — / 0 / 0 | — / — / 0 / 0 | 70.45 / 16 / 0 / 0 |
| I → Cap | — / — / 0 / 0 | — / — / 0 / 0 | — / — / 0 / 0 | 78.35 / 20 / 0 / 0 |
| I → T | — / — / 0 / 0 | — / — / 0 / 0 | — / — / 0 / 0 | 80.35 / 30 / 0 / 0 |
| I → I | 36.05 / 20 / 0 / 0 | 82.8 / 9 / 0 / 0 | 9.05 / 5 / 0 / 0 | 14.7 / 4 / 0 / 0 |

### Elites, police, flagships and mission bosses

These are separate PR 95 `PaceDuels` runs with 256 seeds per row, using its original L10 Bastion artillery and L25 Raptor rail profiles. It is a projectile test with simplified fittings. The Raptor's heavy rail in this harness exceeds the current cruiser slot. The class matrix above uses a slot-checked fit instead. Compare movement within these rows. Absolute clocks should not be used as shipyard predictions.

**No special target died in one hit or volley.** In every win the number of landed projectiles exceeded the number of barrels. The last column counts one-hit deaths of the pilot. Orbiting against the L10 elite reduced pilot deaths from 250 to 17. The moving pilot won 229 times, compared with four stationary wins. Against the two flagship batteries the test pilots had no wins. Aegis used the HQ minimum of L16 against L10. The two mission boss levels are fixed by their mission spawn rules.

| Pilot | Target | Flight | Range % P/E | Hits P/E | Kill s | HTK | Death s | W | D | E | T | Pilot one-hit deaths |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | Elite L10 | Hold | 99.3/88.4 | 3.20/22.98 | 12.850 | 6.0 | 8.750 | 4 | 250 | 2 | 0 | 0 |
| 10 | Elite L10 | Orbit | 100.0/55.1 | 5.75/4.53 | 35.150 | 6.0 | 33.150 | 229 | 17 | 0 | 10 | 0 |
| 10 | Police L10 | Hold | 94.9/82.0 | 2.61/18.01 | 10.650 | 5.0 | 7.700 | 2 | 241 | 13 | 0 | 0 |
| 10 | Police L10 | Orbit | 100.0/49.4 | 4.80/3.42 | 32.450 | 5.0 | 29.400 | 234 | 16 | 0 | 6 | 0 |
| 10 | Aegis L16 | Hold | 20.3/100.0 | 0.21/1.00 | - | - | 2.200 | 0 | 256 | 0 | 0 | 256 |
| 10 | Aegis L16 | Orbit | 78.1/100.0 | 1.22/1.00 | - | - | 1.900 | 0 | 256 | 0 | 0 | 256 |
| 10 | IMS Bastion L12 | Hold | 19.5/100.0 | 0.22/1.00 | - | - | 3.150 | 0 | 256 | 0 | 0 | 256 |
| 10 | IMS Bastion L12 | Orbit | 88.6/100.0 | 2.29/1.00 | - | - | 5.500 | 0 | 256 | 0 | 0 | 256 |
| 10 | Matriarch L9 | Hold | 100.0/82.1 | 2.00/6.00 | - | - | 3.350 | 0 | 256 | 0 | 0 | 0 |
| 10 | Matriarch L9 | Orbit | 100.0/99.1 | 13.83/4.70 | - | - | 22.800 | 0 | 194 | 0 | 62 | 0 |
| 10 | Guardian L12 | Hold | 100.0/74.8 | 1.43/4.00 | - | - | 2.400 | 0 | 256 | 0 | 0 | 0 |
| 10 | Guardian L12 | Orbit | 100.0/98.9 | 15.15/3.12 | - | - | 14.725 | 0 | 198 | 0 | 58 | 0 |
| 25 | Elite L25 | Hold | 90.3/63.3 | 17.58/24.84 | 12.100 | 18.0 | - | 193 | 0 | 63 | 0 | 0 |
| 25 | Elite L25 | Orbit | 100.0/61.9 | 18.00/3.73 | 12.000 | 18.0 | - | 256 | 0 | 0 | 0 | 0 |
| 25 | Police L25 | Hold | 93.4/66.0 | 13.82/16.05 | 9.550 | 14.0 | - | 225 | 0 | 31 | 0 | 0 |
| 25 | Police L25 | Orbit | 100.0/61.8 | 14.00/2.86 | 9.550 | 14.0 | - | 256 | 0 | 0 | 0 | 0 |
| 25 | Aegis L27 | Hold | 100.0/100.0 | 6.00/7.00 | - | - | 2.200 | 0 | 256 | 0 | 0 | 0 |
| 25 | Aegis L27 | Orbit | 100.0/100.0 | 6.70/7.00 | - | - | 1.850 | 0 | 256 | 0 | 0 | 0 |
| 25 | IMS Bastion L27 | Hold | 100.0/100.0 | 9.04/5.00 | - | - | 3.100 | 0 | 256 | 0 | 0 | 0 |
| 25 | IMS Bastion L27 | Orbit | 100.0/100.0 | 13.66/5.00 | - | - | 5.450 | 0 | 256 | 0 | 0 | 0 |
| 25 | Matriarch L9 | Hold | 100.0/97.9 | 78.00/56.87 | 28.850 | 78.0 | - | 256 | 0 | 0 | 0 | 0 |
| 25 | Matriarch L9 | Orbit | 100.0/98.6 | 78.00/14.99 | 28.900 | 78.0 | - | 256 | 0 | 0 | 0 | 0 |
| 25 | Guardian L12 | Hold | 100.0/98.7 | 121.09/89.00 | - | - | 45.800 | 0 | 256 | 0 | 0 | 0 |
| 25 | Guardian L12 | Orbit | 100.0/99.2 | 127.99/24.75 | 48.450 | 128.0 | 47.400 | 255 | 1 | 0 | 0 | 0 |

The original harness also ran all ordinary gaps, both movement arms and its optional 65% opening-volley experiment, for 51,200 total trials including the special rows. The cap is an experimental control only. The rating tables use continuous hull mitigation on every hit. The special tests approximate beams and turret bursts with discrete fire and omit boss phases, drones, escorts, repair, police waves and flagship defensive skills. In particular the stationary battery test does not apply the historical simulator's capped guardian body correction. Treat its deaths as exposure warnings.

## How the class sweep was built

The local probe reuses `codex/tools/b2-03/Arena.java` for the 50 ms clock, pilot steering, enemy decisions, aim, projectile lifetime and swept contact. A local copy selects the pilot hull and passes the target level into AI scoring. The pilot starts at full hull with no ally. Each seed uses the same starting geometry and aim streams between holding and moving. The hold arm uses the same predictive aim and spread. The orbit arm also steers. The trial ends on death, escape or 90 s. There are 32 seeds per exact cell, so one observation changes an individual rate by 3.125 percentage points. Equal weights here describe coverage, not the live frequency of encounters.

The full matrix uses L35 so every representative can be flown and both ends of ±5 fit under L40. Two additional profiles sample L10 D → F and L25 C → F. Fifteen settings including the unarmoured baseline × 92,928 starts = **1,393,920 fights**. The baseline run and original PaceDuels output were each byte-identical when repeated against the assembled game DEX converted back to a JVM jar.

| Key | Representative | Weapon selected | Per projectile | Shots per trigger | Reload ms |
|---|---|---|---:|---:|---:|
| F | Viper | Light artillery | 100.8 | 2 | 3,999 |
| D | Bastion | Standard rail | 151.8 | 2 | 1,250 |
| C | Raptor | Standard artillery | 151.2 | 6 | 3,999 |
| BC | Warlord | Heavy artillery | 201.6 | 6 | 3,999 |
| BS | Monolith | Heavy rail | 202.4 | 4 | 1,250 |
| Cap | Nebula Moth | Heavy artillery | 201.6 | 6 | 3,999 |
| T | Leviathan | Heavy rail | 632.5 | 8 | 1,937 |
| I | Mule | Standard artillery | 151.2 | 2 | 3,999 |

* Chose the largest fitted damage per projectile among legal standard mod rail and artillery tiers with `sc_sim.player.legal_gear` and `fit`, refit 0, stage 0. These are burst tests. The artillery hulls here incur the off-faction penalty. Turret mounts use the B2-02 projectile count. Weapons fire together from the centre with independent spread. Pilot range is 2,800 for rail and 1,600 for artillery. No player shield, consumables, splash, missiles, heat, skills, repairs or invulnerability. Pilot HP, radius and steering come from the game hull.
* The normal targets are **controlled class profiles**. They use the Basic stock row capped at 15, `ModV34.baseHull × classFactor × curve`, and the game shield capacity from BC upward through titan. Industrial uses the default class factor. An ordinary titan-sized profile and an industrial target are synthetic comparisons, separate from actual spawn lists. The shared Basic AI, 800 range, rolled tech tier and one shot per representative cannon isolate class durability and size. Radius and movement assumptions are in the probe. This is not a claim that all 64 encounters occur in the campaign.
* Both sides use `ModV34.pilot` and B2-02's level term `1 + 0.16 × (attacker level − defender level)` in this window. The advantage case stresses the outgoing normal-enemy wheel at 1.30 × 2.50 = 3.25, holding incoming fire fixed. Family resistance stays neutral. Some class/faction pairings are deliberately hypothetical. No level, XP or credit changes were made.

## Feature sweep

**Two reproducible failures.** The build-integrity test counts 27 mains at `scripts/test-build-integrity.sh:70`. The current `build.sh:59–60` runs 31 including VDoom, VX0, VPrologue and VLaunch. The unmodified script built its disposable APK and then exited 1. A diagnostic rerun with only the expected count raised to 31 in a scratch copy recorded 31 and reached `BUILD INTEGRITY OK`, including all rejection cases. The second failure is the localisation baseline. It flags 34 findings beyond the saved snapshot. Both deserve separate fixes. No game source or test was changed on either branch.

| Tool or suite | Result | Evidence and limits |
|---|---|---|
| `codex/tools/b2-02/run.py` and `--check` | PASS | 36,344 / 38,808 / 47,432 / 52,360 matchups at L10/20/30/40. 174,944,000 simulated fights in 174,944 unique rows. All 732 oracle values and 84 capital checks verified against the supplied data, with 38 historical emulator records. |
| `sc_sim.cli` | PASS | Hull and enemy listings, individual kill clock and complete tables for the four supported levels. The legacy enemy oracle rejects L35. The new matrix reads live JVM rows and formulas there. |
| `codex/tools/b2-03/Experiment.java`, `frames.py` | PASS | 42 matched probes, 306-step patrol replay, 24,000 pairs / 48,000 runs. Rendered both replay sheets. The L40 patrol control timed out 276/1,000 times. |
| `tools/sim/PaceDuels.java` | PASS | 200 rows × 256 starts. Replayed named fights with a hit counter and checked wins against the exported counts. Identical CSV on assembled DEX. |
| Local matrix in appendix | PASS | 2,904 cells × 32 seeds per armour setting. Checked uniqueness, exclusive outcomes, one hit ≤ one volley ≤ wins. All 92,928 baseline records matched the DEX rerun. |
| `codex/tools/b2-04/run.sh sweep`, EventTool, `validate.py` | PASS | 5,000 unique routes across five bands, L0–40. Reward budgets, distribution charts and 50 samples passed. Sent only JSON lines to the validator. Used the three PR budget constants 355.5, 1.2 and 3 without rerunning the progression analysis. |
| `codex/tools/b2-07/run_tests.sh` | PASS | 63/63 suites, 1,463 named/parameterised checks, 7,312/36,311 mod lines covered (20.14%). Includes every runnable `work/dtest` main and four service tests. Earlier V60U art lookup failed while assets were still arriving. Clean rerun used actual APK and stage art. |
| `scripts/test-jvm-paths.sh`, separate `work/V30.java`, `work/dtest/check_hails.sh` | PASS | 27/27 source and 27/27 assembled mains. Extra V30 verification passed and 56 hail checks passed on both paths. |
| `codex/tools/b2-08/run.sh` | PASS | FrameParity matched 256 frame pairs and 64 radar cases. Three forks ran flags on and off. Host timings do not establish phone frame rate. |
| `server/rendezvous/test` | PASS | Registry, 35 lobby-code checks, text-linter fixture and service fuzz (16,000 scenarios, 224,003 requests). |
| `tests/net` and `tests/netcloud` host tools | PASS | WireParity, LootParity, PackMismatch and MappingTest produced identical JVM and DEX outputs. Log limit passed 3,200 calls. NAT gate positive and negative fixtures passed. |
| CI export, verdict gates, hook tests | PASS | `test-export.py`, `test-gates.py`, `test_sc_hooks.py`. These verify fixtures and evidence handling. |
| Art and pack checks | PASS | `hull_assets.py` checked 128 images with layers. `wreck_revisions.py` checked 143 revisions. `test-hull-assets.sh` and `test-wreck-packs.sh` passed their positive and negative cases. Missing stage forms fall back to approved art, including Warlord 1/2/3/5. |
| `scripts/test-channel-order.py` | PASS | Confirmed upload order and refusal of a bad signature. |
| `scripts/check.sh` in the integrity fixture | PASS | Disposable local certificate only. Build 54, version code 1054. Injected dex, smali and V42 failures left no stale candidate. No production signing or publishing. |
| `scripts/test-build-integrity.sh` | **FAIL** | Stale count described above. Scratch diagnostic reached all staging, signature and size rejection checks. |
| `i18n/check_es.py`, `i18n/lang/check_gpt.py`, `es/check_arsc.py` | PASS | Reconstructed default XML from the base APK's resource table in scratch. 963 strings, zero problems. 516 mod keys, zero missing or extra. Rebuilt ES resources and resolved all five sample keys. |
| `codex/tools/b2-09/lint_text.py --ci` | **FAIL** | 557 findings, 34 new relative to `codex/out/b2-09/sc-mod-workspace.csv`, 610 unresolved sites. Examples include missing entries for “Paused” at ModUpdate.java:531 and “Total   ” at ModLaunch.java:268. Baseline drift does not establish that PR 95 introduced them. |
| Android and live networking | BLOCKED | No attached ADB device / emulator or independent second network runner. `tests/run.sh`, `emulator-tests/run.sh`, live CI capture, E2E host/join and NetCloud direct/relay/self-relay were not executed. No public lobby was created. |
| `scripts/verify_modart.py` | BLOCKED | Historical PNG masters under `work/modart_v24png` are absent from this branch. Current layer and pack checks do not prove old-master pixel equality. |
| XP and purchase simulations | EXCLUDED | Owner accepted PR 95. No fresh progression analysis. The isolated build runs its own mandatory pace gate. |

The harness used OpenJDK 21 with Java 8 source/target for the mod, Node 24 and Python 3.12. The supplied JDK has compiler modules but lacks the Java 8 release signature archive. Java 8 bytecode compilation and DEX tests passed. Android API compatibility still needs the device lane.

**Other balance warning.** The existing calibrated L40 grid reports 49.8% player wins against faction flagships/titans and 2.5% against police titans (97.4% deaths). That spread warrants a separate police check before strengthening their armour. These are matchup-weighted estimates with historical calibration. No new emulator measurements were taken.

<details>
<summary>63 passing suite names from the full runner</summary>

`Alb`, `D7`, `Dump`, `Las`, `Stats`, `Tur`, `V16`, `V165`, `V166`, `V1661`, `V167`, `V168`, `V168b`, `V17`, `V17b`, `V19`, `V21`, `V22`, `V23`, `V30`, `V34`, `V35`, `V37W`, `V42`, `V44S`, `W18`, `B2ArenaAI`, `B2Calibration`, `B6Refactors`, `Batch2Inputs`, `BatchArt`, `BatchHooks`, `BatchLoot`, `BatchRules`, `BatchSession`, `FrameParity`, `ProcgenEventsTest`, `V49`, `V60U`, `VBudget`, `VCCEF`, `VDim`, `VDoom`, `VDrone`, `VElite`, `VFx1`, `VFx2`, `VHeli`, `VIron`, `VJournal`, `VKret`, `VLaunch`, `VParts`, `VPrologue`, `VReav`, `VReso`, `VScar`, `VVent`, `VX0`, `b2-09-text.test.mjs`, `fuzz.test.mjs`, `lobby-code.test.mjs`, `registry.test.mjs`

</details>

## Reproduction and full results

<details>
<summary>Local probe and run commands</summary>

Use the PR head named above, run from the repo root, and put the Java listing below in a temporary directory as `Matrix.java`. The two substitutions affect only the scratch copy of Arena. Use a JDK with release 8 support. Positive run IDs set K35 in the fixed-rating check. For the draft, −100 is the reference, −1350 and −1150 are the two slope variants, and the other negative IDs give the percentage of the draft K curve. The per-trigger labels associate projectiles with their firing action even if a previous action missed.

```bash
set -eu
tmp=$(mktemp -d)
# Save the Matrix.java listing below into "$tmp/Matrix.java" before compiling.
pkg=fr.testudo.spacecorsair.mod
deps=work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls
javac --release 8 -nowarn -cp "$deps" -d "$tmp/base" src/java/fr/testudo/spacecorsair/mod/*.java
javac --release 8 -nowarn -cp "$tmp/base:$deps" -d "$tmp/stock" codex/tools/b2-03/Arena.java tools/sim/PaceDuels.java
java -cp "$tmp/stock:$tmp/base:$deps" "$pkg.PaceDuels" >"$tmp/duels.csv"
sed -e 's/hull = hull(id);/hull = hull(Matrix.H[Matrix.pair]);/' \
    -e 's/ModV35.score(level, level,/ModV35.score(Matrix.foeLevel, level,/' \
    codex/tools/b2-03/Arena.java >"$tmp/Arena.java"
javac --release 8 -nowarn -cp "$tmp/base:$deps" -d "$tmp/classes" "$tmp/Arena.java" "$tmp/Matrix.java"
for k in 0 400 200 100 50 25 -100 -1350 -1150 -75 -50 -25 -15 -10 -4; do
    java -Xmx256m -cp "$tmp/classes:$tmp/base:$deps" "$pkg.Matrix" "$k" 32 >"$tmp/mat$k.csv"
done
```

```java
package fr.testudo.spacecorsair.mod;
import java.util.*;

import fr.testudo.spacecorsair.business.ennemis.*;
public class Matrix extends Arena {
  static final String[] H={"hullViper","hullBastion","hullRaptor","hullWarlord","hullMonolith","hullMoth","hullLeviathan","hullMule"};
  static final int[] rank={0,1,2,3,4,5,6,1};
  static int pair,foeLevel;
  Ship e;
  int n,enm,pShots,hits,taken,first,last,in,out;
  float shield;
  final IdentityHashMap<Shot,Integer> tags=new IdentityHashMap<>();
  Matrix(int pilot,int seed,int def,int wheel,int k){
    super(Scene.PATROL,EnumSet.noneOf(Rule.class),seed,pilot);
    int a=pair,b=def,lv=foeLevel,g=lv-pilot;
    if(hull.spec.level>pilot)throw new AssertionError(hull.id);
    hostiles.clear();
    ally.hp=0;player.hp=player.max;
    // Stage 0, max fitted single projectile among stock mod rail and artillery tiers (B2-02 fit).
    int[] rack={2,2,6,6,4,6,8,2}, reload={3999,1250,3999,3999,1250,3999,1937,3999};
    float[] dmg={100.8f,151.8f,151.2f,201.6f,202.4f,201.6f,632.5f,151.2f};
    boolean rail=a==1||a==4||a==6;
    n=rack[a];
    player.speed=rail?26:6.6f;
    player.reload=reload[a];
    player.range=rail?2800:1600;
    int patk=ModV34.statBase(pilot),eatk=ModV34.statBase(lv);
    player.damage=dmg[a]*ModV34.pilot(patk,eatk)*(1-.16f*g);
    if(wheel==1)player.damage*=ModV34.counter("spartan","reaver",-1)*ModV35.ttkFactor(1);
    fighter(0,false);e=hostiles.get(0);
    e.cls=b;
    int stock=Math.min(lv,15);
    float c=ModV34.curve(lv);
    float hp=ModV34.baseHull(stock)*c*ModV34.classFactor(b);
    if(b>=3 && b<=6)shield=ModV34.shieldStats(stock,lv,b)[0];
    e.health(hp+shield);
    e.radius=new float[]{25,40,70,95,150,200,250,65}[b];
    enm=Math.max(1,hull(H[b]).spec.canonCount);
    // Correct the shared light weapon's clamped row and level. Roll tier at target level.
    EnnemisSpec spec=EnnemisSpecByLevel.BasciEnnemisSpec[stock];
    float tier=ModV34.TIER_F[Math.min(4,Math.max(1,lv/12+layout.nextInt(3)))];
    e.damage=spec.shootDamage*c*ModV34.dmgClass(b)*tier*ModV34.pilot(eatk,patk)*(1+.16f*g);
    e.reload=Math.round(spec.shootReload/tier);e.turn=spec.maxTurnFactor;
    if(k!=0){
      double ke=k*pilot/35.,r=100*Math.pow(1.12,rank[b]-rank[a]);
      // Negative run IDs select draft NPC budgets. -1350 and -1150 test slope only.
      if(k<0){
        double t=.10+.05*rank[b],slope=k==-1350?1.35:k==-1150?1.15:1.50;
        double multiplier=k<=-1000?1:(-k)/100.;
        ke=multiplier*(120+6*pilot);
        r=.90*(120+6*lv)*t/(1-t)*Math.pow(slope,rank[b]-rank[a]);
      }
      // Apply only to hull. Scaling the required hull damage preserves shield value and fractional spill.
      e.health(shield+(float)(hp*(1+r/ke)));
    }
  }
  @Override void aim(Ship s,Ship t,boolean friend,boolean lead,float spread){
    if(time<s.ready||distance(s.pos,t.pos)>s.range)return;
    if(friend)pShots++;
    for(int i=0;i<(friend?n:enm);i++){
      s.ready=time;super.aim(s,t,friend,lead,spread);
      if(friend)tags.put(shots.get(shots.size()-1),pShots);
    }
  }
  void run(boolean moving){
    while(time<LIMIT&&player.alive()&&e.alive()){
      float d=distance(player.pos,e.pos);
      if(d<=player.range)in+=DT;
      if(d<=e.range)out+=DT;
      if(moving)pilot(player,e,false);else aim(player,e,true,true,3.5f);
      enemy(e,0,1);
      move(player);move(e);
      for(int i=shots.size()-1;i>=0;--i){
        Shot b=shots.get(i);Ship hit=b.friendly?e:player;
        if(contact(b,hit)<=1){
          hit.hp-=b.damage;
          if(b.friendly){hits++;last=tags.get(b);if(first==0)first=last;}
          else taken++;
          shots.remove(i);
        }else if((b.ttl-=DT)<=0)shots.remove(i);
        else{b.x+=b.vx*DT/10;b.y+=b.vy*DT/10;}
      }
      time+=DT;
    }
  }
  public static void main(String[] args){
    int k=Integer.parseInt(args[0]),count=Integer.parseInt(args[1]);
    System.out.println("level,atk,def,gap,wheel,moving,seed,ms,range,exposure,hits,taken,win,dead,escape,one,volley,trigger,receivesOne");
    for(int p:new int[]{35,10,25})for(pair=0;pair<8;pair++){
      if(p==10&&pair!=1||p==25&&pair!=2)continue;
      for(int b=0;b<(p==35?8:1);b++)for(int gap=-5;gap<=5;gap++){
        foeLevel=p+gap;
        for(int w=0;w<2;w++)for(int m=0;m<2;m++)for(int seed=0;seed<count;seed++){
          Matrix x=new Matrix(p,seed,b,w,k);
          x.run(m==1);
          boolean dead=!x.player.alive(),won=!dead&&x.escaped==0&&!x.e.alive();
          System.out.println(p+","+pair+","+b+","+gap+","+w+","+m+","+seed+","+x.time+","+x.in+","+x.out+","+x.hits+","+x.taken+","+(won?1:0)+","+(dead?1:0)+","+x.escaped+","+(won&&x.hits==1?1:0)+","+(won&&x.first==x.last?1:0)+","+(won&&x.last==1?1:0)+","+(dead&&x.taken==1?1:0));
        }
      }
    }
  }
}
```

</details>

<details>
<summary>2,904 baseline results by class, gap, movement and matchup (CSV)</summary>

Each row has 32 starts. Wheel 0 = neutral, 1 = outgoing advantage. Moving 0 = hold, 1 = orbit. Gap is enemy minus pilot. Counts are per row. For percentages multiply the count by 100/32. `one` counts single-projectile kills, `volley` kills from one connected firing action, `trigger` kills from trigger number one, `receivesOne` pilot deaths to one hit. `ttk`, `htk` and `ttd` give median winning seconds, median landed hits in wins and median seconds to death. Empty means no observation. `pr/er` give time-weighted range percentages and `ph/eh` give mean hits landed by pilot/enemy per start.

```csv
level,atk,def,gap,wheel,moving,win,dead,escape,timeout,one,volley,trigger,receivesOne,N,ttk,htk,ttd,pr,er,ph,eh
10,D,F,-5,0,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.22
10,D,F,-5,0,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,-5,1,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.22
10,D,F,-5,1,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,-4,0,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.22
10,D,F,-4,0,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,-4,1,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.22
10,D,F,-4,1,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,-3,0,0,30,0,2,0,0,9,6,0,32,1.58,2,,86.11,29.72,1.94,0.56
10,D,F,-3,0,1,32,0,0,0,0,10,5,0,32,1.55,2,,100,41.8,2,0
10,D,F,-3,1,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.22
10,D,F,-3,1,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,-2,0,0,32,0,0,0,0,9,6,0,32,1.55,2,,100,51.72,2,0.97
10,D,F,-2,0,1,32,0,0,0,0,10,5,0,32,1.5,2,,100,49.38,2,0
10,D,F,-2,1,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.25
10,D,F,-2,1,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,-1,0,0,32,0,0,0,0,9,6,0,32,1.55,2,,100,51.72,2,1.19
10,D,F,-1,0,1,32,0,0,0,0,10,5,0,32,1.5,2,,100,49.38,2,0
10,D,F,-1,1,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,35.37,1,0.28
10,D,F,-1,1,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,0,0,0,32,0,0,0,0,0,0,0,32,2.75,3,,100,58.06,3,2.22
10,D,F,0,0,1,32,0,0,0,0,0,0,0,32,2.85,3,,100,43.6,3,0.06
10,D,F,0,1,0,32,0,0,0,32,32,26,0,32,0.45,1,,100,34.8,1,0.38
10,D,F,0,1,1,32,0,0,0,32,32,25,0,32,0.45,1,,100,36.06,1,0
10,D,F,1,0,0,31,0,1,0,0,0,0,0,32,2.8,4,,95.6,56.65,3.97,3.19
10,D,F,1,0,1,32,0,0,0,0,0,0,0,32,4.05,4,,100,54.34,4,0.22
10,D,F,1,1,0,32,0,0,0,32,32,25,0,32,0.48,1,,100,33.93,1,0.34
10,D,F,1,1,1,32,0,0,0,32,32,24,0,32,0.48,1,,100,45.74,1,0
10,D,F,2,0,0,31,0,1,0,0,0,0,0,32,3.8,5,,95.41,64.19,4.94,4.31
10,D,F,2,0,1,32,0,0,0,0,0,0,0,32,5.28,5,,100,48.48,5,0.41
10,D,F,2,1,0,31,0,1,0,0,12,6,0,32,1.5,2,,90.86,30.07,1.97,0.78
10,D,F,2,1,1,32,0,0,0,0,11,6,0,32,1.5,2,,100,46.37,2,0.06
10,D,F,3,0,0,32,0,0,0,0,0,0,0,32,3.8,6,,100,74.69,6,10.12
10,D,F,3,0,1,32,0,0,0,0,0,0,0,32,5.32,6,,100,70.16,6,1.03
10,D,F,3,1,0,32,0,0,0,0,12,6,0,32,1.5,2,,100,43.22,2,1.5
10,D,F,3,1,1,32,0,0,0,0,11,6,0,32,1.48,2,,100,57.27,2,0.12
10,D,F,4,0,0,14,18,0,0,0,0,0,0,32,6.3,10,5.42,100,82.86,8.91,17.28
10,D,F,4,0,1,32,0,0,0,0,0,0,0,32,7.98,10,,100,80.34,10,2.5
10,D,F,4,1,0,32,0,0,0,0,0,0,0,32,2.08,3,,100,53.93,3,3.22
10,D,F,4,1,1,32,0,0,0,0,0,0,0,32,2.65,3,,100,67.63,3,0.25
10,D,F,5,0,0,0,32,0,0,0,0,0,0,32,,,5.32,100,81.92,8.03,16.31
10,D,F,5,0,1,32,0,0,0,0,0,0,0,32,14.02,18,,100,89.6,18,5.34
10,D,F,5,1,0,29,3,0,0,0,0,0,0,32,3.8,6,4.65,100,74.44,5.88,10.34
10,D,F,5,1,1,32,0,0,0,0,0,0,0,32,4.03,6,,100,80.13,6,1.44
25,C,F,-5,0,0,27,0,5,0,0,22,17,0,32,1.45,3,,72.35,47.58,2.84,4.06
25,C,F,-5,0,1,28,0,0,4,0,22,20,0,32,1.27,3,,100,33.73,2.88,1.03
25,C,F,-5,1,0,32,0,0,0,32,32,26,0,32,1.32,1,,100,63.94,1,2.16
25,C,F,-5,1,1,32,0,0,0,32,32,28,0,32,1.2,1,,100,48.19,1,0.38
25,C,F,-4,0,0,27,0,5,0,0,22,17,0,32,1.45,3,,72.35,47.58,2.84,4.06
25,C,F,-4,0,1,28,0,0,4,0,22,20,0,32,1.27,3,,100,33.73,2.88,1.03
25,C,F,-4,1,0,32,0,0,0,32,32,26,0,32,1.32,1,,100,63.94,1,2.16
25,C,F,-4,1,1,32,0,0,0,32,32,28,0,32,1.2,1,,100,48.19,1,0.38
25,C,F,-3,0,0,15,0,17,0,0,9,7,0,32,5.05,4,,56.73,36.61,3.47,6.59
25,C,F,-3,0,1,22,0,0,10,0,11,10,0,32,5.1,4,,100,26.15,3.66,1.09
25,C,F,-3,1,0,32,0,0,0,32,32,26,0,32,1.32,1,,100,63.94,1,2.16
25,C,F,-3,1,1,32,0,0,0,32,32,28,0,32,1.2,1,,100,48.19,1,0.38
25,C,F,-2,0,0,15,0,17,0,0,9,7,0,32,5.05,4,,56.73,36.61,3.47,6.59
25,C,F,-2,0,1,22,0,0,10,0,11,10,0,32,5.1,4,,100,26.15,3.66,1.09
25,C,F,-2,1,0,27,0,5,0,0,27,22,0,32,1.25,2,,66.96,38.87,1.84,2.34
25,C,F,-2,1,1,27,0,0,5,0,27,24,0,32,1.2,2,,100,24.4,1.84,0.41
25,C,F,-1,0,0,27,0,5,0,0,6,4,0,32,9,5,,84.24,69.92,4.84,14.44
25,C,F,-1,0,1,21,0,0,11,0,7,7,0,32,5.15,5,,100,23.79,4.59,2.22
25,C,F,-1,1,0,32,0,0,0,0,27,22,0,32,1.42,2,,100,73.25,2,4.44
25,C,F,-1,1,1,32,0,0,0,0,27,24,0,32,1.35,2,,100,66.69,2,1.28
25,C,F,0,0,0,11,0,21,0,0,0,0,0,32,9.1,7,,63.58,48.45,6.03,17.62
25,C,F,0,0,1,13,0,0,19,0,0,0,0,32,17.1,7,,100,23.67,5.94,4.84
25,C,F,0,1,0,32,0,0,0,0,27,22,0,32,1.42,2,,100,73.25,2,4.44
25,C,F,0,1,1,32,0,0,0,0,27,24,0,32,1.35,2,,100,66.69,2,1.28
25,C,F,1,0,0,4,0,28,0,0,0,0,0,32,9.12,9,,61.48,46.97,7.09,23.34
25,C,F,1,0,1,11,0,0,21,0,0,0,0,32,36.95,9,,100,31.68,7.47,5.94
25,C,F,1,1,0,27,0,5,0,0,22,17,0,32,1.45,3,,72.35,47.58,2.84,4.47
25,C,F,1,1,1,28,0,0,4,0,22,20,0,32,1.27,3,,100,33.73,2.88,1.38
25,C,F,2,0,0,6,0,26,0,0,0,0,0,32,9.07,11,,67.59,55.01,9.22,34.31
25,C,F,2,0,1,7,0,0,25,0,0,0,0,32,17.3,11,,100,30.91,9.16,7.5
25,C,F,2,1,0,15,0,17,0,0,9,7,0,32,5.05,4,,56.73,36.61,3.47,7.28
25,C,F,2,1,1,22,0,0,10,0,11,10,0,32,5.1,4,,100,26.15,3.66,1.47
25,C,F,3,0,0,0,0,32,0,0,0,0,0,32,,,,68.82,57.5,12.31,49.94
25,C,F,3,0,1,0,0,0,32,0,0,0,0,32,,,,100,33.64,11.69,11.53
25,C,F,3,1,0,27,0,5,0,0,6,4,0,32,9,5,,84.24,69.92,4.84,14.44
25,C,F,3,1,1,21,0,0,11,0,7,7,0,32,5.15,5,,100,23.79,4.59,2.22
25,C,F,4,0,0,0,0,32,0,0,0,0,0,32,,,,75.69,65.41,19.34,61.53
25,C,F,4,0,1,0,1,0,31,0,0,0,0,32,,,50.8,100,45.29,16.44,19.22
25,C,F,4,1,0,11,0,21,0,0,0,0,0,32,9.15,8,,65.96,51.89,6.97,19.88
25,C,F,4,1,1,18,0,0,14,0,0,0,0,32,11.3,8,,100,36.46,7.12,6.12
25,C,F,5,0,0,1,31,0,0,0,0,0,0,32,28.05,48,21.9,100,96.1,34.53,86.16
25,C,F,5,0,1,0,11,0,21,0,0,0,0,32,,,41.85,100,91.66,7.72,51.88
25,C,F,5,1,0,0,0,32,0,0,0,0,0,32,,,,66.85,51.86,12.09,28.03
25,C,F,5,1,1,0,9,0,23,0,0,0,0,32,,,41.95,100,57.78,7.97,35.25
35,F,F,-5,0,0,0,0,32,0,0,0,0,0,32,,,,72.44,62.88,5.25,59.84
35,F,F,-5,0,1,2,0,0,30,0,0,0,0,32,72.65,7,,100,43.34,5.25,3.59
35,F,F,-5,1,0,32,0,0,0,0,12,7,0,32,9,2,,100,89.26,2,15.12
35,F,F,-5,1,1,32,0,0,0,0,13,10,0,32,5.15,2,,100,71.01,2,0.53
35,F,F,-4,0,0,0,0,32,0,0,0,0,0,32,,,,75.41,66.88,6.34,73.75
35,F,F,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,46.62,5.84,4.22
35,F,F,-4,1,0,8,0,24,0,0,0,0,0,32,9.1,3,,60.74,46.09,2.25,17.19
35,F,F,-4,1,1,9,0,0,23,0,0,0,0,32,14.6,3,,100,28.62,2.28,0.53
35,F,F,-3,0,0,0,0,32,0,0,0,0,0,32,,,,77.52,69.65,7.28,86.19
35,F,F,-3,0,1,0,0,0,32,0,0,0,0,32,,,,100,49.69,6.62,4.78
35,F,F,-3,1,0,8,0,24,0,0,0,0,0,32,9.1,3,,60.8,46.19,2.25,17.12
35,F,F,-3,1,1,9,0,0,23,0,0,0,0,32,14.6,3,,100,28.62,2.28,0.53
35,F,F,-2,0,0,0,0,32,0,0,0,0,0,32,,,,79.36,69.38,8.44,79.91
35,F,F,-2,0,1,0,0,0,32,0,0,0,0,32,,,,100,75.14,5.16,12
35,F,F,-2,1,0,11,0,21,0,0,0,0,0,32,9.15,4,,70.58,56.4,3.34,23.09
35,F,F,-2,1,1,7,0,0,25,0,0,0,0,32,45,4,,100,49.1,3.03,5.09
35,F,F,-1,0,0,7,6,19,0,0,0,0,0,32,24.1,14,25.68,84.05,76.9,11.72,87.56
35,F,F,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.13,3.66,20.5
35,F,F,-1,1,0,2,0,30,0,0,0,0,0,32,18.8,5,,59.51,43.51,3.31,16.88
35,F,F,-1,1,1,0,0,0,32,0,0,0,0,32,,,,100,63.95,2.53,9.44
35,F,F,0,0,0,15,17,0,0,0,0,0,0,32,36.05,18,20.95,100,97.41,14.53,107.75
35,F,F,0,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,3.31,20.59
35,F,F,0,1,0,2,0,30,0,0,0,0,0,32,12.08,6,,60.56,47.64,4.59,26.47
35,F,F,0,1,1,2,0,0,30,0,0,0,0,32,79.47,6,,100,78.78,3.06,15.28
35,F,F,1,0,0,0,32,0,0,0,0,0,0,32,,,16.98,100,96.09,9.28,81.62
35,F,F,1,0,1,0,1,0,31,0,0,0,0,32,,,62.05,100,94.52,3.25,22.81
35,F,F,1,1,0,31,1,0,0,0,0,0,0,32,12.05,7,15.4,100,94.16,6.97,54.31
35,F,F,1,1,1,0,1,0,31,0,0,0,0,32,,,62.55,100,93.59,3.22,22.69
35,F,F,2,0,0,0,32,0,0,0,0,0,0,32,,,13.98,100,95.15,8.09,65.22
35,F,F,2,0,1,0,2,0,30,0,0,0,0,32,,,68.7,100,94.49,3.22,22.22
35,F,F,2,1,0,3,29,0,0,0,0,0,0,32,16.05,10,13.8,100,95.09,8.09,64.38
35,F,F,2,1,1,0,2,0,30,0,0,0,0,32,,,65.92,100,94.48,3.22,22
35,F,F,3,0,0,0,32,0,0,0,0,0,0,32,,,11.82,100,94.19,6.34,53.75
35,F,F,3,0,1,0,4,0,28,0,0,0,0,32,,,69.6,100,94.39,3.03,21
35,F,F,3,1,0,0,32,0,0,0,0,0,0,32,,,11.82,100,94.19,6.34,53.75
35,F,F,3,1,1,0,4,0,28,0,0,0,0,32,,,72.5,100,94.41,3.09,21
35,F,F,4,0,0,0,32,0,0,0,0,0,0,32,,,10.02,100,93.04,6.03,44.28
35,F,F,4,0,1,0,6,0,26,0,0,0,0,32,,,66.6,100,94.28,3.03,19.66
35,F,F,4,1,0,0,32,0,0,0,0,0,0,32,,,10.02,100,93.04,6.03,44.28
35,F,F,4,1,1,0,6,0,26,0,0,0,0,32,,,66.6,100,94.28,3.03,19.66
35,F,F,5,0,0,0,32,0,0,0,0,0,0,32,,,8.82,100,91.84,4.34,37.34
35,F,F,5,0,1,0,9,0,23,0,0,0,0,32,,,68.35,100,94.23,2.97,18.22
35,F,F,5,1,0,0,32,0,0,0,0,0,0,32,,,8.82,100,91.84,4.34,37.34
35,F,F,5,1,1,0,9,0,23,0,0,0,0,32,,,68.35,100,94.23,2.97,18.22
35,F,D,-5,0,0,0,0,32,0,0,0,0,0,32,,,,72.3,62.23,8.34,56.22
35,F,D,-5,0,1,1,0,0,31,0,0,0,0,32,86.55,11,,100,43.28,8.22,3.44
35,F,D,-5,1,0,22,0,10,0,0,0,0,0,32,9.07,4,,76.88,63.32,3.69,13.59
35,F,D,-5,1,1,18,0,0,14,0,0,0,0,32,9.1,4,,100,32.06,3.56,0.88
35,F,D,-4,0,0,0,0,32,0,0,0,0,0,32,,,,74.7,62.97,9.62,60.75
35,F,D,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,66.61,8.62,9.75
35,F,D,-4,1,0,20,0,12,0,0,0,0,0,32,9.1,4,,74.59,58.64,3.62,12.78
35,F,D,-4,1,1,17,0,0,15,0,0,0,0,32,8.95,4,,100,33.52,3.53,1.75
35,F,D,-3,0,0,10,0,22,0,0,0,0,0,32,28.05,16,,82.89,75.23,13.03,92.25
35,F,D,-3,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.53,5.88,20.59
35,F,D,-3,1,0,13,0,19,0,0,0,0,0,32,9.2,5,,70.2,55.26,4.41,18.09
35,F,D,-3,1,1,12,0,0,20,0,0,0,0,32,45.12,5,,100,44.97,4.34,4.53
35,F,D,-2,0,0,22,10,0,0,0,0,0,0,32,36.05,19,28.95,100,97.82,17.91,131.53
35,F,D,-2,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,5.78,20.59
35,F,D,-2,1,0,15,0,17,0,0,0,0,0,32,8.05,6,,69.49,57.34,5.12,27.53
35,F,D,-2,1,1,3,0,0,29,0,0,0,0,32,84.25,6,,100,67.87,4.5,11.91
35,F,D,-1,0,0,0,32,0,0,0,0,0,0,32,,,31.3,100,97.75,17.12,123.72
35,F,D,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,5.78,20.66
35,F,D,-1,1,0,32,0,0,0,0,0,0,0,32,12.05,8,,100,94.44,8,50.53
35,F,D,-1,1,1,2,0,0,30,0,0,0,0,32,82.3,8,,100,90.78,5.56,20.12
35,F,D,0,0,0,0,32,0,0,0,0,0,0,32,,,24.05,100,97.08,13.56,94.88
35,F,D,0,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,5.81,20.59
35,F,D,0,1,0,31,1,0,0,0,0,0,0,32,16.05,9,17.95,100,95.44,8.97,62.31
35,F,D,0,1,1,2,0,0,30,0,0,0,0,32,82.28,9,,100,94.54,5.78,20.5
35,F,D,1,0,0,0,32,0,0,0,0,0,0,32,,,14.62,100,95.39,8.75,68.69
35,F,D,1,0,1,0,2,0,30,0,0,0,0,32,,,72.15,100,94.5,5.56,22.41
35,F,D,1,1,0,2,30,0,0,0,0,0,0,32,20.05,12,14.48,100,95.39,8.75,68.62
35,F,D,1,1,1,0,2,0,30,0,0,0,0,32,,,72.4,100,94.5,5.62,22.53
35,F,D,2,0,0,0,32,0,0,0,0,0,0,32,,,12.02,100,94.29,6.94,54.75
35,F,D,2,0,1,0,4,0,28,0,0,0,0,32,,,72.47,100,94.41,5.44,21.12
35,F,D,2,1,0,0,32,0,0,0,0,0,0,32,,,12.02,100,94.29,6.94,54.75
35,F,D,2,1,1,0,4,0,28,0,0,0,0,32,,,72.47,100,94.41,5.44,21.12
35,F,D,3,0,0,0,32,0,0,0,0,0,0,32,,,10.23,100,93.1,6.44,44.81
35,F,D,3,0,1,0,6,0,26,0,0,0,0,32,,,66.7,100,94.29,5.38,19.78
35,F,D,3,1,0,0,32,0,0,0,0,0,0,32,,,10.23,100,93.1,6.44,44.81
35,F,D,3,1,1,0,6,0,26,0,0,0,0,32,,,66.7,100,94.29,5.38,19.78
35,F,D,4,0,0,0,32,0,0,0,0,0,0,32,,,8.82,100,91.84,4.75,37.34
35,F,D,4,0,1,0,9,0,23,0,0,0,0,32,,,68.35,100,94.23,5.22,18.22
35,F,D,4,1,0,0,32,0,0,0,0,0,0,32,,,8.82,100,91.84,4.75,37.34
35,F,D,4,1,1,0,9,0,23,0,0,0,0,32,,,68.35,100,94.23,5.22,18.22
35,F,D,5,0,0,0,32,0,0,0,0,0,0,32,,,7.62,100,90.43,4.5,31.34
35,F,D,5,0,1,0,10,0,22,0,0,0,0,32,,,61.15,100,94.2,5.06,16.47
35,F,D,5,1,0,0,32,0,0,0,0,0,0,32,,,7.62,100,90.43,4.5,31.34
35,F,D,5,1,1,0,10,0,22,0,0,0,0,32,,,61.15,100,94.2,5.06,16.47
35,F,C,-5,0,0,18,0,14,0,0,0,0,0,32,32.05,17,,89.77,85.33,16.56,360.16
35,F,C,-5,0,1,1,0,0,31,0,0,0,0,32,86.55,17,,100,91.49,10.34,47.78
35,F,C,-5,1,0,0,0,32,0,0,0,0,0,32,,,,53.65,38.5,4.03,45.53
35,F,C,-5,1,1,7,0,0,25,0,0,0,0,32,70.45,6,,100,39.11,4.72,10.16
35,F,C,-4,0,0,0,32,0,0,0,0,0,0,32,,,26.05,100,97.3,14.59,306.78
35,F,C,-4,0,1,1,0,0,31,0,0,0,0,32,76.3,21,,100,94.55,11.03,61.72
35,F,C,-4,1,0,18,0,14,0,0,0,0,0,32,12.05,7,,77.4,67.61,6.56,120.16
35,F,C,-4,1,1,11,0,0,21,0,0,0,0,32,50.45,7,,100,53.84,6,24.12
35,F,C,-3,0,0,0,32,0,0,0,0,0,0,32,,,16.8,100,95.79,9.72,193.91
35,F,C,-3,0,1,0,1,0,31,0,0,0,0,32,,,68.2,100,94.53,10.88,61.78
35,F,C,-3,1,0,24,8,0,0,0,0,0,0,32,12.05,8,11.28,100,93.79,7.56,134.53
35,F,C,-3,1,1,21,0,0,11,0,0,0,0,32,44.4,8,,100,87.34,7.62,38.19
35,F,C,-2,0,0,0,32,0,0,0,0,0,0,32,,,12.05,100,94.09,7.22,135.34
35,F,C,-2,0,1,0,4,0,28,0,0,0,0,32,,,73.18,100,94.41,10.34,56
35,F,C,-2,1,0,6,26,0,0,0,0,0,0,32,16.05,10,11.3,100,94.04,7.22,134.19
35,F,C,-2,1,1,16,3,0,13,0,0,0,0,32,52.3,10,83.2,100,93.35,8.84,44.12
35,F,C,-1,0,0,0,32,0,0,0,0,0,0,32,,,9.05,100,92.16,5.78,100.03
35,F,C,-1,0,1,0,8,0,24,0,0,0,0,32,,,64.25,100,94.31,9.75,48.81
35,F,C,-1,1,0,0,32,0,0,0,0,0,0,32,,,9.05,100,92.16,5.78,100.03
35,F,C,-1,1,1,9,6,0,17,0,0,0,0,32,76.3,12,64.25,100,94.01,9.22,45.94
35,F,C,0,0,0,0,32,0,0,0,0,0,0,32,,,7.18,100,90.05,4.91,76.56
35,F,C,0,0,1,0,10,0,22,0,0,0,0,32,,,53.62,100,94.3,9.16,42.44
35,F,C,0,1,0,0,32,0,0,0,0,0,0,32,,,7.18,100,90.05,4.91,76.56
35,F,C,0,1,1,4,10,0,18,0,0,0,0,32,84.28,15,53.62,100,94.24,9.16,42.09
35,F,C,1,0,0,0,32,0,0,0,0,0,0,32,,,5.03,100,85.05,3.22,55.75
35,F,C,1,0,1,0,15,0,17,0,0,0,0,32,,,45.75,100,93.76,8.09,35.97
35,F,C,1,1,0,0,32,0,0,0,0,0,0,32,,,5.03,100,85.05,3.22,55.75
35,F,C,1,1,1,0,15,0,17,0,0,0,0,32,,,45.75,100,93.76,8.09,35.97
35,F,C,2,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.91,3.03,44.81
35,F,C,2,0,1,0,19,0,13,0,0,0,0,32,,,43.7,100,93.52,7.31,30.59
35,F,C,2,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.91,3.03,44.81
35,F,C,2,1,1,0,19,0,13,0,0,0,0,32,,,43.7,100,93.52,7.31,30.59
35,F,C,3,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.84,2.59,36.34
35,F,C,3,0,1,0,20,0,12,0,0,0,0,32,,,35.78,100,93.06,6.78,25.59
35,F,C,3,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.84,2.59,36.34
35,F,C,3,1,1,0,20,0,12,0,0,0,0,32,,,35.78,100,93.06,6.78,25.59
35,F,C,4,0,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.66,2.28,29.88
35,F,C,4,0,1,0,22,0,10,0,0,0,0,32,,,30.42,100,92.35,6.25,21.47
35,F,C,4,1,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.66,2.28,29.88
35,F,C,4,1,1,0,22,0,10,0,0,0,0,32,,,30.42,100,92.35,6.25,21.47
35,F,C,5,0,0,0,32,0,0,0,0,0,0,32,,,2.55,100,72.47,2.03,25.41
35,F,C,5,0,1,0,23,0,9,0,0,0,0,32,,,25.85,100,91.83,5.84,18.28
35,F,C,5,1,0,0,32,0,0,0,0,0,0,32,,,2.55,100,72.47,2.03,25.41
35,F,C,5,1,1,0,23,0,9,0,0,0,0,32,,,25.85,100,91.83,5.84,18.28
35,F,BC,-5,0,0,0,32,0,0,0,0,0,0,32,,,42.42,100,98.35,23.88,507.06
35,F,BC,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,18.38,62.16
35,F,BC,-5,1,0,18,0,14,0,0,0,0,0,32,28.05,15,,88.51,83.53,14.56,312.06
35,F,BC,-5,1,1,2,0,0,30,0,0,0,0,32,60.38,15,,100,70.92,11.97,31.12
35,F,BC,-4,0,0,0,32,0,0,0,0,0,0,32,,,21.92,100,96.78,12.75,256.84
35,F,BC,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,18.5,62.59
35,F,BC,-4,1,0,0,32,0,0,0,0,0,0,32,,,21.92,100,96.78,12.75,256.84
35,F,BC,-4,1,1,5,0,0,27,0,0,0,0,32,54.25,18,,100,91.54,14.12,46.25
35,F,BC,-3,0,0,0,32,0,0,0,0,0,0,32,,,14.18,100,95,8.31,162.28
35,F,BC,-3,0,1,0,2,0,30,0,0,0,0,32,,,68.65,100,94.49,17.81,59.69
35,F,BC,-3,1,0,0,32,0,0,0,0,0,0,32,,,14.18,100,95,8.31,162.28
35,F,BC,-3,1,1,10,0,0,22,0,0,0,0,32,62.42,22,,100,94.03,15.91,52.62
35,F,BC,-2,0,0,0,32,0,0,0,0,0,0,32,,,10.18,100,93,6.44,113.34
35,F,BC,-2,0,1,0,8,0,24,0,0,0,0,32,,,71.5,100,94.34,16.56,51.94
35,F,BC,-2,1,0,0,32,0,0,0,0,0,0,32,,,10.18,100,93,6.44,113.34
35,F,BC,-2,1,1,5,7,0,20,0,0,0,0,32,80.3,27,67.4,100,94.19,16.22,50.31
35,F,BC,-1,0,0,0,32,0,0,0,0,0,0,32,,,7.8,100,90.78,5,83.72
35,F,BC,-1,0,1,0,10,0,22,0,0,0,0,32,,,55.35,100,94.29,15.53,44.59
35,F,BC,-1,1,0,0,32,0,0,0,0,0,0,32,,,7.8,100,90.78,5,83.72
35,F,BC,-1,1,1,1,10,0,21,0,0,0,0,32,80.45,33,55.35,100,94.27,15.41,44.16
35,F,BC,0,0,0,0,32,0,0,0,0,0,0,32,,,6.2,100,88.33,4.38,64.25
35,F,BC,0,0,1,0,12,0,20,0,0,0,0,32,,,47.4,100,94.16,14.44,38.44
35,F,BC,0,1,0,0,32,0,0,0,0,0,0,32,,,6.2,100,88.33,4.38,64.25
35,F,BC,0,1,1,0,12,0,20,0,0,0,0,32,,,47.4,100,94.16,14.44,38.44
35,F,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.66,3.12,46.28
35,F,BC,1,0,1,0,19,0,13,0,0,0,0,32,,,43.7,100,93.51,12.28,31.44
35,F,BC,1,1,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.66,3.12,46.28
35,F,BC,1,1,1,0,19,0,13,0,0,0,0,32,,,43.7,100,93.51,12.28,31.44
35,F,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.42,2.75,37.34
35,F,BC,2,0,1,0,19,0,13,0,0,0,0,32,,,34.95,100,93.13,10.75,26.19
35,F,BC,2,1,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.42,2.75,37.34
35,F,BC,2,1,1,0,19,0,13,0,0,0,0,32,,,34.95,100,93.13,10.75,26.19
35,F,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.82,2.38,30.88
35,F,BC,3,0,1,0,22,0,10,0,0,0,0,32,,,31.98,100,92.51,9.94,22.16
35,F,BC,3,1,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.82,2.38,30.88
35,F,BC,3,1,1,0,22,0,10,0,0,0,0,32,,,31.98,100,92.51,9.94,22.16
35,F,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,2.55,100,72.47,2.06,25.41
35,F,BC,4,0,1,0,23,0,9,0,0,0,0,32,,,25.85,100,91.83,8.97,18.28
35,F,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,2.55,100,72.47,2.06,25.41
35,F,BC,4,1,1,0,23,0,9,0,0,0,0,32,,,25.85,100,91.83,8.97,18.28
35,F,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,2.38,100,70.14,2,21.41
35,F,BC,5,0,1,0,23,0,9,0,0,0,0,32,,,24.1,100,91.21,8.25,15.41
35,F,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,2.38,100,70.14,2,21.41
35,F,BC,5,1,1,0,23,0,9,0,0,0,0,32,,,24.1,100,91.21,8.25,15.41
35,F,BS,-5,0,0,0,32,0,0,0,0,0,0,32,,,52.05,100,98.65,28.5,416.97
35,F,BS,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.53,33.5,39.31
35,F,BS,-5,1,0,25,6,1,0,0,0,0,0,32,36.05,20,35.83,99.26,97.04,19.56,281.06
35,F,BS,-5,1,1,3,0,0,29,0,0,0,0,32,77.95,20,,100,56.08,15.91,13.81
35,F,BS,-4,0,0,0,32,0,0,0,0,0,0,32,,,26.8,100,97.38,15.06,211.22
35,F,BS,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,33.78,41.56
35,F,BS,-4,1,0,0,32,0,0,0,0,0,0,32,,,26.8,100,97.38,15.06,211.22
35,F,BS,-4,1,1,8,0,0,24,0,0,0,0,32,73.45,23,,100,70.22,19.72,23.44
35,F,BS,-3,0,0,0,32,0,0,0,0,0,0,32,,,17.3,100,95.91,9.94,133.66
35,F,BS,-3,0,1,0,1,0,31,0,0,0,0,32,,,62.55,100,94.52,33.28,40.81
35,F,BS,-3,1,0,0,32,0,0,0,0,0,0,32,,,17.3,100,95.91,9.94,133.66
35,F,BS,-3,1,1,16,0,0,16,0,0,0,0,32,52.45,28,,100,90.48,25.16,29.72
35,F,BS,-2,0,0,0,32,0,0,0,0,0,0,32,,,12.42,100,94.26,7.69,93.09
35,F,BS,-2,0,1,0,4,0,28,0,0,0,0,32,,,73.18,100,94.41,32.28,38.62
35,F,BS,-2,1,0,0,32,0,0,0,0,0,0,32,,,12.42,100,94.26,7.69,93.09
35,F,BS,-2,1,1,15,2,0,15,0,0,0,0,32,64.4,34,64.58,100,93.76,28.28,33.62
35,F,BS,-1,0,0,0,32,0,0,0,0,0,0,32,,,9.43,100,92.46,6.06,69.41
35,F,BS,-1,0,1,0,9,0,23,0,0,0,0,32,,,63.25,100,94.29,30.44,33.56
35,F,BS,-1,1,0,0,32,0,0,0,0,0,0,32,,,9.43,100,92.46,6.06,69.41
35,F,BS,-1,1,1,10,8,0,14,0,0,0,0,32,80.35,42,61.8,100,94.14,29.72,32.66
35,F,BS,0,0,0,0,32,0,0,0,0,0,0,32,,,7.42,100,90.38,5,53.09
35,F,BS,0,0,1,0,11,0,21,0,0,0,0,32,,,53.55,100,94.27,28.78,28.84
35,F,BS,0,1,0,0,32,0,0,0,0,0,0,32,,,7.42,100,90.38,5,53.09
35,F,BS,0,1,1,0,11,0,21,0,0,0,0,32,,,53.55,100,94.27,28.78,28.84
35,F,BS,1,0,0,0,32,0,0,0,0,0,0,32,,,5.25,100,85.4,3.25,38.34
35,F,BS,1,0,1,0,14,0,18,0,0,0,0,32,,,44.38,100,93.76,25.59,24.81
35,F,BS,1,1,0,0,32,0,0,0,0,0,0,32,,,5.25,100,85.4,3.25,38.34
35,F,BS,1,1,1,0,14,0,18,0,0,0,0,32,,,44.38,100,93.76,25.59,24.81
35,F,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.65,3.12,30.88
35,F,BS,2,0,1,0,19,0,13,0,0,0,0,32,,,39.65,100,93.48,23.16,21.09
35,F,BS,2,1,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.65,3.12,30.88
35,F,BS,2,1,1,0,19,0,13,0,0,0,0,32,,,39.65,100,93.48,23.16,21.09
35,F,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.53,2.81,25.41
35,F,BS,3,0,1,0,19,0,13,0,0,0,0,32,,,32.7,100,92.93,21,17.88
35,F,BS,3,1,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.53,2.81,25.41
35,F,BS,3,1,1,0,19,0,13,0,0,0,0,32,,,32.7,100,92.93,21,17.88
35,F,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,2.98,100,75.83,2.31,20.94
35,F,BS,4,0,1,0,23,0,9,0,0,0,0,32,,,33.2,100,92.42,18.91,15.06
35,F,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,2.98,100,75.83,2.31,20.94
35,F,BS,4,1,1,0,23,0,9,0,0,0,0,32,,,33.2,100,92.42,18.91,15.06
35,F,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,2.72,100,73.24,2.25,17.41
35,F,BS,5,0,1,0,23,0,9,0,0,0,0,32,,,31.6,100,91.9,17.12,12.53
35,F,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,2.72,100,73.24,2.25,17.41
35,F,BS,5,1,1,0,23,0,9,0,0,0,0,32,,,31.6,100,91.9,17.12,12.53
35,F,Cap,-5,0,0,0,32,0,0,0,0,0,0,32,,,24.55,100,97.13,14.19,288.78
35,F,Cap,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,43.28,62.72
35,F,Cap,-5,1,0,0,32,0,0,0,0,0,0,32,,,24.55,100,97.13,14.19,288.78
35,F,Cap,-5,1,1,3,0,0,29,0,0,0,0,32,86.2,30,,100,59.09,24.38,30.91
35,F,Cap,-4,0,0,0,32,0,0,0,0,0,0,32,,,12.92,100,94.49,8.12,146.5
35,F,Cap,-4,0,1,0,4,0,28,0,0,0,0,32,,,76.18,100,94.44,42.19,58.19
35,F,Cap,-4,1,0,0,32,0,0,0,0,0,0,32,,,12.92,100,94.49,8.12,146.5
35,F,Cap,-4,1,1,15,1,0,16,0,0,0,0,32,68.45,36,54.1,100,78.73,32.19,47.66
35,F,Cap,-3,0,0,0,32,0,0,0,0,0,0,32,,,8.55,100,91.68,5.25,92.88
35,F,Cap,-3,0,1,0,9,0,23,0,0,0,0,32,,,61.15,100,94.31,39.12,46.72
35,F,Cap,-3,1,0,0,32,0,0,0,0,0,0,32,,,8.55,100,91.67,5.25,92.88
35,F,Cap,-3,1,1,13,9,0,10,0,0,0,0,32,84.35,43,61.35,100,92.18,37.19,46.16
35,F,Cap,-2,0,0,0,32,0,0,0,0,0,0,32,,,6.3,100,88.45,4.38,64.94
35,F,Cap,-2,0,1,0,12,0,20,0,0,0,0,32,,,47.4,100,94.16,35.88,38.66
35,F,Cap,-2,1,0,0,32,0,0,0,0,0,0,32,,,6.3,100,88.45,4.38,64.94
35,F,Cap,-2,1,1,0,12,0,20,0,0,0,0,32,,,47.4,100,94.17,36,38.19
35,F,Cap,-1,0,0,0,32,0,0,0,0,0,0,32,,,4.88,100,84.96,3.38,47.94
35,F,Cap,-1,0,1,0,16,0,16,0,0,0,0,32,,,40.83,100,93.9,33,31.75
35,F,Cap,-1,1,0,0,32,0,0,0,0,0,0,32,,,4.88,100,84.96,3.38,47.94
35,F,Cap,-1,1,1,0,16,0,16,0,0,0,0,32,,,40.83,100,93.89,33.03,31.75
35,F,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,3.98,100,81.33,2.94,36.78
35,F,Cap,0,0,1,0,20,0,12,0,0,0,0,32,,,38.45,100,93.34,29.69,25.78
35,F,Cap,0,1,0,0,32,0,0,0,0,0,0,32,,,3.98,100,81.33,2.94,36.78
35,F,Cap,0,1,1,0,20,0,12,0,0,0,0,32,,,38.45,100,93.34,29.69,25.78
35,F,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,2.72,100,74.01,2.31,26.88
35,F,Cap,1,0,1,0,23,0,9,0,0,0,0,32,,,27.45,100,92.11,24.41,19.34
35,F,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,2.72,100,74.01,2.31,26.88
35,F,Cap,1,1,1,0,23,0,9,0,0,0,0,32,,,27.45,100,92.11,24.41,19.34
35,F,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,2.38,100,70.14,2,21.41
35,F,Cap,2,0,1,0,23,0,9,0,0,0,0,32,,,24.1,100,91.21,21.94,15.41
35,F,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,2.38,100,70.14,2,21.41
35,F,Cap,2,1,1,0,23,0,9,0,0,0,0,32,,,24.1,100,91.21,21.94,15.41
35,F,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,2.2,100,67.94,2,17.41
35,F,Cap,3,0,1,0,23,0,9,0,0,0,0,32,,,17.3,100,90.49,19.94,12.53
35,F,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,2.2,100,67.94,2,17.41
35,F,Cap,3,1,1,0,23,0,9,0,0,0,0,32,,,17.3,100,90.49,19.94,12.53
35,F,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,2.1,100,65.66,2,14.94
35,F,Cap,4,0,1,0,23,0,9,0,0,0,0,32,,,17.05,100,90.04,19.06,10.75
35,F,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,2.1,100,65.66,2,14.94
35,F,Cap,4,1,1,0,23,0,9,0,0,0,0,32,,,17.05,100,90.04,19.06,10.75
35,F,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,2.02,100,63.23,2,12.47
35,F,Cap,5,0,1,0,23,0,9,0,0,0,0,32,,,13.2,100,89.31,17.62,8.97
35,F,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,2.02,100,63.23,2,12.47
35,F,Cap,5,1,1,0,23,0,9,0,0,0,0,32,,,13.2,100,89.31,17.62,8.97
35,F,T,-5,0,0,0,32,0,0,0,0,0,0,32,,,13.05,100,94.57,8.31,197.59
35,F,T,-5,0,1,0,4,0,28,0,0,0,0,32,,,79.08,100,94.45,44.91,77.59
35,F,T,-5,1,0,0,32,0,0,0,0,0,0,32,,,13.05,100,94.57,8.31,197.59
35,F,T,-5,1,1,6,4,0,22,0,0,0,0,32,88.48,45,79.2,100,78.18,37.31,72.12
35,F,T,-4,0,0,0,32,0,0,0,0,0,0,32,,,7.05,100,89.85,4.94,100.03
35,F,T,-4,0,1,0,11,0,21,0,0,0,0,32,,,48.4,100,94.22,39.59,54.94
35,F,T,-4,1,0,0,32,0,0,0,0,0,0,32,,,7.05,100,89.85,4.94,100.03
35,F,T,-4,1,1,0,11,0,21,0,0,0,0,32,,,48.4,100,89.19,37.47,55.28
35,F,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,4.88,100,84.91,3.38,63.25
35,F,T,-3,0,1,0,17,0,15,0,0,0,0,32,,,42.4,100,93.79,34.78,40.91
35,F,T,-3,1,0,0,32,0,0,0,0,0,0,32,,,4.88,100,84.91,3.38,63.25
35,F,T,-3,1,1,0,15,0,17,0,0,0,0,32,,,37.65,100,93.81,34.91,40.91
35,F,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,3.72,100,80.02,2.88,44.47
35,F,T,-2,0,1,0,20,0,12,0,0,0,0,32,,,38.3,100,93.03,30.47,30.78
35,F,T,-2,1,0,0,32,0,0,0,0,0,0,32,,,3.72,100,80.02,2.88,44.47
35,F,T,-2,1,1,0,20,0,12,0,0,0,0,32,,,38.3,100,93.04,30.47,30.78
35,F,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,3.08,100,75.31,2.44,33.09
35,F,T,-1,0,1,0,21,0,11,0,0,0,0,32,,,31.6,100,92.35,27.44,23.72
35,F,T,-1,1,0,0,32,0,0,0,0,0,0,32,,,3.08,100,75.31,2.44,33.09
35,F,T,-1,1,1,0,21,0,11,0,0,0,0,32,,,31.6,100,92.35,27.47,23.72
35,F,T,0,0,0,0,32,0,0,0,0,0,0,32,,,2.28,100,70.69,2.06,25.47
35,F,T,0,0,1,0,23,0,9,0,0,0,0,32,,,25.35,100,91.48,24.19,18.34
35,F,T,0,1,0,0,32,0,0,0,0,0,0,32,,,2.28,100,70.69,2.06,25.47
35,F,T,0,1,1,0,23,0,9,0,0,0,0,32,,,25.35,100,91.48,24.19,18.34
35,F,T,1,0,0,0,32,0,0,0,0,0,0,32,,,2.02,100,64.54,2,18.41
35,F,T,1,0,1,0,23,0,9,0,0,0,0,32,,,16.8,100,89.86,20.56,13.25
35,F,T,1,1,0,0,32,0,0,0,0,0,0,32,,,2.02,100,64.54,2,18.41
35,F,T,1,1,1,0,23,0,9,0,0,0,0,32,,,16.8,100,89.86,20.56,13.25
35,F,T,2,0,0,0,32,0,0,0,0,0,0,32,,,1.9,100,61.82,2,14.94
35,F,T,2,0,1,0,23,0,9,0,0,0,0,32,,,11.4,100,89.04,18.88,10.75
35,F,T,2,1,0,0,32,0,0,0,0,0,0,32,,,1.9,100,61.82,2,14.94
35,F,T,2,1,1,0,23,0,9,0,0,0,0,32,,,11.4,100,89.04,18.88,10.75
35,F,T,3,0,0,0,32,0,0,0,0,0,0,32,,,1.9,100,60,2,11.94
35,F,T,3,0,1,0,23,0,9,0,0,0,0,32,,,9.8,100,88.39,17.81,8.59
35,F,T,3,1,0,0,32,0,0,0,0,0,0,32,,,1.9,100,60,2,11.94
35,F,T,3,1,1,0,23,0,9,0,0,0,0,32,,,9.8,100,88.39,17.81,8.59
35,F,T,4,0,0,0,32,0,0,0,0,0,0,32,,,1.72,100,58.18,2,10.47
35,F,T,4,0,1,0,23,0,9,0,0,0,0,32,,,9.8,100,88.32,17.31,7.53
35,F,T,4,1,0,0,32,0,0,0,0,0,0,32,,,1.72,100,58.18,2,10.47
35,F,T,4,1,1,0,23,0,9,0,0,0,0,32,,,9.8,100,88.32,17.31,7.53
35,F,T,5,0,0,0,32,0,0,0,0,0,0,32,,,1.72,100,56.39,1.94,8.47
35,F,T,5,0,1,0,23,0,9,0,0,0,0,32,,,5.15,100,87.75,16.56,6.09
35,F,T,5,1,0,0,32,0,0,0,0,0,0,32,,,1.72,100,56.39,1.94,8.47
35,F,T,5,1,1,0,23,0,9,0,0,0,0,32,,,5.15,100,87.75,16.56,6.09
35,F,I,-5,0,0,0,0,32,0,0,0,0,0,32,,,,70.07,56.56,8.22,41.78
35,F,I,-5,0,1,1,0,0,31,0,0,0,0,32,50.45,11,,100,74.56,8.59,10.94
35,F,I,-5,1,0,20,0,12,0,0,0,0,0,32,5.15,4,,69.5,51.63,3.62,6.16
35,F,I,-5,1,1,25,0,0,7,0,0,0,0,32,5.5,4,,100,31.2,3.78,1.44
35,F,I,-4,0,0,10,0,22,0,0,0,0,0,32,24.05,13,,81.12,74.29,12.25,84.62
35,F,I,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,92.95,8.84,16.72
35,F,I,-4,1,0,30,0,2,0,0,0,0,0,32,4.05,4,,89.19,71.55,3.94,13.25
35,F,I,-4,1,1,22,0,0,10,0,0,0,0,32,12.35,4,,100,46.81,3.69,3.66
35,F,I,-3,0,0,32,0,0,0,0,0,0,0,32,28.05,16,,100,97.36,16,109.97
35,F,I,-3,0,1,1,0,0,31,0,0,0,0,32,64.35,16,,100,94.53,9.69,19.84
35,F,I,-3,1,0,32,0,0,0,0,0,0,0,32,8.05,5,,100,90.72,5,29.12
35,F,I,-3,1,1,32,0,0,0,0,0,0,0,32,32.38,5,,100,93.5,5,7.69
35,F,I,-2,0,0,22,10,0,0,0,0,0,0,32,36.05,19,28.95,100,97.8,18.06,130.69
35,F,I,-2,0,1,1,0,0,31,0,0,0,0,32,76.3,19,,100,94.54,9.78,20.12
35,F,I,-2,1,0,32,0,0,0,0,0,0,0,32,8.05,6,,100,91,6,30
35,F,I,-2,1,1,31,0,0,1,0,0,0,0,32,48.4,6,,100,93.94,5.97,10.31
35,F,I,-1,0,0,0,32,0,0,0,0,0,0,32,,,31.3,100,97.75,17.5,123.72
35,F,I,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,9.75,20.38
35,F,I,-1,1,0,32,0,0,0,0,0,0,0,32,12.05,8,,100,93.93,8,45.94
35,F,I,-1,1,1,22,0,0,10,0,0,0,0,32,52.38,8,,100,92.95,7.53,13.5
35,F,I,0,0,0,0,32,0,0,0,0,0,0,32,,,24.05,100,97.08,13.94,94.88
35,F,I,0,0,1,0,0,0,32,0,0,0,0,32,,,,100,94.57,9.75,20.56
35,F,I,0,1,0,32,0,0,0,0,0,0,0,32,16.05,9,,100,95.35,9,61.09
35,F,I,0,1,1,18,0,0,14,0,0,0,0,32,60.4,9,,100,93.84,8.09,15.62
35,F,I,1,0,0,0,32,0,0,0,0,0,0,32,,,14.62,100,95.39,9.12,68.69
35,F,I,1,0,1,0,2,0,30,0,0,0,0,32,,,72.15,100,94.5,9.53,22.41
35,F,I,1,1,0,3,29,0,0,0,0,0,0,32,20.05,12,14.4,100,95.39,9.12,68.59
35,F,I,1,1,1,9,0,0,23,0,0,0,0,32,76.3,12,,100,94.24,9.16,21.16
35,F,I,2,0,0,0,32,0,0,0,0,0,0,32,,,12.02,100,94.29,7.31,54.75
35,F,I,2,0,1,0,4,0,28,0,0,0,0,32,,,72.47,100,94.41,9.28,21.12
35,F,I,2,1,0,0,32,0,0,0,0,0,0,32,,,12.02,100,94.29,7.31,54.75
35,F,I,2,1,1,0,4,0,28,0,0,0,0,32,,,72.47,100,94.41,9.28,21.12
35,F,I,3,0,0,0,32,0,0,0,0,0,0,32,,,10.23,100,93.1,6.81,44.81
35,F,I,3,0,1,0,6,0,26,0,0,0,0,32,,,66.7,100,94.29,9.09,19.78
35,F,I,3,1,0,0,32,0,0,0,0,0,0,32,,,10.23,100,93.1,6.81,44.81
35,F,I,3,1,1,0,6,0,26,0,0,0,0,32,,,66.7,100,94.29,9.09,19.78
35,F,I,4,0,0,0,32,0,0,0,0,0,0,32,,,8.82,100,91.84,5.12,37.34
35,F,I,4,0,1,0,9,0,23,0,0,0,0,32,,,68.35,100,94.23,8.81,18.22
35,F,I,4,1,0,0,32,0,0,0,0,0,0,32,,,8.82,100,91.84,5.12,37.34
35,F,I,4,1,1,0,9,0,23,0,0,0,0,32,,,68.35,100,94.23,8.81,18.22
35,F,I,5,0,0,0,32,0,0,0,0,0,0,32,,,7.62,100,90.43,4.88,31.34
35,F,I,5,0,1,0,10,0,22,0,0,0,0,32,,,61.15,100,94.2,8.5,16.47
35,F,I,5,1,0,0,32,0,0,0,0,0,0,32,,,7.62,100,90.43,4.88,31.34
35,F,I,5,1,1,0,10,0,22,0,0,0,0,32,,,61.15,100,94.2,8.5,16.47
35,D,F,-5,0,0,30,0,2,0,0,0,0,0,32,4.2,5,,93.1,61.23,4.94,5.38
35,D,F,-5,0,1,32,0,0,0,0,0,0,0,32,5.32,5,,100,50.86,5,0.47
35,D,F,-5,1,0,31,0,1,0,0,14,9,0,32,1.55,2,,91.49,41.18,1.97,1.12
35,D,F,-5,1,1,32,0,0,0,0,15,9,0,32,1.5,2,,100,56.07,2,0.12
35,D,F,-4,0,0,31,0,1,0,0,0,0,0,32,4.05,5,,96.54,74.12,4.97,6.81
35,D,F,-4,0,1,32,0,0,0,0,0,0,0,32,4.1,5,,100,68.72,5,0.81
35,D,F,-4,1,0,32,0,0,0,0,14,9,0,32,1.55,2,,100,61.15,2,2.16
35,D,F,-4,1,1,32,0,0,0,0,15,9,0,32,1.5,2,,100,67.72,2,0.25
35,D,F,-3,0,0,26,0,6,0,0,0,0,0,32,6.55,7,,87.91,60.04,6.75,9.28
35,D,F,-3,0,1,32,0,0,0,0,0,0,0,32,7.85,7,,100,57.11,7,1.16
35,D,F,-3,1,0,32,0,0,0,0,14,9,0,32,1.55,2,,100,61.15,2,2.16
35,D,F,-3,1,1,32,0,0,0,0,15,9,0,32,1.5,2,,100,67.72,2,0.25
35,D,F,-2,0,0,26,0,6,0,0,0,0,0,32,8,8,,89.48,66.88,7.78,13.56
35,D,F,-2,0,1,32,0,0,0,0,0,0,0,32,7.88,8,,100,62.98,8,1.38
35,D,F,-2,1,0,31,0,1,0,0,0,0,0,32,2.75,3,,94.45,59.87,2.97,3.16
35,D,F,-2,1,1,32,0,0,0,0,0,0,0,32,2.85,3,,100,55.82,3,0.31
35,D,F,-1,0,0,22,0,10,0,0,0,0,0,32,9.4,10,,86.82,60.47,9.5,17.78
35,D,F,-1,0,1,32,0,0,0,0,0,0,0,32,10.42,10,,100,56.35,10,1.62
35,D,F,-1,1,0,31,0,1,0,0,0,0,0,32,2.75,3,,94.45,59.87,2.97,3.16
35,D,F,-1,1,1,32,0,0,0,0,0,0,0,32,2.85,3,,100,55.82,3,0.31
35,D,F,0,0,0,20,0,12,0,0,0,0,0,32,12.48,12,,87.29,63.12,11.5,25.59
35,D,F,0,0,1,32,0,0,0,0,0,0,0,32,13.02,12,,100,61.95,12,2.06
35,D,F,0,1,0,32,0,0,0,0,0,0,0,32,2.85,4,,100,77.22,4,4.59
35,D,F,0,1,1,32,0,0,0,0,0,0,0,32,3.47,4,,100,59.61,4,0.47
35,D,F,1,0,0,13,0,19,0,0,0,0,0,32,13.7,15,,81.86,49.13,13.81,19.72
35,D,F,1,0,1,32,0,0,0,0,0,0,0,32,16.7,15,,100,60.56,15,2.75
35,D,F,1,1,0,31,0,1,0,0,0,0,0,32,4,5,,96.11,68.34,4.97,4.22
35,D,F,1,1,1,32,0,0,0,0,0,0,0,32,4.07,5,,100,70.31,5,0.88
35,D,F,2,0,0,30,0,2,0,0,0,0,0,32,12.55,20,,97.36,88.99,19.91,48.94
35,D,F,2,0,1,32,0,0,0,0,0,0,0,32,22.9,20,,100,58.47,20,4.66
35,D,F,2,1,0,31,0,1,0,0,0,0,0,32,5.15,7,,96.93,72.6,6.94,7.69
35,D,F,2,1,1,32,0,0,0,0,0,0,0,32,6.75,7,,100,57.82,7,1.06
35,D,F,3,0,0,15,17,0,0,0,0,0,0,32,18.8,29,14.05,100,95.4,25.78,69.31
35,D,F,3,0,1,32,0,0,0,0,0,0,0,32,29.28,29,,100,64.77,29,9.47
35,D,F,3,1,0,32,0,0,0,0,0,0,0,32,6.3,9,,100,87.12,9,20.16
35,D,F,3,1,1,32,0,0,0,0,0,0,0,32,7.95,9,,100,72.75,9,2.59
35,D,F,4,0,0,0,32,0,0,0,0,0,0,32,,,13.08,100,94.84,22.84,61.22
35,D,F,4,0,1,31,1,0,0,0,0,0,0,32,39.3,45,27.7,100,85.64,44.97,18.03
35,D,F,4,1,0,32,0,0,0,0,0,0,0,32,8.8,14,,100,91.44,14,36.06
35,D,F,4,1,1,32,0,0,0,0,0,0,0,32,11.5,14,,100,87.56,14,4.88
35,D,F,5,0,0,0,32,0,0,0,0,0,0,32,,,11.32,100,93.91,18.97,51.28
35,D,F,5,0,1,21,9,0,2,0,0,0,0,32,70.15,88,53.15,100,95.47,78.66,27.38
35,D,F,5,1,0,0,32,0,0,0,0,0,0,32,,,11.27,100,93.9,18.84,51.28
35,D,F,5,1,1,32,0,0,0,0,0,0,0,32,22.1,28,,100,94.3,28,11.38
35,D,D,-5,0,0,32,0,0,0,0,0,0,0,32,4.05,7,,100,76.71,7,5.03
35,D,D,-5,0,1,32,0,0,0,0,0,0,0,32,4.1,7,,100,63.57,7,0.59
35,D,D,-5,1,0,32,0,0,0,0,0,0,0,32,1.55,3,,100,52.3,3,0.78
35,D,D,-5,1,1,32,0,0,0,0,0,0,0,32,1.55,3,,100,59.9,3,0.19
35,D,D,-4,0,0,29,0,3,0,0,0,0,0,32,5.5,9,,92.77,57.25,8.88,6.28
35,D,D,-4,0,1,32,0,0,0,0,0,0,0,32,6.6,9,,100,60.46,9,0.69
35,D,D,-4,1,0,32,0,0,0,0,0,0,0,32,1.55,3,,100,52.3,3,0.78
35,D,D,-4,1,1,32,0,0,0,0,0,0,0,32,1.55,3,,100,59.9,3,0.19
35,D,D,-3,0,0,30,0,2,0,0,0,0,0,32,7.9,11,,95.91,69.11,10.91,10.84
35,D,D,-3,0,1,32,0,0,0,0,0,0,0,32,7.88,11,,100,62.03,11,1.12
35,D,D,-3,1,0,32,0,0,0,0,0,0,0,32,2.17,4,,100,63.24,4,1.91
35,D,D,-3,1,1,32,0,0,0,0,0,0,0,32,1.55,4,,100,65.87,4,0.31
35,D,D,-2,0,0,29,0,3,0,0,0,0,0,32,9.4,13,,95.01,63.73,12.81,9.09
35,D,D,-2,0,1,32,0,0,0,0,0,0,0,32,9.2,13,,100,58.34,13,1.28
35,D,D,-2,1,0,32,0,0,0,0,0,0,0,32,1.55,4,,100,62.58,4,1.88
35,D,D,-2,1,1,32,0,0,0,0,0,0,0,32,1.55,4,,100,69.87,4,0.28
35,D,D,-1,0,0,14,0,18,0,0,0,0,0,32,12.22,16,,79.81,40.69,15.12,10.69
35,D,D,-1,0,1,32,0,0,0,0,0,0,0,32,11.68,16,,100,62.67,16,1.94
35,D,D,-1,1,0,32,0,0,0,0,0,0,0,32,2.75,5,,100,74.53,5,2.5
35,D,D,-1,1,1,32,0,0,0,0,0,0,0,32,2.8,5,,100,67.95,5,0.41
35,D,D,0,0,0,26,0,6,0,0,0,0,0,32,11.45,20,,92.49,76.7,19.78,35.03
35,D,D,0,0,1,32,0,0,0,0,0,0,0,32,14.2,20,,100,65.01,20,3.53
35,D,D,0,1,0,32,0,0,0,0,0,0,0,32,2.7,6,,100,75.99,6,4.84
35,D,D,0,1,1,32,0,0,0,0,0,0,0,32,2.8,6,,100,77.65,6,0.44
35,D,D,1,0,0,32,0,0,0,0,0,0,0,32,15.05,25,,100,95.1,25,65.59
35,D,D,1,0,1,32,0,0,0,0,0,0,0,32,17.3,25,,100,72.84,25,7.25
35,D,D,1,1,0,32,0,0,0,0,0,0,0,32,3.8,8,,100,82.67,8,14.47
35,D,D,1,1,1,32,0,0,0,0,0,0,0,32,4.68,8,,100,75.86,8,1.44
35,D,D,2,0,0,11,21,0,0,0,0,0,0,32,21.3,34,14.5,100,95.74,28.62,74.78
35,D,D,2,0,1,32,0,0,0,0,0,0,0,32,21.5,34,,100,92.19,34,11.28
35,D,D,2,1,0,32,0,0,0,0,0,0,0,32,6.3,11,,100,88.5,11,26.03
35,D,D,2,1,1,32,0,0,0,0,0,0,0,32,6.5,11,,100,88.99,11,3.28
35,D,D,3,0,0,0,32,0,0,0,0,0,0,32,,,13.32,100,94.93,24,62.22
35,D,D,3,0,1,31,1,0,0,0,0,0,0,32,30.2,48,26.95,100,94.75,47.88,15.47
35,D,D,3,1,0,32,0,0,0,0,0,0,0,32,8.8,15,,100,91.7,15,37.28
35,D,D,3,1,1,32,0,0,0,0,0,0,0,32,8.95,15,,100,92.48,15,4.28
35,D,D,4,0,0,0,32,0,0,0,0,0,0,32,,,11.32,100,93.97,20.06,51.75
35,D,D,4,0,1,28,4,0,0,0,0,0,0,32,47.72,75,35.03,100,95.69,72.31,22.62
35,D,D,4,1,0,14,18,0,0,0,0,0,0,32,13.8,23,9.88,100,93.74,19.53,49.75
35,D,D,4,1,1,32,0,0,0,0,0,0,0,32,13.98,23,,100,93.7,23,7.22
35,D,D,5,0,0,0,32,0,0,0,0,0,0,32,,,9.72,100,92.79,16.94,42.81
35,D,D,5,0,1,0,15,0,17,0,0,0,0,32,,,52.25,100,95.85,110.34,28.22
35,D,D,5,1,0,0,32,0,0,0,0,0,0,32,,,9.72,100,92.79,16.94,42.81
35,D,D,5,1,1,30,2,0,0,0,0,0,0,32,28.95,46,24.1,100,95.1,45.53,14.91
35,D,C,-5,0,0,32,0,0,0,0,0,0,0,32,6.7,12,,99.98,65.75,12,24.19
35,D,C,-5,0,1,32,0,0,0,0,0,0,0,32,6.68,12,,100,62.55,12,2.69
35,D,C,-5,1,0,32,0,0,0,0,0,0,0,32,1.5,4,,100,55.52,4,2.72
35,D,C,-5,1,1,32,0,0,0,0,0,0,0,32,1.5,4,,100,60.24,4,0.16
35,D,C,-4,0,0,32,0,0,0,0,0,0,0,32,8.05,14,,99.65,60.4,14,14.06
35,D,C,-4,0,1,32,0,0,0,0,0,0,0,32,7.9,14,,100,68.45,14,2.59
35,D,C,-4,1,0,32,0,0,0,0,0,0,0,32,2.75,5,,100,72.93,5,5.72
35,D,C,-4,1,1,32,0,0,0,0,0,0,0,32,2.8,5,,100,67.55,5,0.66
35,D,C,-3,0,0,32,0,0,0,0,0,0,0,32,10.5,17,,99.97,79.33,17,71.53
35,D,C,-3,0,1,32,0,0,0,0,0,0,0,32,10.45,17,,100,68.9,17,6.44
35,D,C,-3,1,0,32,0,0,0,0,0,0,0,32,2.75,5,,100,72.24,5,7.22
35,D,C,-3,1,1,32,0,0,0,0,0,0,0,32,2.8,5,,100,68.35,5,0.66
35,D,C,-2,0,0,25,7,0,0,0,0,0,0,32,11.3,20,11.05,100,93.41,19.62,126.88
35,D,C,-2,0,1,32,0,0,0,0,0,0,0,32,11.7,20,,100,74.75,20,9.72
35,D,C,-2,1,0,32,0,0,0,0,0,0,0,32,3.82,7,,100,80.64,7,20.91
35,D,C,-2,1,1,32,0,0,0,0,0,0,0,32,4.05,7,,100,74.76,7,1.25
35,D,C,-1,0,0,15,17,0,0,0,0,0,0,32,15.05,25,9.6,100,93.93,20.69,132.44
35,D,C,-1,0,1,32,0,0,0,0,0,0,0,32,15.3,25,,100,88.46,25,19.16
35,D,C,-1,1,0,32,0,0,0,0,0,0,0,32,3.8,8,,100,80.74,8,37.78
35,D,C,-1,1,1,32,0,0,0,0,0,0,0,32,4,8,,100,84.52,8,4.5
35,D,C,0,0,0,0,32,0,0,0,0,0,0,32,,,9.55,100,92.64,17.31,106.72
35,D,C,0,0,1,32,0,0,0,0,0,0,0,32,18.95,31,,100,94.58,31,26.03
35,D,C,0,1,0,32,0,0,0,0,0,0,0,32,5.05,10,,100,85.44,10,52.59
35,D,C,0,1,1,32,0,0,0,0,0,0,0,32,5.2,10,,100,88.53,10,6.84
35,D,C,1,0,0,0,32,0,0,0,0,0,0,32,,,6.52,100,88.59,11.31,77.16
35,D,C,1,0,1,28,4,0,0,0,0,0,0,32,23.95,40,18.38,100,95.21,38.56,32.66
35,D,C,1,1,0,11,21,0,0,0,0,0,0,32,7.55,13,5.1,100,88.13,10.88,74.12
35,D,C,1,1,1,32,0,0,0,0,0,0,0,32,7.7,13,,100,91.19,13,10.91
35,D,C,2,0,0,0,32,0,0,0,0,0,0,32,,,5.48,100,86.22,9.62,61.75
35,D,C,2,0,1,21,11,0,0,0,0,0,0,32,32.7,54,23.5,100,95.21,47.41,36.16
35,D,C,2,1,0,0,32,0,0,0,0,0,0,32,,,5.48,100,86.22,9.62,61.75
35,D,C,2,1,1,32,0,0,0,0,0,0,0,32,10.2,17,,100,93.13,17,14.69
35,D,C,3,0,0,0,32,0,0,0,0,0,0,32,,,4.57,100,83.49,8,50.28
35,D,C,3,0,1,17,15,0,0,0,0,0,0,32,46.45,76,20.7,100,94.93,56.91,36.19
35,D,C,3,1,0,0,32,0,0,0,0,0,0,32,,,4.57,100,83.49,8,50.28
35,D,C,3,1,1,28,4,0,0,0,0,0,0,32,13.95,24,11.6,100,93.71,23.44,19.5
35,D,C,4,0,0,0,32,0,0,0,0,0,0,32,,,3.88,100,80.59,7.31,41.81
35,D,C,4,0,1,8,24,0,0,0,0,0,0,32,73.95,120,25.05,100,93.73,66.66,33.69
35,D,C,4,1,0,0,32,0,0,0,0,0,0,32,,,3.88,100,80.59,7.31,41.81
35,D,C,4,1,1,21,11,0,0,0,0,0,0,32,22.7,37,12.35,100,94.53,32.25,24.41
35,D,C,5,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.05,6.12,35.34
35,D,C,5,0,1,0,26,0,6,0,0,0,0,32,,,24.82,100,92.46,65.06,28.91
35,D,C,5,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.05,6.12,35.34
35,D,C,5,1,1,11,21,0,0,0,0,0,0,32,45.2,73,17.55,100,94.17,48.06,27.53
35,D,BC,-5,0,0,28,0,4,0,0,0,0,0,32,20.6,33,,95.76,79.34,32.88,178.78
35,D,BC,-5,0,1,32,0,0,0,0,0,0,0,32,20.42,33,,100,73.69,33,16.47
35,D,BC,-5,1,0,32,0,0,0,0,0,0,0,32,5.15,10,,100,85.49,10,27.84
35,D,BC,-5,1,1,32,0,0,0,0,0,0,0,32,5.32,10,,100,77.74,10,4.03
35,D,BC,-4,0,0,22,10,0,0,0,0,0,0,32,23.8,39,20.75,100,96.74,37.56,263.47
35,D,BC,-4,0,1,32,0,0,0,0,0,0,0,32,24.15,39,,100,80.25,39,27.69
35,D,BC,-4,1,0,32,0,0,0,0,0,0,0,32,6.3,12,,100,88.14,12,63.09
35,D,BC,-4,1,1,32,0,0,0,0,0,0,0,32,6.5,12,,100,88.41,12,8.12
35,D,BC,-3,0,0,0,32,0,0,0,0,0,0,32,,,19.3,100,96.36,33.69,225.53
35,D,BC,-3,0,1,32,0,0,0,0,0,0,0,32,28.95,47,,100,93.49,47,39.31
35,D,BC,-3,1,0,32,0,0,0,0,0,0,0,32,8.8,15,,100,91.51,15,96.84
35,D,BC,-3,1,1,32,0,0,0,0,0,0,0,32,9,15,,100,91.2,15,10.47
35,D,BC,-2,0,0,0,32,0,0,0,0,0,0,32,,,13.8,100,94.89,24.44,157.81
35,D,BC,-2,0,1,31,1,0,0,0,0,0,0,32,35.2,57,27.5,100,95.37,56.59,48.19
35,D,BC,-2,1,0,24,8,0,0,0,0,0,0,32,10.05,18,9.28,100,92.44,17.5,109.16
35,D,BC,-2,1,1,32,0,0,0,0,0,0,0,32,10.2,18,,100,93.14,18,13.09
35,D,BC,-1,0,0,0,32,0,0,0,0,0,0,32,,,10.3,100,93.12,18.38,116.34
35,D,BC,-1,0,1,27,5,0,0,0,0,0,0,32,43.95,71,32.15,100,95.88,68.03,52.62
35,D,BC,-1,1,0,15,17,0,0,0,0,0,0,32,12.55,22,8.3,100,92.73,17.81,109.78
35,D,BC,-1,1,1,32,0,0,0,0,0,0,0,32,12.7,22,,100,93.46,22,17.41
35,D,BC,0,0,0,0,32,0,0,0,0,0,0,32,,,8.3,100,91.29,14.88,89.41
35,D,BC,0,0,1,20,12,0,0,0,0,0,0,32,55.2,89,32.55,100,95.72,76.81,52.44
35,D,BC,0,1,0,0,32,0,0,0,0,0,0,32,,,8.3,100,91.29,14.88,89.41
35,D,BC,0,1,1,32,0,0,0,0,0,0,0,32,16.45,28,,100,94.74,28,21.62
35,D,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,9.94,64.22
35,D,BC,1,0,1,12,20,0,0,0,0,0,0,32,71.47,115,31.65,100,94.86,80.38,48.47
35,D,BC,1,1,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,9.94,64.22
35,D,BC,1,1,1,27,5,0,0,0,0,0,0,32,21.45,36,14.2,100,94.72,34.19,28.38
35,D,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,4.7,100,83.91,8.19,51.75
35,D,BC,2,0,1,0,25,0,7,0,0,0,0,32,,,32.85,100,94.05,82.44,41.94
35,D,BC,2,1,0,0,32,0,0,0,0,0,0,32,,,4.7,100,83.91,8.19,51.75
35,D,BC,2,1,1,21,11,0,0,0,0,0,0,32,28.95,48,18.35,100,94.89,42.06,30.53
35,D,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,7.56,42.81
35,D,BC,3,0,1,0,26,0,6,0,0,0,0,32,,,28.58,100,93.26,72.62,34.97
35,D,BC,3,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,7.56,42.81
35,D,BC,3,1,1,16,16,0,0,0,0,0,0,32,41.45,68,17.9,100,94.57,49.75,31.06
35,D,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.05,6.19,35.34
35,D,BC,4,0,1,0,26,0,6,0,0,0,0,32,,,24.82,100,92.46,65.12,28.91
35,D,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.05,6.19,35.34
35,D,BC,4,1,1,7,25,0,0,0,0,0,0,32,66.45,107,24.25,100,93.36,57.78,28.62
35,D,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,2.88,100,74.86,5.69,29.34
35,D,BC,5,0,1,0,26,0,6,0,0,0,0,32,,,17.95,100,91.63,58.62,24.03
35,D,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,2.88,100,74.86,5.69,29.34
35,D,BC,5,1,1,0,26,0,6,0,0,0,0,32,,,17.95,100,91.63,58.62,24.03
35,D,BS,-5,0,0,17,0,15,0,0,0,0,0,32,25.05,42,,90.61,76.65,40.91,156.62
35,D,BS,-5,0,1,32,0,0,0,0,0,0,0,32,25.4,42,,100,73.82,42,14.72
35,D,BS,-5,1,0,32,0,0,0,0,0,0,0,32,7.85,13,,100,83.09,13,26.5
35,D,BS,-5,1,1,32,0,0,0,0,0,0,0,32,7.88,13,,100,74.28,13,3.97
35,D,BS,-4,0,0,22,10,0,0,0,0,0,0,32,30.05,50,25.35,100,97.39,47.62,220.94
35,D,BS,-4,0,1,32,0,0,0,0,0,0,0,32,30.4,50,,100,81.25,50,23.56
35,D,BS,-4,1,0,32,0,0,0,0,0,0,0,32,8.8,16,,100,91.51,16,60.81
35,D,BS,-4,1,1,32,0,0,0,0,0,0,0,32,9.15,16,,100,80.28,16,6.19
35,D,BS,-3,0,0,0,32,0,0,0,0,0,0,32,,,23.55,100,97.02,41.06,185.75
35,D,BS,-3,0,1,32,0,0,0,0,0,0,0,32,36.42,60,,100,94.05,60,33.25
35,D,BS,-3,1,0,32,0,0,0,0,0,0,0,32,11.3,19,,100,93.39,19,84.56
35,D,BS,-3,1,1,32,0,0,0,0,0,0,0,32,11.45,19,,100,92.54,19,10.12
35,D,BS,-2,0,0,0,32,0,0,0,0,0,0,32,,,16.8,100,95.79,29.19,129.66
35,D,BS,-2,0,1,31,1,0,0,0,0,0,0,32,45.15,73,34.55,100,95.86,72.47,40.06
35,D,BS,-2,1,0,22,10,0,0,0,0,0,0,32,13.8,23,11.35,100,94.31,21.94,98
35,D,BS,-2,1,1,32,0,0,0,0,0,0,0,32,13.9,23,,100,93.53,23,12.88
35,D,BS,-1,0,0,0,32,0,0,0,0,0,0,32,,,12.55,100,94.37,22.06,95.88
35,D,BS,-1,0,1,25,7,0,0,0,0,0,0,32,55.2,90,42.25,100,96.1,85.38,43.94
35,D,BS,-1,1,0,11,21,0,0,0,0,0,0,32,16.3,28,11.6,100,94.25,21.94,93.75
35,D,BS,-1,1,1,32,0,0,0,0,0,0,0,32,16.4,28,,100,94.54,28,14.34
35,D,BS,0,0,0,0,32,0,0,0,0,0,0,32,,,9.8,100,92.82,17.75,73.88
35,D,BS,0,0,1,21,11,0,0,0,0,0,0,32,70.2,114,40.4,100,95.85,97.75,43.44
35,D,BS,0,1,0,0,32,0,0,0,0,0,0,32,,,9.8,100,92.82,17.75,73.88
35,D,BS,0,1,1,31,1,0,0,0,0,0,0,32,21.4,35,19.75,100,94.95,34.91,19.38
35,D,BS,1,0,0,0,32,0,0,0,0,0,0,32,,,6.72,100,88.97,12,53.28
35,D,BS,1,0,1,0,19,0,13,0,0,0,0,32,,,37.8,100,95.07,99.12,40.38
35,D,BS,1,1,0,0,32,0,0,0,0,0,0,32,,,6.72,100,88.97,12,53.28
35,D,BS,1,1,1,27,5,0,0,0,0,0,0,32,27.7,46,20.1,100,95.24,44,24.59
35,D,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,9.94,42.81
35,D,BS,2,0,1,0,22,0,10,0,0,0,0,32,,,34.58,100,94.57,90.12,33.75
35,D,BS,2,1,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,9.94,42.81
35,D,BS,2,1,1,21,11,0,0,0,0,0,0,32,37.65,61,24.45,100,95.32,52.47,26.16
35,D,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,8.38,35.34
35,D,BS,3,0,1,0,24,0,8,0,0,0,0,32,,,32.2,100,93.93,80.69,28.53
35,D,BS,3,1,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,8.38,35.34
35,D,BS,3,1,1,13,19,0,0,0,0,0,0,32,53.95,87,23.35,100,94.85,62.03,26.06
35,D,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,7.56,28.88
35,D,BS,4,0,1,0,26,0,6,0,0,0,0,32,,,27.42,100,93.26,72.75,23.53
35,D,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,7.56,28.88
35,D,BS,4,1,1,6,26,0,0,0,0,0,0,32,83.98,136,27.42,100,93.44,71.25,23.5
35,D,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.69,6.56,24.41
35,D,BS,5,0,1,0,26,0,6,0,0,0,0,32,,,23.3,100,92.58,66.25,19.91
35,D,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.69,6.56,24.41
35,D,BS,5,1,1,0,26,0,6,0,0,0,0,32,,,23.3,100,92.58,66.25,19.91
35,D,Cap,-5,0,0,15,17,0,0,0,0,0,0,32,38.8,64,24.4,100,97.72,53.88,370.16
35,D,Cap,-5,0,1,32,0,0,0,0,0,0,0,32,39.1,64,,100,74.81,64,37.94
35,D,Cap,-5,1,0,32,0,0,0,0,0,0,0,32,11.48,20,,100,90.48,20,101.81
35,D,Cap,-5,1,1,32,0,0,0,0,0,0,0,32,11.6,20,,100,74,20,9.31
35,D,Cap,-4,0,0,0,32,0,0,0,0,0,0,32,,,17.55,100,95.99,30.81,203.75
35,D,Cap,-4,0,1,31,1,0,0,0,0,0,0,32,46.55,76,40.4,100,87.58,75.69,61.59
35,D,Cap,-4,1,0,22,10,0,0,0,0,0,0,32,13.8,24,11.95,100,94.39,22.88,149.5
35,D,Cap,-4,1,1,32,0,0,0,0,0,0,0,32,14.1,24,,100,83.65,24,16.06
35,D,Cap,-3,0,0,0,32,0,0,0,0,0,0,32,,,11.3,100,93.79,20.31,128.66
35,D,Cap,-3,0,1,24,8,0,0,0,0,0,0,32,56.4,92,43.32,100,94.7,85.75,63.91
35,D,Cap,-3,1,0,0,32,0,0,0,0,0,0,32,,,11.3,100,93.79,20.31,128.66
35,D,Cap,-3,1,1,32,0,0,0,0,0,0,0,32,17.7,29,,100,92.8,29,23.69
35,D,Cap,-2,0,0,0,32,0,0,0,0,0,0,32,,,8.3,100,91.44,15.06,90.19
35,D,Cap,-2,0,1,20,12,0,0,0,0,0,0,32,68.9,112,33.08,100,95.7,91.5,58.12
35,D,Cap,-2,1,0,0,32,0,0,0,0,0,0,32,,,8.3,100,91.44,15.06,90.19
35,D,Cap,-2,1,1,31,1,0,0,0,0,0,0,32,21.4,35,18.25,100,94.59,34.84,28.06
35,D,Cap,-1,0,0,0,32,0,0,0,0,0,0,32,,,6.3,100,88.65,11.62,66.72
35,D,Cap,-1,0,1,12,20,0,0,0,0,0,0,32,85.18,138,37.85,100,94.97,95.12,49.88
35,D,Cap,-1,1,0,0,32,0,0,0,0,0,0,32,,,6.3,100,88.65,11.62,66.72
35,D,Cap,-1,1,1,24,8,0,0,0,0,0,0,32,26.4,43,22,100,95.24,40.75,30.97
35,D,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,5.12,100,85.66,9.25,51.41
35,D,Cap,0,0,1,0,22,0,10,0,0,0,0,32,,,32.3,100,94.37,86.94,40.62
35,D,Cap,0,1,0,0,32,0,0,0,0,0,0,32,,,5.12,100,85.66,9.25,51.41
35,D,Cap,0,1,1,21,11,0,0,0,0,0,0,32,32.65,54,17.8,100,95.25,46.56,30.34
35,D,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.39,6.75,36.81
35,D,Cap,1,0,1,0,26,0,6,0,0,0,0,32,,,24.92,100,92.74,67.62,30.09
35,D,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.39,6.75,36.81
35,D,Cap,1,1,1,12,20,0,0,0,0,0,0,32,42.7,70,17.5,100,94.22,48.44,28.12
35,D,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.57,5.69,29.88
35,D,Cap,2,0,1,0,26,0,6,0,0,0,0,32,,,20.45,100,91.69,59.06,24.47
35,D,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.57,5.69,29.88
35,D,Cap,2,1,1,7,25,0,0,0,0,0,0,32,57.7,94,18.6,100,92.87,49.25,24.22
35,D,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,2.5,100,71.87,5.19,24.41
35,D,Cap,3,0,1,0,26,0,6,0,0,0,0,32,,,17.73,100,90.81,53.62,20.03
35,D,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,2.5,100,71.87,5.19,24.41
35,D,Cap,3,1,1,6,26,0,0,0,0,0,0,32,82.68,134,17.73,100,91.08,51.75,20
35,D,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,2.33,100,69.84,4.88,20.41
35,D,Cap,4,0,1,0,26,0,6,0,0,0,0,32,,,15.38,100,90.12,49.88,16.78
35,D,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,2.33,100,69.84,4.88,20.41
35,D,Cap,4,1,1,0,26,0,6,0,0,0,0,32,,,15.38,100,90.12,49.88,16.78
35,D,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,2.15,100,66.48,4.69,16.94
35,D,Cap,5,0,1,0,26,0,6,0,0,0,0,32,,,10.92,100,89.04,45.12,13.97
35,D,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,2.15,100,66.48,4.69,16.94
35,D,Cap,5,1,1,0,26,0,6,0,0,0,0,32,,,10.92,100,89.04,45.12,13.97
35,D,T,-5,0,0,0,32,0,0,0,0,0,0,32,,,17.8,100,96.05,31,275.16
35,D,T,-5,0,1,29,3,0,0,0,0,0,0,32,60.3,98,54.3,100,80.14,96.62,96.72
35,D,T,-5,1,0,16,16,0,0,0,0,0,0,32,17.55,30,13.02,100,95.29,26.69,235
35,D,T,-5,1,1,32,0,0,0,0,0,0,0,32,17.85,30,,100,76.05,30,21.81
35,D,T,-4,0,0,0,32,0,0,0,0,0,0,32,,,9.55,100,92.48,17,139.81
35,D,T,-4,0,1,20,12,0,0,0,0,0,0,32,71.4,116,39.45,100,90.13,98,85.03
35,D,T,-4,1,0,0,32,0,0,0,0,0,0,32,,,9.55,100,92.48,17,139.81
35,D,T,-4,1,1,31,1,0,0,0,0,0,0,32,21.5,36,19.8,100,87.46,35.88,37.44
35,D,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,6.3,100,88.64,11.62,88.19
35,D,T,-3,0,1,12,20,0,0,0,0,0,0,32,86.45,140,37.65,100,93.21,95.31,66.88
35,D,T,-3,1,0,0,32,0,0,0,0,0,0,32,,,6.3,100,88.64,11.62,88.19
35,D,T,-3,1,1,25,7,0,0,0,0,0,0,32,26.4,43,19.9,100,93.85,40.91,40.53
35,D,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,4.72,100,84.47,8.81,61.78
35,D,T,-2,0,1,0,24,0,8,0,0,0,0,32,,,32.65,100,94.05,82.44,49.66
35,D,T,-2,1,0,0,32,0,0,0,0,0,0,32,,,4.72,100,84.47,8.81,61.78
35,D,T,-2,1,1,20,12,0,0,0,0,0,0,32,32.65,53,17.42,100,95.1,44.62,37.5
35,D,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,3.72,100,80.25,7,45.94
35,D,T,-1,0,1,0,26,0,6,0,0,0,0,32,,,25.3,100,93.02,69.94,37.53
35,D,T,-1,1,0,0,32,0,0,0,0,0,0,32,,,3.72,100,80.25,7,45.94
35,D,T,-1,1,1,15,17,0,0,0,0,0,0,32,40.15,65,17.45,100,94.58,46.97,33.56
35,D,T,0,0,0,0,32,0,0,0,0,0,0,32,,,3.08,100,75.85,5.69,35.09
35,D,T,0,0,1,0,26,0,6,0,0,0,0,32,,,21.22,100,91.88,60.5,28.72
35,D,T,0,1,0,0,32,0,0,0,0,0,0,32,,,3.08,100,75.85,5.69,35.09
35,D,T,0,1,1,9,23,0,0,0,0,0,0,32,50.15,82,18.1,100,93.4,47.75,28
35,D,T,1,0,0,0,32,0,0,0,0,0,0,32,,,2.15,100,67.64,4.81,25.41
35,D,T,1,0,1,0,26,0,6,0,0,0,0,32,,,13.3,100,89.96,49.12,20.84
35,D,T,1,1,0,0,32,0,0,0,0,0,0,32,,,2.15,100,67.64,4.81,25.41
35,D,T,1,1,1,6,26,0,0,0,0,0,0,32,66.4,107,13.3,100,90.85,42.19,20.78
35,D,T,2,0,0,0,32,0,0,0,0,0,0,32,,,2.02,100,65.36,4.56,20.41
35,D,T,2,0,1,0,26,0,6,0,0,0,0,32,,,10.85,100,88.86,44.31,16.78
35,D,T,2,1,0,0,32,0,0,0,0,0,0,32,,,2.02,100,65.36,4.56,20.41
35,D,T,2,1,1,6,26,0,0,0,0,0,0,32,88.93,143,10.85,100,88.88,44.12,16.78
35,D,T,3,0,0,0,32,0,0,0,0,0,0,32,,,1.9,100,62.74,4.06,16.94
35,D,T,3,0,1,0,26,0,6,0,0,0,0,32,,,10.48,100,88.25,42.06,13.97
35,D,T,3,1,0,0,32,0,0,0,0,0,0,32,,,1.9,100,62.74,4.06,16.94
35,D,T,3,1,1,0,26,0,6,0,0,0,0,32,,,10.48,100,88.25,42.06,13.97
35,D,T,4,0,0,0,32,0,0,0,0,0,0,32,,,1.88,100,61.14,4.06,13.94
35,D,T,4,0,1,0,26,0,6,0,0,0,0,32,,,8.12,100,87.57,39.75,11.53
35,D,T,4,1,0,0,32,0,0,0,0,0,0,32,,,1.88,100,61.14,4.06,13.94
35,D,T,4,1,1,0,26,0,6,0,0,0,0,32,,,8.12,100,87.57,39.75,11.53
35,D,T,5,0,0,0,32,0,0,0,0,0,0,32,,,1.72,100,59.56,3.81,11.94
35,D,T,5,0,1,0,26,0,6,0,0,0,0,32,,,6.9,100,87.1,38.31,9.91
35,D,T,5,1,0,0,32,0,0,0,0,0,0,32,,,1.72,100,59.56,3.81,11.94
35,D,T,5,1,1,0,26,0,6,0,0,0,0,32,,,6.9,100,87.1,38.31,9.91
35,D,I,-5,0,0,32,0,0,0,0,0,0,0,32,3.95,7,,100,81.12,7,4.44
35,D,I,-5,0,1,32,0,0,0,0,0,0,0,32,4.05,7,,100,73.97,7,0.56
35,D,I,-5,1,0,32,0,0,0,0,0,0,0,32,1.52,3,,100,47.19,3,0.75
35,D,I,-5,1,1,32,0,0,0,0,0,0,0,32,1.5,3,,100,64.52,3,0.03
35,D,I,-4,0,0,32,0,0,0,0,0,0,0,32,5.05,9,,100,85.45,9,11.97
35,D,I,-4,0,1,32,0,0,0,0,0,0,0,32,5.4,9,,100,72.25,9,1.34
35,D,I,-4,1,0,32,0,0,0,0,0,0,0,32,1.52,3,,100,47.19,3,0.75
35,D,I,-4,1,1,32,0,0,0,0,0,0,0,32,1.5,3,,100,64.52,3,0.03
35,D,I,-3,0,0,32,0,0,0,0,0,0,0,32,6.3,11,,100,88.22,11,19.62
35,D,I,-3,0,1,32,0,0,0,0,0,0,0,32,6.5,11,,100,88.22,11,2.84
35,D,I,-3,1,0,32,0,0,0,0,0,0,0,32,1.45,4,,100,54.69,4,2.16
35,D,I,-3,1,1,32,0,0,0,0,0,0,0,32,1.45,4,,100,72.73,4,0.09
35,D,I,-2,0,0,32,0,0,0,0,0,0,0,32,7.55,13,,100,90.16,13,27.44
35,D,I,-2,0,1,32,0,0,0,0,0,0,0,32,7.7,13,,100,91.23,13,3.34
35,D,I,-2,1,0,32,0,0,0,0,0,0,0,32,1.45,4,,100,54.6,4,2.25
35,D,I,-2,1,1,32,0,0,0,0,0,0,0,32,1.45,4,,100,74.1,4,0.09
35,D,I,-1,0,0,32,0,0,0,0,0,0,0,32,8.8,16,,100,91.66,16,32.81
35,D,I,-1,0,1,32,0,0,0,0,0,0,0,32,8.95,16,,100,92.55,16,3.62
35,D,I,-1,1,0,32,0,0,0,0,0,0,0,32,2.55,5,,100,71.56,5,6.91
35,D,I,-1,1,1,32,0,0,0,0,0,0,0,32,2.7,5,,100,83.8,5,0.97
35,D,I,0,0,0,32,0,0,0,0,0,0,0,32,11.3,20,,100,93.48,20,42.81
35,D,I,0,0,1,32,0,0,0,0,0,0,0,32,11.45,20,,100,93.17,20,5.41
35,D,I,0,1,0,32,0,0,0,0,0,0,0,32,2.55,6,,100,72.65,6,7.41
35,D,I,0,1,1,32,0,0,0,0,0,0,0,32,2.7,6,,100,84.31,6,0.97
35,D,I,1,0,0,32,0,0,0,0,0,0,0,32,15.05,25,,100,95.05,25,64.81
35,D,I,1,0,1,32,0,0,0,0,0,0,0,32,15.2,25,,100,94.11,25,7.66
35,D,I,1,1,0,32,0,0,0,0,0,0,0,32,3.8,8,,100,81.12,8,14.38
35,D,I,1,1,1,32,0,0,0,0,0,0,0,32,3.95,8,,100,87.16,8,1.91
35,D,I,2,0,0,15,17,0,0,0,0,0,0,32,20.05,34,14.45,100,95.69,28.88,73.78
35,D,I,2,0,1,32,0,0,0,0,0,0,0,32,20.2,34,,100,94.72,34,10.69
35,D,I,2,1,0,32,0,0,0,0,0,0,0,32,6.3,11,,100,88.22,11,25.31
35,D,I,2,1,1,32,0,0,0,0,0,0,0,32,6.45,11,,100,90.35,11,3.25
35,D,I,3,0,0,0,32,0,0,0,0,0,0,32,,,13.32,100,94.93,24.41,62.22
35,D,I,3,0,1,31,1,0,0,0,0,0,0,32,28.95,48,26.95,100,95.53,47.88,15.19
35,D,I,3,1,0,32,0,0,0,0,0,0,0,32,8.8,15,,100,91.55,15,36.53
35,D,I,3,1,1,32,0,0,0,0,0,0,0,32,8.95,15,,100,92.76,15,4.03
35,D,I,4,0,0,0,32,0,0,0,0,0,0,32,,,11.32,100,93.97,20.47,51.75
35,D,I,4,0,1,28,4,0,0,0,0,0,0,32,46.45,75,35.03,100,96.08,72.34,21.84
35,D,I,4,1,0,15,17,0,0,0,0,0,0,32,13.8,23,9.85,100,93.69,19.66,49.38
35,D,I,4,1,1,32,0,0,0,0,0,0,0,32,13.95,23,,100,93.9,23,7.22
35,D,I,5,0,0,0,32,0,0,0,0,0,0,32,,,9.72,100,92.79,17.34,42.81
35,D,I,5,0,1,0,15,0,17,0,0,0,0,32,,,52.25,100,95.84,117.53,28.22
35,D,I,5,1,0,0,32,0,0,0,0,0,0,32,,,9.72,100,92.79,17.34,42.81
35,D,I,5,1,1,30,2,0,0,0,0,0,0,32,27.7,46,24.1,100,95.3,45.53,14.25
35,C,F,-5,0,0,10,0,22,0,0,3,2,0,32,5.18,5,,52.73,34.63,3.81,8.06
35,C,F,-5,0,1,17,0,0,15,0,6,6,0,32,5.05,5,,100,25.19,4.19,1.06
35,C,F,-5,1,0,30,0,2,0,0,30,24,0,32,1.2,2,,81.03,52.14,1.94,2.69
35,C,F,-5,1,1,31,0,0,1,0,30,30,0,32,1.25,2,,100,68.75,1.97,0.22
35,C,F,-4,0,0,12,0,20,0,0,1,0,0,32,9.07,6,,62.23,47.15,5.06,15.06
35,C,F,-4,0,1,19,0,0,13,0,1,1,0,32,5.15,6,,100,36.45,5.44,2.38
35,C,F,-4,1,0,32,0,0,0,0,30,24,0,32,1.23,2,,100,71.86,2,3.19
35,C,F,-4,1,1,32,0,0,0,0,30,30,0,32,1.25,2,,100,70.72,2,0.22
35,C,F,-3,0,0,17,0,15,0,0,0,0,0,32,9.1,7,,70.41,57.15,6.22,19.56
35,C,F,-3,0,1,12,0,0,20,0,0,0,0,32,7.12,7,,100,31.33,6.06,2.69
35,C,F,-3,1,0,32,0,0,0,0,30,24,0,32,1.23,2,,100,71.86,2,3.19
35,C,F,-3,1,1,32,0,0,0,0,30,30,0,32,1.25,2,,100,70.72,2,0.22
35,C,F,-2,0,0,18,0,14,0,0,0,0,0,32,9.15,8,,74.26,62.46,7.41,24.66
35,C,F,-2,0,1,15,0,0,17,0,0,0,0,32,9.65,8,,100,30.35,7.06,3.53
35,C,F,-2,1,0,23,0,9,0,0,22,18,0,32,1.2,3,,59.09,36.21,2.72,3.69
35,C,F,-2,1,1,25,0,0,7,0,22,22,0,32,1.2,3,,100,23.56,2.78,0.38
35,C,F,-1,0,0,6,0,26,0,0,0,0,0,32,9.05,10,,65.07,52.19,8.22,28.22
35,C,F,-1,0,1,9,0,0,23,0,0,0,0,32,13.15,10,,100,33.68,8.44,5.03
35,C,F,-1,1,0,23,0,9,0,0,22,18,0,32,1.2,3,,59.09,36.21,2.72,3.69
35,C,F,-1,1,1,25,0,0,7,0,22,22,0,32,1.2,3,,100,23.56,2.78,0.38
35,C,F,0,0,0,9,0,23,0,0,0,0,0,32,13.1,12,,71.68,60.83,10.66,40.12
35,C,F,0,0,1,8,0,0,24,0,0,0,0,32,19.8,12,,100,34.25,10.22,7
35,C,F,0,1,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,7.59
35,C,F,0,1,1,21,0,0,11,0,10,10,0,32,4.9,4,,100,10.51,3.66,1.06
35,C,F,1,0,0,4,0,28,0,0,0,0,0,32,17.17,15,,70.75,60.27,12.5,53.97
35,C,F,1,0,1,4,0,0,28,0,0,0,0,32,33.85,15,,100,40.08,12.41,10.81
35,C,F,1,1,0,22,0,10,0,0,3,2,0,32,9.02,5,,73.77,59.78,4.69,15.59
35,C,F,1,1,1,27,0,0,5,0,6,6,0,32,5.1,5,,100,53.54,4.84,2.69
35,C,F,2,0,0,0,0,32,0,0,0,0,0,32,,,,73.41,64.18,16.09,77.34
35,C,F,2,0,1,0,0,0,32,0,0,0,0,32,,,,100,42.59,15.56,14.47
35,C,F,2,1,0,17,0,15,0,0,0,0,0,32,9.1,7,,70.41,57.15,6.22,21.75
35,C,F,2,1,1,12,0,0,20,0,0,0,0,32,7.12,7,,100,31.33,6.06,3.12
35,C,F,3,0,0,0,2,30,0,0,0,0,0,32,,,32.5,78.99,70.63,22.53,93.56
35,C,F,3,0,1,0,0,0,32,0,0,0,0,32,,,,100,48.94,20.12,20.44
35,C,F,3,1,0,10,0,22,0,0,0,0,0,32,9.07,9,,67.89,55.48,8.03,31
35,C,F,3,1,1,15,0,0,17,0,0,0,0,32,21,9,,100,37.64,8.16,5.59
35,C,F,4,0,0,0,21,11,0,0,0,0,0,32,,,21.35,90.99,81.95,31.06,83.38
35,C,F,4,0,1,0,5,0,27,0,0,0,0,32,,,49.75,100,64.53,24.75,27.28
35,C,F,4,1,0,2,0,30,0,0,0,0,0,32,13.15,14,,67.96,55.83,11.09,41.16
35,C,F,4,1,1,4,0,0,28,0,0,0,0,32,19.77,14,,100,32.49,11.09,8.09
35,C,F,5,0,0,0,32,0,0,0,0,0,0,32,,,16.08,100,95.87,27,77.16
35,C,F,5,0,1,0,15,0,17,0,0,0,0,32,,,45,100,93.5,8,54.12
35,C,F,5,1,0,3,16,13,0,0,0,0,0,32,20.05,28,14.65,84.56,75.6,22.72,62.06
35,C,F,5,1,1,0,13,0,19,0,0,0,0,32,,,41.5,100,84.52,9.19,48.59
35,C,D,-5,0,0,11,0,21,0,0,0,0,0,32,5.2,7,,56.25,39.12,5.97,8.34
35,C,D,-5,0,1,16,0,0,16,0,0,0,0,32,5.88,7,,100,14.09,6.31,1.25
35,C,D,-5,1,0,27,0,5,0,0,26,24,0,32,1.1,3,,62.2,33.78,2.84,1.81
35,C,D,-5,1,1,30,0,0,2,0,28,28,0,32,1.2,3,,100,21.56,2.94,0.38
35,C,D,-4,0,0,15,0,17,0,0,0,0,0,32,9.1,9,,64.28,49.08,7.75,12.53
35,C,D,-4,0,1,15,0,0,17,0,0,0,0,32,5.05,9,,100,18.07,7.69,1.88
35,C,D,-4,1,0,27,0,5,0,0,26,24,0,32,1.1,3,,62.2,33.78,2.84,1.81
35,C,D,-4,1,1,30,0,0,2,0,28,28,0,32,1.2,3,,100,21.56,2.94,0.38
35,C,D,-3,0,0,18,0,14,0,0,0,0,0,32,9.05,11,,71.5,58.25,10.28,19.31
35,C,D,-3,0,1,19,0,0,13,0,0,0,0,32,9.4,11,,100,27.6,10.22,3.84
35,C,D,-3,1,0,28,0,4,0,0,23,21,0,32,1.2,4,,71.76,46.04,3.88,2.66
35,C,D,-3,1,1,29,0,0,3,0,24,24,0,32,1.2,4,,100,16.37,3.91,0.62
35,C,D,-2,0,0,7,0,25,0,0,0,0,0,32,9.2,13,,62.88,49.18,11.31,22.03
35,C,D,-2,0,1,9,0,0,23,0,0,0,0,32,34.6,13,,100,27.94,11.19,4.69
35,C,D,-2,1,0,28,0,4,0,0,23,21,0,32,1.2,4,,71.76,46.04,3.88,2.66
35,C,D,-2,1,1,29,0,0,3,0,24,24,0,32,1.2,4,,100,16.37,3.91,0.62
35,C,D,-1,0,0,5,0,27,0,0,0,0,0,32,13.1,16,,64,50.92,13.03,27.28
35,C,D,-1,0,1,8,0,0,24,0,0,0,0,32,23.83,16,,100,35.31,13.34,5.84
35,C,D,-1,1,0,21,0,11,0,0,13,11,0,32,1.45,5,,58.66,37.91,4.66,3.84
35,C,D,-1,1,1,29,0,0,3,0,19,19,0,32,1.25,5,,100,28.35,4.91,0.91
35,C,D,0,0,0,0,0,32,0,0,0,0,0,32,,,,65.26,53.2,16.56,38.25
35,C,D,0,0,1,4,0,0,28,0,0,0,0,32,36.67,20,,100,33.73,16.66,7.84
35,C,D,0,1,0,20,0,12,0,0,6,6,0,32,5.15,6,,65.22,48.06,5.62,7.34
35,C,D,0,1,1,26,0,0,6,0,10,10,0,32,5.03,6,,100,26.95,5.81,1.25
35,C,D,1,0,0,0,0,32,0,0,0,0,0,32,,,,68.91,58.11,20.5,56.31
35,C,D,1,0,1,0,0,0,32,0,0,0,0,32,,,,100,40.39,20.38,12.34
35,C,D,1,1,0,19,0,13,0,0,0,0,0,32,9,8,,68.84,54.12,7.28,13.69
35,C,D,1,1,1,17,0,0,15,0,0,0,0,32,5.1,8,,100,16.63,7.22,2.12
35,C,D,2,0,0,0,0,32,0,0,0,0,0,32,,,,74.88,63.33,26.28,59.75
35,C,D,2,0,1,0,6,0,26,0,0,0,0,32,,,58.8,100,54.91,22.09,32.12
35,C,D,2,1,0,14,0,18,0,0,0,0,0,32,9.1,11,,67.39,50.91,9.94,13.84
35,C,D,2,1,1,18,0,0,14,0,0,0,0,32,15,11,,100,29.06,10.03,6.31
35,C,D,3,0,0,0,32,0,0,0,0,0,0,32,,,19.08,100,96.57,34.09,93.56
35,C,D,3,0,1,0,13,0,19,0,0,0,0,32,,,53.05,100,91.88,15.19,61.53
35,C,D,3,1,0,12,0,20,0,0,0,0,0,32,13.05,15,,70.49,55.18,13.44,22.25
35,C,D,3,1,1,10,4,0,18,0,0,0,0,32,33.88,15,47.22,100,46.39,12.66,25.06
35,C,D,4,0,0,0,32,0,0,0,0,0,0,32,,,16.08,100,95.87,28.28,77.16
35,C,D,4,0,1,0,15,0,17,0,0,0,0,32,,,45,100,93.73,13.03,54
35,C,D,4,1,0,25,6,1,0,0,0,0,0,32,12.05,24,14.98,98.17,92.62,23.53,60.31
35,C,D,4,1,1,0,15,0,17,0,0,0,0,32,,,45,100,87.32,13.28,54.41
35,C,D,5,0,0,0,32,0,0,0,0,0,0,32,,,13.68,100,95.07,25.09,64.22
35,C,D,5,0,1,0,18,0,14,0,0,0,0,32,,,38.05,100,93.45,12.09,47.62
35,C,D,5,1,0,0,32,0,0,0,0,0,0,32,,,13.68,100,95.07,25.09,64.22
35,C,D,5,1,1,0,18,0,14,0,0,0,0,32,,,38.05,100,93.48,12.34,47.91
35,C,C,-5,0,0,17,0,15,0,0,0,0,0,32,5.05,12,,64.93,49.31,11.03,32.16
35,C,C,-5,0,1,22,0,0,10,0,0,0,0,32,5.1,12,,100,21.28,11.22,6.31
35,C,C,-5,1,0,30,0,2,0,0,30,30,0,32,1.05,4,,70.59,27.26,3.94,1.12
35,C,C,-5,1,1,31,0,0,1,0,30,30,0,32,1.15,4,,100,20.98,3.97,0.72
35,C,C,-4,0,0,7,0,25,0,0,0,0,0,32,9.05,14,,58.92,43.65,12.28,44.81
35,C,C,-4,0,1,13,0,0,19,0,0,0,0,32,26.45,14,,100,19.02,12.66,11.44
35,C,C,-4,1,0,30,0,2,0,0,30,30,0,32,1.05,5,,70.77,27.44,4.88,1.12
35,C,C,-4,1,1,31,0,0,1,0,29,29,0,32,1.15,5,,100,28.32,4.94,0.72
35,C,C,-3,0,0,8,0,24,0,0,0,0,0,32,9.05,17,,61.99,47.7,13.94,56.62
35,C,C,-3,0,1,10,0,0,22,0,0,0,0,32,42.55,17,,100,23.83,14.16,12.78
35,C,C,-3,1,0,32,0,0,0,0,30,30,0,32,1.08,5,,100,50.94,5,2.44
35,C,C,-3,1,1,32,0,0,0,0,29,29,0,32,1.17,5,,100,74.45,5,1.53
35,C,C,-2,0,0,0,0,32,0,0,0,0,0,32,,,,61.38,47.98,17.12,83.81
35,C,C,-2,0,1,9,0,0,23,0,0,0,0,32,46.65,20,,100,27.86,17.94,16.88
35,C,C,-2,1,0,1,0,31,0,0,0,0,0,32,5.1,7,,37.95,16.36,5.84,5.62
35,C,C,-2,1,1,12,0,0,20,0,0,0,0,32,22.5,7,,100,11.02,6.34,2.19
35,C,C,-1,0,0,0,0,32,0,0,0,0,0,32,,,,64.64,52.25,20.03,101.91
35,C,C,-1,0,1,7,0,0,25,0,0,0,0,32,62.35,25,,100,31.23,21.06,21.19
35,C,C,-1,1,0,7,0,25,0,0,0,0,0,32,5.1,8,,43.59,22.7,6.44,9.47
35,C,C,-1,1,1,13,0,0,19,0,0,0,0,32,26.3,8,,100,12.04,6.81,3.06
35,C,C,0,0,0,0,20,12,0,0,0,0,0,32,,,12.77,83.32,72.62,22.94,124
35,C,C,0,0,1,3,8,0,21,0,0,0,0,32,74.45,31,30.72,100,47.44,22.5,59.75
35,C,C,0,1,0,20,0,12,0,0,0,0,0,32,5.15,10,,67.79,48.64,9.31,12.09
35,C,C,0,1,1,24,0,0,8,0,0,0,0,32,5.1,10,,100,19.99,9.56,5.62
35,C,C,1,0,0,0,32,0,0,0,0,0,0,32,,,8.88,100,92.09,16.16,114.97
35,C,C,1,0,1,0,24,0,8,0,0,0,0,32,,,32.45,100,85.61,19.19,95.06
35,C,C,1,1,0,3,0,29,0,0,0,0,0,32,8.65,13,,54.45,36.65,11.16,24.28
35,C,C,1,1,1,12,2,0,18,0,0,0,0,32,28.6,13,16.55,100,19.71,11.34,16.03
35,C,C,2,0,0,0,32,0,0,0,0,0,0,32,,,7.48,100,90.23,14.66,92.09
35,C,C,2,0,1,0,26,0,6,0,0,0,0,32,,,28.75,100,91.16,17,76.97
35,C,C,2,1,0,14,18,0,0,0,0,0,0,32,8.05,17,6.07,100,89.58,14.25,85.81
35,C,C,2,1,1,10,13,0,9,0,0,0,0,32,28.4,17,17.2,100,52.46,13.09,60.09
35,C,C,3,0,0,0,32,0,0,0,0,0,0,32,,,6.48,100,88.35,12.78,75.16
35,C,C,3,0,1,0,26,0,6,0,0,0,0,32,,,24.62,100,89.96,14.94,63.22
35,C,C,3,1,0,0,32,0,0,0,0,0,0,32,,,6.48,100,88.35,12.78,75.16
35,C,C,3,1,1,1,26,0,5,0,0,0,0,32,64.45,24,24.72,100,80.52,14.03,62.72
35,C,C,4,0,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,11.66,62.22
35,C,C,4,0,1,0,27,0,5,0,0,0,0,32,,,18.45,100,88.89,14.12,52.72
35,C,C,4,1,0,0,32,0,0,0,0,0,0,32,,,5.6,100,86.48,11.66,62.22
35,C,C,4,1,1,0,27,0,5,0,0,0,0,32,,,18.45,100,88.93,14.09,52.72
35,C,C,5,0,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,9.59,52.28
35,C,C,5,0,1,0,27,0,5,0,0,0,0,32,,,17.95,100,87.93,13.66,43.97
35,C,C,5,1,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,9.59,52.28
35,C,C,5,1,1,0,27,0,5,0,0,0,0,32,,,17.95,100,87.95,13.69,44.12
35,C,BC,-5,0,0,0,0,32,0,0,0,0,0,32,,,,67.25,55.88,24.38,132.47
35,C,BC,-5,0,1,7,0,0,25,0,0,0,0,32,82.45,33,,100,35.6,26.81,21.94
35,C,BC,-5,1,0,29,0,3,0,0,0,0,0,32,5,10,,86.84,71.16,9.88,25.22
35,C,BC,-5,1,1,28,0,0,4,0,0,0,0,32,5,10,,100,25.44,9.88,6.06
35,C,BC,-4,0,0,0,0,32,0,0,0,0,0,32,,,,71.35,61.4,30,177.47
35,C,BC,-4,0,1,4,0,0,28,0,0,0,0,32,76.58,39,,100,39,32.28,28.72
35,C,BC,-4,1,0,26,0,6,0,0,0,0,0,32,5,12,,78.37,62.75,11.62,26.34
35,C,BC,-4,1,1,25,0,0,7,0,0,0,0,32,5.05,12,,100,20.87,11.5,6.22
35,C,BC,-3,0,0,0,2,30,0,0,0,0,0,32,,,26.55,75.91,66.08,35.72,177.75
35,C,BC,-3,0,1,3,2,0,27,0,0,0,0,32,78.5,47,67.75,100,44.61,38.09,45.56
35,C,BC,-3,1,0,7,0,25,0,0,0,0,0,32,9,15,,58.09,40.25,12.53,23.53
35,C,BC,-3,1,1,15,0,0,17,0,0,0,0,32,26.35,15,,100,20.62,13.44,8.38
35,C,BC,-2,0,0,0,32,0,0,0,0,0,0,32,,,20.3,100,96.52,34.31,236.38
35,C,BC,-2,0,1,2,11,0,19,0,0,0,0,32,67.42,57,39.85,100,82.02,38.38,131.47
35,C,BC,-2,1,0,18,0,14,0,0,0,0,0,32,9,18,,74.14,59.88,17.12,52.78
35,C,BC,-2,1,1,23,1,0,8,0,0,0,0,32,9.3,18,37.45,100,36.02,17.16,18.59
35,C,BC,-1,0,0,0,32,0,0,0,0,0,0,32,,,15.05,100,95.35,27,174.12
35,C,BC,-1,0,1,3,16,0,13,0,0,0,0,32,72.35,71,36.58,100,92.53,37.5,125.44
35,C,BC,-1,1,0,17,10,5,0,0,0,0,0,32,12.05,22,10.35,89.89,81.87,20.12,123.41
35,C,BC,-1,1,1,13,5,0,14,0,0,0,0,32,34.7,22,31.05,100,46.68,19.12,63.09
35,C,BC,0,0,0,0,32,0,0,0,0,0,0,32,,,11.8,100,94.01,21.19,134.12
35,C,BC,0,0,1,0,21,0,11,0,0,0,0,32,,,39.45,100,93.03,33.28,104.31
35,C,BC,0,1,0,7,25,0,0,0,0,0,0,32,16.05,28,11.05,100,93.97,20.75,133.12
35,C,BC,0,1,1,16,11,0,5,0,0,0,0,32,50.4,28,22.35,100,80.41,23.78,80.03
35,C,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,7.68,100,90.65,14.81,96.56
35,C,BC,1,0,1,0,26,0,6,0,0,0,0,32,,,32.02,100,91.36,25.75,80.59
35,C,BC,1,1,0,0,32,0,0,0,0,0,0,32,,,7.68,100,90.65,14.81,96.56
35,C,BC,1,1,1,7,21,0,4,0,0,0,0,32,44.35,36,21.3,100,88.17,24.44,78.38
35,C,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,6.52,100,88.59,13.31,77.16
35,C,BC,2,0,1,0,26,0,6,0,0,0,0,32,,,24.82,100,90.13,21.94,64.75
35,C,BC,2,1,0,0,32,0,0,0,0,0,0,32,,,6.52,100,88.59,13.31,77.16
35,C,BC,2,1,1,0,26,0,6,0,0,0,0,32,,,24.82,100,90.13,21.94,64.81
35,C,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,11.81,63.22
35,C,BC,3,0,1,0,26,0,6,0,0,0,0,32,,,18.23,100,89,19.41,53.12
35,C,BC,3,1,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,11.81,63.22
35,C,BC,3,1,1,0,26,0,6,0,0,0,0,32,,,18.23,100,88.98,19.41,53.22
35,C,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,9.75,52.28
35,C,BC,4,0,1,0,27,0,5,0,0,0,0,32,,,17.95,100,87.93,18.16,43.97
35,C,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,9.75,52.28
35,C,BC,4,1,1,0,27,0,5,0,0,0,0,32,,,17.95,100,87.93,18.16,43.97
35,C,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,9.19,43.81
35,C,BC,5,0,1,0,27,0,5,0,0,0,0,32,,,16.6,100,86.55,16.81,36.84
35,C,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,9.19,43.81
35,C,BC,5,1,1,0,27,0,5,0,0,0,0,32,,,16.6,100,86.55,16.81,36.84
35,C,BS,-5,0,0,0,0,32,0,0,0,0,0,32,,,,70.89,57.65,30,93.25
35,C,BS,-5,0,1,9,0,0,23,0,0,0,0,32,70.6,42,,100,38.83,35.81,21.38
35,C,BS,-5,1,0,0,0,32,0,0,0,0,0,32,,,,50.11,30.44,12,8.06
35,C,BS,-5,1,1,14,0,0,18,0,0,0,0,32,22.42,13,,100,15.58,12.34,3.66
35,C,BS,-4,0,0,10,0,22,0,0,0,0,0,32,32.05,50,,82.76,74.94,41.5,188.81
35,C,BS,-4,0,1,8,0,0,24,0,0,0,0,32,77.22,50,,100,50.4,43.06,48.84
35,C,BS,-4,1,0,0,0,32,0,0,0,0,0,32,,,,50.39,30.76,12,8.31
35,C,BS,-4,1,1,14,0,0,18,0,0,0,0,32,28.28,16,,100,16.24,13.84,3.62
35,C,BS,-3,0,0,15,17,0,0,0,0,0,0,32,36.05,60,25.2,100,97.67,51.94,242.97
35,C,BS,-3,0,1,10,3,0,19,0,0,0,0,32,46.4,60,67.25,100,65.84,52.62,83.78
35,C,BS,-3,1,0,0,0,32,0,0,0,0,0,32,,,,61.04,46.6,18,52.56
35,C,BS,-3,1,1,14,0,0,18,0,0,0,0,32,28.35,19,,100,23.83,17.5,15.25
35,C,BS,-2,0,0,0,32,0,0,0,0,0,0,32,,,24.8,100,97.16,43.5,194.12
35,C,BS,-2,0,1,14,7,0,11,0,0,0,0,32,48.42,73,46.5,100,86.74,63.88,95.56
35,C,BS,-2,1,0,32,0,0,0,0,0,0,0,32,12.05,23,,100,93.8,23,90.56
35,C,BS,-2,1,1,23,0,0,9,0,0,0,0,32,12.5,23,,100,42.18,22.41,30.84
35,C,BS,-1,0,0,0,32,0,0,0,0,0,0,32,,,18.55,100,96.19,33.38,143.5
35,C,BS,-1,0,1,13,10,0,9,0,0,0,0,32,60.45,90,35.8,100,93.13,68.16,87.12
35,C,BS,-1,1,0,22,10,0,0,0,0,0,0,32,16.05,28,12.55,100,95.03,26.75,112.62
35,C,BS,-1,1,1,30,1,0,1,0,0,0,0,32,20.38,28,38.85,100,84.65,27.94,40.75
35,C,BS,0,0,0,0,32,0,0,0,0,0,0,32,,,14.3,100,95.07,24.94,110.19
35,C,BS,0,0,1,4,17,0,11,0,0,0,0,32,74.47,114,40.9,100,93.31,69.16,79.41
35,C,BS,0,1,0,0,32,0,0,0,0,0,0,32,,,14.3,100,95.07,24.94,110.19
35,C,BS,0,1,1,26,6,0,0,0,0,0,0,32,26.4,35,26.55,100,90.84,33.53,46.22
35,C,BS,1,0,0,0,32,0,0,0,0,0,0,32,,,9.12,100,92.29,16.88,79.16
35,C,BS,1,0,1,0,24,0,8,0,0,0,0,32,,,35.48,100,92.09,54.88,64.56
35,C,BS,1,1,0,0,32,0,0,0,0,0,0,32,,,9.12,100,92.29,16.88,79.16
35,C,BS,1,1,1,20,12,0,0,0,0,0,0,32,36.53,46,20.08,100,89.93,38.59,51.28
35,C,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,7.72,100,90.67,14.81,64.22
35,C,BS,2,0,1,0,26,0,6,0,0,0,0,32,,,32.1,100,91.39,48.94,53.12
35,C,BS,2,1,0,0,32,0,0,0,0,0,0,32,,,7.72,100,90.67,14.81,64.22
35,C,BS,2,1,1,12,18,0,2,0,0,0,0,32,50.45,61,19.35,100,90.39,43.72,50.56
35,C,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,6.72,100,88.78,13.31,52.28
35,C,BS,3,0,1,0,26,0,6,0,0,0,0,32,,,25.15,100,90.28,43.25,43.44
35,C,BS,3,1,0,0,32,0,0,0,0,0,0,32,,,6.72,100,88.78,13.31,52.28
35,C,BS,3,1,1,2,26,0,4,0,0,0,0,32,80.43,87,25.15,100,90.14,42.59,43.34
35,C,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,11.81,42.81
35,C,BS,4,0,1,0,26,0,6,0,0,0,0,32,,,20.75,100,89.29,38.53,35.75
35,C,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,5.65,100,86.51,11.81,42.81
35,C,BS,4,1,1,0,26,0,6,0,0,0,0,32,,,20.75,100,89.29,38.53,35.75
35,C,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,4.95,100,84.65,9.75,36.34
35,C,BS,5,0,1,0,26,0,6,0,0,0,0,32,,,17.7,100,88.27,35.5,30.5
35,C,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,4.95,100,84.65,9.75,36.34
35,C,BS,5,1,1,0,26,0,6,0,0,0,0,32,,,17.7,100,88.27,35.5,30.5
35,C,Cap,-5,0,0,0,10,22,0,0,0,0,0,32,,,34.55,85.12,78.29,50.88,341.97
35,C,Cap,-5,0,1,9,0,0,23,0,0,0,0,32,74.5,64,,100,44.79,54.94,47.72
35,C,Cap,-5,1,0,0,0,32,0,0,0,0,0,32,,,,59.86,44.71,18,58.97
35,C,Cap,-5,1,1,19,0,0,13,0,0,0,0,32,25.95,20,,100,22.14,18.91,10.44
35,C,Cap,-4,0,0,0,32,0,0,0,0,0,0,32,,,25.8,100,97.28,43.88,304.78
35,C,Cap,-4,0,1,7,5,0,20,0,0,0,0,32,48.6,77,47.2,100,57.28,65.44,115.88
35,C,Cap,-4,1,0,13,0,19,0,0,0,0,0,32,12.05,24,,70.84,54.21,20.81,86.72
35,C,Cap,-4,1,1,17,0,0,15,0,0,0,0,32,34.05,24,,100,23.87,21.94,18.94
35,C,Cap,-3,0,0,0,32,0,0,0,0,0,0,32,,,16.55,100,95.77,28.31,192.91
35,C,Cap,-3,0,1,12,11,0,9,0,0,0,0,32,60.35,92,33.15,100,75.47,73.56,117.75
35,C,Cap,-3,1,0,16,16,0,0,0,0,0,0,32,16.05,29,12.22,100,94.89,25,162.53
35,C,Cap,-3,1,1,20,0,0,12,0,0,0,0,32,25.2,29,,100,33.34,26.97,42.88
35,C,Cap,-2,0,0,0,32,0,0,0,0,0,0,32,,,11.8,100,94.04,21.75,134.66
35,C,Cap,-2,0,1,8,18,0,6,0,0,0,0,32,72.47,112,34.78,100,87.23,77.41,101.34
35,C,Cap,-2,1,0,0,32,0,0,0,0,0,0,32,,,11.8,100,94.04,21.75,134.66
35,C,Cap,-2,1,1,20,5,0,7,0,0,0,0,32,20.38,35,19.4,100,51.21,32.91,55.5
35,C,Cap,-1,0,0,0,32,0,0,0,0,0,0,32,,,9.05,100,92.13,17.44,99.56
35,C,Cap,-1,0,1,0,23,0,9,0,0,0,0,32,,,31.35,100,92.14,74.44,81.56
35,C,Cap,-1,1,0,0,32,0,0,0,0,0,0,32,,,9.05,100,92.13,17.44,99.56
35,C,Cap,-1,1,1,19,11,0,2,0,0,0,0,32,28.45,43,17.2,100,79.74,38.28,57.88
35,C,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,7.05,100,90.03,14.81,76.56
35,C,Cap,0,0,1,0,26,0,6,0,0,0,0,32,,,28.78,100,91.1,64.62,64.19
35,C,Cap,0,1,0,0,32,0,0,0,0,0,0,32,,,7.05,100,90.03,14.81,76.56
35,C,Cap,0,1,1,18,14,0,0,0,0,0,0,32,32.52,54,12.88,100,90.97,42.12,52.84
35,C,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,4.95,100,84.65,9.75,54.75
35,C,Cap,1,0,1,0,27,0,5,0,0,0,0,32,,,18.1,100,88.16,49.12,46.28
35,C,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,4.95,100,84.65,9.75,54.75
35,C,Cap,1,1,1,7,25,0,0,0,0,0,0,32,44.5,70,17.15,100,89.03,40.53,45.53
35,C,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,9.19,44.28
35,C,Cap,2,0,1,0,27,0,5,0,0,0,0,32,,,16.6,100,86.65,43.38,37.22
35,C,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,9.19,44.28
35,C,Cap,2,1,1,4,27,0,1,0,0,0,0,32,64.58,94,16.6,100,85.58,39.81,37.44
35,C,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.69,7.88,36.34
35,C,Cap,3,0,1,0,27,0,5,0,0,0,0,32,,,11.1,100,85.43,38.66,30.56
35,C,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.69,7.88,36.34
35,C,Cap,3,1,1,2,27,0,3,0,0,0,0,32,88.4,134,11.1,100,85.35,38.47,30.69
35,C,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.51,6.94,29.88
35,C,Cap,4,0,1,0,27,0,5,0,0,0,0,32,,,10.7,100,84.17,35.59,25.12
35,C,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,2.9,100,75.51,6.94,29.88
35,C,Cap,4,1,1,0,27,0,5,0,0,0,0,32,,,10.7,100,84.17,35.59,25.12
35,C,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,2.48,100,71.6,6,24.88
35,C,Cap,5,0,1,0,27,0,5,0,0,0,0,32,,,9.1,100,83.3,34.12,20.91
35,C,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,2.48,100,71.6,6,24.88
35,C,Cap,5,1,1,0,27,0,5,0,0,0,0,32,,,9.1,100,83.3,34.12,20.91
35,C,T,-5,0,0,0,32,0,0,0,0,0,0,32,,,26.3,100,97.32,44.62,412.5
35,C,T,-5,0,1,1,8,0,23,0,0,0,0,32,64.4,98,49.85,100,60.43,80.84,160.88
35,C,T,-5,1,0,0,0,32,0,0,0,0,0,32,,,,66.27,52.89,24.12,124.88
35,C,T,-5,1,1,19,0,0,13,0,0,0,0,32,33.6,30,,100,26.05,27.75,21.22
35,C,T,-4,0,0,0,32,0,0,0,0,0,0,32,,,13.8,100,94.84,24.94,209.22
35,C,T,-4,0,1,5,16,0,11,0,0,0,0,32,76.35,117,32.48,100,74.81,79.44,147.28
35,C,T,-4,1,0,0,32,0,0,0,0,0,0,32,,,13.8,100,94.84,24.94,209.22
35,C,T,-4,1,1,21,1,0,10,0,0,0,0,32,30.15,36,16.6,100,36.71,34.09,64.66
35,C,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,9.05,100,92.07,17.44,131.66
35,C,T,-3,0,1,0,23,0,9,0,0,0,0,32,,,31.15,100,85.43,74.31,108.34
35,C,T,-3,1,0,0,32,0,0,0,0,0,0,32,,,9.05,100,92.07,17.44,131.66
35,C,T,-3,1,1,14,11,0,7,0,0,0,0,32,28.42,44,17.2,100,50.44,37.56,74.38
35,C,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,6.55,100,89.06,14.06,92.41
35,C,T,-2,0,1,0,26,0,6,0,0,0,0,32,,,25.2,100,89.41,65.22,77.38
35,C,T,-2,1,0,0,32,0,0,0,0,0,0,32,,,6.55,100,89.06,14.06,92.41
35,C,T,-2,1,1,12,16,0,4,0,0,0,0,32,32.42,53,14.95,100,67.57,39.31,65.06
35,C,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,5.12,100,85.66,10.5,68.41
35,C,T,-1,0,1,0,27,0,5,0,0,0,0,32,,,18.85,100,88.84,56.03,57.5
35,C,T,-1,1,0,0,32,0,0,0,0,0,0,32,,,5.12,100,85.66,10.5,68.41
35,C,T,-1,1,1,10,21,0,1,0,0,0,0,32,40.52,66,16.8,100,86.63,41.78,54.12
35,C,T,0,0,0,0,32,0,0,0,0,0,0,32,,,4.22,100,82.37,9.19,52.41
35,C,T,0,0,1,0,27,0,5,0,0,0,0,32,,,17.9,100,86.94,48.66,44.12
35,C,T,0,1,0,0,32,0,0,0,0,0,0,32,,,4.22,100,82.37,9.19,52.41
35,C,T,0,1,1,6,26,0,0,0,0,0,0,32,52.48,83,15.12,100,89.29,39.94,44.06
35,C,T,1,0,0,0,32,0,0,0,0,0,0,32,,,2.88,100,74.71,6.94,37.81
35,C,T,1,0,1,0,27,0,5,0,0,0,0,32,,,10.7,100,84.26,39.41,31.78
35,C,T,1,1,0,0,32,0,0,0,0,0,0,32,,,2.88,100,74.71,6.94,37.81
35,C,T,1,1,1,5,27,0,0,0,0,0,0,32,68.6,107,10.7,100,85.38,34.72,32.06
35,C,T,2,0,0,0,32,0,0,0,0,0,0,32,,,2.38,100,70.66,6,30.34
35,C,T,2,0,1,0,27,0,5,0,0,0,0,32,,,8.85,100,82.96,36.78,25.5
35,C,T,2,1,0,0,32,0,0,0,0,0,0,32,,,2.38,100,70.66,6,30.34
35,C,T,2,1,1,0,27,0,5,0,0,0,0,32,,,8.85,100,82.94,36.84,25.91
35,C,T,3,0,0,0,32,0,0,0,0,0,0,32,,,2.12,100,67.08,6,24.88
35,C,T,3,0,1,0,27,0,5,0,0,0,0,32,,,6.05,100,81.67,34.28,20.91
35,C,T,3,1,0,0,32,0,0,0,0,0,0,32,,,2.12,100,67.08,6,24.88
35,C,T,3,1,1,0,27,0,5,0,0,0,0,32,,,6.05,100,81.67,34.28,20.91
35,C,T,4,0,0,0,32,0,0,0,0,0,0,32,,,2,100,64.7,6,20.41
35,C,T,4,0,1,0,27,0,5,0,0,0,0,32,,,4.65,100,80.85,33.41,17.16
35,C,T,4,1,0,0,32,0,0,0,0,0,0,32,,,2,100,64.7,6,20.41
35,C,T,4,1,1,0,27,0,5,0,0,0,0,32,,,4.65,100,80.85,33.41,17.16
35,C,T,5,0,0,0,32,0,0,0,0,0,0,32,,,1.83,100,61.79,6,17.41
35,C,T,5,0,1,0,27,0,5,0,0,0,0,32,,,4.4,100,79.91,31.72,14.62
35,C,T,5,1,0,0,32,0,0,0,0,0,0,32,,,1.83,100,61.79,6,17.41
35,C,T,5,1,1,0,27,0,5,0,0,0,0,32,,,4.4,100,79.91,31.72,14.62
35,C,I,-5,0,0,5,0,27,0,0,0,0,0,32,6.75,7,,44.56,23.11,6.03,2.75
35,C,I,-5,0,1,14,0,0,18,0,0,0,0,32,14.52,7,,100,13.86,6.38,1.03
35,C,I,-5,1,0,32,0,0,0,0,32,32,0,32,0.98,3,,100,35.29,3,0.31
35,C,I,-5,1,1,31,0,0,1,0,30,30,0,32,0.95,3,,100,34.95,2.97,0.31
35,C,I,-4,0,0,4,0,28,0,0,0,0,0,32,5.12,9,,44.42,24.18,6.62,2.84
35,C,I,-4,0,1,15,0,0,17,0,0,0,0,32,13.45,9,,100,16.61,7.44,4.41
35,C,I,-4,1,0,32,0,0,0,0,32,32,0,32,0.98,3,,100,35.29,3,0.31
35,C,I,-4,1,1,31,0,0,1,0,30,30,0,32,0.95,3,,100,34.95,2.97,0.31
35,C,I,-3,0,0,21,0,11,0,0,0,0,0,32,5.15,11,,70.08,51.78,10.38,6.84
35,C,I,-3,0,1,22,0,0,10,0,0,0,0,32,8.35,11,,100,26.83,10.38,6.84
35,C,I,-3,1,0,31,0,1,0,0,31,31,0,32,0.95,4,,80.66,27.94,3.97,0.31
35,C,I,-3,1,1,30,0,0,2,0,27,27,0,32,0.92,4,,100,18.51,3.94,0.47
35,C,I,-2,0,0,1,0,31,0,0,0,0,0,32,8.05,13,,54.02,39.09,11.88,15.59
35,C,I,-2,0,1,16,0,0,16,0,0,0,0,32,30.42,13,,100,40.55,12.25,20.03
35,C,I,-2,1,0,31,0,1,0,0,31,31,0,32,0.95,4,,80.66,27.94,3.97,0.31
35,C,I,-2,1,1,30,0,0,2,0,27,27,0,32,0.92,4,,100,27.01,3.94,2.69
35,C,I,-1,0,0,32,0,0,0,0,0,0,0,32,8.05,16,,100,90.86,16,29.66
35,C,I,-1,0,1,32,0,0,0,0,0,0,0,32,40.5,16,,100,92.93,16,37.69
35,C,I,-1,1,0,32,0,0,0,0,31,31,0,32,0.98,5,,100,39.57,5,0.59
35,C,I,-1,1,1,32,0,0,0,0,25,25,0,32,1,5,,100,88.05,5,4.41
35,C,I,0,0,0,32,0,0,0,0,0,0,0,32,12.05,20,,100,93.8,20,45.28
35,C,I,0,0,1,26,1,0,5,0,0,0,0,32,50.47,20,83,100,93.26,19.62,48.88
35,C,I,0,1,0,32,0,0,0,0,26,26,0,32,1.05,6,,100,56.05,6,2.31
35,C,I,0,1,1,32,0,0,0,0,21,21,0,32,1,6,,100,91.99,6,5.44
35,C,I,1,0,0,32,0,0,0,0,0,0,0,32,16.05,25,,100,95.35,25,69.16
35,C,I,1,0,1,17,6,0,9,0,0,0,0,32,52.45,25,69.58,100,93.14,22.47,63.81
35,C,I,1,1,0,32,0,0,0,0,0,0,0,32,4.05,8,,100,81.56,8,14.88
35,C,I,1,1,1,32,0,0,0,0,0,0,0,32,16.35,8,,100,92.75,8,15.75
35,C,I,2,0,0,32,0,0,0,0,0,0,0,32,20.05,34,,100,96.3,34,87.78
35,C,I,2,0,1,5,11,0,16,0,0,0,0,32,76.4,34,60.1,100,93.87,24.28,66.41
35,C,I,2,1,0,32,0,0,0,0,0,0,0,32,4.05,11,,100,82.11,11,15.34
35,C,I,2,1,1,31,1,0,0,0,0,0,0,32,20.4,11,52.9,100,91.83,10.94,21.5
35,C,I,3,0,0,0,32,0,0,0,0,0,0,32,,,19.12,100,96.57,35.38,93.56
35,C,I,3,0,1,0,13,0,19,0,0,0,0,32,,,49.75,100,93.96,24.72,60.97
35,C,I,3,1,0,32,0,0,0,0,0,0,0,32,8.05,15,,100,90.72,15,32.91
35,C,I,3,1,1,28,4,0,0,0,0,0,0,32,34.48,15,45.05,100,92.56,14.62,37.38
35,C,I,4,0,0,0,32,0,0,0,0,0,0,32,,,16.12,100,95.87,29.75,77.16
35,C,I,4,0,1,0,15,0,17,0,0,0,0,32,,,45.15,100,93.71,22.75,54.09
35,C,I,4,1,0,31,1,0,0,0,0,0,0,32,12.05,24,15.35,100,94.16,23.97,54.06
35,C,I,4,1,1,15,11,0,6,0,0,0,0,32,60.45,24,39.85,100,92.61,20.16,47
35,C,I,5,0,0,0,32,0,0,0,0,0,0,32,,,13.72,100,95.08,26.38,64.22
35,C,I,5,0,1,0,18,0,14,0,0,0,0,32,,,38.05,100,93.45,21.19,47.72
35,C,I,5,1,0,0,32,0,0,0,0,0,0,32,,,13.72,100,95.08,26.38,64.22
35,C,I,5,1,1,0,18,0,14,0,0,0,0,32,,,38.05,100,93.45,21.19,47.72
35,BC,F,-5,0,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,7.59
35,BC,F,-5,0,1,22,0,0,10,0,13,12,0,32,1.45,4,,100,10.26,3.69,2.41
35,BC,F,-5,1,0,32,0,0,0,32,32,26,0,32,1.2,1,,100,67.31,1,2.59
35,BC,F,-5,1,1,32,0,0,0,32,32,31,0,32,1.2,1,,100,63.34,1,0.91
35,BC,F,-4,0,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,7.59
35,BC,F,-4,0,1,22,0,0,10,0,13,12,0,32,1.45,4,,100,10.26,3.69,2.41
35,BC,F,-4,1,0,30,0,2,0,0,30,24,0,32,1.2,2,,81.03,52.14,1.94,2.69
35,BC,F,-4,1,1,29,0,0,3,0,29,28,0,32,1.2,2,,100,9.42,1.91,0.94
35,BC,F,-3,0,0,22,0,10,0,0,3,2,0,32,9.02,5,,73.77,59.78,4.69,14.03
35,BC,F,-3,0,1,21,0,0,11,0,6,5,0,32,5.05,5,,100,13.55,4.66,3.72
35,BC,F,-3,1,0,30,0,2,0,0,30,24,0,32,1.2,2,,81.03,52.14,1.94,2.69
35,BC,F,-3,1,1,29,0,0,3,0,29,28,0,32,1.2,2,,100,9.42,1.91,0.94
35,BC,F,-2,0,0,12,0,20,0,0,1,0,0,32,9.07,6,,62.23,47.15,5.06,15.09
35,BC,F,-2,0,1,10,0,0,22,0,1,1,0,32,5.05,6,,100,8.09,4.97,4.06
35,BC,F,-2,1,0,32,0,0,0,0,30,24,0,32,1.23,2,,100,71.86,2,3.19
35,BC,F,-2,1,1,32,0,0,0,0,29,28,0,32,1.2,2,,100,71.78,2,1
35,BC,F,-1,0,0,17,0,15,0,0,0,0,0,32,9.1,7,,70.41,57.15,6.22,19.62
35,BC,F,-1,0,1,12,0,0,20,0,0,0,0,32,5.1,7,,100,11.81,6.03,5.19
35,BC,F,-1,1,0,23,0,9,0,0,22,18,0,32,1.2,3,,59.09,36.21,2.72,3.69
35,BC,F,-1,1,1,24,0,0,8,0,22,21,0,32,1.17,3,,100,8.41,2.75,1.25
35,BC,F,0,0,0,10,0,22,0,0,0,0,0,32,9.07,9,,67.89,55.48,8.03,27.75
35,BC,F,0,0,1,13,0,0,19,0,0,0,0,32,9.05,9,,100,16.22,8.25,7.91
35,BC,F,0,1,0,23,0,9,0,0,22,18,0,32,1.2,3,,59.09,36.21,2.72,3.69
35,BC,F,0,1,1,24,0,0,8,0,22,21,0,32,1.17,3,,100,8.41,2.75,1.25
35,BC,F,1,0,0,4,0,28,0,0,0,0,0,32,13.1,12,,65.91,53.63,9.34,37.59
35,BC,F,1,0,1,0,0,0,32,0,0,0,0,32,,,,100,12.02,8.88,10.59
35,BC,F,1,1,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,8.47
35,BC,F,1,1,1,22,0,0,10,0,13,12,0,32,1.45,4,,100,10.26,3.69,2.66
35,BC,F,2,0,0,0,0,32,0,0,0,0,0,32,,,,68.51,57.58,12.5,54.59
35,BC,F,2,0,1,0,0,0,32,0,0,0,0,32,,,,100,17.3,12.34,17.41
35,BC,F,2,1,0,22,0,10,0,0,3,2,0,32,9.02,5,,73.77,59.78,4.69,15.66
35,BC,F,2,1,1,21,0,0,11,0,6,5,0,32,5.05,5,,100,13.55,4.66,4.03
35,BC,F,3,0,0,0,0,32,0,0,0,0,0,32,,,,74.4,65.52,17.31,83.09
35,BC,F,3,0,1,0,0,0,32,0,0,0,0,32,,,,100,25.3,17.06,26.84
35,BC,F,3,1,0,17,0,15,0,0,0,0,0,32,9.1,7,,70.41,57.15,6.22,21.81
35,BC,F,3,1,1,12,0,0,20,0,0,0,0,32,5.1,7,,100,11.81,6.03,5.59
35,BC,F,4,0,0,0,0,32,0,0,0,0,0,32,,,,80.55,72.86,25.72,109.62
35,BC,F,4,0,1,0,3,0,29,0,0,0,0,32,,,38.95,100,41.45,24.38,41.59
35,BC,F,4,1,0,8,0,24,0,0,0,0,0,32,13.1,11,,68.5,56.25,9.16,33.84
35,BC,F,4,1,1,2,0,0,30,0,0,0,0,32,11.02,11,,100,12.75,8.88,10.72
35,BC,F,5,0,0,0,32,0,0,0,0,0,0,32,,,28.48,100,97.74,48.94,143.38
35,BC,F,5,0,1,0,21,0,11,0,0,0,0,32,,,42.15,100,99.24,11.53,120.84
35,BC,F,5,1,0,0,0,32,0,0,0,0,0,32,,,,71.83,59.08,16.34,50.97
35,BC,F,5,1,1,0,9,0,23,0,0,0,0,32,,,43.6,100,48.03,13.22,68.28
35,BC,D,-5,0,0,13,0,19,0,0,6,6,0,32,5.05,6,,50.59,30.55,5.06,4.44
35,BC,D,-5,0,1,20,0,0,12,0,12,12,0,32,1.15,6,,100,8.07,5.44,2.31
35,BC,D,-5,1,0,32,0,0,0,0,31,29,0,32,1.1,2,,100,59.06,2,1.66
35,BC,D,-5,1,1,32,0,0,0,0,31,31,0,32,1.15,2,,100,66.14,2,0.59
35,BC,D,-4,0,0,11,0,21,0,0,0,0,0,32,5.2,7,,56.25,39.12,5.97,8.34
35,BC,D,-4,0,1,13,0,0,19,0,0,0,0,32,5.15,7,,100,6.89,6.22,2.94
35,BC,D,-4,1,0,32,0,0,0,0,31,29,0,32,1.1,2,,100,59.06,2,1.66
35,BC,D,-4,1,1,32,0,0,0,0,31,31,0,32,1.15,2,,100,66.14,2,0.59
35,BC,D,-3,0,0,19,0,13,0,0,0,0,0,32,9,8,,68.84,54.12,7.28,12.25
35,BC,D,-3,0,1,17,0,0,15,0,0,0,0,32,5.05,8,,100,9.62,7.12,3.41
35,BC,D,-3,1,0,27,0,5,0,0,26,24,0,32,1.1,3,,62.2,33.78,2.84,1.84
35,BC,D,-3,1,1,29,0,0,3,0,28,28,0,32,1.2,3,,100,10.97,2.91,0.81
35,BC,D,-2,0,0,24,0,8,0,0,0,0,0,32,9.05,10,,79.34,66.55,9.44,16.88
35,BC,D,-2,0,1,15,0,0,17,0,0,0,0,32,5.1,10,,100,12.4,9.19,5.06
35,BC,D,-2,1,0,27,0,5,0,0,26,24,0,32,1.1,3,,62.2,33.78,2.84,1.84
35,BC,D,-2,1,1,29,0,0,3,0,28,28,0,32,1.2,3,,100,10.97,2.91,0.81
35,BC,D,-1,0,0,10,0,22,0,0,0,0,0,32,7.07,12,,63.92,49.91,10.59,20.09
35,BC,D,-1,0,1,3,0,0,29,0,0,0,0,32,16.9,12,,100,8.8,9.72,5.62
35,BC,D,-1,1,0,28,0,4,0,0,23,21,0,32,1.2,4,,71.76,46.04,3.88,2.69
35,BC,D,-1,1,1,27,0,0,5,0,24,24,0,32,1.15,4,,100,11.3,3.84,1.5
35,BC,D,0,0,0,8,0,24,0,0,0,0,0,32,13.1,15,,65.98,53.18,12.88,27
35,BC,D,0,0,1,7,0,0,25,0,0,0,0,32,9.05,15,,100,14.27,12.78,9.81
35,BC,D,0,1,0,21,0,11,0,0,13,11,0,32,1.45,5,,58.66,37.91,4.66,3.88
35,BC,D,0,1,1,26,0,0,6,0,18,18,0,32,1.17,5,,100,13.57,4.81,2.19
35,BC,D,1,0,0,1,0,31,0,0,0,0,0,32,13.15,19,,65.79,53.83,16.56,42.97
35,BC,D,1,0,1,1,0,0,31,0,0,0,0,32,13.2,19,,100,15.1,15.78,14.12
35,BC,D,1,1,0,20,0,12,0,0,6,6,0,32,5.15,6,,65.22,48.06,5.62,8.12
35,BC,D,1,1,1,26,0,0,6,0,12,12,0,32,4.95,6,,100,16.26,5.81,2.91
35,BC,D,2,0,0,0,0,32,0,0,0,0,0,32,,,,68.91,58.11,20.5,56.31
35,BC,D,2,0,1,0,0,0,32,0,0,0,0,32,,,,100,18.88,20,19.34
35,BC,D,2,1,0,19,0,13,0,0,0,0,0,32,9,8,,68.84,54.12,7.28,13.72
35,BC,D,2,1,1,17,0,0,15,0,0,0,0,32,5.05,8,,100,9.62,7.12,3.69
35,BC,D,3,0,0,0,0,32,0,0,0,0,0,32,,,,74.28,65.36,28.34,82.34
35,BC,D,3,0,1,0,0,0,32,0,0,0,0,32,,,,100,27.01,27.38,28.56
35,BC,D,3,1,0,10,0,22,0,0,0,0,0,32,7.07,12,,63.92,49.91,10.59,22.47
35,BC,D,3,1,1,3,0,0,29,0,0,0,0,32,16.9,12,,100,8.8,9.72,6.19
35,BC,D,4,0,0,0,9,23,0,0,0,0,0,32,,,39.15,86.03,78.94,42.91,111.72
35,BC,D,4,0,1,0,4,0,28,0,0,0,0,32,,,30.6,100,45.63,38.56,42.41
35,BC,D,4,1,0,6,0,26,0,0,0,0,0,32,9.02,18,,67.82,55.78,15.53,37.81
35,BC,D,4,1,1,2,0,0,30,0,0,0,0,32,25,18,,100,14.81,15.12,13.41
35,BC,D,5,0,0,0,32,0,0,0,0,0,0,32,,,24.08,100,97.32,43.09,120.44
35,BC,D,5,0,1,0,23,0,9,0,0,0,0,32,,,36,100,99.17,17.06,105.44
35,BC,D,5,1,0,11,2,19,0,0,0,0,0,32,20.05,34,22.98,82.61,72.82,29.47,73.12
35,BC,D,5,1,1,0,14,0,18,0,0,0,0,32,,,31.38,100,54.81,19.28,72.88
35,BC,C,-5,0,0,7,0,25,0,0,0,0,0,32,5.1,9,,43.59,22.7,6.66,9.47
35,BC,C,-5,0,1,3,0,0,29,0,0,0,0,32,5.1,9,,100,3.1,6.34,6.28
35,BC,C,-5,1,0,32,0,0,0,0,32,32,0,32,1.05,3,,100,40.62,3,1.12
35,BC,C,-5,1,1,32,0,0,0,0,32,32,0,32,1.12,3,,100,57.16,3,1.59
35,BC,C,-4,0,0,25,0,7,0,0,0,0,0,32,5.05,11,,77.43,62.59,10.5,30.38
35,BC,C,-4,0,1,28,0,0,4,0,0,0,0,32,5.05,11,,100,30.06,10.78,13.16
35,BC,C,-4,1,0,30,0,2,0,0,30,30,0,32,1.05,4,,70.59,27.26,3.94,1.12
35,BC,C,-4,1,1,31,0,0,1,0,31,31,0,32,1.1,4,,100,17.15,3.97,1.78
35,BC,C,-3,0,0,5,0,27,0,0,0,0,0,32,9.05,13,,55.93,39.93,11.44,38.62
35,BC,C,-3,0,1,1,0,0,31,0,0,0,0,32,8.9,13,,100,7.19,11.66,15.81
35,BC,C,-3,1,0,30,0,2,0,0,30,30,0,32,1.05,4,,70.59,27.26,3.94,1.12
35,BC,C,-3,1,1,31,0,0,1,0,31,31,0,32,1.1,4,,100,17.15,3.97,1.78
35,BC,C,-2,0,0,5,0,27,0,0,0,0,0,32,9.05,15,,57.76,42.41,12.44,46.12
35,BC,C,-2,0,1,3,0,0,29,0,0,0,0,32,9.05,15,,100,7.91,12.19,17.75
35,BC,C,-2,1,0,32,0,0,0,0,30,30,0,32,1.08,5,,100,50.94,5,2.44
35,BC,C,-2,1,1,31,0,0,1,0,30,30,0,32,1.1,5,,100,19.74,4.97,3.28
35,BC,C,-1,0,0,0,0,32,0,0,0,0,0,32,,,,60.75,47.12,16.56,80.06
35,BC,C,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,10.98,16.66,29.12
35,BC,C,-1,1,0,26,0,6,0,0,25,25,0,32,1.08,6,,55.43,25.54,5.81,2.72
35,BC,C,-1,1,1,30,0,0,2,0,29,29,0,32,1.08,6,,100,12.47,5.91,3.56
35,BC,C,0,0,0,0,0,32,0,0,0,0,0,32,,,,62.85,49.96,18.44,94.31
35,BC,C,0,0,1,0,0,0,32,0,0,0,0,32,,,,100,12.55,18.59,32.72
35,BC,C,0,1,0,1,0,31,0,0,0,0,0,32,5.1,8,,37.95,16.36,5.88,5.62
35,BC,C,0,1,1,2,0,0,30,0,0,0,0,32,5.85,8,,100,2.64,6.06,4.72
35,BC,C,1,0,0,0,0,32,0,0,0,0,0,32,,,,67.71,56.1,23.47,143.06
35,BC,C,1,0,1,0,0,0,32,0,0,0,0,32,,,,100,16.13,23.47,47.91
35,BC,C,1,1,0,22,0,10,0,0,0,0,0,32,5.05,10,,70.35,54.4,9.44,30.19
35,BC,C,1,1,1,29,0,0,3,0,0,0,0,32,5.05,10,,100,35.24,9.88,14.16
35,BC,C,2,0,0,0,22,10,0,0,0,0,0,32,,,15.42,87.54,78.6,26.59,150.69
35,BC,C,2,0,1,0,5,0,27,0,0,0,0,32,,,12.75,100,24.46,27.91,59
35,BC,C,2,1,0,7,0,25,0,0,0,0,0,32,9.05,13,,58.15,40.22,11.31,26.25
35,BC,C,2,1,1,1,0,0,31,0,0,0,0,32,9.25,13,,100,7.53,11.28,14.5
35,BC,C,3,0,0,0,32,0,0,0,0,0,0,32,,,10.48,100,93.42,20.66,141.38
35,BC,C,3,0,1,0,29,0,3,0,0,0,0,32,,,16.3,100,94.12,19.47,136.69
35,BC,C,3,1,0,17,1,14,0,0,0,0,0,32,9.15,18,9.65,75.6,61.22,16.69,64.75
35,BC,C,3,1,1,14,5,0,13,0,0,0,0,32,9.1,18,9.9,100,23.33,15.56,46.16
35,BC,C,4,0,0,0,32,0,0,0,0,0,0,32,,,9.07,100,92.18,16.16,116.5
35,BC,C,4,0,1,0,31,0,1,0,0,0,0,32,,,16.15,100,98.24,16.78,113.09
35,BC,C,4,1,0,0,32,0,0,0,0,0,0,32,,,9.07,100,92.18,16.16,116.5
35,BC,C,4,1,1,2,29,0,1,0,0,0,0,32,52.45,28,13,100,91.62,15.66,109.75
35,BC,C,5,0,0,0,32,0,0,0,0,0,0,32,,,7.88,100,90.77,14.66,97.56
35,BC,C,5,0,1,0,31,0,1,0,0,0,0,32,,,14.5,100,97.94,15.19,94.72
35,BC,C,5,1,0,0,32,0,0,0,0,0,0,32,,,7.88,100,90.77,14.66,97.56
35,BC,C,5,1,1,0,31,0,1,0,0,0,0,32,,,14.4,100,97.94,15.19,94.72
35,BC,BC,-5,0,0,0,0,32,0,0,0,0,0,32,,,,62,48.81,18.94,88.59
35,BC,BC,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,11.4,18.94,28.91
35,BC,BC,-5,1,0,0,0,32,0,0,0,0,0,32,,,,36.33,14.33,6,3.94
35,BC,BC,-5,1,1,1,0,0,31,0,0,0,0,32,6.55,8,,100,2.36,6.06,3.41
35,BC,BC,-4,0,0,0,0,32,0,0,0,0,0,32,,,,66.59,55,23.62,126.38
35,BC,BC,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,14.91,23.91,41.91
35,BC,BC,-4,1,0,31,0,1,0,0,0,0,0,32,5,9,,95,79.73,8.97,25.41
35,BC,BC,-4,1,1,31,0,0,1,0,0,0,0,32,5,9,,100,53.4,8.94,12.31
35,BC,BC,-3,0,0,0,0,32,0,0,0,0,0,32,,,,71,60.93,29.44,173.06
35,BC,BC,-3,0,1,1,0,0,31,0,0,0,0,32,26.8,35,,100,18.78,29.16,54.56
35,BC,BC,-3,1,0,28,0,4,0,0,0,0,0,32,5,11,,83.8,68.32,10.81,26.44
35,BC,BC,-3,1,1,30,0,0,2,0,0,0,0,32,5,11,,100,41.08,10.88,12.78
35,BC,BC,-2,0,0,0,0,32,0,0,0,0,0,32,,,,71.96,62.23,30.94,184.59
35,BC,BC,-2,0,1,0,0,0,32,0,0,0,0,32,,,,100,19.9,31.28,55.72
35,BC,BC,-2,1,0,2,0,30,0,0,0,0,0,32,9,14,,52.76,36.1,11.97,33.94
35,BC,BC,-2,1,1,3,0,0,29,0,0,0,0,32,13,14,,100,7.26,12.19,14.88
35,BC,BC,-1,0,0,0,3,29,0,0,0,0,0,32,,,23.05,78.63,70.5,40.94,225.38
35,BC,BC,-1,0,1,0,3,0,29,0,0,0,0,32,,,24.2,100,28.33,40,80.44
35,BC,BC,-1,1,0,3,0,29,0,0,0,0,0,32,9,17,,55.24,39.3,12.94,40.5
35,BC,BC,-1,1,1,1,0,0,31,0,0,0,0,32,8.85,17,,100,7.08,12.47,15.06
35,BC,BC,0,0,0,0,32,0,0,0,0,0,0,32,,,21.3,100,96.7,37.5,250.69
35,BC,BC,0,0,1,2,22,0,8,0,0,0,0,32,60.35,67,30.17,100,82.64,42.28,215.19
35,BC,BC,0,1,0,0,0,32,0,0,0,0,0,32,,,,60.43,44.94,17.31,59.06
35,BC,BC,0,1,1,0,0,0,32,0,0,0,0,32,,,,100,11.03,17.81,26.34
35,BC,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,12.88,100,94.76,24.38,180.19
35,BC,BC,1,0,1,0,29,0,3,0,0,0,0,32,,,20.25,100,96.26,33.06,172.09
35,BC,BC,1,1,0,15,17,0,0,0,0,0,0,32,16.05,27,11.45,100,94.56,22.97,173.62
35,BC,BC,1,1,1,9,11,0,12,0,0,0,0,32,16.4,27,12.4,100,42.43,22.38,121.31
35,BC,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,10.68,100,93.55,20.81,144.84
35,BC,BC,2,0,1,0,29,0,3,0,0,0,0,32,,,16.5,100,98.49,28.38,138.94
35,BC,BC,2,1,0,0,32,0,0,0,0,0,0,32,,,10.68,100,93.55,20.81,144.84
35,BC,BC,2,1,1,6,24,0,2,0,0,0,0,32,36.42,36,15.25,100,86.86,24.59,130.16
35,BC,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,9.07,100,92.27,16.5,117.97
35,BC,BC,3,0,1,0,31,0,1,0,0,0,0,32,,,16.2,100,98.26,24.66,114.53
35,BC,BC,3,1,0,0,32,0,0,0,0,0,0,32,,,9.07,100,92.27,16.5,117.97
35,BC,BC,3,1,1,2,29,0,1,0,0,0,0,32,64.43,51,13.2,100,95.21,23.19,112.41
35,BC,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,7.93,100,90.79,14.81,97.56
35,BC,BC,4,0,1,0,31,0,1,0,0,0,0,32,,,14.5,100,97.96,21.84,94.72
35,BC,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,7.93,100,90.79,14.81,97.56
35,BC,BC,4,1,1,0,31,0,1,0,0,0,0,32,,,14.5,100,97.96,21.84,94.72
35,BC,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,6.93,100,89.32,14.06,81.62
35,BC,BC,5,0,1,0,31,0,1,0,0,0,0,32,,,12.75,100,97.66,19.44,79.25
35,BC,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,6.93,100,89.32,14.06,81.62
35,BC,BC,5,1,1,0,31,0,1,0,0,0,0,32,,,12.75,100,97.66,19.5,79.25
35,BC,BS,-5,0,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,82.5
35,BC,BS,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,13.73,24.56,27.62
35,BC,BS,-5,1,0,32,0,0,0,0,0,0,0,32,4.9,10,,100,84.76,10,16.5
35,BC,BS,-5,1,1,32,0,0,0,0,0,0,0,32,4.9,10,,100,80.55,10,8.22
35,BC,BS,-4,0,0,0,0,32,0,0,0,0,0,32,,,,70.88,60.77,30,114.31
35,BC,BS,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,17.67,30.44,36.81
35,BC,BS,-4,1,0,32,0,0,0,0,0,0,0,32,4.9,12,,100,84.78,12,16.5
35,BC,BS,-4,1,1,31,0,0,1,0,0,0,0,32,4.9,12,,100,53.07,11.94,8.28
35,BC,BS,-3,0,0,0,0,32,0,0,0,0,0,32,,,,74.33,64.41,36,134.06
35,BC,BS,-3,0,1,1,0,0,31,0,0,0,0,32,34.8,45,,100,22.02,36.5,44.22
35,BC,BS,-3,1,0,0,0,32,0,0,0,0,0,32,,,,50.25,30.64,12,8.25
35,BC,BS,-3,1,1,4,0,0,28,0,0,0,0,32,12.7,14,,100,6.66,12.25,8.47
35,BC,BS,-2,0,0,5,10,17,0,0,0,0,0,32,36.05,55,31.35,87.31,80.74,46.84,216.25
35,BC,BS,-2,0,1,2,4,0,26,0,0,0,0,32,39.48,55,33.17,100,33.02,44.19,111.47
35,BC,BS,-2,1,0,0,0,32,0,0,0,0,0,32,,,,50.51,30.99,12,8.69
35,BC,BS,-2,1,1,4,0,0,28,0,0,0,0,32,9.18,17,,100,7.26,12.75,8.69
35,BC,BS,-1,0,0,15,17,0,0,0,0,0,0,32,44.05,68,24.6,100,97.88,55.31,263.69
35,BC,BS,-1,0,1,11,9,0,12,0,0,0,0,32,44.25,68,33.8,100,63.09,56.28,165.53
35,BC,BS,-1,1,0,0,0,32,0,0,0,0,0,32,,,,60.94,45.7,18,49.44
35,BC,BS,-1,1,1,6,0,0,26,0,0,0,0,32,14.5,21,,100,13.32,18.34,31.62
35,BC,BS,0,0,0,0,32,0,0,0,0,0,0,32,,,26.05,100,97.32,44.62,206.22
35,BC,BS,0,0,1,11,18,0,3,0,0,0,0,32,56.5,86,33.6,100,90.17,64.88,163.31
35,BC,BS,0,1,0,32,0,0,0,0,0,0,0,32,16.05,27,,100,95.35,27,122.5
35,BC,BS,0,1,1,15,0,0,17,0,0,0,0,32,16.25,27,,100,26.91,25.25,68.78
35,BC,BS,1,0,0,0,32,0,0,0,0,0,0,32,,,15.48,100,95.71,29.44,148.31
35,BC,BS,1,0,1,3,27,0,2,0,0,0,0,32,72.35,111,24.3,100,97.27,58.38,136.12
35,BC,BS,1,1,0,13,19,0,0,0,0,0,0,32,20.05,34,14.1,100,95.6,28.56,144.56
35,BC,BS,1,1,1,24,8,0,0,0,0,0,0,32,20.38,34,15.08,100,97.66,31.56,92.81
35,BC,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,12.92,100,94.73,24.19,118.97
35,BC,BS,2,0,1,0,29,0,3,0,0,0,0,32,,,19.75,100,98.72,53.06,112.78
35,BC,BS,2,1,0,0,32,0,0,0,0,0,0,32,,,12.92,100,94.72,24.19,118.97
35,BC,BS,2,1,1,13,19,0,0,0,0,0,0,32,28.6,46,17.9,100,97.99,35.44,94.5
35,BC,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,10.92,100,93.68,20.81,97.56
35,BC,BS,3,0,1,0,29,0,3,0,0,0,0,32,,,16.3,100,98.53,46.81,93.38
35,BC,BS,3,1,0,0,32,0,0,0,0,0,0,32,,,10.92,100,93.68,20.81,97.56
35,BC,BS,3,1,1,6,26,0,0,0,0,0,0,32,42.48,66,15.65,100,98.18,38.56,88.19
35,BC,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,9.32,100,92.46,17.06,80.62
35,BC,BS,4,0,1,0,30,0,2,0,0,0,0,32,,,15.48,100,98.31,40.75,78.03
35,BC,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,9.32,100,92.46,17.06,80.62
35,BC,BS,4,1,1,3,29,0,0,0,0,0,0,32,68.4,103,13.45,100,98.19,38.12,76.81
35,BC,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,8.12,100,91.04,15.19,67.22
35,BC,BS,5,0,1,0,31,0,1,0,0,0,0,32,,,14.75,100,98.05,35.94,65.25
35,BC,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,8.12,100,91.04,15.19,67.22
35,BC,BS,5,1,1,0,31,0,1,0,0,0,0,32,,,14.75,100,98.05,35.94,65.25
35,BC,Cap,-5,0,0,0,0,32,0,0,0,0,0,32,,,,74.38,62.72,36,188.25
35,BC,Cap,-5,0,1,3,0,0,29,0,0,0,0,32,42.55,48,,100,23.11,38.19,76.25
35,BC,Cap,-5,1,0,0,0,32,0,0,0,0,0,32,,,,49.85,30.58,12,12.47
35,BC,Cap,-5,1,1,8,0,0,24,0,0,0,0,32,16.65,15,,100,7.27,12.75,12.44
35,BC,Cap,-4,0,0,7,10,15,0,0,0,0,0,32,36.05,58,32.75,89.26,84.74,53.66,367.31
35,BC,Cap,-4,0,1,7,2,0,23,0,0,0,0,32,36.35,58,33.9,100,36.64,47.31,195.59
35,BC,Cap,-4,1,0,32,0,0,0,0,0,0,0,32,8.95,18,,100,82.7,18,45.75
35,BC,Cap,-4,1,1,32,0,0,0,0,0,0,0,32,8.85,18,,100,89.6,18,34.09
35,BC,Cap,-3,0,0,0,32,0,0,0,0,0,0,32,,,30.3,100,97.69,52.5,360.88
35,BC,Cap,-3,0,1,11,12,0,9,0,0,0,0,32,44.2,69,31.1,100,69.96,58.59,241.19
35,BC,Cap,-3,1,0,31,0,1,0,0,0,0,0,32,14.7,22,,94.64,81.45,21.94,115.88
35,BC,Cap,-3,1,1,11,0,0,21,0,0,0,0,32,14.55,22,,100,15.24,19.44,62.56
35,BC,Cap,-2,0,0,0,32,0,0,0,0,0,0,32,,,21.55,100,96.72,37.69,251.69
35,BC,Cap,-2,0,1,11,20,0,1,0,0,0,0,32,52.4,84,29.78,100,94.96,59.81,203.78
35,BC,Cap,-2,1,0,23,9,0,0,0,0,0,0,32,16.05,26,14.7,100,95.25,25.44,178.59
35,BC,Cap,-2,1,1,19,3,0,10,0,0,0,0,32,16.2,26,15.65,100,38.12,25.19,103.66
35,BC,Cap,-1,0,0,0,32,0,0,0,0,0,0,32,,,16.05,100,95.61,28.31,185.97
35,BC,Cap,-1,0,1,6,25,0,1,0,0,0,0,32,68.35,104,23.6,100,96.72,56.81,168.16
35,BC,Cap,-1,1,0,15,17,0,0,0,0,0,0,32,20.05,32,12.2,100,95.42,26.44,178.47
35,BC,Cap,-1,1,1,23,9,0,0,0,0,0,0,32,20.35,32,15.7,100,97.52,29.56,115.16
35,BC,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,12.55,100,94.37,23.44,142.81
35,BC,Cap,0,0,1,4,28,0,0,0,0,0,0,32,84.48,132,19.27,100,98.58,51.75,134.41
35,BC,Cap,0,1,0,0,32,0,0,0,0,0,0,32,,,12.55,100,94.37,23.44,142.81
35,BC,Cap,0,1,1,16,16,0,0,0,0,0,0,32,24.35,41,15,100,97.62,32.88,109.03
35,BC,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,8.12,100,91.16,15.19,103.03
35,BC,Cap,1,0,1,0,31,0,1,0,0,0,0,32,,,15.05,100,98.04,37.69,100.03
35,BC,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,8.12,100,91.16,15.19,103.03
35,BC,Cap,1,1,1,6,26,0,0,0,0,0,0,32,32.45,53,11.05,100,97.41,29.44,93.5
35,BC,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,6.93,100,89.32,14.06,82.62
35,BC,Cap,2,0,1,0,31,0,1,0,0,0,0,32,,,12.75,100,97.66,32.62,80.22
35,BC,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,6.93,100,89.32,14.06,82.62
35,BC,Cap,2,1,1,3,29,0,0,0,0,0,0,32,44.35,71,9.45,100,97.32,28.78,78.44
35,BC,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,5.93,100,87.29,12.38,67.69
35,BC,Cap,3,0,1,0,31,0,1,0,0,0,0,32,,,9.85,100,97.19,27.75,65.72
35,BC,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,5.93,100,87.29,12.38,67.69
35,BC,Cap,3,1,1,1,31,0,0,0,0,0,0,32,64.4,101,9.85,100,97.05,26.59,65.72
35,BC,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,5.03,100,84.98,9.75,55.75
35,BC,Cap,4,0,1,0,31,0,1,0,0,0,0,32,,,8.75,100,96.87,24.56,54.12
35,BC,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,5.03,100,84.98,9.75,55.75
35,BC,Cap,4,1,1,0,31,0,1,0,0,0,0,32,,,8.75,100,96.87,24.56,54.12
35,BC,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.62,9.38,46.81
35,BC,Cap,5,0,1,0,31,0,1,0,0,0,0,32,,,7.45,100,96.37,21.94,45.44
35,BC,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.62,9.38,46.81
35,BC,Cap,5,1,1,0,31,0,1,0,0,0,0,32,,,7.45,100,96.37,21.94,45.44
35,BC,T,-5,0,0,1,16,15,0,0,0,0,0,32,48.05,74,34.22,90.5,85.22,58,541.44
35,BC,T,-5,0,1,4,4,0,24,0,0,0,0,32,48.28,74,35.95,100,42.01,60.59,270.28
35,BC,T,-5,1,0,0,0,32,0,0,0,0,0,32,,,,59.85,44.74,18,78.88
35,BC,T,-5,1,1,11,0,0,21,0,0,0,0,32,26.5,23,,100,12.97,19.84,34.53
35,BC,T,-4,0,0,0,32,0,0,0,0,0,0,32,,,24.8,100,97.18,43.5,391.5
35,BC,T,-4,0,1,4,20,0,8,0,0,0,0,32,56.42,88,34.9,100,74.54,61.25,301.44
35,BC,T,-4,1,0,16,0,16,0,0,0,0,0,32,16.05,27,,78.98,65.4,25.5,183.88
35,BC,T,-4,1,1,15,0,0,17,0,0,0,0,32,18.6,27,,100,22.92,25.41,96.31
35,BC,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,16.05,100,95.61,28.31,247
35,BC,T,-3,0,1,4,25,0,3,0,0,0,0,32,68.38,106,23.7,100,90.3,55.81,222.97
35,BC,T,-3,1,0,15,17,0,0,0,0,0,0,32,20.05,33,12.2,100,95.42,26.91,237.31
35,BC,T,-3,1,1,13,9,0,10,0,0,0,0,32,20.15,33,15.7,100,40.67,28.22,147.31
35,BC,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,11.55,100,93.82,20.06,172.44
35,BC,T,-2,0,1,2,29,0,1,0,0,0,0,32,84.32,129,17.7,100,96.02,47.62,163.16
35,BC,T,-2,1,0,0,32,0,0,0,0,0,0,32,,,11.55,100,93.82,20.06,172.44
35,BC,T,-2,1,1,11,18,0,3,0,0,0,0,32,24.3,40,14.4,100,72.32,30.62,135.25
35,BC,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,8.8,100,91.91,16.69,127.5
35,BC,T,-1,0,1,0,30,0,2,0,0,0,0,32,,,13.7,100,98.19,41.25,123.31
35,BC,T,-1,1,0,0,32,0,0,0,0,0,0,32,,,8.8,100,91.91,16.69,127.5
35,BC,T,-1,1,1,6,25,0,1,0,0,0,0,32,32.3,49,12.45,100,88.58,30.38,113.72
35,BC,T,0,0,0,0,32,0,0,0,0,0,0,32,,,6.8,100,89.68,14.81,98.03
35,BC,T,0,0,1,0,31,0,1,0,0,0,0,32,,,12.85,100,97.75,34.31,95.03
35,BC,T,0,1,0,0,32,0,0,0,0,0,0,32,,,6.8,100,89.68,14.81,98.03
35,BC,T,0,1,1,4,28,0,0,0,0,0,0,32,40.4,62,10.2,100,97.24,28.38,91.62
35,BC,T,1,0,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,9.75,70.69
35,BC,T,1,0,1,0,31,0,1,0,0,0,0,32,,,8.3,100,96.73,23.81,68.62
35,BC,T,1,1,0,0,32,0,0,0,0,0,0,32,,,4.8,100,84.28,9.75,70.69
35,BC,T,1,1,1,1,31,0,0,0,0,0,0,32,52.35,80,8.3,100,96.44,22,68.62
35,BC,T,2,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,9.19,56.75
35,BC,T,2,0,1,0,31,0,1,0,0,0,0,32,,,6.05,100,96.17,20.81,55.09
35,BC,T,2,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.67,9.19,56.75
35,BC,T,2,1,1,1,31,0,0,0,0,0,0,32,68.45,108,6.05,100,95.94,19.88,55.09
35,BC,T,3,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.02,7.69,46.28
35,BC,T,3,0,1,0,31,0,1,0,0,0,0,32,,,5.2,100,95.75,18.75,44.94
35,BC,T,3,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.02,7.69,46.28
35,BC,T,3,1,1,0,31,0,1,0,0,0,0,32,,,5.2,100,95.75,18.75,44.94
35,BC,T,4,0,0,0,32,0,0,0,0,0,0,32,,,2.88,100,74.66,6.94,38.34
35,BC,T,4,0,1,0,31,0,1,0,0,0,0,32,,,4.6,100,95.14,16.5,37.22
35,BC,T,4,1,0,0,32,0,0,0,0,0,0,32,,,2.88,100,74.66,6.94,38.34
35,BC,T,4,1,1,0,31,0,1,0,0,0,0,32,,,4.6,100,95.14,16.5,37.22
35,BC,T,5,0,0,0,32,0,0,0,0,0,0,32,,,2.48,100,71.51,6,31.88
35,BC,T,5,0,1,0,31,0,1,0,0,0,0,32,,,3.45,100,94.5,14.81,30.94
35,BC,T,5,1,0,0,32,0,0,0,0,0,0,32,,,2.48,100,71.51,6,31.88
35,BC,T,5,1,1,0,31,0,1,0,0,0,0,32,,,3.45,100,94.5,14.81,30.94
35,BC,I,-5,0,0,27,0,5,0,0,26,26,0,32,0.95,6,,59.06,26.37,5.81,0.78
35,BC,I,-5,0,1,27,0,0,5,0,26,26,0,32,0.8,6,,100,6.41,5.78,1.28
35,BC,I,-5,1,0,32,0,0,0,0,32,32,0,32,0.98,2,,100,35.35,2,0.38
35,BC,I,-5,1,1,32,0,0,0,0,32,32,0,32,0.98,2,,100,52.71,2,0.44
35,BC,I,-4,0,0,5,0,27,0,0,0,0,0,32,6.75,7,,44.56,23.11,6.03,2.75
35,BC,I,-4,0,1,4,0,0,28,0,0,0,0,32,5.07,7,,100,3.4,6.03,2.53
35,BC,I,-4,1,0,32,0,0,0,0,32,32,0,32,0.98,2,,100,35.35,2,0.38
35,BC,I,-4,1,1,32,0,0,0,0,32,32,0,32,0.98,2,,100,52.71,2,0.44
35,BC,I,-3,0,0,7,0,25,0,0,0,0,0,32,5.15,8,,46.05,25.26,6.5,2.78
35,BC,I,-3,0,1,6,0,0,26,0,0,0,0,32,5.82,8,,100,4.18,6.41,3.38
35,BC,I,-3,1,0,32,0,0,0,0,32,32,0,32,0.98,3,,100,35.29,3,0.38
35,BC,I,-3,1,1,32,0,0,0,0,32,32,0,32,0.98,3,,100,52.86,3,0.44
35,BC,I,-2,0,0,31,0,1,0,0,0,0,0,32,4.05,10,,94.06,76.06,9.97,13.31
35,BC,I,-2,0,1,26,0,0,6,0,0,0,0,32,8.38,10,,100,41.79,9.78,21.59
35,BC,I,-2,1,0,32,0,0,0,0,32,32,0,32,0.98,3,,100,35.29,3,0.38
35,BC,I,-2,1,1,32,0,0,0,0,32,32,0,32,0.98,3,,100,52.86,3,0.44
35,BC,I,-1,0,0,32,0,0,0,0,0,0,0,32,4.05,12,,100,84.44,12,15.97
35,BC,I,-1,0,1,32,0,0,0,0,0,0,0,32,12.35,12,,100,96.93,12,32.38
35,BC,I,-1,1,0,32,0,0,0,0,31,31,0,32,0.98,4,,100,39.39,4,0.66
35,BC,I,-1,1,1,32,0,0,0,0,31,31,0,32,0.98,4,,100,57.33,4,0.97
35,BC,I,0,0,0,32,0,0,0,0,0,0,0,32,8.05,15,,100,90.72,15,29.22
35,BC,I,0,0,1,32,0,0,0,0,0,0,0,32,24.35,15,,100,97.88,15,46.03
35,BC,I,0,1,0,32,0,0,0,0,31,31,0,32,0.98,5,,100,39.57,5,0.66
35,BC,I,0,1,1,32,0,0,0,0,29,29,0,32,1,5,,100,63.96,5,1.81
35,BC,I,1,0,0,32,0,0,0,0,0,0,0,32,12.05,19,,100,93.8,19,51.03
35,BC,I,1,0,1,32,0,0,0,0,0,0,0,32,36.35,19,,100,98.57,19,73.31
35,BC,I,1,1,0,32,0,0,0,0,26,26,0,32,1.05,6,,100,56.05,6,2.69
35,BC,I,1,1,1,32,0,0,0,0,26,26,0,32,1,6,,100,80.17,6,5.75
35,BC,I,2,0,0,32,0,0,0,0,0,0,0,32,16.05,26,,100,95.35,26,69.16
35,BC,I,2,0,1,27,5,0,0,0,0,0,0,32,52.35,26,41.95,100,98.95,25.16,95.12
35,BC,I,2,1,0,32,0,0,0,0,0,0,0,32,4.05,8,,100,81.56,8,14.88
35,BC,I,2,1,1,32,0,0,0,0,0,0,0,32,8.35,8,,100,95.78,8,23.5
35,BC,I,3,0,0,32,0,0,0,0,0,0,0,32,20.05,36,,100,96.41,36,90.41
35,BC,I,3,0,1,17,8,0,7,0,0,0,0,32,40.25,36,35.72,100,99.2,31.41,116.25
35,BC,I,3,1,0,32,0,0,0,0,0,0,0,32,4.05,12,,100,84.44,12,17.97
35,BC,I,3,1,1,32,0,0,0,0,0,0,0,32,12.35,12,,100,96.93,12,35.5
35,BC,I,4,0,0,15,17,0,0,0,0,0,0,32,36.05,57,27.25,100,97.63,49.56,137.31
35,BC,I,4,0,1,1,20,0,11,0,0,0,0,32,52.35,57,42.05,100,99.24,34.28,121.19
35,BC,I,4,1,0,32,0,0,0,0,0,0,0,32,8.05,18,,100,91.51,18,36.03
35,BC,I,4,1,1,28,4,0,0,0,0,0,0,32,26.42,18,28.42,100,98.16,17.06,55.31
35,BC,I,5,0,0,0,32,0,0,0,0,0,0,32,,,24.12,100,97.32,44.56,120.44
35,BC,I,5,0,1,0,23,0,9,0,0,0,0,32,,,35.75,100,99.17,30.97,105.62
35,BC,I,5,1,0,32,0,0,0,0,0,0,0,32,20.05,34,,100,96.3,34,87.78
35,BC,I,5,1,1,14,14,0,4,0,0,0,0,32,54.28,34,30.62,100,99.1,28.38,97.25
35,BS,F,-5,0,0,32,0,0,0,0,3,3,0,32,1.6,4,,100,54.23,4,1.75
35,BS,F,-5,0,1,32,0,0,0,0,3,3,0,32,1.55,4,,100,63.23,4,1.22
35,BS,F,-5,1,0,32,0,0,0,32,32,30,0,32,0.38,1,,100,35.02,1,0.16
35,BS,F,-5,1,1,32,0,0,0,32,32,30,0,32,0.38,1,,100,38.41,1,0.09
35,BS,F,-4,0,0,32,0,0,0,0,3,3,0,32,1.6,4,,100,54.23,4,1.75
35,BS,F,-4,0,1,32,0,0,0,0,3,3,0,32,1.55,4,,100,63.23,4,1.22
35,BS,F,-4,1,0,32,0,0,0,0,22,20,0,32,0.48,2,,100,30.95,2,0.22
35,BS,F,-4,1,1,32,0,0,0,0,22,20,0,32,0.48,2,,100,52.78,2,0.19
35,BS,F,-3,0,0,32,0,0,0,0,0,0,0,32,2.75,5,,100,67.4,5,2.66
35,BS,F,-3,0,1,32,0,0,0,0,0,0,0,32,2.75,5,,100,70.01,5,1.94
35,BS,F,-3,1,0,32,0,0,0,0,22,20,0,32,0.48,2,,100,30.95,2,0.22
35,BS,F,-3,1,1,32,0,0,0,0,22,20,0,32,0.48,2,,100,52.78,2,0.19
35,BS,F,-2,0,0,32,0,0,0,0,0,0,0,32,2.78,6,,100,68.35,6,3.38
35,BS,F,-2,0,1,32,0,0,0,0,0,0,0,32,2.8,6,,100,68.2,6,2.12
35,BS,F,-2,1,0,32,0,0,0,0,22,20,0,32,0.48,2,,100,40.86,2,0.56
35,BS,F,-2,1,1,32,0,0,0,0,22,20,0,32,0.48,2,,100,55.22,2,0.62
35,BS,F,-1,0,0,32,0,0,0,0,0,0,0,32,4,7,,100,72.51,7,4.03
35,BS,F,-1,0,1,32,0,0,0,0,0,0,0,32,4.03,7,,100,68.69,7,2.81
35,BS,F,-1,1,0,32,0,0,0,0,11,11,0,32,1.55,3,,100,49,3,0.88
35,BS,F,-1,1,1,32,0,0,0,0,12,11,0,32,1.5,3,,100,55.97,3,0.69
35,BS,F,0,0,0,32,0,0,0,0,0,0,0,32,4.05,9,,100,74.89,9,6.19
35,BS,F,0,0,1,32,0,0,0,0,0,0,0,32,4.07,9,,100,70.67,9,4.03
35,BS,F,0,1,0,32,0,0,0,0,11,11,0,32,1.55,3,,100,49,3,0.88
35,BS,F,0,1,1,32,0,0,0,0,12,11,0,32,1.5,3,,100,55.97,3,0.69
35,BS,F,1,0,0,26,0,6,0,0,0,0,0,32,6.65,12,,87.28,55.88,11.75,8.94
35,BS,F,1,0,1,32,0,0,0,0,0,0,0,32,6.62,12,,100,60.61,12,5.72
35,BS,F,1,1,0,32,0,0,0,0,3,3,0,32,1.6,4,,100,54.23,4,1.94
35,BS,F,1,1,1,32,0,0,0,0,3,3,0,32,1.55,4,,100,63.23,4,1.31
35,BS,F,2,0,0,28,0,4,0,0,0,0,0,32,7.98,15,,92.72,66.84,14.84,14.84
35,BS,F,2,0,1,32,0,0,0,0,0,0,0,32,9.1,15,,100,66.64,15,9.75
35,BS,F,2,1,0,32,0,0,0,0,0,0,0,32,2.75,5,,100,67.4,5,3.06
35,BS,F,2,1,1,32,0,0,0,0,0,0,0,32,2.75,5,,100,70.01,5,2.06
35,BS,F,3,0,0,12,0,20,0,0,0,0,0,32,12.12,22,,79.28,45.52,20.62,15
35,BS,F,3,0,1,32,0,0,0,0,0,0,0,32,13.05,22,,100,54.99,22,12.44
35,BS,F,3,1,0,32,0,0,0,0,0,0,0,32,2.8,7,,100,69.35,7,3.53
35,BS,F,3,1,1,32,0,0,0,0,0,0,0,32,2.85,7,,100,68.43,7,2.75
35,BS,F,4,0,0,2,0,30,0,0,0,0,0,32,15.23,34,,74.7,41.14,29.72,18.53
35,BS,F,4,0,1,32,0,0,0,0,0,0,0,32,18.6,34,,100,58.12,34,22.28
35,BS,F,4,1,0,31,0,1,0,0,0,0,0,32,3.95,11,,96,68.88,10.94,5.38
35,BS,F,4,1,1,32,0,0,0,0,0,0,0,32,5.3,11,,100,69.18,11,5.72
35,BS,F,5,0,0,20,0,12,0,0,0,0,0,32,20.05,66,,91.48,79.83,65,82.28
35,BS,F,5,0,1,32,0,0,0,0,0,0,0,32,29.2,66,,100,68.22,66,66.91
35,BS,F,5,1,0,32,0,0,0,0,0,0,0,32,6.55,21,,99.98,84.2,21,16.19
35,BS,F,5,1,1,32,0,0,0,0,0,0,0,32,11.1,21,,100,54.9,21,14.44
35,BS,D,-5,0,0,32,0,0,0,0,0,0,0,32,1.55,6,,100,52.12,6,1
35,BS,D,-5,0,1,32,0,0,0,0,0,0,0,32,1.55,6,,100,57.44,6,1.12
35,BS,D,-5,1,0,32,0,0,0,0,32,31,0,32,0.35,2,,100,27.64,2,0.06
35,BS,D,-5,1,1,32,0,0,0,0,32,31,0,32,0.35,2,,100,31.43,2,0.09
35,BS,D,-4,0,0,32,0,0,0,0,0,0,0,32,1.55,7,,100,59.05,7,1.59
35,BS,D,-4,0,1,32,0,0,0,0,0,0,0,32,1.55,7,,100,65.79,7,1.44
35,BS,D,-4,1,0,32,0,0,0,0,32,31,0,32,0.35,2,,100,27.64,2,0.06
35,BS,D,-4,1,1,32,0,0,0,0,32,31,0,32,0.35,2,,100,31.43,2,0.09
35,BS,D,-3,0,0,32,0,0,0,0,0,0,0,32,2.75,8,,100,65.47,8,2.62
35,BS,D,-3,0,1,32,0,0,0,0,0,0,0,32,2.8,8,,100,69.39,8,1.84
35,BS,D,-3,1,0,32,0,0,0,0,28,27,0,32,0.35,3,,100,20,3,0.06
35,BS,D,-3,1,1,32,0,0,0,0,28,27,0,32,0.35,3,,100,28.66,3,0.09
35,BS,D,-2,0,0,32,0,0,0,0,0,0,0,32,2.8,10,,100,66.24,10,3.09
35,BS,D,-2,0,1,32,0,0,0,0,0,0,0,32,2.82,10,,100,66.91,10,2.22
35,BS,D,-2,1,0,32,0,0,0,0,28,27,0,32,0.35,3,,100,20,3,0.06
35,BS,D,-2,1,1,32,0,0,0,0,28,27,0,32,0.35,3,,100,28.66,3,0.09
35,BS,D,-1,0,0,32,0,0,0,0,0,0,0,32,4.05,12,,100,73.85,12,4.31
35,BS,D,-1,0,1,32,0,0,0,0,0,0,0,32,4.1,12,,100,67.22,12,3.22
35,BS,D,-1,1,0,32,0,0,0,0,15,15,0,32,1.52,4,,100,29.67,4,0.25
35,BS,D,-1,1,1,32,0,0,0,0,15,15,0,32,1.48,4,,100,52.86,4,0.5
35,BS,D,0,0,0,32,0,0,0,0,0,0,0,32,5.35,15,,100,74.32,15,6.06
35,BS,D,0,0,1,32,0,0,0,0,0,0,0,32,5.3,15,,100,68.76,15,4.47
35,BS,D,0,1,0,32,0,0,0,0,0,0,0,32,1.55,5,,100,53.03,5,0.94
35,BS,D,0,1,1,32,0,0,0,0,0,0,0,32,1.52,5,,100,58.9,5,1.12
35,BS,D,1,0,0,30,0,2,0,0,0,0,0,32,6.65,19,,95.16,68.48,18.94,10.22
35,BS,D,1,0,1,32,0,0,0,0,0,0,0,32,6.6,19,,100,70.84,19,6.47
35,BS,D,1,1,0,32,0,0,0,0,0,0,0,32,1.55,6,,100,56.61,6,1.53
35,BS,D,1,1,1,32,0,0,0,0,0,0,0,32,1.5,6,,100,63.93,6,1.44
35,BS,D,2,0,0,30,0,2,0,0,0,0,0,32,9.15,25,,96.4,68.57,24.91,15.16
35,BS,D,2,0,1,32,0,0,0,0,0,0,0,32,9.2,25,,100,67.13,25,10.03
35,BS,D,2,1,0,32,0,0,0,0,0,0,0,32,2.75,8,,100,65.47,8,3
35,BS,D,2,1,1,32,0,0,0,0,0,0,0,32,2.8,8,,100,69.39,8,1.97
35,BS,D,3,0,0,19,0,13,0,0,0,0,0,32,13.4,36,,86.53,55.09,34.84,20.59
35,BS,D,3,0,1,32,0,0,0,0,0,0,0,32,14.18,36,,100,60.52,36,12.78
35,BS,D,3,1,0,32,0,0,0,0,0,0,0,32,2.78,11,,100,71.08,11,3.59
35,BS,D,3,1,1,32,0,0,0,0,0,0,0,32,4.05,11,,100,68.39,11,3
35,BS,D,4,0,0,0,0,32,0,0,0,0,0,32,,,,77.55,50.83,49.16,36.53
35,BS,D,4,0,1,32,0,0,0,0,0,0,0,32,21.1,57,,100,59.26,57,29.94
35,BS,D,4,1,0,32,0,0,0,0,0,0,0,32,6.72,18,,99.63,62.22,18,5.12
35,BS,D,4,1,1,32,0,0,0,0,0,0,0,32,5.95,18,,100,74.34,18,5.5
35,BS,D,5,0,0,16,16,0,0,0,0,0,0,32,33.8,110,32.62,100,97.77,108.22,148.06
35,BS,D,5,0,1,29,3,0,0,0,0,0,0,32,33.95,110,33.9,100,86.11,109.44,106
35,BS,D,5,1,0,31,0,1,0,0,0,0,0,32,10.4,34,,98.51,78.97,33.97,27.03
35,BS,D,5,1,1,32,0,0,0,0,0,0,0,32,12.92,34,,100,63.92,34,20.31
35,BS,C,-5,0,0,32,0,0,0,0,0,0,0,32,2.75,9,,100,63.96,9,6.66
35,BS,C,-5,0,1,32,0,0,0,0,0,0,0,32,2.8,9,,100,71.77,9,5.94
35,BS,C,-5,1,0,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.63,3,0.19
35,BS,C,-5,1,1,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.63,3,0.19
35,BS,C,-4,0,0,32,0,0,0,0,0,0,0,32,2.75,10,,100,63.96,10,6.66
35,BS,C,-4,0,1,32,0,0,0,0,0,0,0,32,2.8,10,,100,71.9,10,6.22
35,BS,C,-4,1,0,32,0,0,0,0,27,27,0,32,0.35,4,,100,18.99,4,0.19
35,BS,C,-4,1,1,32,0,0,0,0,27,27,0,32,0.35,4,,100,28.66,4,0.19
35,BS,C,-3,0,0,32,0,0,0,0,0,0,0,32,4,13,,100,81.35,13,15.09
35,BS,C,-3,0,1,32,0,0,0,0,0,0,0,32,4.05,13,,100,73.96,13,10.09
35,BS,C,-3,1,0,32,0,0,0,0,27,27,0,32,0.35,4,,100,18.99,4,0.19
35,BS,C,-3,1,1,32,0,0,0,0,27,27,0,32,0.35,4,,100,28.66,4,0.19
35,BS,C,-2,0,0,32,0,0,0,0,0,0,0,32,4,15,,100,81.35,15,15.09
35,BS,C,-2,0,1,32,0,0,0,0,0,0,0,32,4.05,15,,100,72.34,15,10.09
35,BS,C,-2,1,0,32,0,0,0,0,0,0,0,32,1.55,5,,100,49.05,5,1.12
35,BS,C,-2,1,1,32,0,0,0,0,0,0,0,32,1.52,5,,100,56.73,5,1.69
35,BS,C,-1,0,0,32,0,0,0,0,0,0,0,32,5.3,19,,100,80.46,19,24.19
35,BS,C,-1,0,1,32,0,0,0,0,0,0,0,32,5.3,19,,100,77.29,19,15.47
35,BS,C,-1,1,0,32,0,0,0,0,0,0,0,32,1.55,6,,100,49.05,6,1.12
35,BS,C,-1,1,1,32,0,0,0,0,0,0,0,32,1.55,6,,100,56.78,6,1.69
35,BS,C,0,0,0,32,0,0,0,0,0,0,0,32,6.55,23,,100,88.57,23,33.56
35,BS,C,0,0,1,32,0,0,0,0,0,0,0,32,6.55,23,,100,78.69,23,21.06
35,BS,C,0,1,0,32,0,0,0,0,0,0,0,32,1.5,8,,100,57.99,8,3.66
35,BS,C,0,1,1,32,0,0,0,0,0,0,0,32,1.5,8,,100,65.57,8,3.72
35,BS,C,1,0,0,32,0,0,0,0,0,0,0,32,9.15,30,,100,83.93,30,55.78
35,BS,C,1,0,1,32,0,0,0,0,0,0,0,32,9.15,30,,100,71.61,30,30
35,BS,C,1,1,0,32,0,0,0,0,0,0,0,32,2.75,10,,100,63.96,10,7.5
35,BS,C,1,1,1,32,0,0,0,0,0,0,0,32,2.8,10,,100,71.9,10,6.53
35,BS,C,2,0,0,32,0,0,0,0,0,0,0,32,13.32,40,,99.98,69.76,40,74.62
35,BS,C,2,0,1,32,0,0,0,0,0,0,0,32,11.78,40,,100,65.16,40,37.06
35,BS,C,2,1,0,32,0,0,0,0,0,0,0,32,4,13,,100,81.35,13,17.25
35,BS,C,2,1,1,32,0,0,0,0,0,0,0,32,4.05,13,,100,73.96,13,10.62
35,BS,C,3,0,0,8,13,11,0,0,0,0,0,32,18.55,57,12.95,89.22,69.67,50.91,138.59
35,BS,C,3,0,1,22,10,0,0,0,0,0,0,32,18,57,14.15,100,70.84,53.75,91.28
35,BS,C,3,1,0,32,0,0,0,0,0,0,0,32,5.3,18,,100,78.95,18,16.22
35,BS,C,3,1,1,32,0,0,0,0,0,0,0,32,5.3,18,,100,78.49,18,15.88
35,BS,C,4,0,0,0,32,0,0,0,0,0,0,32,,,12.27,100,94.46,44.72,168.25
35,BS,C,4,0,1,8,24,0,0,0,0,0,0,32,28.62,90,16.58,100,89.42,61.91,147.16
35,BS,C,4,1,0,32,0,0,0,0,0,0,0,32,7.9,28,,100,76.99,28,63.66
35,BS,C,4,1,1,32,0,0,0,0,0,0,0,32,7.95,28,,100,74.88,28,45.19
35,BS,C,5,0,0,0,32,0,0,0,0,0,0,32,,,10.48,100,93.42,38.59,140.38
35,BS,C,5,0,1,3,29,0,0,0,0,0,0,32,53.95,176,14.3,100,97.67,65.09,138.44
35,BS,C,5,1,0,0,32,0,0,0,0,0,0,32,,,10.48,100,93.42,38.59,140.38
35,BS,C,5,1,1,13,19,0,0,0,0,0,0,32,16.45,55,10.4,100,91.4,45.5,114.91
35,BS,BC,-5,0,0,32,0,0,0,0,0,0,0,32,7.9,25,,100,79.66,25,33.56
35,BS,BC,-5,0,1,32,0,0,0,0,0,0,0,32,7.9,25,,100,70.17,25,21.06
35,BS,BC,-5,1,0,32,0,0,0,0,0,0,0,32,1.5,8,,100,54.41,8,3
35,BS,BC,-5,1,1,32,0,0,0,0,0,0,0,32,1.5,8,,100,62.92,8,3.19
35,BS,BC,-4,0,0,32,0,0,0,0,0,0,0,32,9.15,29,,100,81.7,29,47.16
35,BS,BC,-4,0,1,32,0,0,0,0,0,0,0,32,9.15,29,,100,71.45,29,27.19
35,BS,BC,-4,1,0,32,0,0,0,0,0,0,0,32,2.75,9,,100,64.03,9,6.47
35,BS,BC,-4,1,1,32,0,0,0,0,0,0,0,32,2.8,9,,100,71.16,9,5.59
35,BS,BC,-3,0,0,32,0,0,0,0,0,0,0,32,10.4,35,,100,85.1,35,63.47
35,BS,BC,-3,0,1,32,0,0,0,0,0,0,0,32,10.4,35,,100,74.8,35,32.34
35,BS,BC,-3,1,0,32,0,0,0,0,0,0,0,32,2.75,11,,100,63.96,11,6.47
35,BS,BC,-3,1,1,32,0,0,0,0,0,0,0,32,2.8,11,,100,71.12,11,5.59
35,BS,BC,-2,0,0,32,0,0,0,0,0,0,0,32,13.15,43,,100,76,43,76.97
35,BS,BC,-2,0,1,32,0,0,0,0,0,0,0,32,12.95,43,,100,68.4,43,39
35,BS,BC,-2,1,0,32,0,0,0,0,0,0,0,32,4,14,,100,81.29,14,15.09
35,BS,BC,-2,1,1,32,0,0,0,0,0,0,0,32,4.05,14,,100,74.04,14,10.09
35,BS,BC,-1,0,0,32,0,0,0,0,0,0,0,32,17.1,53,,99.89,72.7,53,107.44
35,BS,BC,-1,0,1,32,0,0,0,0,0,0,0,32,16.7,53,,100,65.21,53,48.91
35,BS,BC,-1,1,0,32,0,0,0,0,0,0,0,32,5.4,17,,100,69.99,17,15.09
35,BS,BC,-1,1,1,32,0,0,0,0,0,0,0,32,5.4,17,,100,60.87,17,10.09
35,BS,BC,0,0,0,2,0,30,0,0,0,0,0,32,21.1,67,,80.1,57.33,64.41,137.81
35,BS,BC,0,0,1,32,0,0,0,0,0,0,0,32,20.48,67,,100,64.37,67,61.16
35,BS,BC,0,1,0,32,0,0,0,0,0,0,0,32,6.7,21,,100,67.89,21,23.81
35,BS,BC,0,1,1,32,0,0,0,0,0,0,0,32,6.65,21,,100,66.13,21,15.09
35,BS,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,17.88,100,96.32,67.38,260.34
35,BS,BC,1,0,1,16,16,0,0,0,0,0,0,32,26.75,87,17.9,100,84.6,76.75,193.41
35,BS,BC,1,1,0,32,0,0,0,0,0,0,0,32,8,27,,100,62.85,27,14.62
35,BS,BC,1,1,1,32,0,0,0,0,0,0,0,32,7.9,27,,100,71.45,27,21.25
35,BS,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,14.68,100,95.44,54.38,209.06
35,BS,BC,2,0,1,8,24,0,0,0,0,0,0,32,35.38,116,20.25,100,93.45,77.12,185.97
35,BS,BC,2,1,0,32,0,0,0,0,0,0,0,32,10.05,36,,100,91.69,36,114.38
35,BS,BC,2,1,1,32,0,0,0,0,0,0,0,32,10.35,36,,100,84.95,36,78.41
35,BS,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,12.27,100,94.51,45.12,170.72
35,BS,BC,3,0,1,3,29,0,0,0,0,0,0,32,51.4,166,17.2,100,97.95,74.19,165.16
35,BS,BC,3,1,0,15,17,0,0,0,0,0,0,32,15.05,51,10.85,100,94.23,43.53,163.22
35,BS,BC,3,1,1,21,11,0,0,0,0,0,0,32,15.15,51,11.6,100,93.79,47.09,123.59
35,BS,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,10.48,100,93.42,38.75,141.38
35,BS,BC,4,0,1,0,32,0,0,0,0,0,0,32,,,14.9,100,97.79,68.75,141.38
35,BS,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,10.48,100,93.42,38.75,141.38
35,BS,BC,4,1,1,7,25,0,0,0,0,0,0,32,23.9,80,14.05,100,97.13,53.62,128.16
35,BS,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,9.12,100,92.29,33,117.97
35,BS,BC,5,0,1,0,32,0,0,0,0,0,0,32,,,12.52,100,97.35,57.88,117.97
35,BS,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,9.12,100,92.29,33,117.97
35,BS,BC,5,1,1,3,29,0,0,0,0,0,0,32,48.95,157,12.15,100,97.28,56.22,116.5
35,BS,BS,-5,0,0,32,0,0,0,0,0,0,0,32,9.15,31,,100,80.19,31,30.12
35,BS,BS,-5,0,1,32,0,0,0,0,0,0,0,32,9.15,31,,100,69.23,31,17
35,BS,BS,-5,1,0,32,0,0,0,0,0,0,0,32,2.7,10,,100,63.88,10,4
35,BS,BS,-5,1,1,32,0,0,0,0,0,0,0,32,2.8,10,,100,64.94,10,3.19
35,BS,BS,-4,0,0,32,0,0,0,0,0,0,0,32,11.85,37,,100,74.73,37,42.31
35,BS,BS,-4,0,1,32,0,0,0,0,0,0,0,32,11.7,37,,100,67.09,37,21.59
35,BS,BS,-4,1,0,32,0,0,0,0,0,0,0,32,2.7,12,,100,63.88,12,4
35,BS,BS,-4,1,1,32,0,0,0,0,0,0,0,32,2.8,12,,100,65.38,12,3.19
35,BS,BS,-3,0,0,32,0,0,0,0,0,0,0,32,14.6,45,,100,67.39,45,50.19
35,BS,BS,-3,0,1,32,0,0,0,0,0,0,0,32,14.2,45,,100,61.3,45,25.12
35,BS,BS,-3,1,0,32,0,0,0,0,0,0,0,32,4,14,,100,81.17,14,10.06
35,BS,BS,-3,1,1,32,0,0,0,0,0,0,0,32,4.05,14,,100,74.19,14,6.66
35,BS,BS,-2,0,0,32,0,0,0,0,0,0,0,32,17.15,55,,100,68.45,55,54.5
35,BS,BS,-2,0,1,32,0,0,0,0,0,0,0,32,16.7,55,,100,65.1,55,30.75
35,BS,BS,-2,1,0,32,0,0,0,0,0,0,0,32,5.45,17,,100,60.3,17,7.62
35,BS,BS,-2,1,1,32,0,0,0,0,0,0,0,32,5.4,17,,100,63.12,17,6.47
35,BS,BS,-1,0,0,15,0,17,0,0,0,0,0,32,20.85,68,,87.17,62.62,66.69,86.38
35,BS,BS,-1,0,1,32,0,0,0,0,0,0,0,32,20.45,68,,100,69.24,68,62.25
35,BS,BS,-1,1,0,32,0,0,0,0,0,0,0,32,6.85,21,,100,55.47,21,8.31
35,BS,BS,-1,1,1,32,0,0,0,0,0,0,0,32,6.62,21,,100,67.21,21,9.03
35,BS,BS,0,0,0,24,8,0,0,0,0,0,0,32,26.3,85,25.67,100,97.15,84.75,202.25
35,BS,BS,0,0,1,32,0,0,0,0,0,0,0,32,26.5,85,,100,87.76,85,137.28
35,BS,BS,0,1,0,32,0,0,0,0,0,0,0,32,7.85,27,,100,84.78,27,30.19
35,BS,BS,0,1,1,32,0,0,0,0,0,0,0,32,7.9,27,,100,73.16,27,22.84
35,BS,BS,1,0,0,0,32,0,0,0,0,0,0,32,,,21.68,100,96.99,81.88,214.06
35,BS,BS,1,0,1,13,19,0,0,0,0,0,0,32,33.95,110,22.65,100,97.76,95.31,173.62
35,BS,BS,1,1,0,32,0,0,0,0,0,0,0,32,10.05,34,,100,92.57,34,84.12
35,BS,BS,1,1,1,32,0,0,0,0,0,0,0,32,10.15,34,,100,93.07,34,60.31
35,BS,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,17.68,100,96.28,65.88,171.72
35,BS,BS,2,0,1,7,25,0,0,0,0,0,0,32,45.15,148,25.05,100,98.4,94.88,157.12
35,BS,BS,2,1,0,32,0,0,0,0,0,0,0,32,13.8,46,,100,94.59,46,118.19
35,BS,BS,2,1,1,32,0,0,0,0,0,0,0,32,13.9,46,,100,96.66,46,85.03
35,BS,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,14.92,100,95.51,54.88,140.38
35,BS,BS,3,0,1,3,29,0,0,0,0,0,0,32,65.15,211,20.95,100,98.34,90.78,136
35,BS,BS,3,1,0,7,25,0,0,0,0,0,0,32,20.05,65,13.85,100,95.48,54.22,139.53
35,BS,BS,3,1,1,21,11,0,0,0,0,0,0,32,20.15,65,14.6,100,97.45,59.16,107.44
35,BS,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,12.52,100,94.6,45.88,115.97
35,BS,BS,4,0,1,0,32,0,0,0,0,0,0,32,,,17.95,100,98.18,83.25,115.97
35,BS,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,12.52,100,94.6,45.88,115.97
35,BS,BS,4,1,1,7,25,0,0,0,0,0,0,32,31.4,102,17.25,100,97.67,65.44,106.5
35,BS,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,10.72,100,93.56,39.12,96.56
35,BS,BS,5,0,1,0,32,0,0,0,0,0,0,32,,,14.88,100,97.83,70,96.56
35,BS,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,10.72,100,93.56,39.12,96.56
35,BS,BS,5,1,1,2,30,0,0,0,0,0,0,32,62.68,201,14.68,100,97.79,68.56,95.91
35,BS,Cap,-5,0,0,32,0,0,0,0,0,0,0,32,14.3,48,,100,79.22,48,93
35,BS,Cap,-5,0,1,32,0,0,0,0,0,0,0,32,14.15,48,,100,70,48,43.59
35,BS,Cap,-5,1,0,32,0,0,0,0,0,0,0,32,3.95,15,,100,81.14,15,15.09
35,BS,Cap,-5,1,1,32,0,0,0,0,0,0,0,32,4,15,,100,74.37,15,10.09
35,BS,Cap,-4,0,0,32,0,0,0,0,0,0,0,32,18.55,57,,98.83,61.02,57,73.31
35,BS,Cap,-4,0,1,32,0,0,0,0,0,0,0,32,17.9,57,,100,62.33,57,57.34
35,BS,Cap,-4,1,0,32,0,0,0,0,0,0,0,32,5.3,18,,100,73.58,18,12.94
35,BS,Cap,-4,1,1,32,0,0,0,0,0,0,0,32,5.25,18,,100,76.34,18,13.09
35,BS,Cap,-3,0,0,22,0,10,0,0,0,0,0,32,21.8,69,,91.65,75.68,67.56,189.19
35,BS,Cap,-3,0,1,32,0,0,0,0,0,0,0,32,21.65,69,,100,73.02,69,131.22
35,BS,Cap,-3,1,0,32,0,0,0,0,0,0,0,32,6.55,22,,100,83.62,22,27.84
35,BS,Cap,-3,1,1,32,0,0,0,0,0,0,0,32,6.65,22,,100,64.14,22,22.78
35,BS,Cap,-2,0,0,22,10,0,0,0,0,0,0,32,25.05,84,20.95,100,96.87,79.38,274.12
35,BS,Cap,-2,0,1,26,6,0,0,0,0,0,0,32,25.1,84,22.65,100,94.13,82.12,202.84
35,BS,Cap,-2,1,0,32,0,0,0,0,0,0,0,32,7.55,26,,100,90.13,26,63
35,BS,Cap,-2,1,1,32,0,0,0,0,0,0,0,32,7.8,26,,100,83.69,26,44.12
35,BS,Cap,-1,0,0,5,27,0,0,0,0,0,0,32,31.3,104,22.05,100,96.93,79.62,268.66
35,BS,Cap,-1,0,1,20,12,0,0,0,0,0,0,32,31.35,104,20.15,100,98.3,90.5,215.06
35,BS,Cap,-1,1,0,32,0,0,0,0,0,0,0,32,8.8,32,,100,91.51,32,96.84
35,BS,Cap,-1,1,1,32,0,0,0,0,0,0,0,32,8.85,32,,100,94.72,32,71.53
35,BS,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,17.8,100,96.05,62,206.22
35,BS,Cap,0,0,1,7,25,0,0,0,0,0,0,32,40.15,131,24.7,100,98.22,85.78,185.59
35,BS,Cap,0,1,0,25,7,0,0,0,0,0,0,32,12.55,41,12.05,100,94,40.78,139.91
35,BS,Cap,0,1,1,32,0,0,0,0,0,0,0,32,12.62,41,,100,96.32,41,102.5
35,BS,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,10.92,100,93.74,40,148.31
35,BS,Cap,1,0,1,3,29,0,0,0,0,0,0,32,52.6,170,15.15,100,97.76,68.31,145.44
35,BS,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,10.92,100,93.74,40,148.31
35,BS,Cap,1,1,1,13,19,0,0,0,0,0,0,32,16.4,53,11.2,100,96.69,46.16,122.12
35,BS,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,9.12,100,92.29,33,118.97
35,BS,Cap,2,0,1,0,32,0,0,0,0,0,0,32,,,12.55,100,97.36,58.25,118.97
35,BS,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,9.12,100,92.29,33,118.97
35,BS,Cap,2,1,1,7,25,0,0,0,0,0,0,32,21.4,71,11.8,100,96.63,46.16,107.84
35,BS,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,7.93,100,90.79,28.5,97.56
35,BS,Cap,3,0,1,0,32,0,0,0,0,0,0,32,,,10.28,100,96.89,49.62,97.56
35,BS,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,7.93,100,90.79,28.5,97.56
35,BS,Cap,3,1,1,3,29,0,0,0,0,0,0,32,30.15,100,10.15,100,96.54,45,94.44
35,BS,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,6.72,100,88.97,24,80.62
35,BS,Cap,4,0,1,0,32,0,0,0,0,0,0,32,,,8.62,100,96.21,40.75,80.62
35,BS,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,6.72,100,88.97,24,80.62
35,BS,Cap,4,1,1,0,32,0,0,0,0,0,0,32,,,8.62,100,96.21,40.75,80.62
35,BS,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,5.88,100,87.04,20.25,67.22
35,BS,Cap,5,0,1,0,32,0,0,0,0,0,0,32,,,7.35,100,95.53,34.5,67.22
35,BS,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,5.88,100,87.04,20.25,67.22
35,BS,Cap,5,1,1,0,32,0,0,0,0,0,0,32,,,7.35,100,95.53,34.5,67.22
35,BS,T,-5,0,0,17,0,15,0,0,0,0,0,32,22.8,73,,89.68,74.13,72.53,259.75
35,BS,T,-5,0,1,32,0,0,0,0,0,0,0,32,22.9,73,,100,73.14,73,179.47
35,BS,T,-5,1,0,32,0,0,0,0,0,0,0,32,6.55,23,,100,85.44,23,45.12
35,BS,T,-5,1,1,32,0,0,0,0,0,0,0,32,6.62,23,,100,68.34,23,35.47
35,BS,T,-4,0,0,22,10,0,0,0,0,0,0,32,26.3,87,24.35,100,97.1,85.06,399.12
35,BS,T,-4,0,1,28,4,0,0,0,0,0,0,32,26.35,87,25.65,100,95.99,86.62,292.72
35,BS,T,-4,1,0,32,0,0,0,0,0,0,0,32,7.55,27,,100,90.11,27,98.5
35,BS,T,-4,1,1,32,0,0,0,0,0,0,0,32,7.65,27,,100,90.09,27,70.5
35,BS,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,22.8,100,96.91,79.12,356.41
35,BS,T,-3,0,1,15,17,0,0,0,0,0,0,32,32.6,105,23.75,100,98.34,90.97,290.88
35,BS,T,-3,1,0,32,0,0,0,0,0,0,0,32,10.05,33,,100,92.57,33,149
35,BS,T,-3,1,1,32,0,0,0,0,0,0,0,32,10.1,33,,100,95.21,33,110.12
35,BS,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,16.05,100,95.61,56.38,249
35,BS,T,-2,0,1,7,25,0,0,0,0,0,0,32,38.85,128,22.35,100,98.1,80.5,227.69
35,BS,T,-2,1,0,25,7,0,0,0,0,0,0,32,11.3,40,10.85,100,93.34,39.12,167.62
35,BS,T,-2,1,1,32,0,0,0,0,0,0,0,32,11.35,40,,100,95.91,40,122.53
35,BS,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,12.3,100,94.19,43.25,184.28
35,BS,T,-1,0,1,4,28,0,0,0,0,0,0,32,48.9,158,16.8,100,97.78,69.12,176.62
35,BS,T,-1,1,0,15,17,0,0,0,0,0,0,32,15.05,49,9.7,100,93.94,40.97,176.28
35,BS,T,-1,1,1,20,12,0,0,0,0,0,0,32,15.1,49,10.65,100,96.57,44.62,139
35,BS,T,0,0,0,0,32,0,0,0,0,0,0,32,,,9.55,100,92.6,34.25,141.5
35,BS,T,0,0,1,1,31,0,0,0,0,0,0,32,61.4,200,13.2,100,97.47,60.5,141.03
35,BS,T,0,1,0,0,32,0,0,0,0,0,0,32,,,9.55,100,92.6,34.25,141.5
35,BS,T,0,1,1,8,24,0,0,0,0,0,0,32,18.9,62,12,100,96.49,44,124.78
35,BS,T,1,0,0,0,32,0,0,0,0,0,0,32,,,6.52,100,88.59,22.75,101.56
35,BS,T,1,0,1,0,32,0,0,0,0,0,0,32,,,8.32,100,96.12,40.12,101.56
35,BS,T,1,1,0,0,32,0,0,0,0,0,0,32,,,6.52,100,88.59,22.75,101.56
35,BS,T,1,1,1,3,29,0,0,0,0,0,0,32,23.85,80,8.2,100,95.6,35.75,98.22
35,BS,T,2,0,0,0,32,0,0,0,0,0,0,32,,,5.42,100,85.95,19.25,81.62
35,BS,T,2,0,1,0,32,0,0,0,0,0,0,32,,,6.82,100,95.24,33.31,81.62
35,BS,T,2,1,0,0,32,0,0,0,0,0,0,32,,,5.42,100,85.95,19.25,81.62
35,BS,T,2,1,1,1,31,0,0,0,0,0,0,32,32.65,108,6.8,100,95.19,33.06,81.5
35,BS,T,3,0,0,0,32,0,0,0,0,0,0,32,,,4.57,100,83.49,16.12,66.69
35,BS,T,3,0,1,0,32,0,0,0,0,0,0,32,,,5.82,100,94.24,27.38,66.69
35,BS,T,3,1,0,0,32,0,0,0,0,0,0,32,,,4.57,100,83.49,16.12,66.69
35,BS,T,3,1,1,0,32,0,0,0,0,0,0,32,,,5.82,100,94.24,27.38,66.69
35,BS,T,4,0,0,0,32,0,0,0,0,0,0,32,,,3.88,100,80.59,14.75,55.28
35,BS,T,4,0,1,0,32,0,0,0,0,0,0,32,,,4.82,100,93.13,23.5,55.28
35,BS,T,4,1,0,0,32,0,0,0,0,0,0,32,,,3.88,100,80.59,14.75,55.28
35,BS,T,4,1,1,0,32,0,0,0,0,0,0,32,,,4.82,100,93.13,23.5,55.28
35,BS,T,5,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.02,12.38,46.28
35,BS,T,5,0,1,0,32,0,0,0,0,0,0,32,,,4.15,100,92.27,21,46.28
35,BS,T,5,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.02,12.38,46.28
35,BS,T,5,1,1,0,32,0,0,0,0,0,0,32,,,4.15,100,92.27,21,46.28
35,BS,I,-5,0,0,32,0,0,0,0,0,0,0,32,1.5,6,,100,46.44,6,0.78
35,BS,I,-5,0,1,32,0,0,0,0,0,0,0,32,1.5,6,,100,65.18,6,0.94
35,BS,I,-5,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.84,2,0.06
35,BS,I,-5,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,29.3,2,0.06
35,BS,I,-4,0,0,32,0,0,0,0,0,0,0,32,1.45,7,,100,54.14,7,2.47
35,BS,I,-4,0,1,32,0,0,0,0,0,0,0,32,1.45,7,,100,70.06,7,2.19
35,BS,I,-4,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.84,2,0.06
35,BS,I,-4,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,29.3,2,0.06
35,BS,I,-3,0,0,32,0,0,0,0,0,0,0,32,1.45,8,,100,56.23,8,2.78
35,BS,I,-3,0,1,32,0,0,0,0,0,0,0,32,1.45,8,,100,72.29,8,2.66
35,BS,I,-3,1,0,32,0,0,0,0,29,29,0,32,0.35,3,,100,22.06,3,0.06
35,BS,I,-3,1,1,32,0,0,0,0,29,29,0,32,0.35,3,,100,31.64,3,0.19
35,BS,I,-2,0,0,32,0,0,0,0,0,0,0,32,2.55,10,,100,71.19,10,7.03
35,BS,I,-2,0,1,32,0,0,0,0,0,0,0,32,2.65,10,,100,82.55,10,5.81
35,BS,I,-2,1,0,32,0,0,0,0,29,29,0,32,0.35,3,,100,22.06,3,0.06
35,BS,I,-2,1,1,32,0,0,0,0,29,29,0,32,0.35,3,,100,31.64,3,0.19
35,BS,I,-1,0,0,32,0,0,0,0,0,0,0,32,2.55,12,,100,73.37,12,8.12
35,BS,I,-1,0,1,32,0,0,0,0,0,0,0,32,2.65,12,,100,83.96,12,6.47
35,BS,I,-1,1,0,32,0,0,0,0,26,26,0,32,0.35,4,,100,20.69,4,0.12
35,BS,I,-1,1,1,32,0,0,0,0,26,26,0,32,0.35,4,,100,33.73,4,0.28
35,BS,I,0,0,0,32,0,0,0,0,0,0,0,32,3.8,15,,100,80.93,15,12.75
35,BS,I,0,0,1,32,0,0,0,0,0,0,0,32,3.9,15,,100,88.47,15,9.62
35,BS,I,0,1,0,32,0,0,0,0,0,0,0,32,1.45,5,,100,52.36,5,2.34
35,BS,I,0,1,1,32,0,0,0,0,0,0,0,32,1.45,5,,100,67.89,5,2.12
35,BS,I,1,0,0,32,0,0,0,0,0,0,0,32,5.05,19,,100,85.55,19,19.81
35,BS,I,1,0,1,32,0,0,0,0,0,0,0,32,5.2,19,,100,91.22,19,14.53
35,BS,I,1,1,0,32,0,0,0,0,0,0,0,32,1.45,6,,100,52.36,6,2.66
35,BS,I,1,1,1,32,0,0,0,0,0,0,0,32,1.45,6,,100,67.89,6,2.31
35,BS,I,2,0,0,32,0,0,0,0,0,0,0,32,7.55,25,,100,90.11,25,30.72
35,BS,I,2,0,1,32,0,0,0,0,0,0,0,32,7.65,25,,100,93.94,25,22.66
35,BS,I,2,1,0,32,0,0,0,0,0,0,0,32,1.45,8,,100,56.15,8,3.31
35,BS,I,2,1,1,32,0,0,0,0,0,0,0,32,1.45,8,,100,72.16,8,3.06
35,BS,I,3,0,0,32,0,0,0,0,0,0,0,32,10.05,36,,100,92.74,36,43.03
35,BS,I,3,0,1,32,0,0,0,0,0,0,0,32,10.15,36,,100,95.53,36,31.81
35,BS,I,3,1,0,32,0,0,0,0,0,0,0,32,2.55,11,,100,72.31,11,8.38
35,BS,I,3,1,1,32,0,0,0,0,0,0,0,32,2.65,11,,100,83.27,11,6.91
35,BS,I,4,0,0,32,0,0,0,0,0,0,0,32,17.55,57,,100,95.74,57,76.03
35,BS,I,4,0,1,32,0,0,0,0,0,0,0,32,17.65,57,,100,97.37,57,55.47
35,BS,I,4,1,0,32,0,0,0,0,0,0,0,32,5.05,18,,100,85.21,18,19.31
35,BS,I,4,1,1,32,0,0,0,0,0,0,0,32,5.18,18,,100,91.02,18,14.03
35,BS,I,5,0,0,17,15,0,0,0,0,0,0,32,33.8,110,32.6,100,97.76,108.34,147.31
35,BS,I,5,0,1,30,2,0,0,0,0,0,0,32,33.9,110,33.55,100,98.63,109.81,107.62
35,BS,I,5,1,0,32,0,0,0,0,0,0,0,32,10.05,34,,100,92.57,34,41.97
35,BS,I,5,1,1,32,0,0,0,0,0,0,0,32,10.15,34,,100,95.43,34,31.16
35,Cap,F,-5,0,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,7.72
35,Cap,F,-5,0,1,20,0,12,0,0,11,10,0,32,3.25,4,,31.64,15.53,3.62,4.62
35,Cap,F,-5,1,0,32,0,0,0,32,32,26,0,32,1.2,1,,100,67.31,1,2.69
35,Cap,F,-5,1,1,32,0,0,0,32,32,31,0,32,1.15,1,,100,60.27,1,1.09
35,Cap,F,-4,0,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,7.72
35,Cap,F,-4,0,1,20,0,12,0,0,11,10,0,32,3.25,4,,31.64,15.53,3.62,4.62
35,Cap,F,-4,1,0,30,0,2,0,0,30,24,0,32,1.2,2,,81.03,52.14,1.94,2.78
35,Cap,F,-4,1,1,28,0,4,0,0,28,27,0,32,1.17,2,,33.16,13.04,1.88,1.19
35,Cap,F,-3,0,0,22,0,10,0,0,3,2,0,32,9.02,5,,73.77,59.78,4.69,14.28
35,Cap,F,-3,0,1,28,0,4,0,0,7,6,0,32,5.05,5,,56,40.52,4.88,5.91
35,Cap,F,-3,1,0,30,0,2,0,0,30,24,0,32,1.2,2,,81.03,52.14,1.94,2.78
35,Cap,F,-3,1,1,28,0,4,0,0,28,27,0,32,1.17,2,,33.16,13.04,1.88,1.19
35,Cap,F,-2,0,0,12,0,20,0,0,1,0,0,32,9.07,6,,62.23,47.15,5.06,15.25
35,Cap,F,-2,0,1,12,0,20,0,0,1,1,0,32,5.1,6,,30.21,14.78,5.25,6.84
35,Cap,F,-2,1,0,32,0,0,0,0,30,24,0,32,1.23,2,,100,71.86,2,3.28
35,Cap,F,-2,1,1,32,0,0,0,0,28,27,0,32,1.2,2,,100,74.43,2,1.34
35,Cap,F,-1,0,0,17,0,15,0,0,0,0,0,32,9.1,7,,70.41,57.15,6.22,19.84
35,Cap,F,-1,0,1,9,0,23,0,0,0,0,0,32,5.1,7,,30.7,15.82,5.75,7.81
35,Cap,F,-1,1,0,23,0,9,0,0,22,18,0,32,1.2,3,,59.09,36.21,2.72,3.75
35,Cap,F,-1,1,1,23,0,9,0,0,20,19,0,32,1.2,3,,29.65,13.28,2.72,1.66
35,Cap,F,0,0,0,10,0,22,0,0,0,0,0,32,9.07,9,,67.89,55.48,8.03,27.91
35,Cap,F,0,0,1,10,0,22,0,0,0,0,0,32,9.1,9,,38.14,23.26,7.97,16.22
35,Cap,F,0,1,0,23,0,9,0,0,22,18,0,32,1.2,3,,59.09,36.21,2.72,3.75
35,Cap,F,0,1,1,23,0,9,0,0,20,19,0,32,1.2,3,,29.65,13.28,2.72,1.66
35,Cap,F,1,0,0,4,0,28,0,0,0,0,0,32,13.1,12,,65.91,53.63,9.34,37.72
35,Cap,F,1,0,1,0,0,32,0,0,0,0,0,32,,,,34.53,19.69,9.22,22.34
35,Cap,F,1,1,0,16,0,16,0,0,9,7,0,32,5.03,4,,57.54,39.25,3.5,8.62
35,Cap,F,1,1,1,20,0,12,0,0,11,10,0,32,3.25,4,,31.64,15.53,3.62,5.19
35,Cap,F,2,0,0,0,0,32,0,0,0,0,0,32,,,,68.51,57.58,12.5,54.59
35,Cap,F,2,0,1,0,0,31,1,0,0,0,0,32,,,,40.51,26.4,12.66,32.56
35,Cap,F,2,1,0,22,0,10,0,0,3,2,0,32,9.02,5,,73.77,59.78,4.69,15.84
35,Cap,F,2,1,1,28,0,4,0,0,7,6,0,32,5.05,5,,56,40.52,4.88,6.69
35,Cap,F,3,0,0,0,0,32,0,0,0,0,0,32,,,,74.4,65.52,17.31,83.09
35,Cap,F,3,0,1,0,0,29,3,0,0,0,0,32,,,,46.76,33.14,17.03,47.62
35,Cap,F,3,1,0,17,0,15,0,0,0,0,0,32,9.1,7,,70.41,57.15,6.22,22
35,Cap,F,3,1,1,9,0,23,0,0,0,0,0,32,5.1,7,,30.7,15.82,5.75,8.72
35,Cap,F,4,0,0,0,0,32,0,0,0,0,0,32,,,,80.47,73.58,25.72,128.53
35,Cap,F,4,0,1,0,0,25,7,0,0,0,0,32,,,,57.24,43.81,25.03,73.94
35,Cap,F,4,1,0,9,0,23,0,0,0,0,0,32,13.1,11,,69.59,57.75,9.31,37.22
35,Cap,F,4,1,1,4,0,28,0,0,0,0,0,32,11.12,11,,36.52,21.65,9.22,22.03
35,Cap,F,5,0,0,0,0,32,0,0,0,0,0,32,,,,84.27,77.39,50.56,156
35,Cap,F,5,0,1,0,32,0,0,0,0,0,0,32,,,63.52,100,99.28,20.88,286.22
35,Cap,F,5,1,0,0,0,32,0,0,0,0,0,32,,,,72.37,60.32,16.41,59.47
35,Cap,F,5,1,1,0,9,22,1,0,0,0,0,32,,,58.35,60.1,50.31,14.75,109.66
35,Cap,D,-5,0,0,13,0,19,0,0,6,6,0,32,5.05,6,,50.59,30.55,5.06,4.47
35,Cap,D,-5,0,1,18,0,14,0,0,9,9,0,32,3.05,6,,27.32,11.25,5.41,3.47
35,Cap,D,-5,1,0,32,0,0,0,0,31,29,0,32,1.1,2,,100,59.06,2,1.75
35,Cap,D,-5,1,1,32,0,0,0,0,31,31,0,32,1.15,2,,100,59.62,2,0.69
35,Cap,D,-4,0,0,11,0,21,0,0,0,0,0,32,5.2,7,,56.25,39.12,5.97,8.47
35,Cap,D,-4,0,1,13,0,19,0,0,0,0,0,32,5.05,7,,26.5,10.7,6.09,4.44
35,Cap,D,-4,1,0,32,0,0,0,0,31,29,0,32,1.1,2,,100,59.06,2,1.75
35,Cap,D,-4,1,1,32,0,0,0,0,31,31,0,32,1.15,2,,100,59.62,2,0.69
35,Cap,D,-3,0,0,19,0,13,0,0,0,0,0,32,9,8,,68.84,54.12,7.28,12.47
35,Cap,D,-3,0,1,14,0,18,0,0,0,0,0,32,5.05,8,,30.03,14.69,7.16,6.62
35,Cap,D,-3,1,0,27,0,5,0,0,26,24,0,32,1.1,3,,62.2,33.78,2.84,1.94
35,Cap,D,-3,1,1,28,0,4,0,0,27,27,0,32,1.15,3,,32.79,13.07,2.88,0.88
35,Cap,D,-2,0,0,24,0,8,0,0,0,0,0,32,9.05,10,,79.34,66.55,9.44,17.22
35,Cap,D,-2,0,1,14,0,18,0,0,0,0,0,32,5.05,10,,33.45,17.85,8.66,8.84
35,Cap,D,-2,1,0,27,0,5,0,0,26,24,0,32,1.1,3,,62.2,33.78,2.84,1.94
35,Cap,D,-2,1,1,28,0,4,0,0,27,27,0,32,1.15,3,,32.79,13.07,2.88,0.88
35,Cap,D,-1,0,0,10,0,22,0,0,0,0,0,32,7.07,12,,63.92,49.91,10.59,20.22
35,Cap,D,-1,0,1,4,0,28,0,0,0,0,0,32,9.07,12,,31.13,15.7,10.16,12.22
35,Cap,D,-1,1,0,28,0,4,0,0,23,21,0,32,1.2,4,,71.76,46.04,3.88,2.81
35,Cap,D,-1,1,1,28,0,4,0,0,23,23,0,32,1.17,4,,38.6,21.65,3.88,2.25
35,Cap,D,0,0,0,8,0,24,0,0,0,0,0,32,13.1,15,,65.98,53.18,12.88,27.09
35,Cap,D,0,0,1,3,0,29,0,0,0,0,0,32,9.05,15,,34.27,19.23,12.44,17.56
35,Cap,D,0,1,0,21,0,11,0,0,13,11,0,32,1.45,5,,58.66,37.91,4.66,4
35,Cap,D,0,1,1,27,0,5,0,0,18,18,0,32,1.35,5,,38.63,21.81,4.84,3.22
35,Cap,D,1,0,0,1,0,31,0,0,0,0,0,32,13.15,19,,65.79,53.83,16.56,43
35,Cap,D,1,0,1,2,0,30,0,0,0,0,0,32,13,19,,38.48,24.11,16.19,27.22
35,Cap,D,1,1,0,20,0,12,0,0,6,6,0,32,5.15,6,,65.22,48.06,5.62,8.31
35,Cap,D,1,1,1,22,0,10,0,0,9,9,0,32,4.97,6,,33.12,16.63,5.69,4.75
35,Cap,D,2,0,0,0,0,32,0,0,0,0,0,32,,,,68.91,58.11,20.5,56.31
35,Cap,D,2,0,1,0,0,31,1,0,0,0,0,32,,,,41.1,26.93,19.72,34.94
35,Cap,D,2,1,0,19,0,13,0,0,0,0,0,32,9,8,,68.84,54.12,7.28,14
35,Cap,D,2,1,1,14,0,18,0,0,0,0,0,32,5.05,8,,30.03,14.69,7.16,7.34
35,Cap,D,3,0,0,0,0,32,0,0,0,0,0,32,,,,74.28,65.36,28.34,82.34
35,Cap,D,3,0,1,0,0,29,3,0,0,0,0,32,,,,48.39,34.75,27.97,53.09
35,Cap,D,3,1,0,10,0,22,0,0,0,0,0,32,7.07,12,,63.92,49.91,10.59,22.56
35,Cap,D,3,1,1,4,0,28,0,0,0,0,0,32,9.07,12,,31.13,15.7,10.16,13.41
35,Cap,D,4,0,0,0,0,32,0,0,0,0,0,32,,,,80.45,73.6,42.28,128.44
35,Cap,D,4,0,1,0,0,22,10,0,0,0,0,32,,,,59.78,46.26,42.12,83.56
35,Cap,D,4,1,0,6,0,26,0,0,0,0,0,32,9.02,18,,67.64,55.65,15.56,38.62
35,Cap,D,4,1,1,2,0,30,0,0,0,0,0,32,29.08,18,,37.14,22.57,14.72,23.97
35,Cap,D,5,0,0,0,32,0,0,0,0,0,0,32,,,46.47,100,98.64,84.53,240.41
35,Cap,D,5,0,1,0,32,0,0,0,0,0,0,32,,,53.82,100,99.14,32.06,240.41
35,Cap,D,5,1,0,0,0,32,0,0,0,0,0,32,,,,73.82,61.71,26.38,62.31
35,Cap,D,5,1,1,0,14,18,0,0,0,0,0,32,,,50.55,67.13,59.01,23.81,131.09
35,Cap,C,-5,0,0,7,0,25,0,0,0,0,0,32,5.1,9,,43.59,22.7,6.66,9.75
35,Cap,C,-5,0,1,4,0,28,0,0,0,0,0,32,4.97,9,,21.32,5.31,6.38,8.56
35,Cap,C,-5,1,0,32,0,0,0,0,32,32,0,32,1.05,3,,100,40.62,3,1.22
35,Cap,C,-5,1,1,32,0,0,0,0,32,32,0,32,1.1,3,,100,53.46,3,1.88
35,Cap,C,-4,0,0,25,0,7,0,0,0,0,0,32,5.05,11,,77.43,62.59,10.5,31.12
35,Cap,C,-4,0,1,26,0,6,0,0,0,0,0,32,5.03,11,,49.2,33.49,10.66,24.12
35,Cap,C,-4,1,0,30,0,2,0,0,30,30,0,32,1.05,4,,70.59,27.26,3.94,1.22
35,Cap,C,-4,1,1,31,0,1,0,0,31,31,0,32,1.1,4,,52.17,24.88,3.97,2.06
35,Cap,C,-3,0,0,5,0,27,0,0,0,0,0,32,9.05,13,,55.93,39.93,11.44,38.81
35,Cap,C,-3,0,1,1,0,31,0,0,0,0,0,32,9.25,13,,27.16,11.47,11.47,28.16
35,Cap,C,-3,1,0,30,0,2,0,0,30,30,0,32,1.05,4,,70.59,27.26,3.94,1.22
35,Cap,C,-3,1,1,31,0,1,0,0,31,31,0,32,1.1,4,,52.17,24.88,3.97,2.06
35,Cap,C,-2,0,0,5,0,27,0,0,0,0,0,32,9.05,15,,57.76,42.41,12.44,46.22
35,Cap,C,-2,0,1,3,0,29,0,0,0,0,0,32,8.95,15,,29.02,13.02,12.22,31.84
35,Cap,C,-2,1,0,32,0,0,0,0,30,30,0,32,1.08,5,,100,50.94,5,2.53
35,Cap,C,-2,1,1,32,0,0,0,0,31,31,0,32,1.1,5,,100,57.42,5,3.56
35,Cap,C,-1,0,0,0,0,32,0,0,0,0,0,32,,,,60.75,47.12,16.56,80.06
35,Cap,C,-1,0,1,0,0,32,0,0,0,0,0,32,,,,32.34,17.22,17.06,56.69
35,Cap,C,-1,1,0,26,0,6,0,0,25,25,0,32,1.08,6,,55.43,25.54,5.81,2.81
35,Cap,C,-1,1,1,29,0,3,0,0,28,28,0,32,1.05,6,,35.55,15.19,5.91,3.94
35,Cap,C,0,0,0,0,0,32,0,0,0,0,0,32,,,,62.85,49.96,18.44,94.31
35,Cap,C,0,0,1,0,0,32,0,0,0,0,0,32,,,,33.76,18.69,18.38,61.12
35,Cap,C,0,1,0,1,0,31,0,0,0,0,0,32,5.1,8,,37.95,16.36,5.88,5.62
35,Cap,C,0,1,1,1,0,31,0,0,0,0,0,32,5.05,8,,20.41,4.53,5.97,6.47
35,Cap,C,1,0,0,0,0,32,0,0,0,0,0,32,,,,67.6,56.35,23.5,153.75
35,Cap,C,1,0,1,0,0,32,0,0,0,0,0,32,,,,37.71,23.21,23.5,93.47
35,Cap,C,1,1,0,22,0,10,0,0,0,0,0,32,5.05,10,,70.35,54.4,9.44,31.5
35,Cap,C,1,1,1,28,0,4,0,0,0,0,0,32,5,10,,57.39,40.98,9.78,26.34
35,Cap,C,2,0,0,0,0,32,0,0,0,0,0,32,,,,72.46,62.9,30.44,216.38
35,Cap,C,2,0,1,0,0,32,0,0,0,0,0,32,,,,42.9,28.9,30.75,129.66
35,Cap,C,2,1,0,5,0,27,0,0,0,0,0,32,9.05,13,,55.93,39.93,11.44,43.97
35,Cap,C,2,1,1,1,0,31,0,0,0,0,0,32,9.25,13,,27.16,11.47,11.47,30.97
35,Cap,C,3,0,0,0,15,17,0,0,0,0,0,32,,,23.45,85.8,79.09,39.34,264.84
35,Cap,C,3,0,1,0,11,18,3,0,0,0,0,32,,,21.05,58.56,46.24,38.28,167.09
35,Cap,C,3,1,0,14,0,18,0,0,0,0,0,32,9.02,18,,70.42,58.16,16.56,87.09
35,Cap,C,3,1,1,20,0,12,0,0,0,0,0,32,9.05,18,,47.75,32.98,17.06,58.69
35,Cap,C,4,0,0,0,32,0,0,0,0,0,0,32,,,19.15,100,96.33,32.41,232.47
35,Cap,C,4,0,1,0,22,0,10,0,0,0,0,32,,,21.12,81.95,73.75,37.31,161.19
35,Cap,C,4,1,0,0,0,32,0,0,0,0,0,32,,,,67.38,55.85,23.03,138.75
35,Cap,C,4,1,1,0,0,32,0,0,0,0,0,32,,,,37.43,23.2,23.16,89.62
35,Cap,C,5,0,0,0,32,0,0,0,0,0,0,32,,,13.88,100,95.14,26.66,194.12
35,Cap,C,5,0,1,0,32,0,0,0,0,0,0,32,,,16.8,100,96.93,21.56,194.12
35,Cap,C,5,1,0,0,32,0,0,0,0,0,0,32,,,13.88,100,95.14,26.66,194.12
35,Cap,C,5,1,1,0,32,0,0,0,0,0,0,32,,,16.8,100,96.93,21.56,194.12
35,Cap,BC,-5,0,0,0,0,32,0,0,0,0,0,32,,,,62,48.81,18.94,88.59
35,Cap,BC,-5,0,1,0,0,32,0,0,0,0,0,32,,,,33.12,18.06,19.03,57.72
35,Cap,BC,-5,1,0,0,0,32,0,0,0,0,0,32,,,,36.33,14.33,6,3.94
35,Cap,BC,-5,1,1,0,0,32,0,0,0,0,0,32,,,,20.03,4.21,6,4.78
35,Cap,BC,-4,0,0,0,0,32,0,0,0,0,0,32,,,,66.59,55,23.62,126.38
35,Cap,BC,-4,0,1,0,0,32,0,0,0,0,0,32,,,,36.42,21.6,23.41,84.41
35,Cap,BC,-4,1,0,31,0,1,0,0,0,0,0,32,5,9,,95,79.73,8.97,25.97
35,Cap,BC,-4,1,1,31,0,1,0,0,0,0,0,32,5,9,,82.26,65.92,8.94,23.16
35,Cap,BC,-3,0,0,0,0,32,0,0,0,0,0,32,,,,71,60.93,29.44,173.06
35,Cap,BC,-3,0,1,0,0,32,0,0,0,0,0,32,,,,40.52,26.19,29.41,112.25
35,Cap,BC,-3,1,0,28,0,4,0,0,0,0,0,32,5,11,,83.8,68.32,10.81,27.19
35,Cap,BC,-3,1,1,29,0,3,0,0,0,0,0,32,5,11,,63.16,47.24,10.88,23.44
35,Cap,BC,-2,0,0,0,0,32,0,0,0,0,0,32,,,,71.96,62.23,30.94,184.59
35,Cap,BC,-2,0,1,0,0,32,0,0,0,0,0,32,,,,41.73,27.57,31.12,113.72
35,Cap,BC,-2,1,0,2,0,30,0,0,0,0,0,32,9,14,,52.76,36.1,11.97,34.12
35,Cap,BC,-2,1,1,1,0,31,0,0,0,0,0,32,9.2,14,,27.08,11.38,11.94,27.69
35,Cap,BC,-1,0,0,0,0,32,0,0,0,0,0,32,,,,77.19,69.27,41.44,269.25
35,Cap,BC,-1,0,1,0,0,32,0,0,0,0,0,32,,,,47.32,33.65,41.38,168.5
35,Cap,BC,-1,1,0,3,0,29,0,0,0,0,0,32,9,17,,55.24,39.3,12.94,40.78
35,Cap,BC,-1,1,1,1,0,31,0,0,0,0,0,32,17.1,17,,27.65,11.97,12.5,28.81
35,Cap,BC,0,0,0,0,3,29,0,0,0,0,0,32,,,29.35,81.08,74.32,48.38,323.72
35,Cap,BC,0,0,1,0,1,30,1,0,0,0,0,32,,,29.65,51.65,38.4,48.56,201
35,Cap,BC,0,1,0,0,0,32,0,0,0,0,0,32,,,,60.43,46.7,17.62,78.09
35,Cap,BC,0,1,1,0,0,32,0,0,0,0,0,32,,,,32,16.75,17.56,56.12
35,Cap,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,27.35,100,97.52,46.62,359.91
35,Cap,BC,1,0,1,0,16,9,7,0,0,0,0,32,,,27.92,70.54,58.33,55.47,230.72
35,Cap,BC,1,1,0,0,0,32,0,0,0,0,0,32,,,,66.45,54.8,23.44,141.47
35,Cap,BC,1,1,1,0,0,32,0,0,0,0,0,32,,,,36.42,21.6,23.41,92.88
35,Cap,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,23.32,100,96.98,39.94,289.22
35,Cap,BC,2,0,1,0,21,0,11,0,0,0,0,32,,,26.8,87.76,76.9,57.69,199.5
35,Cap,BC,2,1,0,0,0,32,0,0,0,0,0,32,,,,71.11,61.08,29.62,197.16
35,Cap,BC,2,1,1,0,0,32,0,0,0,0,0,32,,,,40.52,26.19,29.41,123.66
35,Cap,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,19.35,100,96.37,33.38,235.94
35,Cap,BC,3,0,1,0,22,0,10,0,0,0,0,32,,,21.65,99.63,94.97,59.19,163.72
35,Cap,BC,3,1,0,0,17,15,0,0,0,0,0,32,,,21.1,85.13,78.04,34.31,221.12
35,Cap,BC,3,1,1,0,11,21,0,0,0,0,0,32,,,17.5,52.71,39.72,34.66,137.44
35,Cap,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,15.2,100,95.47,27.59,195.12
35,Cap,BC,4,0,1,0,23,0,9,0,0,0,0,32,,,16.85,100,98.16,53.69,141.16
35,Cap,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,16.75,100,95.72,28.88,195.12
35,Cap,BC,4,1,1,0,22,6,4,0,0,0,0,32,,,17.5,72.24,63.66,37.53,135.53
35,Cap,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,11.88,100,94.27,21.75,162.78
35,Cap,BC,5,0,1,0,32,0,0,0,0,0,0,32,,,14.48,100,96.35,21.62,162.78
35,Cap,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,11.88,100,94.27,21.75,162.78
35,Cap,BC,5,1,1,0,32,0,0,0,0,0,0,32,,,14.48,100,96.35,21.62,162.78
35,Cap,BS,-5,0,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,82.5
35,Cap,BS,-5,0,1,0,0,32,0,0,0,0,0,32,,,,36.08,21.13,24.19,55.62
35,Cap,BS,-5,1,0,32,0,0,0,0,0,0,0,32,4.9,10,,100,84.76,10,16.88
35,Cap,BS,-5,1,1,31,0,1,0,0,0,0,0,32,4.9,10,,81.24,64.13,9.94,15.06
35,Cap,BS,-4,0,0,0,0,32,0,0,0,0,0,32,,,,70.88,60.77,30,114.31
35,Cap,BS,-4,0,1,0,0,32,0,0,0,0,0,32,,,,39.78,25.21,29.78,74.09
35,Cap,BS,-4,1,0,32,0,0,0,0,0,0,0,32,4.9,12,,100,84.78,12,16.88
35,Cap,BS,-4,1,1,30,0,2,0,0,0,0,0,32,4.9,12,,69.58,52.37,11.81,15.06
35,Cap,BS,-3,0,0,0,0,32,0,0,0,0,0,32,,,,74.37,65.47,36,146.19
35,Cap,BS,-3,0,1,0,0,32,0,0,0,0,0,32,,,,43.37,29.12,35.78,92.91
35,Cap,BS,-3,1,0,0,0,32,0,0,0,0,0,32,,,,50.13,32.84,12,19.38
35,Cap,BS,-3,1,1,1,0,31,0,0,0,0,0,32,9,14,,26.29,10.38,12,18.03
35,Cap,BS,-2,0,0,0,0,32,0,0,0,0,0,32,,,,77.11,69.17,42,178.5
35,Cap,BS,-2,0,1,0,0,32,0,0,0,0,0,32,,,,46.66,32.86,41.97,111.38
35,Cap,BS,-2,1,0,0,0,32,0,0,0,0,0,32,,,,50.13,32.84,12,19.38
35,Cap,BS,-2,1,1,0,0,32,0,0,0,0,0,32,,,,26.36,10.46,12.16,18.03
35,Cap,BS,-1,0,0,0,0,32,0,0,0,0,0,32,,,,79.32,72.15,48,210.31
35,Cap,BS,-1,0,1,0,0,32,0,0,0,0,0,32,,,,49.65,36.11,48.28,130.66
35,Cap,BS,-1,1,0,0,0,32,0,0,0,0,0,32,,,,59.97,46.08,18,50.19
35,Cap,BS,-1,1,1,0,0,32,0,0,0,0,0,32,,,,31.31,15.96,17.97,37.25
35,Cap,BS,0,0,0,0,0,32,0,0,0,0,0,32,,,,82.67,76.61,60,272.38
35,Cap,BS,0,0,1,0,1,30,1,0,0,0,0,32,,,36.25,55.06,42.09,60.09,167.94
35,Cap,BS,0,1,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,82.5
35,Cap,BS,0,1,1,0,0,32,0,0,0,0,0,32,,,,35.79,20.77,23.81,55.62
35,Cap,BS,1,0,0,0,25,7,0,0,0,0,0,32,,,31.75,95.45,91.56,60.66,282.12
35,Cap,BS,1,0,1,0,14,0,18,0,0,0,0,32,,,31.22,74.03,63.67,68.88,183.72
35,Cap,BS,1,1,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,93.12
35,Cap,BS,1,1,1,0,0,32,0,0,0,0,0,32,,,,36.08,21.13,24.19,61.22
35,Cap,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,23.88,100,97.28,44.25,237.94
35,Cap,BS,2,0,1,0,32,0,0,0,0,0,0,32,,,30.05,100,98.12,47.22,237.94
35,Cap,BS,2,1,0,0,0,32,0,0,0,0,0,32,,,,74.29,63.88,36,132.12
35,Cap,BS,2,1,1,0,0,32,0,0,0,0,0,32,,,,43.32,30.04,35.78,89.69
35,Cap,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,19.88,100,96.71,35.62,194.12
35,Cap,BS,3,0,1,0,32,0,0,0,0,0,0,32,,,23.68,100,97.92,39,194.12
35,Cap,BS,3,1,0,0,32,0,0,0,0,0,0,32,,,19.88,100,96.71,35.62,194.12
35,Cap,BS,3,1,1,0,32,0,0,0,0,0,0,32,,,23.72,100,97.92,39,194.12
35,Cap,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,16.68,100,96.04,30.19,160.78
35,Cap,BS,4,0,1,0,32,0,0,0,0,0,0,32,,,20.18,100,97.49,32.62,160.78
35,Cap,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,16.68,100,96.04,30.19,160.78
35,Cap,BS,4,1,1,0,32,0,0,0,0,0,0,32,,,20.2,100,97.49,32.44,160.78
35,Cap,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,14.27,100,95.28,26.81,133.91
35,Cap,BS,5,0,1,0,32,0,0,0,0,0,0,32,,,17.25,100,97.02,27.75,133.91
35,Cap,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,14.27,100,95.28,26.81,133.91
35,Cap,BS,5,1,1,0,32,0,0,0,0,0,0,32,,,17.4,100,97.02,27.75,133.91
35,Cap,Cap,-5,0,0,0,0,32,0,0,0,0,0,32,,,,74.37,65.47,36,219.28
35,Cap,Cap,-5,0,1,0,0,32,0,0,0,0,0,32,,,,43.25,28.96,35.94,139.44
35,Cap,Cap,-5,1,0,0,0,32,0,0,0,0,0,32,,,,50.13,32.84,12,29.06
35,Cap,Cap,-5,1,1,0,0,32,0,0,0,0,0,32,,,,25.91,9.92,12.03,27
35,Cap,Cap,-4,0,0,0,0,32,0,0,0,0,0,32,,,,77.11,69.17,42,267.75
35,Cap,Cap,-4,0,1,0,0,32,0,0,0,0,0,32,,,,46.49,32.64,42.09,167.19
35,Cap,Cap,-4,1,0,32,0,0,0,0,0,0,0,32,8.85,18,,100,91.54,18,68.25
35,Cap,Cap,-4,1,1,32,0,0,0,0,0,0,0,32,8.85,18,,100,86.64,18,51.44
35,Cap,Cap,-3,0,0,0,0,32,0,0,0,0,0,32,,,,81.15,74.6,54,363.28
35,Cap,Cap,-3,0,1,0,0,32,0,0,0,0,0,32,,,,51.82,38.42,53.94,223.97
35,Cap,Cap,-3,1,0,0,0,32,0,0,0,0,0,32,,,,59.97,46.08,18,75.28
35,Cap,Cap,-3,1,1,1,0,31,0,0,0,0,0,32,14.8,22,,31.66,16.16,18.22,55.66
35,Cap,Cap,-2,0,0,0,2,30,0,0,0,0,0,32,,,36.4,83.53,77.31,59.91,374.66
35,Cap,Cap,-2,0,1,0,6,26,0,0,0,0,0,32,,,34.48,58.19,45.66,59.09,238.44
35,Cap,Cap,-2,1,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,123.75
35,Cap,Cap,-2,1,1,0,0,32,0,0,0,0,0,32,,,,35.74,20.71,24,83.53
35,Cap,Cap,-1,0,0,0,18,14,0,0,0,0,0,32,,,26.65,91.45,85.47,61.22,324.78
35,Cap,Cap,-1,0,1,0,13,0,19,0,0,0,0,32,,,25.4,71.24,61.6,66.22,222.12
35,Cap,Cap,-1,1,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,123.75
35,Cap,Cap,-1,1,1,0,0,32,0,0,0,0,0,32,,,,35.74,20.71,24,83.53
35,Cap,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,24.3,100,97.1,42,285.31
35,Cap,Cap,0,0,1,0,32,0,0,0,0,0,0,32,,,28.4,100,98.15,44.44,285.31
35,Cap,Cap,0,1,0,0,16,16,0,0,0,0,0,32,,,17.42,82.46,72.93,31.12,185.91
35,Cap,Cap,0,1,1,6,10,16,0,0,0,0,0,32,24.12,41,17.58,54.32,43.26,32.25,168.25
35,Cap,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,14.48,100,95.38,27.56,205.06
35,Cap,Cap,1,0,1,0,32,0,0,0,0,0,0,32,,,17.88,100,97.08,28.88,205.06
35,Cap,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,14.48,100,95.38,27.56,205.06
35,Cap,Cap,1,1,1,0,32,0,0,0,0,0,0,32,,,17.85,100,97.08,28.88,205.06
35,Cap,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,12.08,100,94.31,21.94,164.78
35,Cap,Cap,2,0,1,0,32,0,0,0,0,0,0,32,,,14.52,100,96.38,23.44,164.78
35,Cap,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,12.08,100,94.31,21.94,164.78
35,Cap,Cap,2,1,1,0,32,0,0,0,0,0,0,32,,,14.52,100,96.39,23.44,164.78
35,Cap,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,10.07,100,93.15,20.81,134.91
35,Cap,Cap,3,0,1,0,32,0,0,0,0,0,0,32,,,12.1,100,95.65,21,134.91
35,Cap,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,10.07,100,93.15,20.81,134.91
35,Cap,Cap,3,1,1,0,32,0,0,0,0,0,0,32,,,12.23,100,95.66,21,134.91
35,Cap,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,8.72,100,91.81,15.38,111.5
35,Cap,Cap,4,0,1,0,32,0,0,0,0,0,0,32,,,10.28,100,94.79,15.94,111.5
35,Cap,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,8.72,100,91.81,15.38,111.5
35,Cap,Cap,4,1,1,0,32,0,0,0,0,0,0,32,,,10.28,100,94.79,15.94,111.5
35,Cap,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,7.52,100,90.4,14.81,93.09
35,Cap,Cap,5,0,1,0,32,0,0,0,0,0,0,32,,,8.65,100,93.85,15.19,93.09
35,Cap,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,7.52,100,90.4,14.81,93.09
35,Cap,Cap,5,1,1,0,32,0,0,0,0,0,0,32,,,8.65,100,93.85,15.19,93.09
35,Cap,T,-5,0,0,0,0,32,0,0,0,0,0,32,,,,81.15,74.6,54,484.38
35,Cap,T,-5,0,1,0,0,32,0,0,0,0,0,32,,,,51.82,38.42,54.34,297.81
35,Cap,T,-5,1,0,0,0,32,0,0,0,0,0,32,,,,59.97,46.08,18,100.38
35,Cap,T,-5,1,1,1,0,31,0,0,0,0,0,32,14.6,23,,31.65,16.16,18.38,74.09
35,Cap,T,-4,0,0,0,0,32,0,0,0,0,0,32,,,,83.97,77.91,66.19,537
35,Cap,T,-4,0,1,0,3,28,1,0,0,0,0,32,,,37.7,58.16,45.85,65.78,348.78
35,Cap,T,-4,1,0,0,0,32,0,0,0,0,0,32,,,,66.28,54.58,24,165
35,Cap,T,-4,1,1,1,0,31,0,0,0,0,0,32,18.7,27,,36.32,21.18,24.19,111
35,Cap,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,31.05,100,97.74,52.69,493.53
35,Cap,T,-3,0,1,0,31,0,1,0,0,0,0,32,,,33.9,97.11,94.34,55.69,487.94
35,Cap,T,-3,1,0,0,0,32,0,0,0,0,0,32,,,,66.19,53.48,24,143.12
35,Cap,T,-3,1,1,0,0,32,0,0,0,0,0,32,,,,35.75,20.78,24.31,101.69
35,Cap,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,22.05,100,96.81,38.25,344.56
35,Cap,T,-2,0,1,0,32,0,0,0,0,0,0,32,,,26.6,100,97.97,40.12,344.56
35,Cap,T,-2,1,0,15,17,0,0,0,0,0,0,32,24.05,40,16.4,100,96.41,34.5,309.5
35,Cap,T,-2,1,1,12,15,5,0,0,0,0,0,32,24.1,40,16.4,78.58,71.88,34.34,285.28
35,Cap,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,16.55,100,95.74,28.31,254.69
35,Cap,T,-1,0,1,0,32,0,0,0,0,0,0,32,,,20.05,100,97.28,30.38,254.69
35,Cap,T,-1,1,0,0,32,0,0,0,0,0,0,32,,,16.55,100,95.74,28.31,254.69
35,Cap,T,-1,1,1,0,32,0,0,0,0,0,0,32,,,20.23,100,97.28,30.38,254.69
35,Cap,T,0,0,0,0,32,0,0,0,0,0,0,32,,,12.8,100,94.53,24.56,195.59
35,Cap,T,0,0,1,0,32,0,0,0,0,0,0,32,,,15.5,100,96.51,25.12,195.59
35,Cap,T,0,1,0,0,32,0,0,0,0,0,0,32,,,12.8,100,94.53,24.56,195.59
35,Cap,T,0,1,1,0,32,0,0,0,0,0,0,32,,,15.5,100,96.52,25.12,195.59
35,Cap,T,1,0,0,0,32,0,0,0,0,0,0,32,,,8.32,100,91.38,15.19,140.38
35,Cap,T,1,0,1,0,32,0,0,0,0,0,0,32,,,9.75,100,94.51,15.38,140.38
35,Cap,T,1,1,0,0,32,0,0,0,0,0,0,32,,,8.27,100,91.37,15.19,140.38
35,Cap,T,1,1,1,0,32,0,0,0,0,0,0,32,,,9.75,100,94.5,15.38,140.38
35,Cap,T,2,0,0,0,32,0,0,0,0,0,0,32,,,7.12,100,89.65,14.06,112.97
35,Cap,T,2,0,1,0,32,0,0,0,0,0,0,32,,,7.9,100,93.34,15,112.97
35,Cap,T,2,1,0,0,32,0,0,0,0,0,0,32,,,7.12,100,89.65,14.06,112.97
35,Cap,T,2,1,1,0,32,0,0,0,0,0,0,32,,,7.9,100,93.34,15,112.97
35,Cap,T,3,0,0,0,32,0,0,0,0,0,0,32,,,6.1,100,87.52,12.38,92.09
35,Cap,T,3,0,1,0,32,0,0,0,0,0,0,32,,,6.55,100,91.94,12.38,92.09
35,Cap,T,3,1,0,0,32,0,0,0,0,0,0,32,,,6.1,100,87.52,12.38,92.09
35,Cap,T,3,1,1,0,32,0,0,0,0,0,0,32,,,6.55,100,91.94,12.38,92.09
35,Cap,T,4,0,0,0,32,0,0,0,0,0,0,32,,,5.2,100,85.33,9.75,76.16
35,Cap,T,4,0,1,0,32,0,0,0,0,0,0,32,,,5.65,100,90.54,9.94,76.16
35,Cap,T,4,1,0,0,32,0,0,0,0,0,0,32,,,5.2,100,85.33,9.75,76.16
35,Cap,T,4,1,1,0,32,0,0,0,0,0,0,32,,,5.65,100,90.54,9.94,76.16
35,Cap,T,5,0,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.62,9.38,63.22
35,Cap,T,5,0,1,0,32,0,0,0,0,0,0,32,,,4.5,100,88.8,9.56,63.22
35,Cap,T,5,1,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.62,9.38,63.22
35,Cap,T,5,1,1,0,32,0,0,0,0,0,0,32,,,4.5,100,88.8,9.56,63.22
35,Cap,I,-5,0,0,27,0,5,0,0,26,26,0,32,0.95,6,,59.06,26.37,5.81,0.91
35,Cap,I,-5,0,1,28,0,4,0,0,27,27,0,32,0.88,6,,31.39,12.02,5.81,1.56
35,Cap,I,-5,1,0,32,0,0,0,0,32,32,0,32,0.98,2,,100,35.35,2,0.47
35,Cap,I,-5,1,1,32,0,0,0,0,32,32,0,32,0.98,2,,100,48.57,2,0.69
35,Cap,I,-4,0,0,5,0,27,0,0,0,0,0,32,6.75,7,,44.56,23.11,6.03,2.75
35,Cap,I,-4,0,1,3,0,29,0,0,0,0,0,32,4.95,7,,21.43,5.96,6.03,3.59
35,Cap,I,-4,1,0,32,0,0,0,0,32,32,0,32,0.98,2,,100,35.35,2,0.47
35,Cap,I,-4,1,1,32,0,0,0,0,32,32,0,32,0.98,2,,100,48.57,2,0.69
35,Cap,I,-3,0,0,7,0,25,0,0,0,0,0,32,5.15,8,,46.05,25.26,6.5,2.78
35,Cap,I,-3,0,1,4,0,28,0,0,0,0,0,32,4.7,8,,21.93,6.78,6.28,4.5
35,Cap,I,-3,1,0,32,0,0,0,0,32,32,0,32,0.98,3,,100,35.29,3,0.47
35,Cap,I,-3,1,1,32,0,0,0,0,32,32,0,32,0.98,3,,100,48.65,3,0.69
35,Cap,I,-2,0,0,31,0,1,0,0,0,0,0,32,4.05,10,,94.06,76.06,9.97,13.31
35,Cap,I,-2,0,1,26,0,6,0,0,0,0,0,32,4.35,10,,50.11,38.81,9.72,19.59
35,Cap,I,-2,1,0,32,0,0,0,0,32,32,0,32,0.98,3,,100,35.29,3,0.47
35,Cap,I,-2,1,1,32,0,0,0,0,32,32,0,32,0.98,3,,100,48.65,3,0.69
35,Cap,I,-1,0,0,32,0,0,0,0,0,0,0,32,4.05,12,,100,84.44,12,15.97
35,Cap,I,-1,0,1,32,0,0,0,0,0,0,0,32,8.3,12,,100,94.27,12,30.91
35,Cap,I,-1,1,0,32,0,0,0,0,31,31,0,32,0.98,4,,100,39.39,4,0.78
35,Cap,I,-1,1,1,32,0,0,0,0,31,31,0,32,0.98,4,,100,53.32,4,1.22
35,Cap,I,0,0,0,32,0,0,0,0,0,0,0,32,8.05,15,,100,90.72,15,29.22
35,Cap,I,0,0,1,32,0,0,0,0,0,0,0,32,12.25,15,,100,95.9,15,43.88
35,Cap,I,0,1,0,32,0,0,0,0,31,31,0,32,0.98,5,,100,39.57,5,0.78
35,Cap,I,0,1,1,32,0,0,0,0,29,29,0,32,0.98,5,,100,63.79,5,2.22
35,Cap,I,1,0,0,32,0,0,0,0,0,0,0,32,12.05,19,,100,93.8,19,51.03
35,Cap,I,1,0,1,32,0,0,0,0,0,0,0,32,16.35,19,,100,97.22,19,74.5
35,Cap,I,1,1,0,32,0,0,0,0,26,26,0,32,1.05,6,,100,56.05,6,2.84
35,Cap,I,1,1,1,32,0,0,0,0,27,27,0,32,0.98,6,,100,68.46,6,3.38
35,Cap,I,2,0,0,32,0,0,0,0,0,0,0,32,16.05,26,,100,95.35,26,69.16
35,Cap,I,2,0,1,32,0,0,0,0,0,0,0,32,24.28,26,,100,98,26,104
35,Cap,I,2,1,0,32,0,0,0,0,0,0,0,32,4.05,8,,100,81.56,8,14.88
35,Cap,I,2,1,1,32,0,0,0,0,0,0,0,32,4.35,8,,100,91.3,8,21.94
35,Cap,I,3,0,0,32,0,0,0,0,0,0,0,32,20.05,36,,100,96.41,36,90.41
35,Cap,I,3,0,1,32,0,0,0,0,0,0,0,32,36.3,36,,100,98.55,36,145.47
35,Cap,I,3,1,0,32,0,0,0,0,0,0,0,32,4.05,12,,100,84.44,12,17.97
35,Cap,I,3,1,1,32,0,0,0,0,0,0,0,32,8.28,12,,100,94.41,12,35.56
35,Cap,I,4,0,0,32,0,0,0,0,0,0,0,32,36.05,57,,100,97.93,57,159.78
35,Cap,I,4,0,1,20,12,0,0,0,0,0,0,32,42.28,57,58.6,100,99.05,53.19,221.09
35,Cap,I,4,1,0,32,0,0,0,0,0,0,0,32,8.05,18,,100,91.51,18,36.03
35,Cap,I,4,1,1,32,0,0,0,0,0,0,0,32,16.23,18,,100,96.7,18,62.19
35,Cap,I,5,0,0,0,32,0,0,0,0,0,0,32,,,46.52,100,98.64,85.81,240.41
35,Cap,I,5,0,1,0,32,0,0,0,0,0,0,32,,,51.88,100,99.14,63.66,240.41
35,Cap,I,5,1,0,32,0,0,0,0,0,0,0,32,20.05,34,,100,96.3,34,87.78
35,Cap,I,5,1,1,32,0,0,0,0,0,0,0,32,34.2,34,,100,98.45,34,136.22
35,T,F,-5,0,0,32,0,0,0,0,31,31,0,32,0.35,2,,100,26.77,2,0.06
35,T,F,-5,0,1,32,0,0,0,0,31,31,0,32,0.35,2,,100,35.34,2,0.06
35,T,F,-5,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-5,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-4,0,0,32,0,0,0,0,31,31,0,32,0.35,2,,100,26.77,2,0.06
35,T,F,-4,0,1,32,0,0,0,0,31,31,0,32,0.35,2,,100,35.34,2,0.06
35,T,F,-4,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-4,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-3,0,0,32,0,0,0,0,31,31,0,32,0.35,2,,100,32.08,2,0.12
35,T,F,-3,0,1,32,0,0,0,0,31,31,0,32,0.35,2,,100,36.36,2,0.12
35,T,F,-3,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-3,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-2,0,0,32,0,0,0,0,31,31,0,32,0.35,2,,100,32.08,2,0.12
35,T,F,-2,0,1,32,0,0,0,0,31,31,0,32,0.35,2,,100,36.36,2,0.12
35,T,F,-2,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-2,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-1,0,0,32,0,0,0,0,24,24,0,32,0.4,3,,100,29.27,3,0.19
35,T,F,-1,0,1,32,0,0,0,0,24,24,0,32,0.4,3,,100,37.8,3,0.19
35,T,F,-1,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,-1,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,0,0,0,32,0,0,0,0,24,24,0,32,0.4,3,,100,29.27,3,0.19
35,T,F,0,0,1,32,0,0,0,0,24,24,0,32,0.4,3,,100,37.8,3,0.19
35,T,F,0,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,0,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,31.14,1,0.06
35,T,F,1,0,0,32,0,0,0,0,17,17,0,32,0.48,4,,100,33.42,4,0.81
35,T,F,1,0,1,32,0,0,0,0,17,17,0,32,0.48,4,,100,59.07,4,0.81
35,T,F,1,1,0,32,0,0,0,0,31,31,0,32,0.35,2,,100,26.77,2,0.06
35,T,F,1,1,1,32,0,0,0,0,31,31,0,32,0.35,2,,100,35.34,2,0.06
35,T,F,2,0,0,32,0,0,0,0,13,13,0,32,2.2,5,,100,52.08,5,1.81
35,T,F,2,0,1,32,0,0,0,0,13,13,0,32,2.17,5,,100,58.25,5,1.62
35,T,F,2,1,0,32,0,0,0,0,31,31,0,32,0.35,2,,100,32.08,2,0.12
35,T,F,2,1,1,32,0,0,0,0,31,31,0,32,0.35,2,,100,36.36,2,0.12
35,T,F,3,0,0,32,0,0,0,0,4,4,0,32,2.25,7,,100,58.01,7,2.34
35,T,F,3,0,1,32,0,0,0,0,4,4,0,32,2.25,7,,100,62.43,7,2.19
35,T,F,3,1,0,32,0,0,0,0,24,24,0,32,0.4,3,,100,29.27,3,0.19
35,T,F,3,1,1,32,0,0,0,0,24,24,0,32,0.4,3,,100,37.8,3,0.19
35,T,F,4,0,0,32,0,0,0,0,0,0,0,32,4.2,11,,100,73.12,11,5.16
35,T,F,4,0,1,32,0,0,0,0,0,0,0,32,4.3,11,,100,62.92,11,4.81
35,T,F,4,1,0,32,0,0,0,0,17,17,0,32,0.48,4,,100,33.42,4,0.81
35,T,F,4,1,1,32,0,0,0,0,17,17,0,32,0.48,4,,100,59.07,4,0.81
35,T,F,5,0,0,24,0,8,0,0,0,0,0,32,8.15,22,,87.87,60.05,21.59,15.84
35,T,F,5,0,1,32,0,0,0,0,0,0,0,32,10.22,22,,100,59.74,22,14.34
35,T,F,5,1,0,32,0,0,0,0,4,4,0,32,2.25,7,,100,58.01,7,2.34
35,T,F,5,1,1,32,0,0,0,0,4,4,0,32,2.25,7,,100,62.43,7,2.19
35,T,D,-5,0,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,-5,0,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,-5,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-5,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-4,0,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,-4,0,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,-4,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-4,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-3,0,0,32,0,0,0,0,32,32,0,32,0.35,3,,100,30.8,3,0.06
35,T,D,-3,0,1,32,0,0,0,0,32,32,0,32,0.35,3,,100,30.8,3,0.06
35,T,D,-3,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-3,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-2,0,0,32,0,0,0,0,32,32,0,32,0.35,3,,100,30.8,3,0.06
35,T,D,-2,0,1,32,0,0,0,0,32,32,0,32,0.35,3,,100,30.8,3,0.06
35,T,D,-2,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-2,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,30.32,1,0.06
35,T,D,-1,0,0,32,0,0,0,0,30,30,0,32,0.35,4,,100,22.7,4,0.06
35,T,D,-1,0,1,32,0,0,0,0,30,30,0,32,0.35,4,,100,27.52,4,0.06
35,T,D,-1,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,-1,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,0,0,0,32,0,0,0,0,28,28,0,32,0.35,5,,100,21.93,5,0.12
35,T,D,0,0,1,32,0,0,0,0,28,28,0,32,0.35,5,,100,34.51,5,0.28
35,T,D,0,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,0,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,1,0,0,32,0,0,0,0,23,23,0,32,0.38,6,,100,21.35,6,0.16
35,T,D,1,0,1,32,0,0,0,0,23,23,0,32,0.38,6,,100,46.52,6,0.47
35,T,D,1,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,1,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,30.18,2,0.06
35,T,D,2,0,0,32,0,0,0,0,13,13,0,32,2.2,8,,100,32.48,8,0.75
35,T,D,2,0,1,32,0,0,0,0,13,13,0,32,2.15,8,,100,56.41,8,0.97
35,T,D,2,1,0,32,0,0,0,0,32,32,0,32,0.35,3,,100,30.8,3,0.06
35,T,D,2,1,1,32,0,0,0,0,32,32,0,32,0.35,3,,100,30.8,3,0.06
35,T,D,3,0,0,32,0,0,0,0,0,0,0,32,2.25,12,,100,61.24,12,2.47
35,T,D,3,0,1,32,0,0,0,0,0,0,0,32,2.25,12,,100,53.55,12,2.34
35,T,D,3,1,0,32,0,0,0,0,30,30,0,32,0.35,4,,100,22.7,4,0.06
35,T,D,3,1,1,32,0,0,0,0,30,30,0,32,0.35,4,,100,27.52,4,0.06
35,T,D,4,0,0,32,0,0,0,0,0,0,0,32,4.2,18,,100,75.92,18,4.81
35,T,D,4,0,1,32,0,0,0,0,0,0,0,32,4.25,18,,100,67.31,18,4.78
35,T,D,4,1,0,32,0,0,0,0,23,23,0,32,0.38,6,,100,16.88,6,0.12
35,T,D,4,1,1,32,0,0,0,0,23,23,0,32,0.38,6,,100,42.47,6,0.34
35,T,D,5,0,0,30,0,2,0,0,0,0,0,32,8.15,36,,96.48,73.9,35.84,17.09
35,T,D,5,0,1,32,0,0,0,0,0,0,0,32,10.25,36,,100,62.74,36,15.31
35,T,D,5,1,0,32,0,0,0,0,0,0,0,32,2.25,11,,100,60.34,11,2.38
35,T,D,5,1,1,32,0,0,0,0,0,0,0,32,2.25,11,,100,57.33,11,2.28
35,T,C,-5,0,0,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.77,3,0.19
35,T,C,-5,0,1,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.77,3,0.19
35,T,C,-5,1,0,32,0,0,0,32,32,32,0,32,0.32,1,,100,29.77,1,0.19
35,T,C,-5,1,1,32,0,0,0,32,32,32,0,32,0.32,1,,100,29.77,1,0.19
35,T,C,-4,0,0,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.77,4,0.19
35,T,C,-4,0,1,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.77,4,0.19
35,T,C,-4,1,0,32,0,0,0,32,32,32,0,32,0.32,1,,100,29.77,1,0.19
35,T,C,-4,1,1,32,0,0,0,32,32,32,0,32,0.32,1,,100,29.77,1,0.19
35,T,C,-3,0,0,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.77,4,0.19
35,T,C,-3,0,1,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.77,4,0.19
35,T,C,-3,1,0,32,0,0,0,0,32,32,0,32,0.32,2,,100,29.77,2,0.19
35,T,C,-3,1,1,32,0,0,0,0,32,32,0,32,0.32,2,,100,29.77,2,0.19
35,T,C,-2,0,0,32,0,0,0,0,32,32,0,32,0.32,5,,100,29.63,5,0.19
35,T,C,-2,0,1,32,0,0,0,0,32,32,0,32,0.32,5,,100,29.63,5,0.19
35,T,C,-2,1,0,32,0,0,0,0,32,32,0,32,0.32,2,,100,29.77,2,0.19
35,T,C,-2,1,1,32,0,0,0,0,32,32,0,32,0.32,2,,100,29.77,2,0.19
35,T,C,-1,0,0,32,0,0,0,0,31,31,0,32,0.32,6,,100,25.1,6,0.19
35,T,C,-1,0,1,32,0,0,0,0,31,31,0,32,0.32,6,,100,25.3,6,0.19
35,T,C,-1,1,0,32,0,0,0,0,32,32,0,32,0.32,2,,100,29.77,2,0.19
35,T,C,-1,1,1,32,0,0,0,0,32,32,0,32,0.32,2,,100,29.77,2,0.19
35,T,C,0,0,0,32,0,0,0,0,25,25,0,32,0.35,8,,100,14.85,8,0.19
35,T,C,0,0,1,32,0,0,0,0,25,25,0,32,0.35,8,,100,28.66,8,0.38
35,T,C,0,1,0,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.77,3,0.19
35,T,C,0,1,1,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.77,3,0.19
35,T,C,1,0,0,32,0,0,0,0,0,0,0,32,2.3,10,,100,46.09,10,1.69
35,T,C,1,0,1,32,0,0,0,0,0,0,0,32,2.3,10,,100,53.74,10,2.25
35,T,C,1,1,0,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.77,3,0.19
35,T,C,1,1,1,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.77,3,0.19
35,T,C,2,0,0,32,0,0,0,0,0,0,0,32,2.2,13,,100,66.29,13,9
35,T,C,2,0,1,32,0,0,0,0,0,0,0,32,2.2,13,,100,72.88,13,7.94
35,T,C,2,1,0,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.77,4,0.19
35,T,C,2,1,1,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.77,4,0.19
35,T,C,3,0,0,32,0,0,0,0,0,0,0,32,4.2,19,,100,75.97,19,14.16
35,T,C,3,0,1,32,0,0,0,0,0,0,0,32,4.3,19,,100,64.57,19,12.53
35,T,C,3,1,0,32,0,0,0,0,31,31,0,32,0.32,6,,100,25.1,6,0.19
35,T,C,3,1,1,32,0,0,0,0,31,31,0,32,0.32,6,,100,25.3,6,0.19
35,T,C,4,0,0,32,0,0,0,0,0,0,0,32,6.2,29,,100,79.32,29,28.78
35,T,C,4,0,1,32,0,0,0,0,0,0,0,32,6.2,29,,100,74.23,29,26.97
35,T,C,4,1,0,32,0,0,0,0,0,0,0,32,2.3,9,,100,46.09,9,1.69
35,T,C,4,1,1,32,0,0,0,0,0,0,0,32,2.3,9,,100,53.77,9,2.25
35,T,C,5,0,0,28,0,4,0,0,0,0,0,32,14.6,57,,95.47,63.72,56.59,84
35,T,C,5,0,1,32,0,0,0,0,0,0,0,32,14.15,57,,100,60.45,57,63.66
35,T,C,5,1,0,32,0,0,0,0,0,0,0,32,4.2,18,,100,75.97,18,14.16
35,T,C,5,1,1,32,0,0,0,0,0,0,0,32,4.3,18,,100,64.57,18,12.53
35,T,BC,-5,0,0,32,0,0,0,0,32,32,0,32,0.32,8,,100,28.91,8,0.19
35,T,BC,-5,0,1,32,0,0,0,0,32,32,0,32,0.32,8,,100,28.91,8,0.19
35,T,BC,-5,1,0,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.19,3,0.19
35,T,BC,-5,1,1,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.19,3,0.19
35,T,BC,-4,0,0,32,0,0,0,0,0,0,0,32,2.3,10,,100,43.39,10,0.94
35,T,BC,-4,0,1,32,0,0,0,0,0,0,0,32,2.3,10,,100,51.33,10,1.03
35,T,BC,-4,1,0,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.19,3,0.19
35,T,BC,-4,1,1,32,0,0,0,0,32,32,0,32,0.32,3,,100,29.19,3,0.19
35,T,BC,-3,0,0,32,0,0,0,0,0,0,0,32,2.3,12,,100,43.36,12,0.94
35,T,BC,-3,0,1,32,0,0,0,0,0,0,0,32,2.3,12,,100,51.33,12,1.03
35,T,BC,-3,1,0,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.19,4,0.19
35,T,BC,-3,1,1,32,0,0,0,0,32,32,0,32,0.32,4,,100,29.19,4,0.19
35,T,BC,-2,0,0,32,0,0,0,0,0,0,0,32,2.2,14,,100,66.22,14,7.97
35,T,BC,-2,0,1,32,0,0,0,0,0,0,0,32,2.2,14,,100,72.73,14,7.34
35,T,BC,-2,1,0,32,0,0,0,0,32,32,0,32,0.32,5,,100,29.05,5,0.19
35,T,BC,-2,1,1,32,0,0,0,0,32,32,0,32,0.32,5,,100,29.05,5,0.19
35,T,BC,-1,0,0,32,0,0,0,0,0,0,0,32,4.2,17,,100,76.06,17,12.47
35,T,BC,-1,0,1,32,0,0,0,0,0,0,0,32,4.25,17,,100,64.78,17,11.47
35,T,BC,-1,1,0,32,0,0,0,0,32,32,0,32,0.32,6,,100,29.05,6,0.19
35,T,BC,-1,1,1,32,0,0,0,0,32,32,0,32,0.32,6,,100,29.05,6,0.19
35,T,BC,0,0,0,32,0,0,0,0,0,0,0,32,4.2,22,,100,76.01,22,12.47
35,T,BC,0,0,1,32,0,0,0,0,0,0,0,32,4.25,22,,100,64.66,22,11.47
35,T,BC,0,1,0,32,0,0,0,0,32,32,0,32,0.32,7,,100,29.05,7,0.19
35,T,BC,0,1,1,32,0,0,0,0,32,32,0,32,0.32,7,,100,29.05,7,0.19
35,T,BC,1,0,0,32,0,0,0,0,0,0,0,32,6.2,28,,100,79.53,28,28.78
35,T,BC,1,0,1,32,0,0,0,0,0,0,0,32,6.2,28,,100,74.31,28,26.97
35,T,BC,1,1,0,32,0,0,0,0,0,0,0,32,2.3,9,,100,43.39,9,1.03
35,T,BC,1,1,1,32,0,0,0,0,0,0,0,32,2.3,9,,100,51.33,9,1.12
35,T,BC,2,0,0,32,0,0,0,0,0,0,0,32,8.1,38,,100,89.84,38,51.28
35,T,BC,2,0,1,32,0,0,0,0,0,0,0,32,8.15,38,,100,78.63,38,43.22
35,T,BC,2,1,0,32,0,0,0,0,0,0,0,32,2.3,12,,100,43.36,12,1.03
35,T,BC,2,1,1,32,0,0,0,0,0,0,0,32,2.3,12,,100,51.33,12,1.12
35,T,BC,3,0,0,32,0,0,0,0,0,0,0,32,12.3,53,,100,75.95,53,78.47
35,T,BC,3,0,1,32,0,0,0,0,0,0,0,32,12.2,53,,100,67.85,53,58.78
35,T,BC,3,1,0,32,0,0,0,0,0,0,0,32,4.2,17,,100,76.06,17,14.16
35,T,BC,3,1,1,32,0,0,0,0,0,0,0,32,4.25,17,,100,64.78,17,12.53
35,T,BC,4,0,0,16,0,16,0,0,0,0,0,32,20.55,84,,88.16,63.32,83.38,153.28
35,T,BC,4,0,1,32,0,0,0,0,0,0,0,32,20.05,84,,100,65.53,84,103.22
35,T,BC,4,1,0,32,0,0,0,0,0,0,0,32,6.2,26,,100,79.55,26,28.78
35,T,BC,4,1,1,32,0,0,0,0,0,0,0,32,6.2,26,,100,74.31,26,26.97
35,T,BC,5,0,0,0,27,5,0,0,0,0,0,32,,,19.95,96.43,89.59,99.69,245.44
35,T,BC,5,0,1,16,16,0,0,0,0,0,0,32,39.65,164,19.12,100,75.68,126.5,165.16
35,T,BC,5,1,0,32,0,0,0,0,0,0,0,32,12.3,51,,100,75.97,51,78.47
35,T,BC,5,1,1,32,0,0,0,0,0,0,0,32,12.18,51,,100,67.86,51,58.78
35,T,BS,-5,0,0,32,0,0,0,0,0,0,0,32,2.3,10,,100,43.58,10,0.62
35,T,BS,-5,0,1,32,0,0,0,0,0,0,0,32,2.25,10,,100,51.44,10,0.69
35,T,BS,-5,1,0,32,0,0,0,0,32,32,0,32,0.3,4,,100,29.65,4,0.12
35,T,BS,-5,1,1,32,0,0,0,0,32,32,0,32,0.3,4,,100,29.65,4,0.12
35,T,BS,-4,0,0,32,0,0,0,0,0,0,0,32,2.2,12,,100,65.81,12,5.31
35,T,BS,-4,0,1,32,0,0,0,0,0,0,0,32,2.2,12,,100,72.48,12,4.75
35,T,BS,-4,1,0,32,0,0,0,0,32,32,0,32,0.3,4,,100,29.65,4,0.12
35,T,BS,-4,1,1,32,0,0,0,0,32,32,0,32,0.3,4,,100,29.65,4,0.12
35,T,BS,-3,0,0,32,0,0,0,0,0,0,0,32,2.2,15,,100,65.81,15,5.31
35,T,BS,-3,0,1,32,0,0,0,0,0,0,0,32,2.2,15,,100,72.48,15,4.75
35,T,BS,-3,1,0,32,0,0,0,0,32,32,0,32,0.3,5,,100,29.65,5,0.12
35,T,BS,-3,1,1,32,0,0,0,0,32,32,0,32,0.3,5,,100,29.65,5,0.12
35,T,BS,-2,0,0,32,0,0,0,0,0,0,0,32,4.15,18,,100,76.04,18,8.31
35,T,BS,-2,0,1,32,0,0,0,0,0,0,0,32,4.25,18,,100,65.06,18,7.66
35,T,BS,-2,1,0,32,0,0,0,0,32,32,0,32,0.3,6,,100,29.65,6,0.12
35,T,BS,-2,1,1,32,0,0,0,0,32,32,0,32,0.3,6,,100,29.65,6,0.12
35,T,BS,-1,0,0,32,0,0,0,0,0,0,0,32,4.15,22,,100,76.01,22,8.31
35,T,BS,-1,0,1,32,0,0,0,0,0,0,0,32,4.25,22,,100,65.06,22,7.66
35,T,BS,-1,1,0,32,0,0,0,0,32,32,0,32,0.3,7,,100,29.65,7,0.12
35,T,BS,-1,1,1,32,0,0,0,0,32,32,0,32,0.3,7,,100,29.65,7,0.12
35,T,BS,0,0,0,32,0,0,0,0,0,0,0,32,6.15,28,,100,79.67,28,16.81
35,T,BS,0,0,1,32,0,0,0,0,0,0,0,32,6.18,28,,100,74.44,28,16.47
35,T,BS,0,1,0,32,0,0,0,0,0,0,0,32,2.3,9,,100,43.58,9,0.62
35,T,BS,0,1,1,32,0,0,0,0,0,0,0,32,2.25,9,,100,51.48,9,0.69
35,T,BS,1,0,0,32,0,0,0,0,0,0,0,32,8.05,36,,100,89.82,36,34.19
35,T,BS,1,0,1,32,0,0,0,0,0,0,0,32,8.1,36,,100,78.78,36,28.88
35,T,BS,1,1,0,32,0,0,0,0,0,0,0,32,2.3,11,,100,43.55,11,0.69
35,T,BS,1,1,1,32,0,0,0,0,0,0,0,32,2.25,11,,100,51.41,11,0.75
35,T,BS,2,0,0,32,0,0,0,0,0,0,0,32,10.02,48,,100,91.77,48,51.81
35,T,BS,2,0,1,32,0,0,0,0,0,0,0,32,10.05,48,,100,80.45,48,39.06
35,T,BS,2,1,0,32,0,0,0,0,0,0,0,32,2.2,15,,100,65.81,15,5.81
35,T,BS,2,1,1,32,0,0,0,0,0,0,0,32,2.2,15,,100,72.48,15,5.28
35,T,BS,3,0,0,32,0,0,0,0,0,0,0,32,16.65,68,,100,65.33,68,66.06
35,T,BS,3,0,1,32,0,0,0,0,0,0,0,32,16.12,68,,100,59.81,68,47.22
35,T,BS,3,1,0,32,0,0,0,0,0,0,0,32,4.15,21,,100,76.04,21,9.44
35,T,BS,3,1,1,32,0,0,0,0,0,0,0,32,4.25,21,,100,65.06,21,8.38
35,T,BS,4,0,0,0,0,32,0,0,0,0,0,32,,,,81.72,62.06,103.19,138.44
35,T,BS,4,0,1,32,0,0,0,0,0,0,0,32,25.9,107,,100,64.9,107,90.09
35,T,BS,4,1,0,32,0,0,0,0,0,0,0,32,8.43,33,,100,58.75,33,19.19
35,T,BS,4,1,1,32,0,0,0,0,0,0,0,32,8.25,33,,100,56.64,33,18
35,T,BS,5,0,0,0,31,1,0,0,0,0,0,32,,,23.85,99.38,95.9,117.66,206.69
35,T,BS,5,0,1,14,18,0,0,0,0,0,0,32,51.4,209,24.83,100,77.3,155.94,137.91
35,T,BS,5,1,0,32,0,0,0,0,0,0,0,32,16.6,65,,100,65.29,65,65.94
35,T,BS,5,1,1,32,0,0,0,0,0,0,0,32,16.12,65,,100,59.83,65,47.22
35,T,Cap,-5,0,0,32,0,0,0,0,0,0,0,32,2.15,16,,100,65.59,16,7.78
35,T,Cap,-5,0,1,32,0,0,0,0,0,0,0,32,2.15,16,,100,72.36,16,7.12
35,T,Cap,-5,1,0,32,0,0,0,0,32,32,0,32,0.3,5,,100,27.03,5,0.09
35,T,Cap,-5,1,1,32,0,0,0,0,32,32,0,32,0.3,5,,100,27.03,5,0.19
35,T,Cap,-4,0,0,32,0,0,0,0,0,0,0,32,4.15,19,,100,76.16,19,12.47
35,T,Cap,-4,0,1,32,0,0,0,0,0,0,0,32,4.2,19,,100,65.28,19,11.47
35,T,Cap,-4,1,0,32,0,0,0,0,32,32,0,32,0.3,6,,100,27.03,6,0.09
35,T,Cap,-4,1,1,32,0,0,0,0,32,32,0,32,0.3,6,,100,27.03,6,0.19
35,T,Cap,-3,0,0,32,0,0,0,0,0,0,0,32,4.15,22,,100,76.08,22,12.47
35,T,Cap,-3,0,1,32,0,0,0,0,0,0,0,32,4.2,22,,100,65.28,22,11.47
35,T,Cap,-3,1,0,32,0,0,0,0,32,32,0,32,0.3,7,,100,27.03,7,0.09
35,T,Cap,-3,1,1,32,0,0,0,0,32,32,0,32,0.3,7,,100,27.03,7,0.19
35,T,Cap,-2,0,0,32,0,0,0,0,0,0,0,32,6.15,27,,100,79.94,27,25.22
35,T,Cap,-2,0,1,32,0,0,0,0,0,0,0,32,6.15,27,,100,74.62,27,24.62
35,T,Cap,-2,1,0,32,0,0,0,0,0,0,0,32,2.25,9,,100,43.97,9,0.94
35,T,Cap,-2,1,1,32,0,0,0,0,0,0,0,32,2.25,9,,100,51.7,9,1.03
35,T,Cap,-1,0,0,32,0,0,0,0,0,0,0,32,8.4,34,,100,58.89,34,25.22
35,T,Cap,-1,0,1,32,0,0,0,0,0,0,0,32,8.22,34,,100,56.77,34,24.62
35,T,Cap,-1,1,0,32,0,0,0,0,0,0,0,32,2.25,11,,100,43.97,11,0.94
35,T,Cap,-1,1,1,32,0,0,0,0,0,0,0,32,2.25,11,,100,51.7,11,1.03
35,T,Cap,0,0,0,32,0,0,0,0,0,0,0,32,10.3,42,,100,71.24,42,45.19
35,T,Cap,0,0,1,32,0,0,0,0,0,0,0,32,10.18,42,,100,63.11,42,38.84
35,T,Cap,0,1,0,32,0,0,0,0,0,0,0,32,2.15,13,,100,65.59,13,7.78
35,T,Cap,0,1,1,32,0,0,0,0,0,0,0,32,2.15,13,,100,72.36,13,7.12
35,T,Cap,1,0,0,32,0,0,0,0,0,0,0,32,12.3,55,,100,74.66,55,76.22
35,T,Cap,1,0,1,32,0,0,0,0,0,0,0,32,12.15,55,,100,66.31,55,58.03
35,T,Cap,1,1,0,32,0,0,0,0,0,0,0,32,4.15,17,,100,76.16,17,14.16
35,T,Cap,1,1,1,32,0,0,0,0,0,0,0,32,4.2,17,,100,65.31,17,12.53
35,T,Cap,2,0,0,32,0,0,0,0,0,0,0,32,18.55,73,,100,69.31,73,126.09
35,T,Cap,2,0,1,32,0,0,0,0,0,0,0,32,18.05,73,,100,63.17,73,86.78
35,T,Cap,2,1,0,32,0,0,0,0,0,0,0,32,4.15,23,,100,76.08,23,14.16
35,T,Cap,2,1,1,32,0,0,0,0,0,0,0,32,4.2,23,,100,65.28,23,12.53
35,T,Cap,3,0,0,15,17,0,0,0,0,0,0,32,24.4,104,16.45,100,84.8,87.25,182.62
35,T,Cap,3,0,1,23,9,0,0,0,0,0,0,32,23.85,104,14.75,100,76.64,93.5,120.34
35,T,Cap,3,1,0,32,0,0,0,0,0,0,0,32,6.15,32,,100,79.92,32,28.78
35,T,Cap,3,1,1,32,0,0,0,0,0,0,0,32,6.15,32,,100,74.59,32,26.97
35,T,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,12.48,100,94.55,59.5,172.72
35,T,Cap,4,0,1,0,32,0,0,0,0,0,0,32,,,14.4,100,96.64,62.75,172.72
35,T,Cap,4,1,0,31,1,0,0,0,0,0,0,32,12.25,51,10.7,100,71.61,50.91,53.59
35,T,Cap,4,1,1,30,2,0,0,0,0,0,0,32,12.15,51,11.25,100,70.37,50.81,56.91
35,T,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,10.68,100,93.55,51,143.84
35,T,Cap,5,0,1,0,32,0,0,0,0,0,0,32,,,12.3,100,96.01,53.25,143.84
35,T,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,10.68,100,93.55,51,143.84
35,T,Cap,5,1,1,0,32,0,0,0,0,0,0,32,,,12.3,100,96.01,53.5,143.84
35,T,T,-5,0,0,32,0,0,0,0,0,0,0,32,4.1,24,,100,81.79,24,27.12
35,T,T,-5,0,1,32,0,0,0,0,0,0,0,32,4.1,24,,100,80.7,24,25.34
35,T,T,-5,1,0,32,0,0,0,0,32,32,0,32,0.28,8,,100,26.55,8,0.12
35,T,T,-5,1,1,32,0,0,0,0,32,32,0,32,0.28,8,,100,26.55,8,0.25
35,T,T,-4,0,0,32,0,0,0,0,0,0,0,32,6.1,28,,100,80.14,28,33.62
35,T,T,-4,0,1,32,0,0,0,0,0,0,0,32,6.15,28,,100,74.69,28,32.81
35,T,T,-4,1,0,32,0,0,0,0,0,0,0,32,2.25,9,,100,44.13,9,1.25
35,T,T,-4,1,1,32,0,0,0,0,0,0,0,32,2.2,9,,100,51.82,9,1.38
35,T,T,-3,0,0,32,0,0,0,0,0,0,0,32,8.4,34,,100,59.08,34,33.62
35,T,T,-3,0,1,32,0,0,0,0,0,0,0,32,8.2,34,,100,56.94,34,32.81
35,T,T,-3,1,0,32,0,0,0,0,0,0,0,32,2.25,11,,100,44.13,11,1.25
35,T,T,-3,1,1,32,0,0,0,0,0,0,0,32,2.2,11,,100,51.82,11,1.38
35,T,T,-2,0,0,32,0,0,0,0,0,0,0,32,10.3,41,,100,71.39,41,60.25
35,T,T,-2,0,1,32,0,0,0,0,0,0,0,32,10.15,41,,100,63.07,41,51.94
35,T,T,-2,1,0,32,0,0,0,0,0,0,0,32,2.15,13,,100,65.26,13,10.25
35,T,T,-2,1,1,32,0,0,0,0,0,0,0,32,2.15,13,,100,72.08,13,9.22
35,T,T,-1,0,0,32,0,0,0,0,0,0,0,32,12.3,51,,100,72.48,51,85.88
35,T,T,-1,0,1,32,0,0,0,0,0,0,0,32,12.1,51,,100,65.89,51,68.59
35,T,T,-1,1,0,32,0,0,0,0,0,0,0,32,2.15,16,,100,65.26,16,10.25
35,T,T,-1,1,1,32,0,0,0,0,0,0,0,32,2.15,16,,100,72.12,16,9.22
35,T,T,0,0,0,32,0,0,0,0,0,0,0,32,14.25,64,,100,76,64,117
35,T,T,0,0,1,32,0,0,0,0,0,0,0,32,14.08,64,,100,68.55,64,85.31
35,T,T,0,1,0,32,0,0,0,0,0,0,0,32,4.1,20,,100,76.1,20,16.62
35,T,T,0,1,1,32,0,0,0,0,0,0,0,32,4.2,20,,100,65.65,20,15.28
35,T,T,1,0,0,16,16,0,0,0,0,0,0,32,20.45,83,14.2,100,81.16,73,180.25
35,T,T,1,0,1,20,12,0,0,0,0,0,0,32,19.92,83,12.68,100,77.17,74.38,127.06
35,T,T,1,1,0,32,0,0,0,0,0,0,0,32,6.1,26,,100,77.41,26,22.38
35,T,T,1,1,1,32,0,0,0,0,0,0,0,32,6.15,26,,100,75.75,26,34.12
35,T,T,2,0,0,0,32,0,0,0,0,0,0,32,,,9.88,100,93.01,48.5,175.72
35,T,T,2,0,1,0,32,0,0,0,0,0,0,32,,,11.4,100,95.68,50.25,175.72
35,T,T,2,1,0,32,0,0,0,0,0,0,0,32,8.55,35,,100,54.26,35,30.12
35,T,T,2,1,1,32,0,0,0,0,0,0,0,32,8.2,35,,100,59.33,35,38.19
35,T,T,3,0,0,0,32,0,0,0,0,0,0,32,,,8.48,100,91.59,40,143.38
35,T,T,3,0,1,0,32,0,0,0,0,0,0,32,,,9.35,100,94.78,41,143.38
35,T,T,3,1,0,0,32,0,0,0,0,0,0,32,,,8.48,100,91.59,40,143.38
35,T,T,3,1,1,1,31,0,0,0,0,0,0,32,11.85,49,8.65,100,94.76,40.78,142.56
35,T,T,4,0,0,0,32,0,0,0,0,0,0,32,,,7.28,100,89.94,33.5,117.97
35,T,T,4,0,1,0,32,0,0,0,0,0,0,32,,,7.7,100,93.76,36,117.97
35,T,T,4,1,0,0,32,0,0,0,0,0,0,32,,,7.28,100,89.94,33.5,117.97
35,T,T,4,1,1,0,32,0,0,0,0,0,0,32,,,7.75,100,93.74,36,117.97
35,T,T,5,0,0,0,32,0,0,0,0,0,0,32,,,6.32,100,88.17,30.25,98.56
35,T,T,5,0,1,0,32,0,0,0,0,0,0,32,,,6.52,100,92.58,30,98.56
35,T,T,5,1,0,0,32,0,0,0,0,0,0,32,,,6.32,100,88.16,30.25,98.56
35,T,T,5,1,1,0,32,0,0,0,0,0,0,32,,,6.52,100,92.58,30,98.56
35,T,I,-5,0,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,29.63,2,0.06
35,T,I,-5,0,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,29.63,2,0.06
35,T,I,-5,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-5,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-4,0,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,29.63,2,0.06
35,T,I,-4,0,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,29.63,2,0.06
35,T,I,-4,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-4,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-3,0,0,32,0,0,0,0,32,32,0,32,0.35,3,,100,29.49,3,0.06
35,T,I,-3,0,1,32,0,0,0,0,32,32,0,32,0.35,3,,100,29.49,3,0.06
35,T,I,-3,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-3,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-2,0,0,32,0,0,0,0,32,32,0,32,0.35,3,,100,29.49,3,0.06
35,T,I,-2,0,1,32,0,0,0,0,32,32,0,32,0.35,3,,100,29.49,3,0.06
35,T,I,-2,1,0,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-2,1,1,32,0,0,0,32,32,32,0,32,0.35,1,,100,29.63,1,0.06
35,T,I,-1,0,0,32,0,0,0,0,32,32,0,32,0.35,4,,100,28.84,4,0.06
35,T,I,-1,0,1,32,0,0,0,0,32,32,0,32,0.35,4,,100,28.84,4,0.06
35,T,I,-1,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.97,2,0.06
35,T,I,-1,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.97,2,0.06
35,T,I,0,0,0,32,0,0,0,0,31,31,0,32,0.35,5,,100,24.41,5,0.06
35,T,I,0,0,1,32,0,0,0,0,31,31,0,32,0.35,5,,100,30,5,0.06
35,T,I,0,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.97,2,0.06
35,T,I,0,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.97,2,0.06
35,T,I,1,0,0,32,0,0,0,0,30,30,0,32,0.35,6,,100,23.26,6,0.09
35,T,I,1,0,1,32,0,0,0,0,30,30,0,32,0.35,6,,100,29.02,6,0.16
35,T,I,1,1,0,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.97,2,0.06
35,T,I,1,1,1,32,0,0,0,0,32,32,0,32,0.35,2,,100,28.97,2,0.06
35,T,I,2,0,0,32,0,0,0,0,25,25,0,32,0.35,8,,100,15.87,8,0.09
35,T,I,2,0,1,32,0,0,0,0,25,25,0,32,0.35,8,,100,29.83,8,0.25
35,T,I,2,1,0,32,0,0,0,0,32,32,0,32,0.35,3,,100,28.84,3,0.06
35,T,I,2,1,1,32,0,0,0,0,32,32,0,32,0.35,3,,100,28.84,3,0.06
35,T,I,3,0,0,32,0,0,0,0,0,0,0,32,2.05,12,,100,64.06,12,5.5
35,T,I,3,0,1,32,0,0,0,0,0,0,0,32,2.1,12,,100,76.79,12,6.16
35,T,I,3,1,0,32,0,0,0,0,32,32,0,32,0.35,4,,100,28.84,4,0.06
35,T,I,3,1,1,32,0,0,0,0,32,32,0,32,0.35,4,,100,28.84,4,0.06
35,T,I,4,0,0,32,0,0,0,0,0,0,0,32,3.95,18,,100,81.09,18,14.5
35,T,I,4,0,1,32,0,0,0,0,0,0,0,32,4.05,18,,100,87.94,18,14.25
35,T,I,4,1,0,32,0,0,0,0,30,30,0,32,0.35,6,,100,26.5,6,0.09
35,T,I,4,1,1,32,0,0,0,0,30,30,0,32,0.35,6,,100,34.52,6,0.25
35,T,I,5,0,0,32,0,0,0,0,0,0,0,32,7.85,36,,100,90.49,36,32.06
35,T,I,5,0,1,32,0,0,0,0,0,0,0,32,7.95,36,,100,93.86,36,30.91
35,T,I,5,1,0,32,0,0,0,0,0,0,0,32,2.05,11,,100,64.06,11,5.5
35,T,I,5,1,1,32,0,0,0,0,0,0,0,32,2.1,11,,100,76.79,11,6.16
35,I,F,-5,0,0,0,0,32,0,0,0,0,0,32,,,,64.6,52.32,3.31,35.09
35,I,F,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,29.95,3.31,3.03
35,I,F,-5,1,0,12,0,20,0,0,12,7,0,32,1.33,2,,53.88,35.15,1.38,8.25
35,I,F,-5,1,1,14,0,0,18,0,13,10,0,32,1.45,2,,100,33.94,1.44,0.5
35,I,F,-4,0,0,0,0,32,0,0,0,0,0,32,,,,68.66,57.78,4.22,47.34
35,I,F,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,33.73,4.06,4.59
35,I,F,-4,1,0,32,0,0,0,0,12,7,0,32,9,2,,100,89.26,2,15.84
35,I,F,-4,1,1,32,0,0,0,0,13,10,0,32,5.05,2,,100,82.57,2,0.69
35,I,F,-3,0,0,0,0,32,0,0,0,0,0,32,,,,72.44,62.88,5.25,62.53
35,I,F,-3,0,1,0,0,0,32,0,0,0,0,32,,,,100,37.43,5.22,6.28
35,I,F,-3,1,0,32,0,0,0,0,12,7,0,32,9,2,,100,89.26,2,15.84
35,I,F,-3,1,1,32,0,0,0,0,13,10,0,32,5.05,2,,100,82.57,2,0.69
35,I,F,-2,0,0,0,0,32,0,0,0,0,0,32,,,,75.41,66.88,6.34,77.31
35,I,F,-2,0,1,0,0,0,32,0,0,0,0,32,,,,100,39.83,5.97,7.12
35,I,F,-2,1,0,8,0,24,0,0,0,0,0,32,9.1,3,,60.74,46.09,2.25,18.03
35,I,F,-2,1,1,8,0,0,24,0,0,0,0,32,9.12,3,,100,29.61,2.25,0.88
35,I,F,-1,0,0,0,1,31,0,0,0,0,0,32,,,33.65,77.78,70,7.25,89.03
35,I,F,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,43.96,7,8.28
35,I,F,-1,1,0,8,0,24,0,0,0,0,0,32,9.1,3,,60.74,46.09,2.25,18.03
35,I,F,-1,1,1,8,0,0,24,0,0,0,0,32,9.12,3,,100,29.61,2.25,0.88
35,I,F,0,0,0,0,10,22,0,0,0,0,0,32,,,28.55,84.94,79.13,8.53,107.5
35,I,F,0,0,1,0,0,0,32,0,0,0,0,32,,,,100,50.56,8.69,10.62
35,I,F,0,1,0,10,0,22,0,0,0,0,0,32,11.08,4,,70.88,59.59,3.31,34.06
35,I,F,0,1,1,11,0,0,21,0,0,0,0,32,9.1,4,,100,35.73,3.31,2.97
35,I,F,1,0,0,0,25,7,0,0,0,0,0,32,,,26.95,94.07,88.11,9.12,97.31
35,I,F,1,0,1,0,0,0,32,0,0,0,0,32,,,,100,57.2,10.41,14.81
35,I,F,1,1,0,6,1,25,0,0,0,0,0,32,15.08,5,31.9,72.73,62.51,4.16,52.47
35,I,F,1,1,1,4,0,0,28,0,0,0,0,32,17.35,5,,100,32.86,4.06,4.97
35,I,F,2,0,0,0,32,0,0,0,0,0,0,32,,,19.35,100,96.11,8.81,79.62
35,I,F,2,0,1,0,4,0,28,0,0,0,0,32,,,76.78,100,70.79,12.31,20.19
35,I,F,2,1,0,0,2,30,0,0,0,0,0,32,,,20.55,73.38,62.52,5.25,56.03
35,I,F,2,1,1,0,0,0,32,0,0,0,0,32,,,,100,37.43,5.22,6.78
35,I,F,3,0,0,0,32,0,0,0,0,0,0,32,,,13.88,100,95.14,8.09,65.22
35,I,F,3,0,1,0,12,0,20,0,0,0,0,32,,,55.32,100,96.13,4.62,41.53
35,I,F,3,1,0,2,19,11,0,0,0,0,0,32,22.08,9,17.25,87.26,77.8,7.59,56.72
35,I,F,3,1,1,0,5,0,27,0,0,0,0,32,,,64.55,100,59.83,5.56,19.53
35,I,F,4,0,0,0,32,0,0,0,0,0,0,32,,,11.68,100,94.17,6.34,53.75
35,I,F,4,0,1,0,15,0,17,0,0,0,0,32,,,51.6,100,98.61,3.47,36.19
35,I,F,4,1,0,0,32,0,0,0,0,0,0,32,,,11.68,100,94.17,6.34,53.75
35,I,F,4,1,1,0,15,0,17,0,0,0,0,32,,,51.6,100,97.38,3.47,36.19
35,I,F,5,0,0,0,32,0,0,0,0,0,0,32,,,10.07,100,93.07,5.97,44.81
35,I,F,5,0,1,0,16,0,16,0,0,0,0,32,,,42.5,100,98.52,3.25,32.19
35,I,F,5,1,0,0,32,0,0,0,0,0,0,32,,,10.07,100,93.07,5.97,44.81
35,I,F,5,1,1,0,16,0,16,0,0,0,0,32,,,43.97,100,98.53,3.25,32.16
35,I,D,-5,0,0,0,0,32,0,0,0,0,0,32,,,,64.76,52.53,5.59,36.53
35,I,D,-5,0,1,5,0,0,27,0,0,0,0,32,54.75,7,,100,27.77,5.59,3.25
35,I,D,-5,1,0,6,0,26,0,0,0,0,0,32,7.07,3,,50.2,31.82,2.19,7.66
35,I,D,-5,1,1,11,0,0,21,0,0,0,0,32,9.4,3,,100,20.35,2.34,0.66
35,I,D,-4,0,0,0,0,32,0,0,0,0,0,32,,,,67.13,55.73,6.25,43.31
35,I,D,-4,0,1,1,0,0,31,0,0,0,0,32,50.8,9,,100,32.64,6.59,4.75
35,I,D,-4,1,0,6,0,26,0,0,0,0,0,32,7.07,3,,50.2,31.82,2.19,7.66
35,I,D,-4,1,1,11,0,0,21,0,0,0,0,32,9.4,3,,100,20.35,2.34,0.66
35,I,D,-3,0,0,0,0,32,0,0,0,0,0,32,,,,72.19,62.54,8.31,62.75
35,I,D,-3,0,1,1,0,0,31,0,0,0,0,32,50.8,11,,100,36.81,8.53,5.81
35,I,D,-3,1,0,20,0,12,0,0,0,0,0,32,9.07,4,,73.72,60.76,3.62,17.78
35,I,D,-3,1,1,17,0,0,15,0,0,0,0,32,8.85,4,,100,31.82,3.53,1.41
35,I,D,-2,0,0,0,0,32,0,0,0,0,0,32,,,,74.46,65.6,9.62,73.56
35,I,D,-2,0,1,0,0,0,32,0,0,0,0,32,,,,100,40.35,9.47,6.88
35,I,D,-2,1,0,20,0,12,0,0,0,0,0,32,9.07,4,,73.72,60.76,3.62,17.78
35,I,D,-2,1,1,17,0,0,15,0,0,0,0,32,8.85,4,,100,31.82,3.53,1.41
35,I,D,-1,0,0,0,2,30,0,0,0,0,0,32,,,28.98,78.22,70.55,11.5,89.62
35,I,D,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,44.44,11.25,8.62
35,I,D,-1,1,0,11,0,21,0,0,0,0,0,32,9.1,5,,67.5,54.75,4.34,24.53
35,I,D,-1,1,1,16,0,0,16,0,0,0,0,32,13.2,5,,100,33.02,4.5,2.38
35,I,D,0,0,0,0,14,18,0,0,0,0,0,32,,,25.6,86.51,80.91,12.69,99.06
35,I,D,0,0,1,0,0,0,32,0,0,0,0,32,,,,100,50.73,13.88,10.56
35,I,D,0,1,0,19,0,13,0,0,0,0,0,32,13.05,6,,79.24,69.34,5.59,34.38
35,I,D,0,1,1,14,0,0,18,0,0,0,0,32,19.05,6,,100,27.99,5.44,3.22
35,I,D,1,0,0,0,32,0,0,0,0,0,0,32,,,21.85,100,96.58,10.38,83.62
35,I,D,1,0,1,0,0,0,32,0,0,0,0,32,,,,100,58.3,17.19,14.97
35,I,D,1,1,0,0,0,32,0,0,0,0,0,32,,,,67.13,55.73,6.25,49.16
35,I,D,1,1,1,1,0,0,31,0,0,0,0,32,50.75,8,,100,32.64,6.56,4.94
35,I,D,2,0,0,0,32,0,0,0,0,0,0,32,,,17.15,100,95.83,8.44,67.22
35,I,D,2,0,1,0,5,0,27,0,0,0,0,32,,,60.3,100,73.42,20,19.44
35,I,D,2,1,0,0,5,27,0,0,0,0,0,32,,,19.1,75.42,65.27,8.06,54.09
35,I,D,2,1,1,1,0,0,31,0,0,0,0,32,50.8,11,,100,36.81,8.53,6.12
35,I,D,3,0,0,0,32,0,0,0,0,0,0,32,,,11.88,100,94.27,6.81,54.75
35,I,D,3,0,1,0,15,0,17,0,0,0,0,32,,,51.8,100,95.95,6.84,37.25
35,I,D,3,1,0,0,32,0,0,0,0,0,0,32,,,12.18,100,94.05,7.03,54.75
35,I,D,3,1,1,0,10,0,22,0,0,0,0,32,,,50.75,100,57.12,8.72,22.59
35,I,D,4,0,0,0,32,0,0,0,0,0,0,32,,,10.07,100,93.15,6.5,45.28
35,I,D,4,0,1,0,16,0,16,0,0,0,0,32,,,44.15,100,98.53,5.5,32.34
35,I,D,4,1,0,0,32,0,0,0,0,0,0,32,,,10.07,100,93.15,6.5,45.28
35,I,D,4,1,1,0,16,0,16,0,0,0,0,32,,,44.32,100,98.26,5.59,32.34
35,I,D,5,0,0,0,32,0,0,0,0,0,0,32,,,8.68,100,91.9,4.69,37.81
35,I,D,5,0,1,0,19,0,13,0,0,0,0,32,,,38.55,100,98.41,5.38,28.34
35,I,D,5,1,0,0,32,0,0,0,0,0,0,32,,,8.68,100,91.9,4.69,37.81
35,I,D,5,1,1,0,19,0,13,0,0,0,0,32,,,38.55,100,98.41,5.38,28.38
35,I,C,-5,0,0,0,0,32,0,0,0,0,0,32,,,,68.37,57.39,8.28,143.62
35,I,C,-5,0,1,1,0,0,31,0,0,0,0,32,86.7,12,,100,32.98,8.88,11.84
35,I,C,-5,1,0,23,0,9,0,0,0,0,0,32,5.05,4,,72.56,56.88,3.72,28.5
35,I,C,-5,1,1,29,0,0,3,0,0,0,0,32,5.05,4,,100,42.2,3.91,3.38
35,I,C,-4,0,0,0,0,32,0,0,0,0,0,32,,,,72.46,62.9,10.28,191.53
35,I,C,-4,0,1,2,0,0,30,0,0,0,0,32,84.72,14,,100,35.96,10.81,15.94
35,I,C,-4,1,0,0,0,32,0,0,0,0,0,32,,,,51.69,34.94,3.72,33.47
35,I,C,-4,1,1,7,0,0,25,0,0,0,0,32,34.65,5,,100,17.78,4.12,3.88
35,I,C,-3,0,0,0,14,18,0,0,0,0,0,32,,,17.02,82.48,75.2,10.72,204.34
35,I,C,-3,0,1,0,0,0,32,0,0,0,0,32,,,,100,39.69,12.88,19.03
35,I,C,-3,1,0,9,0,23,0,0,0,0,0,32,9.05,5,,60.15,44.99,4.28,44.62
35,I,C,-3,1,1,10,0,0,22,0,0,0,0,32,13.32,5,,100,14.86,4.31,4.53
35,I,C,-2,0,0,0,32,0,0,0,0,0,0,32,,,17.65,100,95.78,8.97,164.28
35,I,C,-2,0,1,0,0,0,32,0,0,0,0,32,,,,100,43.32,14.75,22.69
35,I,C,-2,1,0,0,0,32,0,0,0,0,0,32,,,,60.91,47.35,5.72,80.91
35,I,C,-2,1,1,5,0,0,27,0,0,0,0,32,42.4,7,,100,23.03,5.97,7.41
35,I,C,-1,0,0,0,32,0,0,0,0,0,0,32,,,13.62,100,94.64,7.34,121.81
35,I,C,-1,0,1,0,3,0,29,0,0,0,0,32,,,40,100,51.73,18.22,28.62
35,I,C,-1,1,0,0,6,26,0,0,0,0,0,32,,,10.07,65.81,53.26,5.91,87.66
35,I,C,-1,1,1,8,0,0,24,0,0,0,0,32,52.62,8,,100,22.71,6.66,8.81
35,I,C,0,0,0,0,32,0,0,0,0,0,0,32,,,10.7,100,93.31,5.97,93.88
35,I,C,0,0,1,0,5,0,27,0,0,0,0,32,,,41.05,100,59.65,21.12,31.44
35,I,C,0,1,0,0,24,8,0,0,0,0,0,32,,,10.42,84.91,75.78,5.78,90.66
35,I,C,0,1,1,3,0,0,29,0,0,0,0,32,54.6,10,,100,30.07,8,11.12
35,I,C,1,0,0,0,32,0,0,0,0,0,0,32,,,7.5,100,90.42,4.47,67.22
35,I,C,1,0,1,0,9,0,23,0,0,0,0,32,,,29.45,100,70.98,22.84,33.59
35,I,C,1,1,0,0,32,0,0,0,0,0,0,32,,,7.85,100,90.83,4.47,67.22
35,I,C,1,1,1,1,1,0,30,0,0,0,0,32,86.75,13,17.5,100,36.07,10.03,15.56
35,I,C,2,0,0,0,32,0,0,0,0,0,0,32,,,6.25,100,87.31,3.66,54.28
35,I,C,2,0,1,0,15,0,17,0,0,0,0,32,,,40.2,100,88.16,20.62,30.5
35,I,C,2,1,0,0,32,0,0,0,0,0,0,32,,,6.48,100,88.53,3.88,54.28
35,I,C,2,1,1,0,5,0,27,0,0,0,0,32,,,18.65,100,44.82,11.66,18.44
35,I,C,3,0,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.6,3.03,44.28
35,I,C,3,0,1,0,27,0,5,0,0,0,0,32,,,24.2,100,94.8,6.44,37.56
35,I,C,3,1,0,0,32,0,0,0,0,0,0,32,,,4.12,100,81.6,3.03,44.28
35,I,C,3,1,1,0,26,0,6,0,0,0,0,32,,,21.58,100,79.32,7.59,37.41
35,I,C,4,0,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.66,2.66,36.34
35,I,C,4,0,1,0,27,0,5,0,0,0,0,32,,,18.5,100,97.11,5.56,30.56
35,I,C,4,1,0,0,32,0,0,0,0,0,0,32,,,3.38,100,78.66,2.66,36.34
35,I,C,4,1,1,0,27,0,5,0,0,0,0,32,,,18.55,100,97.11,5.56,30.56
35,I,C,5,0,0,0,32,0,0,0,0,0,0,32,,,2.92,100,75.62,2.28,30.88
35,I,C,5,0,1,0,27,0,5,0,0,0,0,32,,,18.15,100,96.82,5.16,25.97
35,I,C,5,1,0,0,32,0,0,0,0,0,0,32,,,2.92,100,75.62,2.28,30.88
35,I,C,5,1,1,0,27,0,5,0,0,0,0,32,,,18.15,100,96.82,5.16,25.97
35,I,BC,-5,0,0,0,10,22,0,0,0,0,0,32,,,38.48,88.57,84.16,22.59,473.91
35,I,BC,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,55.15,23.91,35.84
35,I,BC,-5,1,0,0,0,32,0,0,0,0,0,32,,,,66.45,54.8,7.97,125.25
35,I,BC,-5,1,1,6,0,0,26,0,0,0,0,32,74.47,10,,100,28.7,8.34,10.59
35,I,BC,-4,0,0,0,32,0,0,0,0,0,0,32,,,29.9,100,97.57,15.97,312.94
35,I,BC,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,61.64,27.91,43.88
35,I,BC,-4,1,0,0,0,32,0,0,0,0,0,32,,,,71,60.93,9.97,173.06
35,I,BC,-4,1,1,6,0,0,26,0,0,0,0,32,74.47,12,,100,31.75,10.31,13.59
35,I,BC,-3,0,0,0,32,0,0,0,0,0,0,32,,,20.4,100,96.37,10.66,197.59
35,I,BC,-3,0,1,0,3,0,29,0,0,0,0,32,,,61.55,100,70.69,32.38,50.47
35,I,BC,-3,1,0,0,17,15,0,0,0,0,0,32,,,16.1,83.46,76.13,9.97,178.56
35,I,BC,-3,1,1,1,0,0,31,0,0,0,0,32,86.6,15,,100,37.34,12.28,16.94
35,I,BC,-2,0,0,0,32,0,0,0,0,0,0,32,,,15.15,100,95.12,7.91,137.81
35,I,BC,-2,0,1,0,6,0,26,0,0,0,0,32,,,64.72,100,79.77,36.03,50.84
35,I,BC,-2,1,0,0,32,0,0,0,0,0,0,32,,,15.15,100,95.12,7.91,137.81
35,I,BC,-2,1,1,0,0,0,32,0,0,0,0,32,,,,100,40.42,14.34,20.06
35,I,BC,-1,0,0,0,32,0,0,0,0,0,0,32,,,11.88,100,93.81,6.78,102.03
35,I,BC,-1,0,1,0,9,0,23,0,0,0,0,32,,,53.4,100,83.93,36.25,45.94
35,I,BC,-1,1,0,0,32,0,0,0,0,0,0,32,,,12.1,100,93.9,6.47,102.03
35,I,BC,-1,1,1,0,0,0,32,0,0,0,0,32,,,,100,44.16,16.72,23.34
35,I,BC,0,0,0,0,32,0,0,0,0,0,0,32,,,9.48,100,92.34,5.84,78.56
35,I,BC,0,0,1,0,11,0,21,0,0,0,0,32,,,45.45,100,84.68,32.84,39.53
35,I,BC,0,1,0,0,32,0,0,0,0,0,0,32,,,9.72,100,92.44,5.84,78.56
35,I,BC,0,1,1,0,4,0,28,0,0,0,0,32,,,29.62,100,53.21,19.84,25.78
35,I,BC,1,0,0,0,32,0,0,0,0,0,0,32,,,6.85,100,89.42,4.53,56.75
35,I,BC,1,0,1,0,15,0,17,0,0,0,0,32,,,42.45,100,88.51,25.41,31.38
35,I,BC,1,1,0,0,32,0,0,0,0,0,0,32,,,6.92,100,89.54,4.53,56.75
35,I,BC,1,1,1,0,10,0,22,0,0,0,0,32,,,24.1,100,66.15,21.44,28.38
35,I,BC,2,0,0,0,32,0,0,0,0,0,0,32,,,5.3,100,85.43,3.62,45.28
35,I,BC,2,0,1,0,16,0,16,0,0,0,0,32,,,38.25,100,90.8,21.56,23.66
35,I,BC,2,1,0,0,32,0,0,0,0,0,0,32,,,5.5,100,85.67,3.62,45.28
35,I,BC,2,1,1,0,16,0,16,0,0,0,0,32,,,37.58,100,85.79,21.28,25.78
35,I,BC,3,0,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.35,2.81,37.34
35,I,BC,3,0,1,0,27,0,5,0,0,0,0,32,,,18.55,100,97.13,8.34,31.41
35,I,BC,3,1,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.35,2.81,37.34
35,I,BC,3,1,1,0,27,0,5,0,0,0,0,32,,,18.55,100,90.58,9.22,32.34
35,I,BC,4,0,0,0,32,0,0,0,0,0,0,32,,,2.92,100,75.62,2.31,30.88
35,I,BC,4,0,1,0,27,0,5,0,0,0,0,32,,,18.15,100,96.82,7.59,25.97
35,I,BC,4,1,0,0,32,0,0,0,0,0,0,32,,,2.92,100,75.62,2.31,30.88
35,I,BC,4,1,1,0,27,0,5,0,0,0,0,32,,,18.15,100,96.82,7.59,25.97
35,I,BC,5,0,0,0,32,0,0,0,0,0,0,32,,,2.65,100,73.04,2.25,25.88
35,I,BC,5,0,1,0,27,0,5,0,0,0,0,32,,,11.5,100,96.45,6.75,21.75
35,I,BC,5,1,0,0,32,0,0,0,0,0,0,32,,,2.65,100,73.04,2.25,25.88
35,I,BC,5,1,1,0,27,0,5,0,0,0,0,32,,,11.5,100,96.45,6.75,21.75
35,I,BS,-5,0,0,0,10,22,0,0,0,0,0,32,,,46.68,90.55,86.9,28,399.62
35,I,BS,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,61.76,30.69,28.25
35,I,BS,-5,1,0,0,0,32,0,0,0,0,0,32,,,,70.88,60.77,10,114.31
35,I,BS,-5,1,1,9,0,0,23,0,0,0,0,32,50.4,13,,100,27.71,10.88,8.06
35,I,BS,-4,0,0,0,32,0,0,0,0,0,0,32,,,35.65,100,97.99,19.06,257.16
35,I,BS,-4,0,1,0,0,0,32,0,0,0,0,32,,,,100,70.17,36,34.25
35,I,BS,-4,1,0,0,0,32,0,0,0,0,0,32,,,,74.37,65.47,12,146.19
35,I,BS,-4,1,1,8,0,0,24,0,0,0,0,32,62.53,16,,100,32.57,13.12,10.12
35,I,BS,-3,0,0,0,32,0,0,0,0,0,0,32,,,24.15,100,96.96,12.62,162.28
35,I,BS,-3,0,1,0,1,0,31,0,0,0,0,32,,,75.05,100,78.91,41.22,40.06
35,I,BS,-3,1,0,0,17,15,0,0,0,0,0,32,,,18.7,85.54,79.13,11.88,146.28
35,I,BS,-3,1,1,7,0,0,25,0,0,0,0,32,70.75,19,,100,38.36,15.38,12.12
35,I,BS,-2,0,0,0,32,0,0,0,0,0,0,32,,,18.15,100,95.9,9.69,113.66
35,I,BS,-2,0,1,0,6,0,26,0,0,0,0,32,,,72.75,100,83.63,42.84,39.5
35,I,BS,-2,1,0,0,32,0,0,0,0,0,0,32,,,18.15,100,95.9,9.69,113.66
35,I,BS,-2,1,1,2,0,0,30,0,0,0,0,32,82.32,23,,100,42.57,17.66,14.28
35,I,BS,-1,0,0,0,32,0,0,0,0,0,0,32,,,13.78,100,94.67,7.88,83.72
35,I,BS,-1,0,1,0,8,0,24,0,0,0,0,32,,,59.58,100,83.9,40.84,33.75
35,I,BS,-1,1,0,0,32,0,0,0,0,0,0,32,,,14.05,100,94.79,7.81,83.72
35,I,BS,-1,1,1,0,0,0,32,0,0,0,0,32,,,,100,48.16,21.47,18.12
35,I,BS,0,0,0,0,32,0,0,0,0,0,0,32,,,10.9,100,93.39,6.56,64.25
35,I,BS,0,0,1,0,9,0,23,0,0,0,0,32,,,48.9,100,85.01,38.56,29.22
35,I,BS,0,1,0,0,32,0,0,0,0,0,0,32,,,10.95,100,93.44,6.56,64.25
35,I,BS,0,1,1,0,4,0,28,0,0,0,0,32,,,39.22,100,59.14,26,21.75
35,I,BS,1,0,0,0,32,0,0,0,0,0,0,32,,,7.5,100,90.58,4.88,46.28
35,I,BS,1,0,1,0,13,0,19,0,0,0,0,32,,,45.45,100,88.32,34.66,24.97
35,I,BS,1,1,0,0,32,0,0,0,0,0,0,32,,,7.65,100,90.68,4.88,46.28
35,I,BS,1,1,1,0,9,0,23,0,0,0,0,32,,,25.3,100,70.62,28.19,22.34
35,I,BS,2,0,0,0,32,0,0,0,0,0,0,32,,,6.25,100,87.39,3.88,37.34
35,I,BS,2,0,1,0,15,0,17,0,0,0,0,32,,,40.1,100,90.95,31.31,19.44
35,I,BS,2,1,0,0,32,0,0,0,0,0,0,32,,,6.35,100,87.52,3.94,37.34
35,I,BS,2,1,1,0,15,0,17,0,0,0,0,32,,,54.65,100,88.38,31.94,21.06
35,I,BS,3,0,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.56,3.12,30.88
35,I,BS,3,0,1,0,27,0,5,0,0,0,0,32,,,28.7,100,97.24,17.19,26.28
35,I,BS,3,1,0,0,32,0,0,0,0,0,0,32,,,4.35,100,82.56,3.12,30.88
35,I,BS,3,1,1,0,27,0,5,0,0,0,0,32,,,28.95,100,89.4,17.75,27.09
35,I,BS,4,0,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.35,2.81,25.41
35,I,BS,4,0,1,0,27,0,5,0,0,0,0,32,,,21.95,100,97.14,15.31,21.38
35,I,BS,4,1,0,0,32,0,0,0,0,0,0,32,,,3.62,100,79.35,2.81,25.41
35,I,BS,4,1,1,0,27,0,5,0,0,0,0,32,,,21.95,100,97.12,15.22,21.38
35,I,BS,5,0,0,0,32,0,0,0,0,0,0,32,,,3.12,100,76.51,2.44,21.41
35,I,BS,5,0,1,0,27,0,5,0,0,0,0,32,,,16.5,100,96.8,13.72,18
35,I,BS,5,1,0,0,32,0,0,0,0,0,0,32,,,3.12,100,76.51,2.44,21.41
35,I,BS,5,1,1,0,27,0,5,0,0,0,0,32,,,16.5,100,96.8,13.72,18
35,I,Cap,-5,0,0,0,32,0,0,0,0,0,0,32,,,32.9,100,97.81,17.56,351.72
35,I,Cap,-5,0,1,0,0,0,32,0,0,0,0,32,,,,100,83.22,45.91,67.34
35,I,Cap,-5,1,0,0,10,22,0,0,0,0,0,32,,,23.48,82.16,75.27,13.5,256.84
35,I,Cap,-5,1,1,10,0,0,22,0,0,0,0,32,76.1,20,,100,38.57,16.19,19.03
35,I,Cap,-4,0,0,0,32,0,0,0,0,0,0,32,,,18.9,100,96.06,10,178.59
35,I,Cap,-4,0,1,0,4,0,28,0,0,0,0,32,,,65.6,100,83.56,44.41,60.53
35,I,Cap,-4,1,0,0,32,0,0,0,0,0,0,32,,,18.9,100,96.06,10,178.59
35,I,Cap,-4,1,1,9,0,0,23,0,0,0,0,32,82.3,24,,100,44.23,20.06,24.66
35,I,Cap,-3,0,0,0,32,0,0,0,0,0,0,32,,,12.88,100,94.33,7.38,112.66
35,I,Cap,-3,0,1,0,8,0,24,0,0,0,0,32,,,55.55,100,83.82,41.53,48.56
35,I,Cap,-3,1,0,0,32,0,0,0,0,0,0,32,,,12.88,100,94.33,7.38,112.66
35,I,Cap,-3,1,1,0,1,0,31,0,0,0,0,32,,,31.6,100,48.53,22,26.81
35,I,Cap,-2,0,0,0,32,0,0,0,0,0,0,32,,,10,100,92.66,5.88,78.56
35,I,Cap,-2,0,1,0,11,0,21,0,0,0,0,32,,,45.7,100,83.95,38.97,39.53
35,I,Cap,-2,1,0,0,32,0,0,0,0,0,0,32,,,10,100,92.66,5.81,78.56
35,I,Cap,-2,1,1,0,6,0,26,0,0,0,0,32,,,36.58,100,60.39,26.06,29.84
35,I,Cap,-1,0,0,0,32,0,0,0,0,0,0,32,,,8.28,100,91.04,4.81,58.56
35,I,Cap,-1,0,1,0,14,0,18,0,0,0,0,32,,,41.58,100,84.04,36.34,32.47
35,I,Cap,-1,1,0,0,32,0,0,0,0,0,0,32,,,8.3,100,91.11,4.81,58.56
35,I,Cap,-1,1,1,0,9,0,23,0,0,0,0,32,,,31.4,100,67.08,27.56,27.66
35,I,Cap,0,0,0,0,32,0,0,0,0,0,0,32,,,7.12,100,89.23,4.31,44.94
35,I,Cap,0,0,1,0,16,0,16,0,0,0,0,32,,,36.7,100,86.96,33.78,25.34
35,I,Cap,0,1,0,0,32,0,0,0,0,0,0,32,,,7.18,100,89.31,4.31,44.94
35,I,Cap,0,1,1,0,15,0,17,0,0,0,0,32,,,35.3,100,78.88,30.09,25.12
35,I,Cap,1,0,0,0,32,0,0,0,0,0,0,32,,,5.03,100,84.05,3.38,32.34
35,I,Cap,1,0,1,0,16,0,16,0,0,0,0,32,,,26.85,100,89.13,29.72,17.75
35,I,Cap,1,1,0,0,32,0,0,0,0,0,0,32,,,5.03,100,84.56,3.44,32.34
35,I,Cap,1,1,1,0,16,0,16,0,0,0,0,32,,,26.78,100,88.24,30.09,19
35,I,Cap,2,0,0,0,32,0,0,0,0,0,0,32,,,4.05,100,80.58,3,25.88
35,I,Cap,2,0,1,0,17,0,15,0,0,0,0,32,,,22.35,100,89.5,27.44,14.47
35,I,Cap,2,1,0,0,32,0,0,0,0,0,0,32,,,4.08,100,80.9,3,25.88
35,I,Cap,2,1,1,0,17,0,15,0,0,0,0,32,,,22.35,100,88.98,27.47,15.16
35,I,Cap,3,0,0,0,32,0,0,0,0,0,0,32,,,2.33,100,69.94,2,21.41
35,I,Cap,3,0,1,0,27,0,5,0,0,0,0,32,,,11.3,100,96.08,13.53,18.34
35,I,Cap,3,1,0,0,32,0,0,0,0,0,0,32,,,2.33,100,69.94,2,21.41
35,I,Cap,3,1,1,0,27,0,5,0,0,0,0,32,,,11.3,100,84.78,13.66,18.66
35,I,Cap,4,0,0,0,32,0,0,0,0,0,0,32,,,2.15,100,67.64,2,17.94
35,I,Cap,4,0,1,0,27,0,5,0,0,0,0,32,,,11.1,100,95.83,12.69,15.09
35,I,Cap,4,1,0,0,32,0,0,0,0,0,0,32,,,2.15,100,67.64,2,17.94
35,I,Cap,4,1,1,0,27,0,5,0,0,0,0,32,,,11.1,100,95.83,12.69,15.09
35,I,Cap,5,0,0,0,32,0,0,0,0,0,0,32,,,2.02,100,65.31,2,14.94
35,I,Cap,5,0,1,0,27,0,5,0,0,0,0,32,,,10.9,100,95.61,12.16,12.56
35,I,Cap,5,1,0,0,32,0,0,0,0,0,0,32,,,2.02,100,65.31,2,14.94
35,I,Cap,5,1,1,0,27,0,5,0,0,0,0,32,,,10.9,100,95.61,12.16,12.56
35,I,T,-5,0,0,0,32,0,0,0,0,0,0,32,,,18.9,100,96.1,10.25,240.84
35,I,T,-5,0,1,0,5,0,27,0,0,0,0,32,,,75.95,100,83.65,44.44,81.5
35,I,T,-5,1,0,0,32,0,0,0,0,0,0,32,,,18.9,100,96.1,10.25,240.84
35,I,T,-5,1,1,6,0,0,26,0,0,0,0,32,80.35,30,,100,49.81,25.22,41.72
35,I,T,-4,0,0,0,32,0,0,0,0,0,0,32,,,11,100,93.36,6.31,122.03
35,I,T,-4,0,1,0,9,0,23,0,0,0,0,32,,,42.8,100,84.01,39.81,57.12
35,I,T,-4,1,0,0,32,0,0,0,0,0,0,32,,,11.02,100,93.38,6.19,122.03
35,I,T,-4,1,1,0,6,0,26,0,0,0,0,32,,,36.95,100,60.4,27.25,43.09
35,I,T,-3,0,0,0,32,0,0,0,0,0,0,32,,,8.22,100,90.91,4.88,77.56
35,I,T,-3,0,1,0,14,0,18,0,0,0,0,32,,,40.42,100,85.02,36.31,42.94
35,I,T,-3,1,0,0,32,0,0,0,0,0,0,32,,,8.28,100,91.02,4.88,77.56
35,I,T,-3,1,1,0,9,0,23,0,0,0,0,32,,,30.8,100,69.36,29.19,37.38
35,I,T,-2,0,0,0,32,0,0,0,0,0,0,32,,,5.92,100,88.26,4.19,54.09
35,I,T,-2,0,1,0,16,0,16,0,0,0,0,32,,,36.88,100,87.82,32.81,30.22
35,I,T,-2,1,0,0,32,0,0,0,0,0,0,32,,,6.42,100,88.48,4.25,54.09
35,I,T,-2,1,1,0,14,0,18,0,0,0,0,32,,,28.65,100,78.52,29.75,30.88
35,I,T,-1,0,0,0,32,0,0,0,0,0,0,32,,,4.68,100,83.71,3.31,39.78
35,I,T,-1,0,1,0,16,0,16,0,0,0,0,32,,,26.78,100,89.37,30.62,21.38
35,I,T,-1,1,0,0,32,0,0,0,0,0,0,32,,,4.68,100,83.71,3.31,39.78
35,I,T,-1,1,1,0,16,0,16,0,0,0,0,32,,,29.58,100,88.2,30.44,23.06
35,I,T,0,0,0,0,32,0,0,0,0,0,0,32,,,4.1,100,80.84,3,30.62
35,I,T,0,0,1,0,18,0,14,0,0,0,0,32,,,21.45,100,89.2,26.94,17.75
35,I,T,0,1,0,0,32,0,0,0,0,0,0,32,,,4.1,100,80.84,3,30.62
35,I,T,0,1,1,0,18,0,14,0,0,0,0,32,,,21.45,100,88.74,26.94,18.81
35,I,T,1,0,0,0,32,0,0,0,0,0,0,32,,,2.15,100,66.48,2,22.41
35,I,T,1,0,1,0,27,0,5,0,0,0,0,32,,,10.95,100,95.82,12.88,18.84
35,I,T,1,1,0,0,32,0,0,0,0,0,0,32,,,2.15,100,66.48,2,22.41
35,I,T,1,1,1,0,27,0,5,0,0,0,0,32,,,10.95,100,86.23,12.88,19.66
35,I,T,2,0,0,0,32,0,0,0,0,0,0,32,,,2.02,100,64.06,2,17.94
35,I,T,2,0,1,0,27,0,5,0,0,0,0,32,,,8.05,100,95.47,11.94,15.09
35,I,T,2,1,0,0,32,0,0,0,0,0,0,32,,,2.02,100,64.06,2,17.94
35,I,T,2,1,1,0,27,0,5,0,0,0,0,32,,,8.05,100,95.47,11.94,15.09
35,I,T,3,0,0,0,32,0,0,0,0,0,0,32,,,1.88,100,61.04,2,14.94
35,I,T,3,0,1,0,27,0,5,0,0,0,0,32,,,7.3,100,95.27,11.44,12.56
35,I,T,3,1,0,0,32,0,0,0,0,0,0,32,,,1.88,100,61.04,2,14.94
35,I,T,3,1,1,0,27,0,5,0,0,0,0,32,,,7.3,100,95.27,11.44,12.56
35,I,T,4,0,0,0,32,0,0,0,0,0,0,32,,,1.72,100,59.46,2,11.94
35,I,T,4,0,1,0,27,0,5,0,0,0,0,32,,,4.55,100,94.88,10.81,10.03
35,I,T,4,1,0,0,32,0,0,0,0,0,0,32,,,1.72,100,59.46,2,11.94
35,I,T,4,1,1,0,27,0,5,0,0,0,0,32,,,4.55,100,94.88,10.81,10.03
35,I,T,5,0,0,0,32,0,0,0,0,0,0,32,,,1.72,100,57.77,2,10.47
35,I,T,5,0,1,0,27,0,5,0,0,0,0,32,,,4.3,100,94.75,10.5,8.81
35,I,T,5,1,0,0,32,0,0,0,0,0,0,32,,,1.72,100,57.77,2,10.47
35,I,T,5,1,1,0,27,0,5,0,0,0,0,32,,,4.3,100,94.75,10.5,8.81
35,I,I,-5,0,0,0,0,32,0,0,0,0,0,32,,,,61.03,47.5,5.59,27.22
35,I,I,-5,0,1,5,0,0,27,0,0,0,0,32,50.7,7,,100,24.05,5.97,2.59
35,I,I,-5,1,0,4,0,28,0,0,0,0,0,32,5.07,3,,40.74,19.48,2.12,2.53
35,I,I,-5,1,1,9,0,0,23,0,0,0,0,32,18.8,3,,100,9.76,2.28,0.16
35,I,I,-4,0,0,0,0,32,0,0,0,0,0,32,,,,63.69,51.08,6.41,33.69
35,I,I,-4,0,1,3,0,0,29,0,0,0,0,32,82.8,9,,100,29.73,6.69,2.88
35,I,I,-4,1,0,4,0,28,0,0,0,0,0,32,5.07,3,,40.74,19.48,2.12,2.53
35,I,I,-4,1,1,9,0,0,23,0,0,0,0,32,18.8,3,,100,9.76,2.28,0.16
35,I,I,-3,0,0,0,0,32,0,0,0,0,0,32,,,,68.96,58.19,8.41,49.81
35,I,I,-3,0,1,3,0,0,29,0,0,0,0,32,86.7,11,,100,33.26,8.84,4.09
35,I,I,-3,1,0,19,0,13,0,0,0,0,0,32,5.05,4,,66.55,50.71,3.59,9.62
35,I,I,-3,1,1,30,0,0,2,0,0,0,0,32,5.1,4,,100,50.36,3.94,1.06
35,I,I,-2,0,0,0,0,32,0,0,0,0,0,32,,,,71.94,60.5,9.62,52.72
35,I,I,-2,0,1,2,0,0,30,0,0,0,0,32,84.75,13,,100,38.05,9.97,8.09
35,I,I,-2,1,0,21,0,11,0,0,0,0,0,32,5.15,4,,71.19,53.19,3.66,6.22
35,I,I,-2,1,1,27,0,0,5,0,0,0,0,32,5.1,4,,100,28.98,3.84,1.19
35,I,I,-1,0,0,7,10,15,0,0,0,0,0,32,28.05,16,25.95,87.13,80.19,13.31,91.56
35,I,I,-1,0,1,0,0,0,32,0,0,0,0,32,,,,100,74.32,11.59,33.62
35,I,I,-1,1,0,12,0,20,0,0,0,0,0,32,9.05,5,,64.7,47.89,4.38,11.12
35,I,I,-1,1,1,11,0,0,21,0,0,0,0,32,17.2,5,,100,17.11,4.34,3.81
35,I,I,0,0,0,13,19,0,0,0,0,0,0,32,36.05,20,21.35,100,97.49,16.19,111.03
35,I,I,0,0,1,1,5,0,26,0,0,0,0,32,80.4,20,76.1,100,97.04,12,47.59
35,I,I,0,1,0,27,0,5,0,0,0,0,0,32,9.2,6,,89.02,75.22,5.84,24.5
35,I,I,0,1,1,20,0,0,12,0,0,0,0,32,19.15,6,,100,49.23,5.62,12.5
35,I,I,1,0,0,0,32,0,0,0,0,0,0,32,,,17.27,100,96.18,10.38,83.62
35,I,I,1,0,1,1,11,0,20,0,0,0,0,32,84.3,25,68.35,100,98.76,11.56,46.78
35,I,I,1,1,0,32,0,0,0,0,0,0,0,32,12.05,8,,100,93.93,8,52.12
35,I,I,1,1,1,19,2,0,11,0,0,0,0,32,48.35,8,54.25,100,76.78,7.31,29.94
35,I,I,2,0,0,0,32,0,0,0,0,0,0,32,,,14.27,100,95.28,8.88,67.22
35,I,I,2,0,1,0,11,0,21,0,0,0,0,32,,,54.3,100,98.68,10.81,41.59
35,I,I,2,1,0,0,32,0,0,0,0,0,0,32,,,14.27,100,95.28,8.88,67.22
35,I,I,2,1,1,13,9,0,10,0,0,0,0,32,52.25,11,46.2,100,98.47,9.06,34.84
35,I,I,3,0,0,0,32,0,0,0,0,0,0,32,,,11.92,100,94.28,7.25,54.75
35,I,I,3,0,1,0,15,0,17,0,0,0,0,32,,,49.1,100,98.69,10,36.84
35,I,I,3,1,0,0,32,0,0,0,0,0,0,32,,,11.92,100,94.28,7.25,54.75
35,I,I,3,1,1,6,12,0,14,0,0,0,0,32,72.38,15,43.05,100,98.54,9.66,34.88
35,I,I,4,0,0,0,32,0,0,0,0,0,0,32,,,10.12,100,93.16,6.88,45.28
35,I,I,4,0,1,0,16,0,16,0,0,0,0,32,,,40.42,100,98.73,9.25,32.44
35,I,I,4,1,0,0,32,0,0,0,0,0,0,32,,,10.12,100,93.16,6.88,45.28
35,I,I,4,1,1,0,16,0,16,0,0,0,0,32,,,40.42,100,98.65,9.25,32.44
35,I,I,5,0,0,0,32,0,0,0,0,0,0,32,,,8.72,100,91.92,5.19,37.81
35,I,I,5,0,1,0,18,0,14,0,0,0,0,32,,,37.28,100,98.65,8.56,28.41
35,I,I,5,1,0,0,32,0,0,0,0,0,0,32,,,8.72,100,91.92,5.19,37.81
35,I,I,5,1,1,0,18,0,14,0,0,0,0,32,,,37.28,100,98.65,8.56,28.41
```

</details>
