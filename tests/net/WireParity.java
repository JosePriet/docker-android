package fr.testudo.spacecorsair.mod;

import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.security.MessageDigest;
import java.util.Random;

/** Run with the parent and candidate on the same JVM. Compare stdout byte for byte. */
public final class WireParity {
    public static void main(String[] args) throws Exception {
        Random rng = new Random(49);
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        for (int size : new int[]{0, 1, 255, 256, 257, 4096, 65536, ModLan.MAX_MSG}) {
            byte[] payload = new byte[size];
            for (int type : new int[]{2, 3, 10, 11}) {
                digest.update(ModLan.packedForTest(type, new byte[size]));
                rng.nextBytes(payload);
                digest.update(ModLan.packedForTest(type, payload));
            }
        }
        byte[] tx = new byte[12], key = new byte[16];
        for (int i = 0; i < 128; i++) {
            rng.nextBytes(tx);
            rng.nextBytes(key);
            byte[] address = new byte[i % 2 == 0 ? 4 : 16];
            rng.nextBytes(address);
            InetSocketAddress peer = new InetSocketAddress(InetAddress.getByAddress(address), 1024 + i);
            byte[] xor = ModNet.xorAddr(peer, tx);
            if (!peer.equals(ModNet.addrOf(xor, tx, true))) throw new AssertionError(i);
            byte[] request = ModNet.stunMsg(8, tx, ModNet.attr(0x12, xor), ModNet.attr(6, new byte[i % 7]));
            digest.update(ModNet.withIntegrity(request, key));
        }
        System.out.println(ModNet.hex(digest.digest(), 0, 32));
    }
}
