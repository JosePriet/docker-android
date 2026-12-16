package fr.testudo.spacecorsair.mod;

public final class MappingTest {
    public static void main(String[] args) {
        if (!"endpoint-independent".equals(NetCloud.mapping(5000, 5000))
                || !"per-destination".equals(NetCloud.mapping(5000, 5001))
                || !"unknown".equals(NetCloud.mapping(0, 5001))
                || !"unknown".equals(NetCloud.mapping(0, 0))) throw new AssertionError();
        System.out.println("MAPPING OK");
    }
}
