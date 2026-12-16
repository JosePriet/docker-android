package fr.testudo.spacecorsair.mod;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.lang.reflect.Field;
import java.util.List;

/**
 * Audit E7 (owner 2026-11-17): two-player network check on two GitHub machines against the real lobby service, the STUN
 * servers and the relay. JVM only, no emulator, no secrets. It does not prove the path between two home networks.
 *
 * <pre>java ... fr.testudo.spacecorsair.mod.NetCloud host|guest TAG direct|relay</pre>
 * The host lists a public lobby under the version "cloudcheck-TAG" (no real player runs that version); the guest finds it in
 * the list. "relay" = the guest hides its IP (relay only). Prints "NETCLOUD <role> <mode> OK" or "NETCLOUD ... FAIL why".
 */
public class NetCloud {
    static String hex(int n) {
        StringBuilder b = new StringBuilder();
        java.security.SecureRandom r = new java.security.SecureRandom();
        for (int i = 0; i < n; i++) b.append(Integer.toHexString(r.nextInt(16)));
        return b.toString();
    }

    /** The service's own answer to a relay request, for the log (credentials are not printed). */
    static String why(String code, String id, String tok) {
        try {
            ModLobby.Reply r = ModLobby.call("POST", "/turn", "code", code, "id", id, "token", tok);
            String s = r.first + " " + r.status;
            if (!r.ok()) return s;
            s += " host=" + r.get("host") + " port=" + r.get("port");
            // the allocation itself, with its error (ModLobby.relay swallows it)
            java.net.InetAddress ip = null;
            for (java.net.InetAddress x : java.net.InetAddress.getAllByName(r.get("host"))) if (x instanceof java.net.Inet4Address) { ip = x; break; }
            if (ip == null) return s + " no IPv4";
            ModNet.Turn t = new ModNet.Turn(new ModNet.Wire(0), new java.net.InetSocketAddress(ip, Integer.parseInt(r.get("port"))), r.get("user"), r.get("pass"));
            try { t.allocate(); return s + " allocate OK " + ModNet.show(t.relayed); }
            catch (Throwable e) { return s + " allocate " + e.getMessage() + " | raw: " + raw(new java.net.InetSocketAddress(ip, Integer.parseInt(r.get("port"))), r.get("user"), r.get("pass")); }
        }
        catch (Throwable t) { return "error " + t; }
    }

    /** Raw Allocate exchange in three variants: each answer's class, error code and reason phrase (no credentials printed). */
    static String raw(java.net.InetSocketAddress srv, String user, String pass) {
        StringBuilder b = new StringBuilder("user.len=" + (user == null ? -1 : user.length()) + " pass.len=" + (pass == null ? -1 : pass.length()));
        for (int v = 0; v < 3; v++) b.append(" || v").append(v).append(v == 0 ? "(MI)" : v == 1 ? "(MI+FP)" : "(LIFETIME+MI+FP)").append(rawOnce(srv, user, pass, v));
        return b.toString();
    }

    static byte[] withFp(byte[] m) {
        byte[] out = new byte[m.length + 8];
        System.arraycopy(m, 0, out, 0, m.length);
        int len = out.length - 20;
        out[2] = (byte) (len >> 8); out[3] = (byte) len;
        java.util.zip.CRC32 c = new java.util.zip.CRC32();
        c.update(out, 0, m.length);
        long f = c.getValue() ^ 0x5354554eL;
        out[m.length] = (byte) 0x80; out[m.length + 1] = 0x28; out[m.length + 2] = 0; out[m.length + 3] = 4;
        out[m.length + 4] = (byte) (f >> 24); out[m.length + 5] = (byte) (f >> 16); out[m.length + 6] = (byte) (f >> 8); out[m.length + 7] = (byte) f;
        return out;
    }

