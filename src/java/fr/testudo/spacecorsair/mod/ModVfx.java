package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.os.SystemClock;
import android.util.TypedValue;
import android.view.View;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.TextView;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.IdentityHashMap;
import java.util.List;

/**
 * Visual upgrade (owner 2026-11-27, space-corsair/proposals/visual-upgrade.md, items 1-3):
 * - Visual quality option High / Medium / Low (default High) in Settings next to Screen shake. Low = the effects before
 *   this change (every new layer below is skipped).
 * - Slow-frame prompt: when the game runs under SLOW_FPS for more than SLOW_MS, a window offers to lower the quality one
 *   step. Single player: the game (and the background art decoder) pause while it is open. Multiplayer cannot pause the
 *   other players: the prompt shows without pausing only when MP_PROMPT is on (owner decision pending; off = no prompt in
 *   a linked game). At most once per tier per session; never below Low; never a silent drop.
 * - Shot pass: halo + tail on every shot, muzzle flash, impact sparks and impact art (Gemini fx_impact_*).
 *   Fancy layers (outer halo, hot core, ribbon, big muzzle and impact) only for Battleship, Titan and Capital shooters:
 *   full at stage 5, a fainter copy (FAINT) at stage 4, none below. NPC titans and capitals (no refits) count as stage 5.
 * - Explosion pass: flash, shock ring, sparks, fireball on every ship death; big deaths add a shockwave, delayed secondary
 *   blasts, debris and a hero fireball (fx_boom_hero_sheet when the art ships), with the same fancy rule on the dying hull.
 * Everything is cosmetic, local and wrapped: an error skips the effect, never the frame.
 * FX batch 0 (owner pick 13 B, 2026-12-14, space-corsair/proposals/visual-fx/FINAL-PLAN.md): tier rules Low = one local
 * layer per cue (impact and death flash only), Medium = short ribbons and flipbooks (short shot streak, half-length
 * ribbons on half the other ships, short fireball on every class), High = second layer plus a chip burst on the featured
 * Large ship. Additive cap and load ladder: see "FX batch 0: budget" below and ModFx.queue.
 */
public final class ModVfx {
    private ModVfx() {}

    public static final int LOW = 0, MEDIUM = 1, HIGH = 2;
    /** Owner's lean (2026-11-27), switched on 2026-11-30 pending a final yes: in multiplayer the slow-frame prompt shows
     *  without pausing (a pause cannot freeze the other player). false = no prompt in a linked game. */
    public static boolean MP_PROMPT = true;
    static final float SLOW_FPS = 30.0f;   // the game loop aims at 60 (16 ms frames)
    static final long SLOW_MS = 10000;     // owner: over 10 s of sustained slow frames
    static final float FAINT = 0.55f;      // stage 4 = a fainter stage 5 (owner rule)

    // ================================================================== option
    private static volatile int quality = HIGH;
    private static volatile boolean ask = true;
    private static boolean loaded;

    private static void load() {
        if (loaded) return;
        SharedPreferences p = ModQol.prefs();
        if (p == null) return;
        loaded = true;
        int q = ModQol.saved(p, "visualQuality", HIGH);
        quality = q < LOW || q > HIGH ? HIGH : q;
        ask = ModQol.saved(p, "visualAsk", true);
    }

    public static int quality() { load(); return quality; }

    static void setQuality(int q) {
        load();
        quality = Math.max(LOW, Math.min(HIGH, q));
        SharedPreferences p = ModQol.prefs();
        if (p != null) p.edit().putInt("visualQuality", quality).apply();
        ModDev.ev("vfx", "quality " + quality);
    }

    static void setAsk(boolean v) {
        load();
        ask = v;
        if (v) { shown[0] = shown[1] = shown[2] = false; }   // re-enabled: may offer again this session
        SharedPreferences p = ModQol.prefs();
        if (p != null) p.edit().putBoolean("visualAsk", v).apply();
    }

    static String name(int q) {
        return q == LOW ? ModLang.tr("Low") : q == MEDIUM ? ModLang.tr("Medium") : ModLang.tr("High");
    }

