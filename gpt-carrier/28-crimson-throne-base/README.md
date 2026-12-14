# Crimson Throne base hull redraw (owner 2026-12-14), GPT-6.2 Sol High

Problem: the current base (form I) `crimson_throne_CURRENT_base.png` is an old recoloured Spartan ship, so it looks out of place next to the approved redo stages s1-s5.
Task: draw a NEW Crimson Throne base hull in the same design family as the redo stages (REF_stage1.png is the main reference; REF_stage2.png and REF_stage5.png show where the line goes). The base is one step plainer than s1: same overall silhouette and spine logic as s1, fewer armour plates, less trim, rustier brick red over dark gunmetal (Reaver palette starts rusty and deepens toward s5), no new features that s1 does not have.

Must match the CURRENT base file exactly in:
- canvas 1024 x 1024, transparent background, nose up (same orientation);
- hull footprint and scale close to the current base (the game sizes the ship from this file);
- turret pads: the same number and the same pixel positions as the round gold-ringed pads on the current base (the game's turret slots are keyed to them). Draw them as empty pads in the s1 style.
No glow masks. No text. Maximum sharpness.

Output: `gpt-results/28-crimson-throne-base/reaver/crimson_throne/crimson_throne.png`. Commit it, then report renders (including rejected) and the pad positions you matched.
