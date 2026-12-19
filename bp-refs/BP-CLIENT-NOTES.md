# What the Battle Pirates browser client shows (Claude, 2026-12-19)

Source: the game page as served to the owner's logged-in browser (client-haxe v838, BattlePirates.js, 13.6 MB, Haxe compiled to JS with readable class/property names) and its asset zip. Read as served; nothing decompiled or decrypted; no code copied here, only behaviour notes.

## Where combat is computed
- Battles run on Kixeye's server. The client opens a socket (combatclient.SocketConnection / SrvPassthrough), renders what the server sends and shows a battle report with incoming / evaded / applied damage per damage type (ballistic, concussive, corrosive, explosive, penetrative, radioactive). The per-shot damage formula and the AI decision code are NOT in the client.

## Stat stacking rules the client uses (shipyard numbers)
- Each component bonus is folded in with an explicit operation: add, multiply, or "subtract_one" (a 1.25 multiplier adds +0.25, so percentage bonuses from several parts ADD, then apply once). Results round to 2 decimals.
- Ship defence from several sources stacks multiplicatively with diminishing returns: total = 1 - (1 - a)(1 - b). Two 50% sources give 75%, never 100%. This is a built-in resistance cap: use it for our combined resistance cap.
- Damage multipliers (ship, building, wall, submarine) multiply.
- Per damage type there are separate: damage bonus, accuracy bonus, reload, range, armour bonus, deflection, and defence bypass. Deflection = flat reduction per damage type, scaled by the total armour bonus (fortifications have their own deflection table per level). Armour piercing % and per-type defence bypass let some weapons ignore part of the target's defence (penetration vs armour, as the owner wants).
- Evade is reported as "evaded damage" (a share of incoming damage avoided), separate from accuracy; flak evade is its own stat against flak.
- Resistances to effects are separate stats: slow, stun, pinch, shockwave, fire, cavitation; auras exist for stun/slow/fire resistance.

## Visual systems worth copying (ideas)
- Weapon range patterns drawn on the battlefield: each weapon has a range arc (radius, arc angle, acquisition arc, colour, alpha, glow, radial symmetry). Matches the owner's faint enemy-range idea.
- Stack effects: each stacking effect tracks weapon id, current stacks and max stacks, shown on the target; vertical effect meters, cooldown overlays and special-ability icons on ships.
- Hulls have damaged sprite frames (damage states) and separate shadow layers.
- Remote targeting, sonar circles, ship-bound indicators (off-screen markers), weapon ramp-up pie charts (weapons that charge up).

## Not available from the client
- Damage formula per shot, hit/miss rolls, AI behaviour: server-side. Community calculators and guides remain the source for those (see SPEC-DRAFT research section).