    /** ModQol.settings: the Visual quality row (High / Medium / Low) and the slow-frame prompt switch. */
    static View settingsRow(final Activity a) {
        load();
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(a);
        t.setTextColor(Color.WHITE);
        t.setText(ModLang.tr("Visual quality (effects)"));
        box.addView(t);
        RadioGroup g = new RadioGroup(a);
        g.setOrientation(RadioGroup.HORIZONTAL);
        final int[] order = {HIGH, MEDIUM, LOW};
        for (int i = 0; i < order.length; i++) {
            RadioButton b = new RadioButton(a);
            b.setId(0x5c100 + order[i]);
            b.setText(name(order[i]));
            b.setTextColor(Color.WHITE);
            b.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
            g.addView(b);
        }
        g.check(0x5c100 + quality);
        g.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
            public void onCheckedChanged(RadioGroup group, int id) {
                int q = id - 0x5c100;
                if (q >= LOW && q <= HIGH) setQuality(q);
            }
        });
        box.addView(g);
        CheckBox c = new CheckBox(a);
        c.setText(ModLang.tr("Offer lower quality when the game runs slowly"));
        c.setTextColor(Color.WHITE);
        c.setChecked(ask);
        c.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean v) { setAsk(v); }
        });
        box.addView(c);
        // v59 items 5 and 8 (proposal: cut-ins skippable with a setting; hit-stop / slow-mo single player only)
        CheckBox cut = new CheckBox(a);
        cut.setText(ModLang.tr("Skill cut-in banners"));
        cut.setTextColor(Color.WHITE);
        cut.setChecked(ModSkill.cutIns());
        cut.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean v) { ModSkill.setCutIns(v); }
        });
        box.addView(cut);
        CheckBox tm = new CheckBox(a);
        tm.setText(ModLang.tr("Hit-stop and slow motion on big hits (single player)"));
        tm.setTextColor(Color.WHITE);
        tm.setChecked(timeFx());
        tm.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            public void onCheckedChanged(CompoundButton b, boolean v) { setTimeFx(v); }
        });
        box.addView(tm);
        return box;
    }

    // ================================================================== slow-frame prompt
    private static long lastFrame, winMs, slowMs;
    private static int testLog;
    private static int winN;
    private static final boolean[] shown = new boolean[3];   // UI thread writes, game thread reads: a late read only delays one offer
    private static volatile boolean prompting;
    private static int testMode = -1;   // -1 unknown, 0 phone (no switch files), 1 emulator test run (corsair_nodialog)
    private static boolean testForce;   // emulator: corsair_vfx_prompt = prompt after 3 s whatever the frame rate
    private static String testQ;        // emulator: corsair_vfx_q = 0/1/2 sets the quality
    private static String testBoom;     // emulator: corsair_vfx_boom = flagship<N>|ship<N> previews the nearest one's death effect

    private static void testBoom(boolean flagship) {
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (ps == null) return;
        Element best = null;
        java.util.List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        for (int i = 0; i < els.size(); i++) {
            Element e = els.get(i);
            if (e == null || e.removed || e.isPlayer || Mod.isDrone(e)) continue;
            boolean cap = ModCapitals.cap(e) != null;
            if (flagship != cap || !(cap || e instanceof fr.testudo.spacecorsair.business.ennemis.Ennemis)) continue;
            if (best == null || e.position.distance(ps.position) < best.position.distance(ps.position)) best = e;
        }
        if (best == null) { ModDev.ev("vfx", "boom preview: none"); return; }
        fr.testudo.spacecorsair.display.Drawable d = best.getDrawableObject();
        budgetDeath = Math.max(budgetDeath, 1);
        death(best, d == null ? 300 : ModLive.sizeOf(d), ModWreck.sizeClass(best));
        ModDev.ev("vfx", "boom preview " + (flagship ? "flagship" : "ship") + " fancy=" + fancy(best));
    }
    private static long testAt;
    private static int budgetCheap, budgetFancy, budgetRibbon, budgetMuzzle, budgetImpact, budgetDeath;

    /** ModLive.frameStart (game thread, once per game frame): frame-time watch and per-frame effect budgets. */
    static void frame() {
        budgetCheap = 160;
        budgetFancy = 48;
        budgetRibbon = 40;
        budgetMuzzle = 24;
        budgetImpact = 24;
        budgetDeath = 3;   // a mass kill would otherwise evict the shared 360-particle pool
        budgetTrail = TRAIL_BUDGET;   // item 7: engine ribbons on other ships (the player's always draws)
        budgetMissile = 16;   // each ribbon is up to 11 sprites of the 1,000-sprite frame budget
        try {
            watch();
        } catch (Throwable t) {
            // the watch never breaks the frame
        }
    }

    private static void watch() {
        long t = SystemClock.uptimeMillis();
        long dt = lastFrame == 0 ? 0 : t - lastFrame;
        lastFrame = t;
        try { ModPerf.frame(dt, ObjectRegistry.INSTANCE.game.mapMode || prompting); } catch (Throwable x) { /* review p1-perf: test mode only */ }
        if (testMode < 0) testMode = ModDev.testFlag("corsair_nodialog") ? 1 : 0;
        if (testMode == 1 && t - testAt > 1000) {   // emulator switches, once a second (never on a phone)
            testAt = t;
            testForce = ModDev.testFlag("corsair_vfx_prompt");
            String bv = ModDev.testValue("corsair_vfx_boom");   // effect preview only: plays the death effect, kills nothing
            if (bv != null && !bv.equals(testBoom)) {
                testBoom = bv;
                testBoom(bv.trim().startsWith("flagship"));
            }
            String q = ModDev.testValue("corsair_vfx_q");
            if (q != null && !q.equals(testQ)) {
                testQ = q;
                try { setQuality(Integer.parseInt(q.trim())); } catch (Throwable x) { /* bad value */ }
            }
        }
        boolean mapMode = ObjectRegistry.INSTANCE.game.mapMode;
        if (dt <= 0 || dt > 1000 || mapMode || prompting) {   // first frame, a pause or loading gap, the map, the window itself
            winMs = 0; winN = 0;
            if (dt > 1000 || mapMode) slowMs = 0;
            return;
        }
        winMs += dt;
        winN++;
        if (winMs < 1000) return;
        float fps = winN * 1000.0f / winMs;
        if (testMode == 1 && ++testLog % 5 == 0) ModDev.ev("vfx", "fps " + Math.round(fps) + " slow " + slowMs + " q " + quality
            + " load " + pressure + " add " + Math.round(lastScreens * 10) / 10.0f + " drops " + ModFx.capDrops + "/" + ModFx.softDrops);
        loadStep(fps);
        if (fps < SLOW_FPS || testForce) slowMs += winMs;
        else slowMs = 0;
        winMs = 0;
        winN = 0;
        long need = testForce ? 3000 : SLOW_MS;
        if (slowMs > need) {
            slowMs = 0;
            maybePrompt(fps);
        }
    }

    // ================================================================== FX batch 0: budget (owner pick 13 B, 2026-12-14)
    // Additive layers are capped at about CAP_SCREENS screen areas a frame (ModFx.queue meter; cosmetic layers only are
    // dropped, soft glows first past SOFT_SCREENS). Under load the Large-only layers (fancy: Battleship/Titan/Capital s4-s5)
    // go first: when the last frame passed the soft line, or while the frame rate is down (pressure). Pressure never changes
    // the player's setting (the slow-frame prompt above still asks before a tier drop).
    static final float CAP_SCREENS = 3.0f, SOFT_SCREENS = 2.1f;
    static final float CAP_LOADED = 2.0f, SOFT_LOADED = 1.4f;   // pressure 2: tighter cap
    static final float LOAD_FPS = 45.0f;   // under this for LOAD_WIN windows: pressure 1 (Large-only layers off)
    static final float OK_FPS = 50.0f;    // at or over this for OK_WIN windows: one pressure step back
    static final int LOAD_WIN = 2, OK_WIN = 3;
    static final int LARGE_HOLD = 45;      // frames (about 0.75 s) Large-only layers stay off after a frame past the soft line
    private static int pressure, loadN, okN, largeHold;
    private static float lastScreens;
    private static boolean largeOff;

    /** One 1 s frame-rate window: pressure 0 normal, 1 Large-only layers off, 2 also the tighter additive cap. */
    static void loadStep(float fps) {
        int want = fps < SLOW_FPS ? 2 : fps < LOAD_FPS ? 1 : 0;
        if (want > pressure) {
            okN = 0;
            if (++loadN >= LOAD_WIN) { pressure = want; loadN = 0; ModDev.ev("vfx", "load " + pressure + " at " + Math.round(fps) + " fps"); }
        } else if (fps >= OK_FPS && pressure > 0) {
            loadN = 0;
            if (++okN >= OK_WIN) { pressure--; okN = 0; ModDev.ev("vfx", "load " + pressure + " at " + Math.round(fps) + " fps"); }
        } else {
            loadN = 0;
            okN = 0;
        }
    }

    /** ModLive.frame (game thread, first draw of the frame): closes the last frame's meter and opens this one's. */
    static void capFrame() {
        lastScreens = ModFx.addScreens();
        if (lastScreens > SOFT_SCREENS) largeHold = LARGE_HOLD;   // held, so the layers do not flicker frame to frame
        else if (largeHold > 0) largeHold--;
        largeOff = pressure >= 1 || largeHold > 0;
        if (pressure >= 2) ModFx.capFrame(CAP_LOADED, SOFT_LOADED);
        else ModFx.capFrame(CAP_SCREENS, SOFT_SCREENS);
    }

    static int pressure() { return pressure; }

    /** Large-only layers allowed this frame (no load). */
    static boolean largeOk() { return !largeOff; }

    /** fancy(e) unless load has dropped the Large-only layers this frame (ModShots size tier). */
    static float fancyLive(Element e) {
        return largeOff ? 0 : fancy(e);
    }

    private static void maybePrompt(float fps) {
        load();
        int q = quality;
        if (q <= LOW || shown[q] || !ask || (testMode == 1 && !testForce)) return;   // emulator runs are slow: no window unless forced
        boolean linked = ModLan.connected;
        if (linked && !MP_PROMPT) return;
        ModDev.ev("vfx", "slow frames " + Math.round(fps) + " fps: prompt at quality " + q + (linked ? " (linked, no pause)" : ""));
        prompt(q, !linked);
    }

    private static void prompt(final int from, final boolean pause) {
        final fr.testudo.spacecorsair.activity.Main a = ObjectRegistry.INSTANCE.mainActivity;
        if (a == null) return;
        prompting = true;   // game thread: no second prompt is queued while this one is pending
        try {
            a.runOnUiThread(new Runnable() {
            public void run() {
                boolean paused = false;
                try {
                    fr.testudo.spacecorsair.game.Game g = ObjectRegistry.INSTANCE.game;
                    // another window (story dialog, reward, menu) already paused or covers the game: try again later,
                    // so our resume never unpauses under someone else's window
                    if (a.isFinishing() || g.gameThread.paused || ModPrologue.visible() || (a.currentDialog != null && a.currentDialog.isShowing())) {
                        done(false);
                        return;
                    }
                    shown[from] = true;
                    if (pause) {
                        ModArt.hold = true;   // the background art decoder waits too
                        g.gameThread.waitCommitPhysicEnded();
                        g.pause();
                        paused = g.gameThread.paused;   // Game.pause may decline (linked game menu)
                    }
                    final boolean resume = paused;
                    final java.util.concurrent.atomic.AtomicBoolean once = new java.util.concurrent.atomic.AtomicBoolean();
                    final int to = from - 1;
                    String msg = ModLang.tr("The game has been running slowly for more than 10 seconds.") + "\n\n"
                        + ModLang.tr("Lower the visual quality to ") + name(to) + "?\n\n"
                        + ModLang.tr("You can change it any time in Settings > Visual quality.");
                    if (!pause) msg += "\n\n" + ModLang.tr("Multiplayer: the game keeps running while this window is open.");
                    AlertDialog d = new AlertDialog.Builder(a).setTitle(ModLang.tr("Slow frames"))
                        .setMessage(msg).setCancelable(false)
                        .setPositiveButton(ModLang.tr("Lower to ") + name(to), new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface di, int w) { setQuality(to); }
                        })
                        .setNegativeButton(ModLang.tr("Keep ") + name(from), new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface di, int w) { }
                        })
                        .setNeutralButton(ModLang.tr("Don't ask again"), new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface di, int w) { setAsk(false); }
                        }).create();
                    // every way the window closes (buttons, activity torn down) resumes exactly once
                    d.setOnDismissListener(new DialogInterface.OnDismissListener() {
                        public void onDismiss(DialogInterface di) { if (once.compareAndSet(false, true)) done(resume); }
                    });
                    d.show();
                } catch (Throwable t) {
                    done(paused);
                }
            }
            });
        } catch (Throwable t) {
            done(false);
        }
    }

    private static void done(boolean resume) {
        ModArt.hold = false;
        lastFrame = 0;
        slowMs = 0;
        prompting = false;
        if (resume) {
            try { ObjectRegistry.resume(); } catch (Throwable t) { /* ignore */ }
        }
    }

    // ================================================================== fancy tier
    private static final IdentityHashMap<Element, Float> fancyOf = new IdentityHashMap<Element, Float>();
    private static long fancyAt;
    private static Element lastE;
    private static float lastK;

    /** 0 = cheap tier only; FAINT = stage 4 Battleship/Titan/Capital; 1 = stage 5 (NPC titans and capitals: 1). */
    static float fancy(Element e) {
        if (e == null) return 0;
        if (e == lastE && SystemClock.uptimeMillis() - fancyAt <= 1000) return lastK;
        long now = SystemClock.uptimeMillis();
        if (now - fancyAt > 1000) { fancyOf.clear(); fancyAt = now; lastE = null; }
        Float k = fancyOf.get(e);
        if (k == null) {
            float v = 0;
            try { v = fancyNow(e); } catch (Throwable t) { v = 0; }
            k = v;
            fancyOf.put(e, k);
        }
        lastE = e;
        lastK = k;
        return k;
    }

    private static float fancyNow(Element e) {
        if (e instanceof PlayerShip) {
            PlayerShip ps = (PlayerShip) e;
            if (ps.shipSpec == null) return 0;
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            int c = h != null ? h.cls : ModShips.originalClass(ps.shipSpec);
            if (c != ModShips.BATTLESHIP && c != ModShips.TITAN && c != ModShips.CAPITAL && !ModResolute.bigFx(e)) return 0;   // v64 owner card: s5 Resolute counts as big
            if (e != ObjectRegistry.INSTANCE.playerShip) return 0;   // a linked player's stand-in: its stage is not known here
            return byStage(ModV35.stage(ModV35.level(ModV35.currentShip())));
        }
        if (Mod.isDrone(e)) return 0;
        if (ModCapitals.cap(e) != null || ModTitan.isTitanClass(e)) return 1;
        if (!(e instanceof fr.testudo.spacecorsair.business.ennemis.Ennemis)) return 0;
        if (ModWreck.sizeClass(e) < 3 && !ModResolute.bigFx(e)) return 0;   // battleship-size and bigger only (v64: police s5 Resolute too)
        return byStage(ModV35.enemyStage(e));
    }

    private static float byStage(int s) {
        return s >= 5 ? 1.0f : s == 4 ? FAINT : 0;
    }

    /** Fancy strength after the quality option: High full, Medium half, Low none. */
    private static float fancyQ(Element e) {
        if (largeOff) return 0;   // batch 0: Large-only layers are the first to go under load
        float k = fancy(e);
        if (k <= 0) return 0;
        return quality == HIGH ? k : quality == MEDIUM ? k * 0.5f : 0;
    }

    // ================================================================== shots
    /** Gemini art (fx_<key>_shot / fx_<key>_impact, additive on black): faction shooters use their faction's, the player and
     *  stock shooters the one matching their weapon family. */
    private static final String[] FAMILY_KEY = {"spartan", "helion", "ironclad", "kretari", "varn", "warden_arc"};
    /** Gemini shot pass 2 (2026-11-30), greyscale, tinted per shot. Index = weapon family (rail, autocannon, artillery,
     *  blaster, disintegrator, arc), last = stock guns. Tails: laser needle, rail beam with ring pulses, plasma wisp. */
    static final String[] TAIL = {"fx_tail_rail_strip", "fx_tail_laser_strip", "fx_tail_plasma_strip", "fx_tail_plasma_strip",
        "fx_tail_plasma_strip", "fx_tail_laser_strip", "fx_tail_laser_strip"};
    /** Muzzle flashes: star for light guns and lasers, cone for cannons and scatter, ring for plasma and rail release;
     *  fx_muzzle_heavy for Battleship/Titan/Capital shooters only. */
    static final String[] MUZZLE = {"fx_muzzle_ring", "fx_muzzle_cone", "fx_muzzle_cone", "fx_muzzle_star",
        "fx_muzzle_ring", "fx_muzzle_star", "fx_muzzle_star"};
    /** Reaver flagship volleys at High read as a solid orange wall (2026-11-27 videos): their halos at this strength. */
    static final float REAVER_HALO = 0.6f;
    private static final java.util.HashMap<String, Boolean> hasArt = new java.util.HashMap<String, Boolean>();

    /** The art name once it is on the GPU, else null (a background decode is requested). */
    private static String art(String key, String kind) {
        if (key == null) return null;
        String n = "fx_" + key + kind;
        Boolean h = hasArt.get(n);
        if (h == null) { h = ModArt.lazyTex(n) != null; hasArt.put(n, h); }
        return h && ModArt.ready(n) != null ? n : null;
    }

    /** Art key of a shot: the shooter's faction (flagships included), else its weapon family. */
    private static String keyOf(Element sender, int fam) {
        int f = -1;
        if (sender != null && !sender.isPlayer) {
            ModCapitals.Cap cap = ModCapitals.cap(sender);
            if (cap != null && cap.f != null) f = indexOf(cap.f.key);
            else {
                int[] w = ModEnemyGuns.shooter(sender);
                f = w != null && w.length > 0 ? w[0] : -1;
            }
        }
        if (f >= 0 && f < ModCapitals.FACTIONS.length) {
            String key = ModCapitals.FACTIONS[f].key;
            return "warden".equals(key) && fam == ModWeapons.ARC ? "warden_arc" : key;
        }
        return fam >= 0 && fam < FAMILY_KEY.length ? FAMILY_KEY[fam] : null;
    }

    private static boolean near(float x, float y, float pad) {
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (ps == null) return true;
        float r = ModView.radius() / ModView.INSIDE + pad;
        return Math.abs(ps.position.x - x) < r * 1.8f && Math.abs(ps.position.y - y) < r * 1.8f;
    }

    private static float col(float c) {
        return c <= 0.05f ? 0.05f : Math.min(1, c);
    }

    /** ModTitan.bullet, before the shot's own sprite is chosen: extra layers queued under it. */
    static void shot(EnergyBullet e) {
        if (quality() == LOW || e == null || e.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;   // batch 0: halos and tails may be dropped by the additive cap (the shot itself never)
        try {
            shotLayers(e);
        } finally {
            ModFx.cosmetic = was;
        }
    }

    private static void shotLayers(EnergyBullet e) {
        try {
            if (budgetCheap <= 0) return;
            budgetCheap--;
            float k = fancyQ(e.sender);
            float s = fancy(e.sender) > 0 ? 70 : 40;   // the shot's own sprite is picked after this (faction art, family bolt, stock)
            float r = col(e.r), g = col(e.g), b = col(e.b);
            float x = e.position.x, y = e.position.y;
            boolean high = quality == HIGH;
            int fam = ModWeapons.familyOf(e);
            String key = k > 0 ? keyOf(e.sender, fam) : null;
            float dense = "reaver".equals(key) ? REAVER_HALO : 1.0f;   // Reaver flagship volleys read as a solid orange wall at High
            ModFx.spr("fx_glow", x, y, s * 2.4f, s * 2.4f, 0, r, g, b, (high ? 0.30f : 0.20f) * dense, true);
            float vx = e.speed.x, vy = e.speed.y;
            float v = (float) Math.sqrt(vx * vx + vy * vy);
            if (high && v > 0.01f) {
                // Gemini tail strip per family (bright end at the shot); the plain streak until the art is on the GPU
                float len = s * 2.6f;
                String tail = TAIL[fam >= 0 && fam < TAIL.length ? fam : TAIL.length - 1];
                if (ModArt.ready(tail) != null) ModFx.strip(tail, x, y, x - vx / v * len * 1.3f, y - vy / v * len * 1.3f, s * 0.9f, r, g, b, 0.55f * dense, true);
                else ModFx.strip("fx_streak", x, y, x - vx / v * len, y - vy / v * len, s * 0.6f, r, g, b, 0.40f, true);
            } else if (v > 0.01f) {
                // batch 0 Medium: a short ribbon (the plain streak, about half the High length)
                float len = s * 1.4f;
                ModFx.strip("fx_streak", x, y, x - vx / v * len, y - vy / v * len, s * 0.45f, r, g, b, 0.30f, true);
            }
            if (k <= 0 || budgetFancy <= 0) return;
            budgetFancy--;
            ModFx.spr("fx_glow", x, y, s * 4.4f, s * 4.4f, 0, r, g, b, 0.32f * k * dense, true);
            ModFx.spr("fx_core", x, y, s * 1.1f, s * 1.1f, 0, 1, 1, 1, 0.65f * k, true);
            String sa = art(key, "_shot");
            if (sa != null) ModFx.spr(sa, x, y, s * 2.2f, s * 2.2f, e.spin, 1, 1, 1, 0.9f * k * (dense < 1 ? 0.8f : 1.0f), true);
            if (high && budgetRibbon > 0) {
                budgetRibbon--;
                ModFx.part("fx_glow", x, y, 0, 0, 260, s * 1.3f, s * 0.3f, r, g, b, 0.5f * k, true, false);
            }
        } catch (Throwable t) {
            // stock shot only
        }
    }

    /** ModPolice.factionGuns (Level.commitChanges): muzzle flash for every new shot near the screen. */
    static void spawned(List<?> toAdd) {
        if (toAdd == null || toAdd.isEmpty() || quality() == LOW) return;
        try {
            if (ObjectRegistry.INSTANCE.game.mapMode) return;
            boolean high = quality == HIGH;
            for (int i = 0; i < toAdd.size() && budgetMuzzle > 0; i++) {
                Object o = toAdd.get(i);
                if (!(o instanceof EnergyBullet)) continue;
                EnergyBullet e = (EnergyBullet) o;
                if (near(e.position.x, e.position.y, 200)) ModShipFx.shot(e.sender, e.position.x, e.position.y);   // FX batch 1 #3: barrel heat
                if (ModShots.owns(e)) {   // v60: ModShots draws this shot's muzzle; the hull lights still flare
                    if (near(e.position.x, e.position.y, 200)) fireMark(e.sender);
                    continue;
                }
                float k = fancyQ(e.sender);
                if (!high && k <= 0) continue;   // Medium: big shooters only
                float x = e.position.x, y = e.position.y;
                if (!near(x, y, 200)) continue;
                budgetMuzzle--;
                float r = col(e.r), g = col(e.g), b = col(e.b);
                ModFx.part("fx_glow", x, y, 0, 0, 110, 40, 90, r, g, b, 0.7f, true, true);
                fireMark(e.sender);   // item 7: the shooter's hull lights pulse
                // Gemini muzzle art (shot pass 2), pointed along the shot; heavy burst for big shooters
                int fam = ModWeapons.familyOf(e);
                String mz = k > 0 ? "fx_muzzle_heavy" : MUZZLE[fam >= 0 && fam < MUZZLE.length ? fam : MUZZLE.length - 1];
                if (ModArt.ready(mz) != null) {
                    float vx = e.speed.x, vy = e.speed.y;
                    float v = (float) Math.sqrt(vx * vx + vy * vy);
                    float dx = v > 0.01f ? vx / v : 0, dy = v > 0.01f ? vy / v : 1;
                    float ms = k > 0 ? 150 + 90 * k : 90;
                    float rot = (float) Math.toDegrees(Math.atan2(dy, dx)) + 90.0f;   // texture top (tip) = local -y
                    boolean cone = "fx_muzzle_cone".equals(mz);
                    float off = cone ? ms * 0.35f : 0;
                    ModFx.part(mz, x + dx * off, y + dy * off, vx * 0.15f, vy * 0.15f, k > 0 ? 170 : 120, ms * 0.6f, ms, r * 0.5f + 0.5f, g * 0.5f + 0.5f, b * 0.5f + 0.5f, 0.95f, true, true);
                    ModFx.lastSpin(cone ? rot : (float) (Math.random() * 360), 0);
                }
                if (k > 0) {
                    ModFx.part("fx_core", x, y, 0, 0, 150, 50, 140, 1, 1, 1, 0.8f * k, true, true);
                    ModFx.part("fx_ring", x, y, 0, 0, 220, 30, 200, r, g, b, 0.55f * k, true, true);
                }
            }
        } catch (Throwable t) {
            // no flash
        }
    }

    /** ModWeapons.onImpact: sparks and flash for every family shot, impact art (bigger for fancy shooters). */
    static void impact(EnergyBullet b, Element target, int fam) {
        if (b == null || budgetImpact <= 0) return;
        try {
            if (ObjectRegistry.INSTANCE.game.mapMode) return;
            float x = b.position.x, y = b.position.y;
            if (!near(x, y, 200)) return;
            budgetImpact--;
            float r = col(b.r), g = col(b.g), bl = col(b.b);
            if (quality() == LOW) {   // batch 0 Low: one local layer per cue (a small flash)
                ModFx.part("fx_glow", x, y, 0, 0, 100, 24, 60, r, g, bl, 0.55f, true, true);
                return;
            }
            boolean high = quality == HIGH;
            if (high) chips(target, x, y);
            int n = high ? 3 : 2;
            for (int i = 0; i < n; i++) {
                float a = (float) (Math.random() * Math.PI * 2);
                float sp = ModFx.rnd(250, 650);
                ModFx.part("fx_spark", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 240, 14, 4, r, g, bl, 0.9f, true, true);
                ModFx.lastStretch(0.05f);
                ModFx.lastDrag(3);
            }
            ModFx.part("fx_glow", x, y, 0, 0, 120, 30, 90, r, g, bl, 0.7f, true, true);
            float k = fancyQ(b.sender);
            String art = high || k > 0 ? art(keyOf(b.sender, fam), "_impact") : null;
            if (art != null) {
                float sz = k > 0 ? 150 + 90 * k : 70;
                ModFx.part(art, x, y, 0, 0, k > 0 ? 300 : 200, sz * 0.4f, sz, 1, 1, 1, k > 0 ? 0.9f : 0.7f, true, true);
                ModFx.lastSpin((float) (Math.random() * 360), 0);
            } else if (k > 0) {
                ModFx.part("fx_ring", x, y, 0, 0, 260, 20, 170 * k, r, g, bl, 0.6f * k, true, true);
                ModFx.part("fx_core", x, y, 0, 0, 160, 30, 110, 1, 1, 1, 0.8f * k, true, true);
            }
        } catch (Throwable t) {
            // stock impact only
        }
    }

    // batch 0 High: a small chip burst on the featured Large ship (the hit Large hull nearest the player; one at a time)
    static final long CHIP_GAP = 140;       // ms between bursts
    static final long FEATURE_HOLD = 1500;  // ms a featured hull keeps the spot without being hit
    private static Element featured;
    private static long featuredAt, chipAt;

    private static void chips(Element target, float x, float y) {
        if (target == null || target.removed || largeOff || fancy(target) <= 0) return;
        long now = SystemClock.uptimeMillis();
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        Element f = featured;
        if (f != target) {
            boolean stale = f == null || f.removed || now - featuredAt > FEATURE_HOLD;
            boolean closer = ps != null && f != null && !stale
                && target.position.distance(ps.position) < f.position.distance(ps.position);
            if (!stale && !closer) return;
            featured = target;
        }
        featuredAt = now;
        if (now - chipAt < CHIP_GAP) return;
        chipAt = now;
        fr.testudo.spacecorsair.display.Drawable d = target.getDrawableObject();
        float side = Math.max(300, Math.min(2400, d == null ? 600 : ModLive.sizeOf(d)));   // chips scale with the hull, like ModIronclad's
        boolean art = ModArt.lazyTex("fx_armour_chip_01") != null;   // pack art (Ironclad armour), else sparks
        int n = 3;
        for (int i = 0; i < n; i++) {
            float a = (float) (Math.random() * Math.PI * 2);
            float sp = side * ModFx.rnd(0.25f, 0.5f);
            if (art) {
                int c = 1 + (int) (Math.random() * 24);
                ModFx.part(c < 10 ? "fx_armour_chip_0" + c : "fx_armour_chip_" + c, x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp,
                    600, side * 0.025f, side * 0.016f, 1, 1, 1, 1, false, true);
            } else {
                ModFx.part("fx_spark", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 500, side * 0.014f, 4, 1.0f, 0.75f, 0.45f, 0.9f, true, true);
                ModFx.lastStretch(0.03f);
            }
            ModFx.lastDrag(2.0f);
        }
    }

    private static int indexOf(String key) {
        for (int i = 0; i < ModCapitals.FACTIONS.length; i++) if (ModCapitals.FACTIONS[i].key.equals(key)) return i;
        return -1;
    }

    // ================================================================== explosions
    private static final int DN = 32;
    private static final long[] dAt = new long[DN];
    private static final float[] dX = new float[DN], dY = new float[DN], dS = new float[DN];
    private static final boolean[] dOn = new boolean[DN];
    private static int dNext;

    /** ModWreck.onDestroyed: every ship death (aliens keep their spore dissolve; drones none). size = hull sprite size. */
    static void death(Element e, float size) {
        death(e, size, ModWreck.sizeClass(e));
    }

    // Death effect by hull class (owner rule 2026-11-03: smaller classes get less; audit 2026-11-30 gap (a)).
    // cls: 0 frigate/fighter, 1 destroyer, 2 cruiser/battlecruiser, 3 battleship and bigger (ModWreck.sizeClass).
    // owner 2026-12-29 (item 10, all yes): smaller classes dimmer and smaller; battleship and bigger unchanged
    static final float[] FLASH_A = {0.25f, 0.35f, 0.5f, 0.5f};   // was 0.45 / 0.6 / 0.7 / 0.5 (big deaths halved from 0.9)
    static final float[] FLASH_S = {1.0f, 1.2f, 1.5f, 1.6f};     // flash end size x hull size (was 1.3 / 1.6 / 1.9 / 1.6)
    static final float[] RING_A = {0.15f, 0.25f, 0.40f, 0.50f};  // was 0.30 / 0.40 / 0.50 / 0.50
    static final int[] SPARKS_HIGH = {2, 3, 5, 8}, SPARKS_MED = {1, 2, 3, 4};   // High was 3 / 5 / 7 / 8
    static final String BOOM_SMALL = "fx_boom_small_sheet", BOOM_MEDIUM = "fx_boom_medium_sheet", DEBRIS = "fx_debris_sheet";

    /** ModWreck.onDestroyed: every ship death (aliens keep their spore dissolve; drones none). size = hull sprite size. */
    static void death(Element e, float size, int cls) {
        if (e == null || size <= 0 || budgetDeath <= 0) return;
        try {
            float x = e.position.x, y = e.position.y;
            if (!near(x, y, size)) return;
            budgetDeath--;
            boolean high = quality() == HIGH;
            size = Math.min(size, 2400);
            cls = Math.max(0, Math.min(3, cls));
            ModFx.part("fx_glow", x, y, 0, 0, 160 + 30 * cls, size * 0.6f, size * FLASH_S[cls], 1.0f, 0.85f, 0.6f, FLASH_A[cls], true, true);
            if (quality == LOW) return;   // batch 0 Low: one local layer per cue (the flash)
            String ring = cls >= 2 && ModArt.ready("fx_ring_shock") != null ? "fx_ring_shock" : "fx_ring";
            ModFx.part(ring, x, y, 0, 0, 300 + 60 * cls, size * 0.3f, size * (1.2f + 0.35f * cls), 1.0f, 0.8f, 0.5f, RING_A[cls], true, true);
            int n = high ? SPARKS_HIGH[cls] : SPARKS_MED[cls];
            for (int i = 0; i < n; i++) {
                float a = (float) (Math.random() * Math.PI * 2);
                float sp = ModFx.rnd(400, 900) * Math.max(1, size / 200);
                ModFx.part("fx_spark", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 300 + 40 * cls, 14 + 3 * cls, 6, 1.0f, 0.8f, 0.45f, 1.0f, true, true);
                ModFx.lastStretch(0.04f);
                ModFx.lastDrag(2.5f);
            }
            // fireball: Gemini small sheet for frigates/destroyers, medium for cruisers and up (batch 0: Medium plays it on
            // every class too, as a short flipbook)
            {
                String sheet = cls >= 2 ? BOOM_MEDIUM : BOOM_SMALL;
                if (ModArt.lazyTex(sheet) != null && ModArt.ready(sheet) != null) {
                    float[] sz = {1.1f, 1.3f, 1.8f, 1.7f};   // owner 2026-12-29 (item 10d): frigate/destroyer were 1.4 / 1.6
                    long[] ms = {600, 750, 950, 1100};
                    ModLive.fx(sheet, 8, 64, x, y, size * sz[cls] * (high ? 1 : 0.85f), high ? ms[cls] : ms[cls] * 3 / 4, 1.0f, 0.95f, 0.9f, true);
                    if (cls == 3 && high) ModFx.boom(x, y, size * 1.3f, 850, 1.0f, 0.8f, 0.6f);
                } else if (high) {
                    ModFx.boom(x, y, size * (1.0f + 0.15f * cls), 550 + 70 * cls, 1.0f, 0.8f, 0.6f);   // until the sheet is on the GPU
                }
                if (high && cls >= 1 && ModArt.lazyTex(DEBRIS) != null && ModArt.ready(DEBRIS) != null) {
                    ModLive.fx(DEBRIS, 8, 64, x, y, size * (1.1f + 0.2f * cls), 700 + 100 * cls, 1.0f, 0.62f, 0.3f, true);
                }
            }
            if (cls >= 3) hitStop(e, size);   // item 8: big kills near the player
            float k = fancyQ(e);
            if (k <= 0) return;
            boolean hero = ModCapitals.cap(e) != null || ModTitan.isTitanClass(e) || (e instanceof PlayerShip && fancy(e) > 0 && size > 500);
            // Gemini rings (2026-11-30): thick blast ring + speed-line ring for titans/capitals, crisp shock ring otherwise
            String shock = hero ? "fx_ring_blast" : "fx_ring_shock";
            if (ModArt.ready(shock) == null) shock = "fx_shock";
            ModFx.part(shock, x, y, 0, 0, 700, size * 0.5f, size * (2.5f + 1.5f * k), 1.0f, 0.85f, 0.65f, 0.6f * k, true, true);
            if (hero && ModArt.ready("fx_ring_streak") != null)
                ModFx.part("fx_ring_streak", x, y, 0, 0, 520, size * 0.4f, size * (2.0f + 1.2f * k), 1.0f, 0.9f, 0.75f, 0.45f * k, true, true);
            int sec = high ? Math.round(3 + 3 * k) : 2;
            for (int i = 0; i < sec; i++) {
                float a = (float) (Math.random() * Math.PI * 2), d = ModFx.rnd(0.1f, 0.45f) * size;
                later(x + (float) Math.cos(a) * d, y + (float) Math.sin(a) * d, size * ModFx.rnd(0.45f, 0.85f), 120 + i * (1000 / Math.max(1, sec)));
            }
            int debris = Math.round((high ? 14 : 6) * k);
            for (int i = 0; i < debris; i++) {
                float a = (float) (Math.random() * Math.PI * 2);
                float sp = ModFx.rnd(300, 1100);
                ModFx.part("fx_fire", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 900, size * 0.08f, size * 0.02f, 1.0f, 0.6f, 0.25f, 0.9f, true, true);
                ModFx.lastDrag(1.5f);
            }
            if (hero) {
                if (ModArt.lazyTex("fx_boom_hero_sheet") != null && ModArt.ready("fx_boom_hero_sheet") != null)
                    ModLive.fx("fx_boom_hero_sheet", 8, 64, x, y, size * 2.3f, 1600, 0.8f, 0.7f, 0.6f, true);   // dimmed: whiteout
                else ModFx.boom(x, y, size * 2.2f, 1300, 1.0f, 0.8f, 0.55f);
            }
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (ps != null && ps.position.distance(e.position) < 2500) ModQol.addShake(0.25f + 0.35f * k);
        } catch (Throwable t) {
            // stock death only
        }
    }

    private static void later(float x, float y, float size, long delay) {
        int i = dNext;
        dNext = (dNext + 1) % DN;
        dAt[i] = ModLive.nowMs + delay;
        dX[i] = x; dY[i] = y; dS[i] = size;
        dOn[i] = true;
    }

    /** ModLive.frame: delayed secondary blasts. */
    static void tick(long now) {
        for (int i = 0; i < DN; i++) {
            if (!dOn[i] || now < dAt[i]) continue;
            dOn[i] = false;
            if (now - dAt[i] > 2000) continue;   // stale (paused, map)
            ModLive.fx("fx_explosion_big_sheet", 8, 64, dX[i], dY[i], dS[i], 900, 1.0f, 0.75f, 0.45f, true);
            ModFx.part("fx_glow", dX[i], dY[i], 0, 0, 180, dS[i] * 0.4f, dS[i] * 1.2f, 1.0f, 0.8f, 0.5f, 0.7f, true, true);
        }
    }

    /** Sector change / fresh start: drop pending blasts. */
    static void clear() {
        for (int i = 0; i < DN; i++) dOn[i] = false;
        synchronized (trails) { trails.clear(); }
        stopUntil = 0;
        slowUntil = 0;
    }

    // ================================================================== item 7: ribbon trails, firing pulse, damage decals
    private static final java.util.WeakHashMap<Element, float[]> trails = new java.util.WeakHashMap<Element, float[]>();
    static final int TN = 10;              // points per ribbon
    static final long TRAIL_STEP = 45;     // ms between samples
    static final int TRAIL_BUDGET = 14;    // ribbons on other ships per frame
    private static int budgetTrail, budgetMissile;

    /** Engine ribbon behind a ship (stern point = ship-local (0, +0.45 w)): High every ship near the screen, Medium the
     *  player only. r/g/b = engine colour. */
    static void shipTrail(Element e, float w, float r, float g, float b, float thrust) {
        int q = quality();
        if (q == LOW || e == null || w <= 0 || ObjectRegistry.INSTANCE.game.mapMode) return;
        boolean player = e == ObjectRegistry.INSTANCE.playerShip;
        boolean shortTrail = q == MEDIUM && !player;   // batch 0 Medium: other ships get a short ribbon (half the points)
        if (!player && budgetTrail-- <= 0) return;
        if (shortTrail && budgetTrail < TRAIL_BUDGET / 2) return;   // and half the ships
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;
        try {
            ModFx.local(e.position, e.spin, 0, w * 0.45f, tv);
            ribbon(e, tv.x, tv.y, w * (player ? 0.16f : 0.12f), r, g, b, 0.18f + 0.3f * Math.max(0, Math.min(1, thrust)), "fx_beam", w * 3,
                shortTrail ? TN / 2 : TN);
        } catch (Throwable t) {
            // no trail
        } finally {
            ModFx.cosmetic = was;
        }
    }

    /** ModLive.drawPlain for every missile (High): exhaust plume art at the tail and a smoke-to-fire ribbon behind it. */
    static void missile(fr.testudo.spacecorsair.business.projectiles.Missile m) {
        if (ModShots.missile(m)) return;   // v60 owner pick: exhaust flame + glowing ion trail, no smoke ribbon
        if (quality() != HIGH || m == null || m.removed || budgetMissile-- <= 0 || ObjectRegistry.INSTANCE.game.mapMode) return;
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;   // batch 0: cap may drop it
        try {
            float x = m.position.x, y = m.position.y;
            if (!near(x, y, 300)) return;
            float vx = m.speed.x, vy = m.speed.y;
            float v = (float) Math.sqrt(vx * vx + vy * vy);
            if (v > 0.01f && ModArt.ready("fx_tail_missile_strip") != null) {
                float len = 150;
                ModFx.strip("fx_tail_missile_strip", x, y, x - vx / v * len, y - vy / v * len, 46, 1.0f, 0.75f, 0.45f, 0.85f, true);
            }
            ribbon(m, x, y, 22, 1.0f, 0.6f, 0.3f, 0.45f, "fx_beam", 900);
        } catch (Throwable t) {
            // stock missile only
        } finally {
            ModFx.cosmetic = was;
        }
    }

    private static final fr.testudo.spacecorsair.engine.Vector2 tv = new fr.testudo.spacecorsair.engine.Vector2();

    /** Ring buffer of the last TN points of e: [head, count, lastSample(ms, low bits), x0, y0, x1, y1, ...]. */
    private static void ribbon(Element e, float x, float y, float width, float r, float g, float b, float a, String tex, float jump) {
        ribbon(e, x, y, width, r, g, b, a, tex, jump, TN);
    }

    /** draw = how many of the stored points to draw (batch 0 Medium: TN / 2, a short ribbon). */
    private static void ribbon(Element e, float x, float y, float width, float r, float g, float b, float a, String tex, float jump, int draw) {
        float[] h;
        synchronized (trails) {
            h = trails.get(e);
            if (h == null) { h = new float[3 + TN * 2]; trails.put(e, h); }
        }
        long now = ModLive.nowMs != 0 ? ModLive.nowMs : System.currentTimeMillis();
        float stamp = (float) (now % 1000000L);
        int head = (int) h[0], n = (int) h[1];
        if (n > 0) {
            float lx = h[3 + head * 2], ly = h[4 + head * 2];
            float dx = x - lx, dy = y - ly;
            if (dx * dx + dy * dy > jump * jump || stamp < h[2] || stamp - h[2] > 1000) n = 0;   // pooled/teleported/stale: restart
        }
        if (n == 0 || stamp - h[2] >= TRAIL_STEP) {
            head = n == 0 ? 0 : (head + 1) % TN;
            h[3 + head * 2] = x; h[4 + head * 2] = y;
            n = Math.min(TN, n + 1);
            h[0] = head; h[1] = n; h[2] = stamp;
        }
        // newest segment from the live point, then older ones fading and thinning
        float px = x, py = y;
        int m = Math.max(1, Math.min(n, draw));
        for (int i = 0; i < m; i++) {
            int k = (head - i + TN) % TN;
            float qx = h[3 + k * 2], qy = h[4 + k * 2];
            float f = 1.0f - i / (float) Math.max(1, Math.min(TN, draw));
            float ddx = qx - px, ddy = qy - py;
            if (ddx * ddx + ddy * ddy > 4) ModFx.strip(tex, px, py, qx, qy, width * (0.35f + 0.65f * f), r, g, b, a * f * f, true);
            px = qx; py = qy;
        }
    }

    /** An expanding ring particle with Gemini ring art (fx_ring_*) once it is on the GPU, else the stock fx_ring. */
    static void particleRing(String tex, float x, float y, float s0, float s1, float life, float[] c, float a) {
        String t = ModArt.ready(tex) != null ? tex : "fx_ring";
        ModFx.part(t, x, y, 0, 0, life, s0, s1, c[0], c[1], c[2], a, true, true);
        ModFx.lastSpin((float) (Math.random() * 360), 0);
    }

    /** Called by ModVfx.spawned for every new shot near the screen: the shooter's hull lights flare (ModLive.layers). */
    private static void fireMark(Element sender) {
        if (sender != null) ModLive.fired(sender);
    }

    /** ModLive.damage: battle damage decals on ordinary hulls (flagships and the player have their own in ModCapitals /
     *  ModCaps). Fixed spots per hull (seeded), more as the hull drops: 1 under 60%, 2 under 40%, 3 under 20%. */
    static void hullDecals(Element e, float w, float hp, long t) {
        int q = quality();
        if (q == LOW || hp >= 0.6f || w <= 0) return;
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;   // batch 0: the crack glow may be dropped by the cap (scorch decals are not additive)
        try {
            int n = hp < 0.2f ? 3 : hp < 0.4f ? 2 : 1;
            int seed = System.identityHashCode(e);
            boolean burn = ModShipFx.burns(e);   // FX batch 1 #3 (owner note): burn marks only for heat-producing damage
            for (int k = 0; k < n; k++) {
                int s = seed * 31 + k * 7919;
                float lx = (((s >>> 3) & 255) / 255.0f - 0.5f) * w * 0.42f;
                float ly = (((s >>> 11) & 255) / 255.0f - 0.5f) * w * 0.5f;
                ModFx.local(e.position, e.spin, lx, ly, tv);
                float ds = Math.max(26, w * (0.14f + 0.03f * k));
                if (burn) ModFx.spr("fx_scorch", tv.x, tv.y, ds, ds, e.spin + k * 67 + (s & 63), 1, 1, 1, 0.8f, false);   // batch 1: heat only
                if (hp < 0.3f && q == HIGH) {
                    float glow = 0.55f + 0.45f * (float) Math.sin(t / 130.0d + k + seed);
                    ModFx.spr("fx_crack", tv.x, tv.y, ds * 1.2f, ds * 1.2f, e.spin + k * 41, 1, 1, 1, 0.5f + 0.4f * glow, false);
                    ModFx.spr("fx_glow", tv.x, tv.y, ds * 0.8f, ds * 0.8f, 0, 1.0f, 0.45f, 0.1f, 0.22f * glow, true);
                }
            }
        } catch (Throwable th) {
            // no decals
        } finally {
            ModFx.cosmetic = was;
        }
    }

    // ================================================================== item 8: hit-stop and slow motion (single player)
    // ModIntro.dt (GameThread.run, every frame) scales the game's time step. Never in a linked game (the other player's
    // simulation cannot freeze with ours), never while the option is off.
    static final long HITSTOP_MS = 60;       // proposal: 40-80 ms freeze on big hits
    static final float HITSTOP_SCALE = 0.08f;
    static final long HITSTOP_GAP = 1500;    // at most one freeze per 1.5 s
    static final float SLOW_SCALE = 0.35f;   // slow motion on a skill finish / titan or capital kill
    static final long SLOW_GAP = 6000;
    private static volatile long stopUntil, slowUntil, slowLen, lastStop, lastSlow;
    private static volatile boolean timeFx = true;
    private static boolean timeLoaded;

    static boolean timeFx() {
        if (!timeLoaded) {
            SharedPreferences p = ModQol.prefs();
            if (p != null) { timeLoaded = true; timeFx = ModQol.saved(p, "visualTime", true); }
        }
        return timeFx;
    }

    static void setTimeFx(boolean v) {
        timeFx = v;
        timeLoaded = true;
        SharedPreferences p = ModQol.prefs();
        if (p != null) p.edit().putBoolean("visualTime", v).apply();
        if (!v) { stopUntil = 0; slowUntil = 0; }
    }

    private static boolean timeAllowed() {
        return timeFx() && quality() != LOW && !ModLan.connected && !ObjectRegistry.INSTANCE.game.mapMode;
    }

    /** A big kill near the player: a short freeze. */
    static void hitStop(Element e, float size) {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (ps == null || e == null || ps.position.distance(e.position) > 2500 || !timeAllowed()) return;
            hitStop();
            if (ModCapitals.cap(e) != null || ModTitan.isTitanClass(e)) slowMo(700);
        } catch (Throwable t) {
            // no freeze
        }
    }

    static void hitStop() {
        if (!timeAllowed()) return;
        long now = SystemClock.uptimeMillis();
        if (now - lastStop < HITSTOP_GAP) return;
        lastStop = now;
        stopUntil = now + HITSTOP_MS;
        ModDev.ev("vfx", "hitstop");
    }

    static void slowMo(long ms) {
        if (!timeAllowed()) return;
        long now = SystemClock.uptimeMillis();
        if (now - lastSlow < SLOW_GAP) return;
        lastSlow = now;
        slowLen = ms;
        slowUntil = now + ms;
        ModDev.ev("vfx", "slowmo " + ms);
    }

    /** ModIntro.dt: the frame's game time after hit-stop / slow motion. */
    static long warp(long elapsed) {
        long su = stopUntil, sl = slowUntil;
        if (su == 0 && sl == 0) return elapsed;
        try {
            long now = SystemClock.uptimeMillis();
            if (ModLan.connected || !timeFx) { stopUntil = 0; slowUntil = 0; return elapsed; }
            if (now < su) return Math.max(1, Math.round(elapsed * HITSTOP_SCALE));
            stopUntil = 0;
            if (now < sl) {
                // full slow for the first 60%, then eases back to normal speed
                float left = (sl - now) / (float) Math.max(1, slowLen);
                float k = left > 0.4f ? SLOW_SCALE : 1 - (1 - SLOW_SCALE) * (left / 0.4f);
                return Math.max(1, Math.round(elapsed * k));
            }
            slowUntil = 0;
        } catch (Throwable t) {
            stopUntil = 0;
            slowUntil = 0;
        }
        return elapsed;
    }
}
