#!/bin/bash
# Run the real ModDev.ev against a counting Android log stub. Pass a mod and game classpath.
set -euo pipefail
cp=${1:?expected game classpath}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat >"$tmp/Log.java" <<'EOF'
package android.util;
public final class Log {
    public static int count;
    public static String text="";
    public static synchronized int i(String tag,String message) { count++; text+=message+"\n"; return 0; }
}
EOF
cat >"$tmp/Trace.java" <<'EOF'
package fr.testudo.spacecorsair.mod;
import android.util.Log;
import java.io.IOException;
import java.util.concurrent.CountDownLatch;
final class Trace {
    public static void main(String[] args) throws Exception {
        java.lang.reflect.Field enabled=ModDev.class.getDeclaredField("evOn");
        enabled.setAccessible(true); enabled.set(null,Boolean.TRUE);
        IOException error = new IOException("secret");
        CountDownLatch start=new CountDownLatch(1);
        Thread[] threads=new Thread[32];
        for(int i=0;i<threads.length;i++) {
            threads[i]=new Thread(() -> { try { start.await(); } catch(InterruptedException e){ throw new AssertionError(e); }
                for(int j=0;j<100;j++) ModFault.logAt("trace", error, 0); });
            threads[i].start();
        }
        start.countDown();
        for(Thread t:threads)t.join();
        if(Log.count!=1)throw new AssertionError(Log.count);
        ModFault.logAt("other",error,0);
        ModFault.logAt("trace",error,9999999999L);
        if(Log.count!=2)throw new AssertionError(Log.count);
        ModFault.logAt("trace",error,10000000000L);
        if(Log.count!=3||Log.text.contains("secret"))throw new AssertionError(Log.text);
        System.out.println("TRACE OK 3200 calls / one site / one line, other site and 10s boundary passed");
    }
}
EOF
javac --release 8 -nowarn -cp "$cp" -d "$tmp" "$tmp/Log.java" "$tmp/Trace.java"
java -Xverify:all -cp "$tmp:$cp" fr.testudo.spacecorsair.mod.Trace
