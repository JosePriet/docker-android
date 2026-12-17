package fr.testudo.spacecorsair.mod;

import android.content.Context;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import java.io.*;
import java.util.*;
import com.google.gson.*;

/** Only the save determines ownership. An index cannot grant a hull or override a titan's gate. */
final class ModCovers {
    static final String INDEX = "covers/index.json";
    static final class Item {
        final ModScene scene;
        final String id, file;
        final boolean wide;
        Item(ModScene scene, String id, String file, boolean wide) {
            this.scene = scene; this.id = id; this.file = file; this.wide = wide;
        }
    }
    final ArrayList<Item> items = new ArrayList<Item>();
    final HashMap<String,Integer> counts = new HashMap<String,Integer>();
    final HashSet<String> ids = new HashSet<String>();
    final HashSet<String> indexed = new HashSet<String>();

    static String key() { return ModTestMode.on ? "testCover" : "pilotCover"; }
    Item loading(ModScene scene) {
        // Use the filtered catalog so preload respects the same ownership and S5 gates as title.
        for (Item it : items) if (it.wide && it.scene.art.equals(scene.art)) return it;
        return null;
    }
    Item selected(Context c) {
        String id = ModEntry.prefs(c).getString(key(), "");
        for (Item it : items) if (it.id.equals(id)) return it;
        return null; // preference alone never unlocks a missing or sold hull
    }
    static boolean allowed(boolean owned, boolean dev, boolean titan, int stage, String kind, String rule) {
        if (!owned || dev || (!"2d".equals(kind) && !"3d".equals(kind))) return false;
        if (!"owned".equals(rule) && !"owned_s5".equals(rule)) return false;
        return stage >= 5 || (!"owned_s5".equals(rule) && !(titan && "3d".equals(kind)));
    }
    static boolean slot(String file) {
        return file != null && file.startsWith("covers/") && file.endsWith(".webp") && ModContent.safeName(file);
    }
    static JsonArray read(Context c) throws Exception {
        InputStream in = ModContent.open(c, INDEX);
        if (in == null) return new JsonArray();
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            for (int n; (n = in.read(buf)) > 0;) {
                if (out.size() + n > 65536) return new JsonArray();
                out.write(buf, 0, n);
            }
            return parse(out.toString("UTF-8"));
        } finally { in.close(); }
    }

    static JsonArray parse(String data) {
        return new JsonParser().parse(data).getAsJsonObject().get("covers").getAsJsonArray();
    }

    static ModCovers load(Context c) {
        ModCovers list = new ModCovers();
        if (ModPrologue.active || ModTestMode.profileUncertain) return list;
        try {
            HashMap<String,SpaceObjectType> owned = new HashMap<String,SpaceObjectType>();
            for (SpaceObjectType t : ObjectRegistry.INSTANCE.game.playerInfo.availShips) {
                ModShips.Hull h = ModShips.hull(t);
                if (h != null && !h.dev) owned.put(h.art, t);
            }
            Set<String> files = ModContent.names(c, "covers/");
            try {
                JsonArray array = read(c);
                for (int i = 0; i < Math.min(128, array.size()); i++) {
                    try { list.add(array.get(i).getAsJsonObject(), owned, files); }
                    catch (RuntimeException badRow) { /* preserve other valid entries */ }
                }
            } catch (StackOverflowError nested) { /* excessive nesting in a damaged index */ }
            catch (Exception badIndex) { /* local models still work */ }
            for (ModScene s : ModScene.ALL) {
                if (owned.containsKey(s.art) && !list.indexed.contains(s.art))
                    list.model(s);
            }
        } catch (RuntimeException unavailable) { return new ModCovers(); }
        return list;
    }

    void model(ModScene s) {
        if (!ModContent.hasAtlas(s.art + "_stage5") && !ModContent.hasAtlas(s.art + "_stage5_armoured")) return;
        String id = "model_" + s.art;
        if (ids.add(id)) items.add(new Item(s,id,null,false));
    }

    void add(JsonObject row, Map<String,SpaceObjectType> owned, Set<String> files) {
        String ship = row.get("ship").getAsString(), id = row.get("id").getAsString(), kind = row.get("kind").getAsString();
        if ("2d".equals(kind)) indexed.add(ship);
        SpaceObjectType t = owned.get(ship);
        ModShips.Hull h = ModShips.hull(t);
        if (h == null || !allowed(true,h.dev,h.cls == ModShips.TITAN,ModV35.stage(ModV35.level(t)),kind,row.get("unlock").getAsString())) return;
        String faction = row.get("faction").getAsString();
        if (!id.matches("[a-z0-9_]{1,56}") || !faction.equals(ModShips.factionKey(h)) || ModScene.index(faction) < 0) return;
        JsonObject lore = row.get("lore").getAsJsonObject();
        String en = lore.get("en").getAsString(), es = lore.get("es").getAsString();
        if (en.length() == 0 || en.length() > 300 || es.length() == 0 || es.length() > 300) return;
        ModScene scene = new ModScene(id,ship,faction,h.name,en,es);
        boolean wide = kind.equals("3d");
        if (wide) {
            String file = row.get("file").getAsString();
            if (available(files,file) && !counts.containsKey(ship+"/3d") && ids.add(id)) {
                counts.put(ship+"/3d",1);
                items.add(new Item(scene,id,file,true));
            }
            return;
        }
        // A model refers to an existing S5 sprite. Its optional angles are pre-equipped renders.
        if (!row.get("file").getAsString().equals("modart/" + ship + "_stage5.webp")) return;
        model(scene);
        JsonArray angles = row.has("angles") ? row.get("angles").getAsJsonArray() : null;
        for (int i = 0; angles != null && i < Math.min(3,angles.size()); i++) {
            String file = angles.get(i).getAsString();
            int n = counts.containsKey(ship) ? counts.get(ship) : 0;
            if (n >= 3 || !available(files,file) || !ids.add(id + "_" + i)) continue;
            counts.put(ship,n+1);
            items.add(new Item(scene,id+"_"+i,file,false));
        }
    }

    static boolean available(Set<String> files, String file) {
        return slot(file) && files.contains(file.substring(7,file.length()-5));
    }
}
