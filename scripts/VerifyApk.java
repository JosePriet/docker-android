import com.android.apksig.ApkVerifier;
import com.android.apksig.apk.ApkUtils;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import java.io.*;
import java.nio.ByteBuffer;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.zip.*;

/** Shared by signing, staging and release CI. Only signing creates records. */
public final class VerifyApk {
    private static void require(boolean ok, String message) throws IOException {
        if (!ok) throw new IOException(message);
    }

    private static String sha256(InputStream input) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        try (InputStream in = input) {
            byte[] buf = new byte[65536];
            for (int n; (n = in.read(buf)) != -1; ) digest.update(buf, 0, n);
        }
        StringBuilder hex = new StringBuilder();
        for (byte b : digest.digest()) hex.append(String.format(Locale.ROOT, "%02x", b & 255));
        return hex.toString();
    }

    private static String signer(File apk, Path pin) throws Exception {
        String expected = new String(Files.readAllBytes(pin), "US-ASCII").trim();
        require(expected.matches("[0-9a-f]{64}"), "invalid release certificate pin");
        ApkVerifier.Result result = new ApkVerifier.Builder(apk).build().verify();
        require(result.isVerified() && result.isVerifiedUsingV1Scheme()
                && result.isVerifiedUsingV2Scheme(), "APK verification failed " + result.getErrors());
        require(result.getSignerCertificates().size() == 1, "expected exactly one APK signer");
        String actual = sha256(new ByteArrayInputStream(result.getSignerCertificates().get(0).getEncoded()));
        require(expected.equals(actual), "unexpected APK signer certificate");
        return actual;
    }

    private static int manifest(ZipFile zip, String version) throws Exception {
        ZipEntry entry = zip.getEntry("AndroidManifest.xml");
        require(entry != null && entry.getSize() > 0 && entry.getSize() <= 4194304, "invalid manifest");
        byte[] data = new byte[(int) entry.getSize()];
        try (DataInputStream in = new DataInputStream(zip.getInputStream(entry))) {
            in.readFully(data);
        }
        require("fr.testudo.spacecorsair".equals(ApkUtils.getPackageNameFromBinaryAndroidManifest(
                ByteBuffer.wrap(data))), "unexpected package");
        require(!ApkUtils.getDebuggableFromBinaryAndroidManifest(ByteBuffer.wrap(data)), "debuggable APK");
        AndroidBinXmlParser xml = new AndroidBinXmlParser(ByteBuffer.wrap(data));
        String name = null;
        while (xml.next() != AndroidBinXmlParser.EVENT_END_DOCUMENT) {
            if (xml.getEventType() != AndroidBinXmlParser.EVENT_START_ELEMENT) continue;
            for (int i = 0; i < xml.getAttributeCount(); i++) {
                if ("manifest".equals(xml.getName()) && xml.getAttributeNameResourceId(i) == 0x0101021c)
                    name = xml.getAttributeStringValue(i);
                if ("application".equals(xml.getName()) && "testOnly".equals(xml.getAttributeName(i)))
                    require(!xml.getAttributeBooleanValue(i), "test-only APK");
            }
        }
        require(("mod " + version + " (base 1.5.1)").equals(name), "version mismatch: " + name);
        int code = ApkUtils.getVersionCodeFromBinaryAndroidManifest(ByteBuffer.wrap(data));
        require(code > 1000, "invalid versionCode");
        return code;
    }

    private static void checkAssets(ZipFile zip) throws IOException {
        Set<String> names = new HashSet<>();
        for (Enumeration<? extends ZipEntry> entries = zip.entries(); entries.hasMoreElements(); ) {
            String path = entries.nextElement().getName();
            require(names.add(path), "duplicate APK entry " + path);
            String n = path.toLowerCase(Locale.ROOT).replace('\\', '/');
            if (!n.startsWith("assets/")) continue;
            require(n.matches("assets/(lang/es[.]json|modart/[a-z0-9_.-]+[.](webp|png)|modsfx/[a-z0-9_.-]+[.]ogg"
                    + "|licences/[^/]+[.]txt|fonts/[^/]+[.]ttf|templates/share[.]tpl)"),
                    "unexpected or private/test asset " + path);
            // Public v47 contains these dev-named sprites and sound.
            if (n.matches("assets/(modart/(dev_prototype|hw_missile_dev_prototype|hw_turret_dev_prototype|missile_dev|turret_dev)\\.webp|modsfx/titan_dev\\.ogg)")) continue;
            require(!n.matches(".*[/._-](dev|test|tests|testonly|private|debug|staging|emulator)([/._-].*|$)")
                    && !n.matches(".*\\.(key|p12|jks|pem|keystore)$"), "private/test asset " + path);
        }
    }

    static Properties inspect(File apk, Path pin, String version, boolean allowPrivate) throws Exception {
        require(version.matches("v[0-9][A-Za-z0-9._-]{0,63}"), "invalid version label");
        require(apk.isFile() && apk.length() > 0 && apk.length() < 90_000_000L,
                "APK must be under 90000000 bytes");
        Properties record = new Properties();
        record.setProperty("signer_sha256", signer(apk, pin));
        record.setProperty("verified", "true");
        record.setProperty("version", version);
        record.setProperty("size", Long.toString(apk.length()));
        record.setProperty("apk_sha256", sha256(new FileInputStream(apk)));
        try (ZipFile zip = new ZipFile(apk)) {
            if (!allowPrivate) checkAssets(zip);
            record.setProperty("version_code", Integer.toString(manifest(zip, version)));
            record.setProperty("dex_sha256", sha256(zip.getInputStream(zip.getEntry("classes.dex"))));
        }
        return record;
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 4) throw new IllegalArgumentException("APK RECORD PIN VERSION");
        Properties expected = new Properties();
        try (InputStream in = Files.newInputStream(Paths.get(args[1]))) { expected.load(in); }
        require(expected.getProperty("source_sha", "").matches("[0-9a-f]{40}"), "missing source SHA");
        Properties actual = inspect(new File(args[0]), Paths.get(args[2]), args[3], false);
        for (String k : actual.stringPropertyNames())
            require(actual.getProperty(k).equals(expected.getProperty(k)), "build record mismatch: " + k);
        // Both staging and release CI supply the original record path, even
        // when the candidate is copied or renamed for publication.
        Path evidence = Paths.get(args[1] + ".approval");
        require(Files.isRegularFile(evidence), "missing release approval");
        Properties approval = new Properties();
        try (InputStream in = Files.newInputStream(evidence)) { approval.load(in); }
        for (String k : new String[]{"apk_sha256", "source_sha", "version", "version_code"})
            require(expected.getProperty(k).equals(approval.getProperty(k)), "approval mismatch: " + k);
        for (String k : new String[]{"emulator", "cross_review", "directive_audit", "owner"})
            require(approval.getProperty(k, "").matches("PASS [^\\s].*"), "missing approval evidence: " + k);
        System.out.println("VERIFIED " + args[3] + " " + actual.getProperty("apk_sha256"));
    }
}