    static String rawOnce(java.net.InetSocketAddress srv, String user, String pass, int variant) {
        StringBuilder b = new StringBuilder();
        try (java.net.DatagramSocket ds = new java.net.DatagramSocket()) {
            ds.setSoTimeout(3000);
            String realm = null, nonce = null;
            for (int round = 0; round < 2; round++) {
                java.util.ArrayList<byte[]> at = new java.util.ArrayList<byte[]>();
                at.add(ModNet.attr(0x0019, new byte[]{17, 0, 0, 0}));
                if (variant == 2) at.add(ModNet.attr(0x000D, new byte[]{0, 0, 2, 88}));
                byte[] m;
                if (realm != null) {
                    at.add(ModNet.attr(0x0006, user.getBytes("UTF-8")));
                    at.add(ModNet.attr(0x0014, realm.getBytes("UTF-8")));
                    at.add(ModNet.attr(0x0015, nonce.getBytes("UTF-8")));
                    byte[] key = java.security.MessageDigest.getInstance("MD5").digest((user + ":" + realm + ":" + pass).getBytes("UTF-8"));
                    m = ModNet.withIntegrity(ModNet.stunMsg(0x0003, ModNet.txid(), at.toArray(new byte[0][])), key);
                } else m = ModNet.stunMsg(0x0003, ModNet.txid(), at.toArray(new byte[0][]));
                if (variant >= 1) m = withFp(m);
                ds.send(new java.net.DatagramPacket(m, m.length, srv));
                byte[] buf = new byte[2048];
                java.net.DatagramPacket p = new java.net.DatagramPacket(buf, buf.length);
                ds.receive(p);
                java.util.HashMap<Integer, byte[]> a = ModNet.attrs(buf, p.getLength());
                int rt = ((buf[0] & 255) << 8) | (buf[1] & 255);
                byte[] ec = a.get(0x0009);
                b.append(" r").append(round).append(" type=0x").append(Integer.toHexString(rt));
                if (ec != null && ec.length >= 4) b.append(" err=").append((ec[2] & 7) * 100 + (ec[3] & 255)).append(" '").append(new String(ec, 4, ec.length - 4, "UTF-8").trim()).append("'");
                if (a.get(0x0014) != null) realm = new String(a.get(0x0014), "UTF-8");
                if (a.get(0x0015) != null) nonce = new String(a.get(0x0015), "UTF-8");
                if (realm == null || nonce == null || (rt & 0x0110) == 0x0100) break;
            }
        } catch (Throwable t) { b.append(" error ").append(t); }
        return b.toString();
    }

    static void set(Class<?> c, String f, Object v) throws Exception { Field x = c.getDeclaredField(f); x.setAccessible(true); x.set(null, v); }

    static void out(String role, String mode, String what) { System.out.println("NETCLOUD " + role + " " + mode + " " + what); }

    /** Fix list 1B: our relay client against a relay we run ourselves (coturn on the runner, test credential).
     *  Allocate, permission, channel, one packet out through the relay and one back. Prints SELFTURN OK or the failing step. */
    static void selfTurn(String host, int port, String user, String pass) throws Exception {
        final ModNet.Wire w = new ModNet.Wire(0);
        final java.util.concurrent.atomic.AtomicInteger back = new java.util.concurrent.atomic.AtomicInteger();
        w.handler = new ModNet.PeerHandler() {
            public boolean onPeer(java.net.InetSocketAddress from, byte[] b, int n, boolean viaTurn) { if (viaTurn) back.incrementAndGet(); return true; }
        };
        java.net.DatagramSocket peer = new java.net.DatagramSocket(0, java.net.InetAddress.getByName("127.0.0.1"));
        peer.setSoTimeout(4000);
        java.net.InetSocketAddress pa = new java.net.InetSocketAddress("127.0.0.1", peer.getLocalPort());
        ModNet.Turn t = new ModNet.Turn(w, new java.net.InetSocketAddress(java.net.InetAddress.getByName(host), port), user, pass);
        String step = "allocate";
        try {
            t.allocate();
            System.out.println("SELFTURN allocate OK " + ModNet.show(t.relayed));
            step = "permission"; t.permit(pa.getAddress()); System.out.println("SELFTURN permission OK");
            step = "channel"; t.bind(pa); System.out.println("SELFTURN channel OK");
            step = "send out";
            byte[] d = new byte[] {(byte) ModNet.MAGIC, 1, 2, 3};
            t.send(pa, d, d.length);
            byte[] buf = new byte[64];
            java.net.DatagramPacket pk = new java.net.DatagramPacket(buf, buf.length);
            peer.receive(pk);
            System.out.println("SELFTURN out OK " + pk.getLength() + " bytes from " + pk.getSocketAddress());
            step = "send back";
            peer.send(new java.net.DatagramPacket(d, d.length, t.relayed));
            for (int i = 0; i < 40 && back.get() == 0; i++) Thread.sleep(100);
            if (back.get() == 0) throw new java.io.IOException("nothing came back through the relay");
            System.out.println("SELFTURN OK (our relay client works end to end)");
        } catch (Throwable e) {
            System.out.println("SELFTURN FAIL at " + step + ": " + e.getMessage() + " | raw: " + raw(new java.net.InetSocketAddress(java.net.InetAddress.getByName(host), port), user, pass));
            System.exit(1);
        }
        System.exit(0);
    }

