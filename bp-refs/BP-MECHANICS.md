# Battle Pirates mechanics and Space Corsair decisions

**Finding.** Projectile size matters enormously under flat deflection. Splitting 500 damage into two 250 hits against 200 deflection cuts the result from 300 to 100. Space Corsair should preserve the advantage of firing from a larger class while giving equal raw damage the same armour treatment, however many shots deliver it. [Historical example][flat] · [Owner decision][owner] · [Rating rationale][armor]

### How to read the evidence

- **KIXEYE** links below establish rules for the named weapon, mode or season. **Wiki** and **player** links document observations from specific eras. This extends [Claude's public damage research][pipe]. Its source links are cited at the relevant steps. The [T12 PvP transition][s253] alone is reason to keep legacy deflection and newer defence cases separate.
- **Calculator** refers to the public, [unofficial ship calculator][calc] at `dd8ff84`. Its [weapon estimator][c518] predicts build output. It cannot establish combat-server code. The [served-client notes][client] describe visible stats, controls and reports, with combat and AI resolved remotely. Only public documentation and published source are used for external research. No client decoding, decompilation or extraction.
- **Owner recollection** and **unverified** are labelled separately. Numbers marked example or estimate are arithmetic using the cited rules. Section 6 contains Space Corsair proposals, never inferred BP balance targets.

## 1. From one firing cycle to hull loss

### Resolution order supported by the evidence

| Step | Rule, evidence and boundary |
|---|---|
| 1 · Build the shot | In the [player's 2018 turret model][math], multiply base by separate special, transformer, faction and fire-support factors. That account groups ship bonuses additively. The [served stat notes][client] distinguish addition, multiplication and `subtract_one`. With the latter, ×1.25 and ×1.10 contribute 0.25 and 0.10 to one bonus, giving ×1.35. Straight multiplication gives ×1.375. Those are different operations. Two-decimal UI rounding establishes no combat rounding rule. |
| 2 · Split the damage | For a listed **total** volley, divide by shot count first. [Wiki, Multishot/Salvo][s29] distinguishes simultaneous projectiles from spaced shots. Keep each type separate. Account for target class modifiers such as structure or submerged damage where applicable. [Calculator branches][c459] illustrate those dimensions. Per-hit figures already supplied as such need no division. |
| 3 · Resolve delivery | Eligible countermeasures can stop projectiles en route, as detailed in section 3. For aimed fire [KIXEYE FAQ 211][s211] uses `A = base × (1 + Σaccuracy bonuses)` in its example, `E = 1 − Π(1−evadeᵢ)` and `p = min(1, A × (1−E))`. Retain excess accuracy until after evade. [The client report][client] expresses evaded damage as a share, separate from applied damage. Never subtract that share again. Exact server ordering of interception and hit rolls is unverified. |
| 4 · Determine impact and critical damage | Splash depends on where the projectile lands. [Player math][math] applies splash reduction before applicable defence. [KIXEYE crew table][s240] includes 15% all-weapon and 4% torpedo critical bonuses. A [turret analysis][crit] expects critical hits to overcome more deflection. A universal multiplier, per-volley versus per-hit roll and exact insertion point remain **unverified**. Worked examples assume no crit. |
| 5 · Apply matching percentage defence | For ordinary independent reductions, remaining damage is `D × Π(1−rᵢ)`. Two 50% sources leave 25%. [Wiki defence examples][s29] · [Served stat notes][client]. Distinguish penetrative damage, typed defence bypass, armour piercing and flat-deflection bypass. A missile's type alone gives no automatic bypass. The exact joint order of armour piercing, typed defence bypass and survival is **unverified**. |
| 6 · Apply eligible flat deflection | In the [legacy account][flat], subtract for each damaging shot of the salvo, per type, considering applicable ship-source or land-source protection. Use `Fremaining = F × (1−bypass)` for deflection bypass. [Client notes][client] describe armour-bonus scaling of typed deflection and separate fortification values. Use the displayed adjusted F once. The general server formula for combining all tables is **unverified**. |
| 7 · Test pass-through | [2018 account][pass] applies pass-through only if subtraction extinguishes the hit. Use the larger applicable pass-through amount, limited by the pre-subtraction damage. An ordinary positive remainder is unchanged. Without any applicable pass-through a zero is possible. [KIXEYE's examples][s253] explain the danger for rapid-fire guns. |
| 8 · Settle against armour | In the [2019 survival model][surv], sum matching survival percentages S. Effective armour is `HP × (1+S)`, equivalently damage to HP is `D/(1+S)`. Choose one representation. Approximate historical points per percentage point were 28/32/64 at T6/7/8. [T12 changes][s253] restore percentage defence on particular hulls and introduce deflection bypass. No verified universal chain requires applying every era's system to the same hit. |
| 9 · Schedule effects | A qualifying impact can start a persistent effect or add charge. Resolve its later events separately. The [corrosion account][dot] and [launcher FAQ][s233] describe different mechanisms. The trigger on an intercepted or fully absorbed shot, all tick reductions and current tick ordering are **unverified**. |

### Worked checks

**Aimed shot, legacy defence branch.** [FAQ 211][s211] gives `0.50 × (1+0.20+0.40) = 0.80` accuracy. Evade is `1−0.70×0.60×0.85 = 64.3%`, hence 28.56% hit. Suppose a 1,000-point volley has two equal shots of one type. Each landed 500 facing 20% and 25% reductions leaves 300. Adjusted deflection 200 with 25% bypass leaves 150 to subtract. **150 loss on a hit**, 42.84 expected per attempt, 85.68 per volley without intercepts. Applying deflection to the expected damage first would erase real hits. [Volley][s29] · [Deflection][flat]

**Threshold, separate types and survival.** In the [pass-through branch][pass], 90 reaching 100 deflection with pass-through candidates 8 and 12 deals 12. A 105 hit instead leaves 5. For separate components of 120 ballistic and 80 explosive against 100 and 30 respectively, the [typed calculation][flat] leaves 20 + 50 = 70. In the separate [survival case][surv], 50% typed and 25% turret survival turn 1,000 armour into 1,750 effective against that turret. A 350 hit costs 200 actual armour.

**Corrosive timer.** [Claude's synthesis][pipe] of the [October][dot] and [November 2015][nov] player reports gives 6 actual damage every 0.2 s for 6 s. That is 30 ticks, 180 actual per stack, 360 on the historical doubled blueprint scale. At the example cap of 135 stacks, 810 per tick gives 4,050 actual DPS. The reported ×3 case reaches 1,080 blueprint damage per application. No range falloff was reported for those ticks. The [early lack of corrosion protection][scourge] is era-specific.

**Owner recollection, timing example.** All stacks on that target refresh together and expire together [as recorded here][pipe]. With hits at 0 and 2.1 s and an uninterrupted 0.2 s clock, the first ten ticks deal 60. Two stacks then tick together 30 times through 8.0 s for 360 more, expiring at 8.1 s. Total **420**, versus 360 with independent lifetimes. This illustration assumes no tick reset or mitigation. Whether a capped hit refreshes, the actual tick phase, and the owner's belief that ticks bypass deflection remain **unverified**.

## 2. Weapon classes and counterplay

A weapon's delivery method, damage family and interceptability are three separate questions. The [official missile guide][s652] lists both immune and vulnerable launchers. The [UAV guide][s216] covers different families on the same delivery method.

| Delivery | What to defend against | Practical response and source |
|---|---|---|
| Cannon / ballistic | Aimed direct fire or a specific gun's splash | Use ballistic defence and evade on aimed rounds. Reduce exposure to splash by moving. Some elite rail fire is reported to bypass most defence. [Calculator][c518] · [Wiki][s29] · [Elite example][s26] |
| Missile / penetrative or corrosive | Guided hits, sometimes with secondary regions | Match armour to the actual component. Intercept only susceptible missiles. Avoid overlapping debuff regions and watch for retargeting. [Missile guide][s652] · [Submarine FAQ][s217] |
| Mortar / rocket, commonly explosive | Area coverage, delayed shells or close-range saturation | Move through gaps, leave persistent patches, use anti-mortar or explicit rocket interception. A minimum-range pocket depends on the weapon. [Wiki][s29] · [Countermeasures][s41] · [No-minimum example][s257] |
| Torpedo / depth charge, often concussive | Underwater attacks and patterned fire | Fit concussive protection for matching shots, avoid the pattern and leave reveal zones. Mines or secondary fields may have another type. [Wiki][s29] · [Skirmish encounters][s197] |
| Radioactive launcher | Aimed flechettes build toward an area blast | Reduce landed hits, disengage before threshold where possible and spread out to reduce splash. Direct radioactive bonuses and wave bonuses differ. [Launcher FAQ][s233] |
| Scattergun / corrosive application | Multiple splash hits or a stacking payload | Leave the impact area, break exposure before successive applications and avoid treating every corrosive attack as an aimed missile. [Scattergun guide][s798] · [Corrosion notes][pipe] |
| UAV | Once delivered, the FAQ's UAV cannot miss. Normally returns after its target dies, with chaining possible via equipment. | Screen with a compatible countermeasure, close inside a documented minimum or defend against the payload. Extra evade alone cannot stop the swarm. [UAV FAQ][s216] · [Garrison defence][s950] · [Minimum range][s652] |

## 3. Specials and point defence

**Historical fitting examples.** Values below are from the public calculator, tiers I / II / III in order. Its [stat definitions][c120] use multipliers for many stats and additive weight modifiers. Listed weights refer to the affected pool. [KIXEYE][s241] confirms the armour special's 15% example and distinguishes armour, weapon and total weight bases.

| Category | Benefit by grade | Cost or drawback | Source |
|---|---|---|---|
| Mobility | Combat speed +30/50/80%, map +25/33/50% | Accuracy ×0.90/0.85/0.80 and total weight +5/10/15% | [Engine grades][c1017] |
| Targeting | Penetrative accuracy +20/40/60% and retargeting | Weapon weight +3/6/10% | [Targeting grades][c1027] |
| Range and accuracy | Missile range +5/10/25%, accuracy +10/20/40% | Weapon weight +6/9/15% | [Missile grades][c1051] |
| Reload | Ballistic reload rate ×1.39/1.75/2.10 | Weapon weight +20/40/60% | [Loader grades][c1027] |
| Countermeasures | Both ranges +10/30/50%, anti-mortar accuracy +5/15/20%, anti-missile accuracy +20/30/40% | Weapon weight +3/6/9% | [Countermeasure grades][c1082] |
| Typed armour | Pick ballistic, penetrative or explosive. Damage remaining ×0.67/0.50/0.34 | Armour weight +5/10/15% | [Armour grades][c1001] |

**Calculator audit.** [Weapon fields][c397] and [DPS function][c518] give `accuracy × cycle damage / (reload/rate + 0.1 × (shots−1))` for the simple case. [Cannon III][c784] with 68 damage, 80% accuracy, one shot and 3 s reload yields 18.13 predicted DPS, or 38.08 with the ×2.10 loader. The estimator clamps accuracy at 100% before considering an opponent. Use [FAQ 211][s211] for actual evade interaction. The calculator's [damage switch][c459] also lets the cannon case fall through to the missile multiplier. Do not infer that cross-family bonus in BP. A 6 s five-shot volley takes 6.4 s in this estimator and 6.8 s under the [wiki's 0.2 s spacing][s29]. Treat both as scoped models.

**Interception is capacity-limited.** The [official fitting example][s652] assigns countermeasures to weapon slots. A [special][c1082] boosts their statistics. A separate [support hull][s950] can screen nearby targets. The following estimates use printed reload, an uninterrupted stream of eligible targets and no accuracy modifiers, flak evade or extra delays. [Countermeasure definitions][c919] · [Calculator throughput][c566]

| Historical interceptor | Range | Reload | Shots per load | Accuracy | Expected stops/s |
|---|---:|---:|---:|---:|---:|
| Anti-mortar I / IV | 0–28 | 5 s | 2 / 5 | 20% | 0.08 / 0.20 |
| Anti-missile I / III | 5–30 | 6 s | 4 / 6 | 50% / 65% | 0.33 / 0.65 |

- **Saturation example.** One loaded grade III anti-missile weapon against ten simultaneous eligible missiles has six attempts before reload. At least four escape even with perfect accuracy. Under the [calculator model][c566], expected survivors are `10−6×0.65 = 6.10`. Grade III support gives ×1.40 accuracy, so projected survivors fall to 4.54. This assumes six distinct assignments and sufficient flight time. A short engagement can end before the next load. [Equipment][c1082] · [Launcher stats][c919]
- **Eligibility and retries.** The [community reference][s41] describes one normal interception opportunity for missiles and rockets, repeated opportunities against mortars and UAVs when reload and coverage allow, plus a multi-shot exception with multiple checks. Weapon-specific vulnerability wins. [Official examples][s652] · [Separate flak evade stat][client]. There is no verified universal CIWS cooldown, target queue policy or live flak-evade equation in these sources.

## 4. Effects, expiry and visual cues

The [served-client notes][client] distinguish slow, stun, pinch, shockwave, fire and cavitation resistance, and describe target stack counts, vertical meters, cooldown overlays and ship ability icons. This supports those display mechanisms. A specific icon for every effect, countdown fade and one common expiration policy remain **unverified**.

| Effect | Application, stacking and end | Evidence visible in combat or uncertainty |
|---|---|---|
| Fire / burn | [T15 fire fields][s1037] damage and slow occupants. [Older player tests][slow] distinguish field mitigation from radioactive resistance. Field overlap, residual burn after exit and fire tick timing are unverified. | Watch for a telegraphed shot and lingering patch. Never import the [corrosion clock][pipe] into fire by default. |
| Slow / suppression | A [proximity aura][s438] can also accelerate its source. [Player notes][slow] distinguish shortening hit-based slow from weakening a field. Three supporting damage penalties can stack [in one encounter][s438], while another [turret slow][s1037] explicitly cannot. | Move away from the source. Separate the visible footprint from an applied timer. Exact post-exit persistence and a universal strongest-slow rule are unverified. |
| Stun / pinch | A [flagship attack][s798] stuns before shorter guns engage. A [close stun][s257] can buy escape time. The [client][client] distinguishes pinch and stun, despite [older shorthand][slow]. | The attack arc or range predicts exposure. Exact disabled actions, duration, repeated-hit immunity, refresh and dedicated stun glyph are unverified. |
| Shockwave | [KIXEYE][s233] describes 1,200 stacks for two launchers. Six hits × six charge = 36 stacks, so 34 perfect volleys reach threshold from zero without decay. Use the stronger charge stat. A 25 million blast with +40% explicit wave bonus becomes 35 million. | A splash detonation follows accumulated hits. Ordinary radioactive bonuses affect flechettes. Wave decay, excess carry-over and exact meter mapping are unverified. |
| Cavitation | [Mine and escort auras][s197] expose submerged ships to other weapons. [Depth charges and mortars][s1014] leave reveal areas. Avoid or cross them quickly. No verified additive reveal, fixed duration or immediate re-cloak rule. | The guide marks mortar range in red. Distinguish the hazardous area, detection and permission to fire. |
| Applied stacks / charge | The [two-region debuff][s652] caps at two. The [aura special][s218] requires an actual effect and stacks multiplicatively. The owner's [corrosion recollection][pipe] describes one shared expiry for that particular effect. | A [ready ring][s194] appears after 3 s stationary. [Red, orange and yellow rings][s515] mark progressively shorter, weaker field states. These are distinct from a universal DoT icon. |

## 5. AI, orders and base defence

| Decision | What a player can observe or choose | Limit on inference |
|---|---|---|
| Manual or automatic | [KIXEYE controls][keys] show select-all, Shift-click to focus without changing course and 0 to split nearby targets. The [2017 controls wiki][s37] lists S for selected ships on auto, down to stop, Shift+0 to retain course and up to five queued destinations. | These are documented historical commands. Current bindings and a persistent aggressive/defensive stance menu remain unverified. An explicit nearest-target command does not prove auto always chooses nearest. |
| Priority | [A garrison drone][s950] deploys after 1 s stopped and uses a selected or nearest enemy. [Missile regions][s652] use the closest target. [FAQ 217][s217] gives surface targets priority even in its unusual example with a detected in-range sub and out-of-range surface targets. | Apply by weapon. No verified global threat score, tie-break or focus-fire algorithm. The surface preference does not grant extra firing range. |
| Range and pursuit | The [elite encounter wiki][s26] describes an enemy maintaining distance until approached. [T15 escorts][s1014] follow a set route. [Player observation][guard] describes pulling defenders away from their support. A [2014 spotter example][spot] reports `68×1.30×1.75 = 154.7` remote range and tentatively suggests a 60% damage reduction at the far edge. | Scripted paths, kiting and ally-enabled reach are different. Exact range error, pursuit break distance and falloff curve are unverified. |
| Retreat | The [older wiki][s37] reports 30 s without damage and some locked fights. [KIXEYE's PvP archive][s375] permits retreat under fire in that season. [Developer Q&A][s555] describes forfeited medals and retained attacker damage. | Prefer mode-specific guidance. No universal automatic low-HP withdrawal or current retreat timer was verified. |
| Base | [Guard placement guide][guard] recommends a short patrol radius to prevent baiting and overlapping anti-mortar coverage. A [2014 turret report][turret] describes a dual-role turret preferring in-range ships over incoming shots, plus an optional weakest-ship priority that ignores subs. | Player-controlled deployment and equipment can change behaviour. No universal turret priority, exact meaning of weakest or guaranteed offline defence script is established. |

## 6. Changes to the Space Corsair proposal

The following are **design recommendations** against the [draft][spec], governed by the [owner's latest instructions][owner]. Numbers are starting values for comparison, independent of BP's live balance.

| Draft area | Proposed change | Reason or test |
|---|---|---|
| 2–3 · Armour | Replace the old 45% limit and penetration roll with `K = 120 + 6 × attacker level` and effective rating scaled by `1.50^(defender rank − attacker rank) × (1−penetration)`. Aim for 10/15/20/25/30/35/40% matched, fully fitted. | [K recipe][tune] · [Flat subtraction failure][armor]. Compare 1.35 and 1.50 on the six-rank gap. At 40% matched titan resistance, a frigate deals 19.86% or 11.64% respectively before other factors. |
| 3–6 · Gear | Give the general plate 10% of the matched rating budget. Change the piercing load from a chance bonus to 15% rating bypass with −5% range. Keep the 15% family filter multiplicative. | [Owner][owner] · [FAQ 253][s253]. An 80-damage cruiser hit becomes 82.47 after bypass on a 100-point input. Check only one rating pass for drones, rapid fire and DoT. |
| 5–6 · Range / CIWS | Keep 1.10× reach at 40% damage as an experimental extension. Test one guaranteed interception per 2.5 s before adding retries. Keep one neutral utility slot. | [Spotter report][spot] describes a different trigger. [Countermeasure models][c566] suggest measuring leakage against one, two and ten missiles instead of importing a BP cooldown. |
| 5, 8 · Detection and effects | Warden gets the stronger detection trial. Use a shared 2 s expiry for the new two-stack burn, with 1 s ticks. Preserve the existing four independent scorch timers. | [Reveal example][s197] · [Owner timing][pipe] · [Separate effect rules][s1037]. Verify visibility separately from targetability and test refresh on the tick boundary. |
| 8, 10 · Readability and difficulty | Put the boss bar and complete impact reporting ahead of balance trials. Test a 5% pilot save separately from the ordinary enemy volley guard. Limit kill slow motion to solo play. | [Owner decisions][owner] · [Difficulty notes](how-hard-should-your-game-be-candlesan.md) · [Visual notes](game-feel-slow-motion-candlesan.md). Record raw lethality with assists off first. |

[flat]: https://forsakencove.blogspot.com/2016/12/deflect-who-deflect-what-deflect-this.html
[owner]: OWNER-DECISIONS-2026-12-19.md
[armor]: armor-formula-candlesan.md
[pipe]: BP-DAMAGE-FORMULA.md
[s253]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/253-t12-pvp---hellmaw-has-defense-what-s-going-on/
[calc]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/README.md
[c518]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L518-L564
[client]: BP-CLIENT-NOTES.md
[math]: https://forsakencove.blogspot.com/2018/01/so-you-wanted-to-pvp-math-huh.html
[s29]: https://w.atwiki.jp/battlepirates/pages/29.html
[c459]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L459-L516
[s211]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/211-how-do-accuracy-and-evade-interact-with-one-another/
[s240]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/240-what-is-a-rogue-crew/
[crit]: https://bpprof.blogspot.com/search/label/Tournament
[pass]: https://forsakencove.blogspot.com/2018/01/deflection-pass-through-and-you.html
[surv]: https://forsakencove.blogspot.com/2019/04/battle-pirates-maybe.html
[dot]: https://bpprof.blogspot.com/2015/10/death-from-below-prizes-what-to-get.html
[s233]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/233-launchers-how-do-shockwaves-and-supercharge-work/
[nov]: https://bpprof.blogspot.com/2015/11/
[scourge]: https://bpprof.blogspot.com/2015/09/the-scourge-what-do-we-know.html
[s652]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/652-nocturne-strategy-guide/
[s216]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/216-how-do-uavs-work-and-on-which-hulls-can-i-build-them/
[s26]: https://w.atwiki.jp/battlepirates/pages/26.html
[s217]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/217-how-does-missile-retargeting-work-against-submerged-targets/
[s41]: https://w.atwiki.jp/battlepirates/pages/41.html
[s257]: https://kixeyesupport.helpshift.com/hc/pl/5-battle-pirates/faq/257-beach-party-2023-strategy-guide/
[s197]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/197-t12-5-skirmish-strategy-guide/
[s798]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/798-stormbreaker-strategy-guide/
[s950]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/950-t15-garrison-strategy-guide/
[c120]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L120-L202
[s241]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/241-why-is-my-hull-overweight-when-using-an-armor-special/
[c1017]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L1017-L1019
[c1027]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L1027-L1032
[c1051]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L1051-L1053
[c1082]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L1082-L1084
[c1001]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L1001-L1009
[c397]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L397-L402
[c784]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L784-L787
[c919]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L919-L926
[c566]: https://github.com/krikienoid/bpshipcalc/blob/dd8ff84b5ac649941a811677f54ee90e634ecb47/js/bpsc.js#L566-L588
[s1037]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/1037-t15-dreadnaught-strategy-guide/
[slow]: https://bpprof.blogspot.com/2015/04/new-forsaken-mission-prizes-shielded.html
[s438]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/438-t13-5-hierophant-strategy-guide/
[s1014]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/1014-t15-skirmish-strategy-guide/
[s218]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/218-how-does-the-resonance-battery-special-work/
[s194]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/194-t12-5-assault-strategy-guide/
[s515]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/515-t14-siege-strategy-guide/
[keys]: https://www.youtube.com/watch?v=8YZU6jgSqqM
[s37]: https://w.atwiki.jp/battlepirates/pages/37.html
[guard]: https://betterpirates.wordpress.com/tag/microwave-dampener/
[spot]: https://bpprof.blogspot.com/2014/10/?m=0
[s375]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/375-release-note-archive/
[s555]: https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/555-april-qa-answers/
[turret]: https://bpprof.blogspot.com/2014/07/
[spec]: SPEC-DRAFT.md
[tune]: armor-formula-part2-candlesan.md
