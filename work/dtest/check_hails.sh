#!/bin/bash
# From the repo root, pass compiled mod classes plus game_v168.jar, or the assembled game's JVM JAR.
set -euo pipefail
cp=${1:?pass game classpath}:tools/android-4.1.1.4.jar:work/stubcls
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
# Capture the real HAIL listener's posted panel data before it reaches Android views.
cat > "$out/Handler.java" <<'JAVA'
package android.os;
public class Handler {
    public Runnable posted;
    public boolean post(Runnable r) { posted = r; return true; }
}
JAVA
cat > "$out/VHail.java" <<'JAVA'
package fr.testudo.spacecorsair.mod;

import android.os.Handler;
import android.view.View;
import java.lang.reflect.Field;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.Map;

public class VHail {
    static Field field(Class<?> c, String name) throws Exception {
        Field f = c.getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }

    public static void main(String[] args) throws Exception {
        Map<String, String> dict = new HashMap<>();
        ModLang.parseFlat(new String(Files.readAllBytes(Paths.get("i18n/lang/es_full.json")), "UTF-8"), dict);
        field(ModLang.class, "dict").set(null, dict);
        Handler ui = new Handler();
        field(ModComms.class, "ui").set(null, ui);
        View.OnClickListener hail = (View.OnClickListener) Class.forName(ModComms.class.getName() + "$4")
            .getDeclaredConstructor().newInstance();
        float[] value = (float[]) field(ModRep.class, "cacheVal").get(null);
        long[] time = (long[]) field(ModRep.class, "cacheAt").get(null);
        int checks = 0;
        for (int i = 0; i < ModCapitals.FACTIONS.length; i++) {
            String k = ModCapitals.FACTIONS[i].key;
            int ri = ModRep.index(k), ci = ModFaction.commander(k);
            if (!k.equals(ModFactionData.KEYS[ci])) throw new AssertionError(k);
            field(ModComms.class, "hailFaction").setInt(null, i);
            for (boolean es : new boolean[]{true, false}) {
                field(ModLang.class, "mode").set(null, es ? "es" : "en");
                for (boolean cold : new boolean[]{false, true}) {
                    String line = cold ? ModRepData.RANK_DOWN[ri][0] : ModFactionData.COMMANDER_LINE[ci];
                    String title = ModRepData.RANKS[ri][cold ? ModRep.UNFRIENDLY : ModRep.NEUTRAL];
                    String none = "No missions for you right now.";
                    for (String key : new String[]{line, title, none}) {
                        String tr = dict.get(key);
                        if (tr == null || tr.trim().isEmpty() || key.equals(tr)) throw new AssertionError(key);
                    }
                    for (boolean missions : new boolean[]{true, false}) {
                        field(ModComms.class, "hailHas").setBoolean(null, missions);
                        value[ri] = cold ? -20 : 0;
                        time[ri] = System.currentTimeMillis();
                        ui.posted = null;
                        hail.onClick(null);
                        Runnable panel = ui.posted;
                        if (panel == null) throw new AssertionError("no hail for " + k);
                        String text = (String) field(panel.getClass(), "val$text").get(panel);
                        String expected = "<b>" + (es ? dict.get(title) : title) + "</b> · " + (es ? dict.get(line) : line)
                            + (missions ? "" : "<br><i>" + (es ? dict.get(none) : none) + "</i>");
                        if (!k.equals(field(panel.getClass(), "val$key").get(panel)) || !expected.equals(text))
                            throw new AssertionError(k + " " + text);
                        checks++;
                    }
                }
            }
            System.out.println("OK " + k + " / " + ModFactionData.COMMANDER[ci]);
        }
        if (checks != 56) throw new AssertionError(checks);
        System.out.println("VHAIL VALUES-OK " + checks);
    }
}
JAVA
javac -source 8 -target 8 -nowarn -encoding UTF-8 -cp "$cp" -d "$out" "$out/Handler.java" "$out/VHail.java"
java -Xverify:all -cp "$out:$cp" fr.testudo.spacecorsair.mod.VHail