    static String mapping(int a, int b) {
        if (a <= 0 || b <= 0) return "unknown";
        return a == b ? "endpoint-independent" : "per-destination";
    }

    // Use the actual direct socket and the game's two STUN servers. Local
    // addresses and predicted ports make candidate counts ambiguous.
    static int mappedPort(ModNet.Wire w, String[] server) {
        java.net.InetSocketAddress address = ModNet.stun(w, server[0], Integer.parseInt(server[1]), 1500);
        return address == null ? 0 : address.getPort();
    }

    public static void main(String[] a) throws Exception {
        if (a[0].equals("selfturn")) { selfTurn(a[1], Integer.parseInt(a[2]), a[3], a[4]); return; }
        final String role = a[0], tag = a[1], mode = a[2];
        final String ver = "cloudcheck-" + tag + "-" + mode;
        final String id = hex(32);
        set(ModSaveSig.class, "install", id);
        set(ModLan.class, "verCache", ver);
        long end = System.currentTimeMillis() + 240000;
        ModNet.Wire w = new ModNet.Wire(0);
        if (mode.equals("direct"))
            out(role, mode, "NAT " + mapping(mappedPort(w, ModLobby.STUN[0]), mappedPort(w, ModLobby.STUN[1])));
        if (role.equals("host")) {
            String cands = ModLobby.candidates(w);
            out(role, mode, "candidates " + cands.split(",").length);
            ModLobby.Reply r = ModLobby.call("POST", "/lobby", "nick", "Cloud", "ctry", "USA", "id", id, "ver", ver, "pub", "1", "clean", "1", "pvp", "0",
                "sector", "check", "level", "1", "cands", cands, "hide", "0");
            if (!r.ok()) { out(role, mode, "FAIL create " + r.first + " " + r.status); System.exit(1); }
            String code = r.get("code"), tok = r.get("token");
            out(role, mode, "lobby open");
            ModNet.Turn turn = mode.equals("relay") ? ModLobby.relay(w, code, tok) : null;
            if (mode.equals("relay")) out(role, mode, turn != null ? "relay allocated" : "relay refused (service: " + why(code, id, tok) + ")");
            while (System.currentTimeMillis() < end) {
                ModLobby.Reply b = ModLobby.call("POST", "/lobby/" + code + "/beat", "token", tok, "full", "0", "cands", cands, "hide", "0",
                    "relay", turn != null && turn.relayed != null ? ModNet.show(turn.relayed) : "");
                for (String[] row : b.rows) {
                    if (row.length < 8 || !"join".equals(row[0]) || (row[6].length() == 0 && row[7].length() == 0)) continue;
                    ModNet.Link l = new ModNet.Link(w, Integer.parseInt(row[2]));
                    boolean ok = l.connect(ModLobby.addrs(row[6]), ModNet.parse(row[7]), false, 6000, 40000);
                    if (!ok) { out(role, mode, "FAIL no path"); ModLobby.call("POST", "/lobby/" + code + "/close", "token", tok); System.exit(1); }
                    l.setSoTimeout(15000);
                    DataOutputStream o = new DataOutputStream(l.getOutputStream());
                    o.writeUTF("hello from host"); o.flush();
                    String back = new DataInputStream(l.getInputStream()).readUTF();
                    out(role, mode, back.equals("hello from guest") ? "OK relayed=" + l.relayed() : "FAIL wrong reply");
                    ModLobby.call("POST", "/lobby/" + code + "/close", "token", tok);
                    l.close();
                    System.exit(back.equals("hello from guest") ? 0 : 1);
                }
                Thread.sleep(2000);
            }
            ModLobby.call("POST", "/lobby/" + code + "/close", "token", tok);
            out(role, mode, "FAIL nobody joined");
            System.exit(1);
        }
        // guest
        boolean hide = mode.equals("relay");
        String code = "";
        while (code.length() == 0 && System.currentTimeMillis() < end) {
            List<String[]> rows = null;
            ModLobby.Reply lr = ModLobby.call("GET", "/lobbies", "ver", ver);
            for (String[] row : lr.rows) if (row.length >= 2 && row[0].length() == 4) code = row[0];
            if (code.length() == 0) Thread.sleep(3000);
        }
        if (code.length() == 0) { out(role, mode, "FAIL no lobby listed"); System.exit(1); }
        String cands = hide ? "" : ModLobby.candidates(w);
        int sid = new java.security.SecureRandom().nextInt();
        String[] base = {"nick", "Cloud2", "ctry", "USA", "id", id, "ver", ver, "clean", "1", "cands", cands, "hide", hide ? "1" : "0", "sid", "" + sid};
        if (hide) {
            ModNet.Turn t = ModLobby.relay(w, code, "");
            if (t == null) {   // the relay is asked for after a join is waiting
                ModLobby.call("POST", "/lobby/" + code + "/join", base);
                t = ModLobby.relay(w, code, "");
            }
            if (t == null || t.relayed == null) { out(role, mode, "FAIL relay refused (service: " + why(code, id, "") + ")"); System.exit(1); }
            base = new String[] {"nick", "Cloud2", "ctry", "USA", "id", id, "ver", ver, "clean", "1", "cands", "", "hide", "1", "sid", "" + sid, "relay", ModNet.show(t.relayed)};
            out(role, mode, "relay allocated");
        }
        ModLobby.Reply r = ModLobby.call("POST", "/lobby/" + code + "/join", base);
        for (int i = 0; i < 10 && r.ok() && r.get("cands").length() == 0 && r.get("relay").length() == 0; i++) { Thread.sleep(3000); r = ModLobby.call("POST", "/lobby/" + code + "/join", base); }
        if (!r.ok()) { out(role, mode, "FAIL join " + r.first + " " + r.status); System.exit(1); }
        ModNet.Link l = new ModNet.Link(w, sid);
        final String[] fb = base; final String fc = code;
        Thread again = new Thread() { public void run() { try { for (int i = 0; i < 12; i++) { Thread.sleep(5000); ModLobby.call("POST", "/lobby/" + fc + "/join", fb); } } catch (Throwable t) { /* stop */ } } };
        again.setDaemon(true);
        again.start();
        boolean ok = l.connect(ModLobby.addrs(r.get("cands")), ModNet.parse(r.get("relay")), hide, 6000, 40000);
        if (!ok) { out(role, mode, "FAIL no path"); System.exit(1); }
        l.setSoTimeout(15000);
        String got = new DataInputStream(l.getInputStream()).readUTF();
        DataOutputStream o = new DataOutputStream(l.getOutputStream());
        o.writeUTF("hello from guest"); o.flush();
        Thread.sleep(1500);
        out(role, mode, got.equals("hello from host") ? "OK relayed=" + l.relayed() : "FAIL wrong greeting");
        l.close();
        System.exit(got.equals("hello from host") ? 0 : 1);
    }
}
