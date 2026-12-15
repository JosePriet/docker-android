import com.android.apksig.ApkSigner;
import java.io.*;
import java.nio.file.*;
import java.security.*;
import java.security.cert.X509Certificate;
import java.util.*;

public final class Sign {
    public static void main(String[] args) throws Exception {
        if (args.length != 7) throw new IllegalArgumentException(
            "UNSIGNED SIGNED KEYSTORE PIN VERSION BUILD SOURCE_SHA");
        File out = new File(args[1]);
        Path record = Paths.get(args[1] + ".build");
        if (out.exists() || Files.exists(record)) throw new IOException("sign into a fresh directory");
        KeyStore ks = KeyStore.getInstance("PKCS12");
        char[] password = "android".toCharArray();
        try (InputStream in = new FileInputStream(args[2])) { ks.load(in, password); }
        String alias = ks.aliases().nextElement();
        PrivateKey key = (PrivateKey) ks.getKey(alias, password);
        X509Certificate cert = (X509Certificate) ks.getCertificate(alias);
        ApkSigner.SignerConfig sc = new ApkSigner.SignerConfig.Builder(
            "CERT", key, Collections.singletonList(cert)).build();
        boolean ok = false;
        try {
            new ApkSigner.Builder(Collections.singletonList(sc))
                .setInputApk(new File(args[0])).setOutputApk(out)
                .setV1SigningEnabled(true).setV2SigningEnabled(true).build().sign();
            Properties result = VerifyApk.inspect(out, Paths.get(args[3]), args[4],
                !System.getenv().getOrDefault("DEV_KEY_FILE", "").isEmpty());
            if (Integer.parseInt(result.getProperty("version_code")) != 1000 + Integer.parseInt(args[5]))
                throw new IOException("wrong build number");
            if (!args[6].matches("[0-9a-f]{40}")) throw new IOException("invalid source SHA");
            result.setProperty("source_sha", args[6]);
            try (OutputStream stream = Files.newOutputStream(record, StandardOpenOption.CREATE_NEW)) {
                result.store(stream, "Space Corsair build");
            }
            System.out.println("verified=true v1=true v2=true signer=" + result.getProperty("signer_sha256"));
            ok = true;
        } finally {
            if (!ok) {
                Files.deleteIfExists(out.toPath());
                Files.deleteIfExists(record);
            }
        }
    }
}
