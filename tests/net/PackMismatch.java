package fr.testudo.spacecorsair.mod;

/** Regression for a changed earlier pack hidden by matching newer entries. */
public final class PackMismatch {
    static void expect(String host, String mine, String text) {
        String actual = ModLan.filesText(host, mine);
        if (!actual.contains(text)) throw new AssertionError(actual);
    }

    public static void main(String[] args) {
        expect("x:01,b:02,c:03", "y:01,b:02,c:03", "Host: x. You: y.");
        expect("x:01,b:02", "x:99,b:02", "both show x");
        expect("x:01,b:02", "b:02", "Host: x. You: b.");
        expect("a:01", "a:01", "APK files differ");
        expect("a:01,b:02", "a:01", "Host: b. You: a.");
        expect("a:01", "", "Host: a. You: built-in.");
        System.out.println("PACK MISMATCH OK");
    }
}
