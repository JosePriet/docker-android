# Spartan lore and ship roles

Tags used below:
- [STOCK]: the original game.
- [MOD]: mod text that ships in the code today.
- [PROPOSED]: an interpretation for GPT. It is not in the game.

## Origin
- [STOCK] SPARTAN is a corporation. It has an HQ (`SpartanHQLevelBuilder`, "Spartan HQ" with laser and missile shops) and its own story missions (`SpartanMissions`). The Guardian-class cruiser carries "SPARTAN shield" technology. SPARTAN fields no faction fleet. Per the earlier lore thread, the stock Guardian is a SPARTAN-built cruiser gone rogue.
- [MOD] The mod turns SPARTAN into the **Spartan Republic**: a civic military faction with a council, settlements, convoys and a flagship (SRS Aegis) at SPARTAN_HQ. Sources: `M/ModCapitals.java:42`, `M/ModRepData.java:40-47`, `M/ModFactionData.java:15-17`.

## Doctrine [MOD]
- Shield-first defence of civilians and lanes. Mission themes: escort ration haulers, defend evacuations, hold relays, keep corridors open.
- Formation discipline: ships "hold position until every Republic vessel can withdraw" (Resolute). They leave formation only to protect the patrol (Mantis).
- Restraint. The amends contracts punish attacks on Republic civilians.

## Technological advantages [MOD unless tagged]
- [STOCK] SPARTAN shields. The Guardian raises an invulnerable SPARTAN shield.
- Refit trait (v35): +2% shield capacity per refit level (`v35-changes.md` req 1).
- Counter wheel (`M/ModCounterData.java:11,13`): Spartan counters Reaver and Kre'tari.
  - Lore: "disciplined shield formations break pirate boarding rushes"; "layered shields blunt the Brood's swarm tide".
- Weapons: lore weapon is the RAIL. Resists BLAST x0.80. "Layered shields absorb blasts" (faction-counters-draft).
- Rail family bonus (H5): Spartan hulls add +damage.
- Flagship SRS Aegis: frontal shield wall; enrage raises a shield dome over its allies (`ModTitanAI`).

## Strategic weaknesses [MOD]
- Countered by Helion: "fast, tapered hulls outpace broad-shouldered Republic ships".
- Countered by Varn: "debt and access let the Syndicate undercut Republic perimeters".
- Weak to ARC weapons (x1.20): the shields "short out under arcs".
- SRS Aegis: "sturdy shields, weak hull".

## Ship roles
| Ship | Specialisation | Source |
|---|---|---|
| Bastion (destroyer) | Shielding/protection. Lane holder: "shield-first destroyer built to hold one safe lane while Republic crews move civilians clear". 1 turret, 1 missile tube. | [MOD] ModShips:77-78 |
| Hornet (destroyer) | Shielding: shield tank with fast regeneration. "Frelon-pattern hull refitted by SPARTAN shield engineers". 2 rotating cannons. | [MOD] ModShips:81-82 |
| Mantis (strike cruiser) | Interception / fast response: "leaves formation only when a fast response can protect the whole patrol". 3 laser turrets. | [MOD] ModShips:210-211 |
| Verdant (line battlecruiser) | Heavy combat plus missile warfare (twin tubes). Bridges escort and battleship duty. | [MOD] ModShips:224-225 |
| Monolith (line battleship) | Heavy combat and shielding. Its layered hull is a rallying point for escorts. | [MOD] ModShips:132-133 |
| Leviathan (titan) | Fleet command / siege: "anchors a Republic defense line"; lance; 6 heavy turrets and 4 siege tubes. | [MOD] ModShips:144-148 |
| SRS Resolute (secret battlecruiser) | Fleet escort, shielding: takes the first strike and covers the withdrawal. | [MOD] ModShips:311-312 |
| SRS Aegis (flagship) | Fleet command / shielding: shield wall and dome over allies. | [MOD] ModCapitals, ModTitanAI |
| Guardian Prime (stock boss) | Heavy combat / missile warfare; summons Defensor escorts. A rogue SPARTAN cruiser. | [STOCK] + [MOD] boss overdrive |
| Megatron (stock) | Heavy combat: 3-turret "SPARTAN battleship" that uses the Guardian's art. | [STOCK], ModShips ORIGINAL row |
| spartan_frigate_1 | [PROPOSED] Picket / interceptor. GPT's prompt: "compact disciplined Republic frigate". No stats exist yet. | GPT notes |
| spartan_capital_1 | [PROPOSED] Fleet command carrier with launch bays. GPT's prompt; no stats exist yet. Carrier behaviour is not decided. | GPT notes |

No Spartan ship has an electronic-warfare role in the code.

## Visual identity [observed from the sprites]
- Steel-silver plates, navy recessed panels and gold bevels/trim.
- Icy-blue engine and running lights.
- Round gold-rimmed turret pads. Mirror symmetry. Broad armoured shoulders.
- Leviathan is the exception: dark graphite with gold trim and an open ladder spine.

## Stage 5 trait
Brief G5 says: "Spartan: heavy bulkhead armour" [PROPOSED by Claude in the brief; adopted by the owner in G5].
