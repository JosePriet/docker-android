package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.ennemis.BasicEnnemyShip;
import fr.testudo.spacecorsair.business.loot.LootElement;
import fr.testudo.spacecorsair.engine.Vector2;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.lang.reflect.Field;
import java.util.Collections;
import java.util.List;

/** Run in a fresh JVM against either session implementation. WireParity omits MSG_KILL. */
public final class LootParity {
    private static <T> T fixture(Class<T> type) throws Exception {
        Field field = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        field.setAccessible(true);
        return type.cast(((sun.misc.Unsafe) field.get(null)).allocateInstance(type));
    }

    private static BasicEnnemyShip ship() throws Exception {
        BasicEnnemyShip e = fixture(BasicEnnemyShip.class);
        e.position = new Vector2();
        e.position.set(-17.5f, 24.25f);
        e.level = 9;
        e.elite = true;
        return e;
    }

    public static void main(String[] args) throws Exception {
        Field queue = ModLan.class.getDeclaredField("reliable");
        queue.setAccessible(true);
        List<?> frames = (List<?>) queue.get(null);
        BasicEnnemyShip e = ship();
        ModLan.role = ModLan.HOST;
        ModLan.killed(e); // disconnected
        ModLan.connected = true;
        ModLan.killed(e); // different sector
        ModLan.proxy = ship();
        ModLan.killed(ModLan.proxy);
        ModLan.pvp = true;
        ModLan.killed(e);
        ModLan.pvp = false;
        ModLan.role = ModLan.GUEST;
        ModLan.killed(e);
        if (!frames.isEmpty() || ModLan.killsOut != 0) throw new AssertionError("ineligible kill");
        ModLan.role = ModLan.HOST;
        ModLan.killed(e);
        if (frames.size() != 1 || ModLan.killsOut != 1) throw new AssertionError("expected one kill");
        DataInputStream in = new DataInputStream(new ByteArrayInputStream((byte[]) frames.get(0)));
        if (in.readUnsignedByte() != 8 || in.readInt() != in.available()
                || !in.readUTF().equals(e.getClass().getName()) || in.readInt() != 9 || !in.readBoolean()
                || in.readFloat() != -17.5f || in.readFloat() != 24.25f || in.available() != 0)
            throw new AssertionError("changed MSG_KILL");
        ModLan.role = ModLan.GUEST;
        LootElement local = fixture(LootElement.class);
        LootElement other = fixture(LootElement.class);
        ModLan.solo = true;
        ModLan.added(Collections.singletonList(other));
        ModLan.solo = false;
        if (ModLan.guestDraw(local) || ModLan.guestDraw(other) || ModLan.lootMine != 0)
            throw new AssertionError("unexpected guest pickup");
        ModLan.added(Collections.singletonList(local));
        if (!ModLan.guestDraw(local) || ModLan.guestDraw(other) || ModLan.lootMine != 1)
            throw new AssertionError("guest pickup ownership");
        System.out.println("LOOT PARITY OK");
    }
}
