package fr.testudo.spacecorsair.mod;

import java.io.IOException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.util.HashMap;
import static fr.testudo.spacecorsair.mod.ModNet.Wire;
import static fr.testudo.spacecorsair.mod.ModNet.plain;
import static fr.testudo.spacecorsair.mod.ModNet.txid;

/** STUN binding, message attributes and TURN integrity encoding. */
final class ModStun {
    private ModStun() {}

    // ================================================================== STUN message format
    static byte[] attr(int type, byte[] v) {
        int pad = (4 - v.length % 4) % 4;
        byte[] a = new byte[4 + v.length + pad];
        a[0] = (byte) (type >> 8); a[1] = (byte) type; a[2] = (byte) (v.length >> 8); a[3] = (byte) v.length;
        System.arraycopy(v, 0, a, 4, v.length);
        return a;
    }

    static byte[] stunMsg(int type, byte[] tx, byte[]... attrs) {
        int len = 0;
        for (byte[] a : attrs) len += a.length;
        byte[] m = new byte[20 + len];
        m[0] = (byte) (type >> 8); m[1] = (byte) type; m[2] = (byte) (len >> 8); m[3] = (byte) len;
        m[4] = 0x21; m[5] = 0x12; m[6] = (byte) 0xA4; m[7] = 0x42;
        System.arraycopy(tx, 0, m, 8, 12);
        int at = 20;
        for (byte[] a : attrs) { System.arraycopy(a, 0, m, at, a.length); at += a.length; }
        return m;
    }

    /** First value of each attribute. Bounds are checked; a malformed message gives what was readable. */
    static HashMap<Integer, byte[]> attrs(byte[] m, int n) {
        HashMap<Integer, byte[]> out = new HashMap<Integer, byte[]>();
        if (m == null || n < 20 || m.length < 20) return out;   // GPT check J1: a short message has no attributes
        int end = Math.min(Math.min(n, m.length), 20 + (((m[2] & 255) << 8) | (m[3] & 255)));
        int at = 20;
        while (at + 4 <= end) {
            int type = ((m[at] & 255) << 8) | (m[at + 1] & 255), len = ((m[at + 2] & 255) << 8) | (m[at + 3] & 255);
            if (at + 4 + len > end) break;
            if (!out.containsKey(type)) { byte[] v = new byte[len]; System.arraycopy(m, at + 4, v, 0, len); out.put(type, v); }
            at += 4 + len + (4 - len % 4) % 4;
        }
        return out;
    }

    static byte[] xorAddr(InetSocketAddress a, byte[] tx) {
        byte[] ip = plain(a.getAddress()).getAddress();
        byte[] v = new byte[4 + ip.length];
        v[1] = (byte) (ip.length == 4 ? 1 : 2);
        int port = a.getPort() ^ 0x2112;
        v[2] = (byte) (port >> 8); v[3] = (byte) port;
        byte[] mask = mask(tx);
        for (int i = 0; i < ip.length; i++) v[4 + i] = (byte) (ip[i] ^ mask[i]);
        return v;
    }

    private static byte[] mask(byte[] tx) {
        byte[] k = new byte[16];
        k[0] = 0x21; k[1] = 0x12; k[2] = (byte) 0xA4; k[3] = 0x42;
        System.arraycopy(tx, 0, k, 4, 12);
        return k;
    }

    static InetSocketAddress addrOf(byte[] v, byte[] tx, boolean xor) {
        try {
            if (v == null || v.length < 8) return null;
            int fam = v[1] & 255, n = fam == 1 ? 4 : fam == 2 ? 16 : 0;
            if (n == 0 || v.length < 4 + n) return null;
            int port = ((v[2] & 255) << 8) | (v[3] & 255);
            byte[] ip = new byte[n];
            System.arraycopy(v, 4, ip, 0, n);
            if (xor) {
                port ^= 0x2112;
                byte[] mask = mask(tx);
                for (int i = 0; i < n; i++) ip[i] ^= mask[i];
            }
            return new InetSocketAddress(InetAddress.getByAddress(ip), port);
        } catch (Throwable t) {
            ModFault.log("ModStun.addrOf", t);
            return null;
        }
    }

    static byte[] txOf(byte[] m) { byte[] t = new byte[12]; System.arraycopy(m, 8, t, 0, 12); return t; }

    /** This socket's public address as a STUN server sees it. Null = no answer. Never on the UI thread. */
    static InetSocketAddress stun(Wire w, String host, int port, int waitMs) {
        try {
            InetSocketAddress to = new InetSocketAddress(InetAddress.getByName(host), port);
            byte[] req = stunMsg(0x0001, txid());
            byte[] r = w.transact(to, req, 2, waitMs);
            if (r == null || (((r[0] & 255) << 8) | (r[1] & 255)) != 0x0101) return null;
            HashMap<Integer, byte[]> a = attrs(r, r.length);
            InetSocketAddress x = addrOf(a.get(0x0020), txOf(r), true);
            if (x == null) x = addrOf(a.get(0x0001), txOf(r), false);
            return x == null ? null : new InetSocketAddress(plain(x.getAddress()), x.getPort());
        } catch (Throwable t) {
            ModFault.log("ModStun.stun", t);
            return null;
        }
    }

    /** Appends MESSAGE-INTEGRITY (HMAC-SHA1 over the message with the length already counting the attribute). */
    static byte[] withIntegrity(byte[] m, byte[] key) throws IOException {
        try {
            byte[] out = new byte[m.length + 24];
            System.arraycopy(m, 0, out, 0, m.length);
            int len = out.length - 20;
            out[2] = (byte) (len >> 8); out[3] = (byte) len;
            javax.crypto.Mac mac = javax.crypto.Mac.getInstance("HmacSHA1");
            mac.init(new javax.crypto.spec.SecretKeySpec(key, "HmacSHA1"));
            mac.update(out, 0, m.length);
            byte[] h = mac.doFinal();
            out[m.length] = 0; out[m.length + 1] = 8; out[m.length + 2] = 0; out[m.length + 3] = 20;
            System.arraycopy(h, 0, out, m.length + 4, 20);
            return out;
        } catch (java.security.GeneralSecurityException e) {
            throw new IOException("no HMAC");
        }
    }
}
