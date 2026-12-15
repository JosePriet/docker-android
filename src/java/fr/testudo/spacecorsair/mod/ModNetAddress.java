package fr.testudo.spacecorsair.mod;

import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.NetworkInterface;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import static fr.testudo.spacecorsair.mod.ModNet.testLoopback;

/** Local candidates and numeric peer addresses. */
final class ModNetAddress {
    private ModNetAddress() {}

    static boolean sameHost(InetSocketAddress a, InetSocketAddress b) {
        return a != null && b != null && a.getPort() == b.getPort() && plain(a.getAddress()).equals(plain(b.getAddress()));
    }

    /** An IPv4 address that arrived as ::ffff:a.b.c.d on a dual-stack socket, as IPv4. */
    static InetAddress plain(InetAddress a) {
        try {
            byte[] b = a.getAddress();
            if (b.length == 16) {
                boolean mapped = (b[10] & 255) == 0xFF && (b[11] & 255) == 0xFF;
                for (int i = 0; i < 10 && mapped; i++) if (b[i] != 0) mapped = false;
                if (mapped) return InetAddress.getByAddress(new byte[]{b[12], b[13], b[14], b[15]});
            }
        } catch (Throwable t) { ModFault.log("ModNetAddress.plain", t); /* as it is */ }
        return a;
    }

    /** This phone's own addresses another phone could reach: Wi-Fi / hotspot IPv4, global IPv6, VPN (100.x). */
    static List<InetSocketAddress> localCandidates(int port) {
        ArrayList<InetSocketAddress> out = new ArrayList<InetSocketAddress>();
        try {
            Enumeration<NetworkInterface> en = NetworkInterface.getNetworkInterfaces();
            while (en != null && en.hasMoreElements()) {
                NetworkInterface ni = en.nextElement();
                try { if (!ni.isUp() || ni.isLoopback()) continue; } catch (Throwable t) { ModFault.log("ModNetAddress.localCandidates", t); continue; }
                Enumeration<InetAddress> ads = ni.getInetAddresses();
                while (ads.hasMoreElements()) {
                    InetAddress a = ads.nextElement();
                    if (a.isLoopbackAddress() || a.isLinkLocalAddress() || a.isMulticastAddress() || a.isAnyLocalAddress()) continue;
                    if (a instanceof Inet6Address) {
                        byte[] b = a.getAddress();
                        if ((b[0] & 0xE0) != 0x20) continue;   // global unicast only (2000::/3)
                        out.add(new InetSocketAddress(InetAddress.getByAddress(b), port));   // no scope id
                    } else if (a instanceof Inet4Address) out.add(new InetSocketAddress(a, port));
                    if (out.size() >= 6) return out;
                }
            }
        } catch (Throwable t) {
            ModFault.log("ModNetAddress.localCandidates.2", t);
            // none
        }
        return out;
    }

    /** "1.2.3.4:5" or "[2001:db8::1]:5". */
    static String show(InetSocketAddress a) {
        InetAddress ip = plain(a.getAddress());
        String h = ip.getHostAddress();
        int pc = h.indexOf('%');
        if (pc >= 0) h = h.substring(0, pc);
        return (ip instanceof Inet6Address ? "[" + h + "]" : h) + ":" + a.getPort();
    }

    /**
     * Parses {@link #show}. Only literal addresses, checked by this code before any library call, so a stranger's string
     * never causes a name lookup. Refused: loopback, "any", broadcast, multicast, link-local, and ports below 1024
     * (so a stranger's list cannot aim this phone's packets at a local service). Null = not a usable address.
     */
    static InetSocketAddress parse(String s) {
        try {
            if (s == null || s.length() > 64) return null;
            int c = s.lastIndexOf(':');
            if (c <= 0 || c == s.length() - 1 || s.length() - c > 6) return null;
            for (int i = c + 1; i < s.length(); i++) if (s.charAt(i) < '0' || s.charAt(i) > '9') return null;
            String h = s.substring(0, c);
            int port = Integer.parseInt(s.substring(c + 1));
            if (port < 1024 || port > 65535) return null;
            byte[] b;
            if (h.startsWith("[") && h.endsWith("]")) b = v6(h.substring(1, h.length() - 1));
            else b = v4(h);
            if (b == null) return null;
            InetAddress a = InetAddress.getByAddress(b);   // from bytes: no lookup
            boolean loop = a.isLoopbackAddress();
            if (loop && !testLoopback) return null;
            if (a.isMulticastAddress() || a.isAnyLocalAddress() || a.isLinkLocalAddress()) return null;
            byte[] r = a.getAddress();   // the address as the library sees it (an IPv4-mapped IPv6 literal is IPv4 here)
            if (r.length == 4 && ((r[0] & 255) == 0 || (r[0] & 255) >= 224 || (r[0] & 255) == 127 && !loop)) return null;
            return new InetSocketAddress(a, port);
        } catch (Throwable t) {
            ModFault.log("ModNetAddress.parse", t);
            return null;
        }
    }

    private static byte[] v4(String h) {
        String[] p = h.split("\\.", -1);
        if (p.length != 4) return null;
        byte[] b = new byte[4];
        for (int i = 0; i < 4; i++) {
            if (p[i].length() < 1 || p[i].length() > 3) return null;
            for (int k = 0; k < p[i].length(); k++) if (p[i].charAt(k) < '0' || p[i].charAt(k) > '9') return null;
            int v = Integer.parseInt(p[i]);
            if (v > 255) return null;
            b[i] = (byte) v;
        }
        return b;
    }

    /** Hex groups and at most one "::"; no dots, no zone. */
    private static byte[] v6(String h) {
        if (h.length() < 2 || h.length() > 39) return null;
        int dd = h.indexOf("::");
        if (dd >= 0 && h.indexOf("::", dd + 1) >= 0) return null;
        String[] head = dd < 0 ? h.split(":", -1) : (dd == 0 ? new String[0] : h.substring(0, dd).split(":", -1));
        String[] tail = dd < 0 || dd + 2 >= h.length() ? new String[0] : h.substring(dd + 2).split(":", -1);
        int n = head.length + tail.length;
        if (dd < 0 ? n != 8 : n > 7) return null;
        byte[] b = new byte[16];
        for (int i = 0; i < n; i++) {
            String g = i < head.length ? head[i] : tail[i - head.length];
            if (g.length() < 1 || g.length() > 4) return null;
            int v = 0;
            for (int k = 0; k < g.length(); k++) {
                int d = Character.digit(g.charAt(k), 16);
                if (d < 0 || g.charAt(k) > 'f') return null;
                v = v * 16 + d;
            }
            int at = i < head.length ? i : 8 - n + i;
            b[at * 2] = (byte) (v >> 8);
            b[at * 2 + 1] = (byte) v;
        }
        return b;
    }
}
