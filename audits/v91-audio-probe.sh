#!/bin/bash
# One missing optional cue while the real ModSound.init loops over all cues.
set -euo pipefail
cp=${1:?Pass the compiled mod + game classpath or a dex2jar game jar}
cp=$cp:tools/android-4.1.1.4.jar:work/stubcls
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat >"$tmp/Context.java" <<'JAVA'
package android.content;
public class Context {
    public Context getApplicationContext() { return this; }
    public java.io.File getCacheDir() { return new java.io.File(System.getProperty("java.io.tmpdir")); }
    public android.content.res.AssetManager getAssets() { return new android.content.res.AssetManager(); }
    public SharedPreferences getSharedPreferences(String name,int mode) { return null; }
}
JAVA
cat >"$tmp/AssetManager.java" <<'JAVA'
package android.content.res;
public class AssetManager {
    public AssetFileDescriptor openFd(String name) throws java.io.IOException {
        if (name.endsWith("/wpn_auto.ogg")) throw new java.io.FileNotFoundException(name);
        return new AssetFileDescriptor();
    }
    public java.io.InputStream open(String name) throws java.io.IOException {
        throw new java.io.FileNotFoundException(name);
    }
}
JAVA
cat >"$tmp/AssetFileDescriptor.java" <<'JAVA'
package android.content.res;
public class AssetFileDescriptor { public void close() {} }
JAVA
cat >"$tmp/SoundPool.java" <<'JAVA'
package android.media;
public class SoundPool {
    private int id;
    public SoundPool(int count,int stream,int quality) {}
    public int load(android.content.res.AssetFileDescriptor file,int priority) { return ++id; }
    public int load(String path,int priority) { throw new AssertionError("missing asset"); }
    public void release() {}
}
JAVA
cat >"$tmp/AudioProbe.java" <<'JAVA'
package fr.testudo.spacecorsair.mod;
public class AudioProbe {
    public static void main(String[] args) throws Exception {
        ModContent.testReset(new java.io.File(System.getProperty("java.io.tmpdir")));
        ModSound.init(new android.content.Context());
        java.lang.reflect.Field ids = ModSound.class.getDeclaredField("ids");
        ids.setAccessible(true);
        java.util.Map<?,?> loaded = (java.util.Map<?,?>)ids.get(null);
        for (String name : ModSound.NAMES)
            if (loaded.containsKey(name) == name.equals("wpn_auto")) throw new AssertionError(name);
        System.out.println("AUDIO ISOLATION OK " + loaded.size() + "/" + ModSound.NAMES.length);
    }
}
JAVA
javac -cp "$cp" -d "$tmp" "$tmp"/*.java
java -Xverify:all -Djava.io.tmpdir="$tmp" -cp "$tmp:$cp" fr.testudo.spacecorsair.mod.AudioProbe
