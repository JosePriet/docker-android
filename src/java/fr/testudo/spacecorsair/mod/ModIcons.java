package fr.testudo.spacecorsair.mod;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.widget.ImageView;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.loot.stuff.GearSpec;
import fr.testudo.spacecorsair.business.loot.stuff.laser.LaserSpec;

/** v22 item icons (ChatGPT badges) for the weapon families and the faction secret weapons, at every getDrawableId() site (hooks17). */
public final class ModIcons {
    private ModIcons() {}

    private static SpaceObjectType last;

    /** Replaces SpaceObjectType.getDrawableId(): remembers the item for the apply call that follows. */
    public static int id(SpaceObjectType t) {
        last = t;
        return t.getDrawableId();
    }

    public static void applyBackground(ImageView iv) {
        Bitmap b = icon(iv);
        if (b != null) iv.setBackgroundDrawable(new BitmapDrawable(iv.getResources(), b));
    }

    public static void applyImage(ImageView iv) {
        Bitmap b = icon(iv);
        if (b != null) iv.setImageBitmap(b);
    }

    private static final Bitmap[] GOLD = new Bitmap[ModWeapons.COUNT];

    /** A family icon with a gold border (owner 2026-12-31: the new legendary guns). */
    private static Bitmap gold(int f, Bitmap b) {
        if (b == null || GOLD[f] != null) return b == null ? null : GOLD[f];
        Bitmap o = b.copy(Bitmap.Config.ARGB_8888, true);
        float w = o.getWidth() * 0.035f;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(w);
        p.setColor(0xFFFFC83C);
        new Canvas(o).drawRoundRect(new RectF(w, w, o.getWidth() - w, o.getHeight() - w), w * 2, w * 2, p);
        GOLD[f] = o;
        return o;
    }

    private static Bitmap icon(ImageView iv) {
        try {
            SpaceObjectType t = last;
            last = null;
            if (t == null || iv == null) return null;
            GearSpec g = t.getGearSpec();
            if (!(g instanceof LaserSpec)) return null;
            if (ModLance.isLance((LaserSpec) g)) return ModComms.asset(iv.getContext(), "icon_phoenix_lance", 256);   // v89: GPT icon
            int f = ModWeapons.family((LaserSpec) g);
            if (f < 0) return null;
            Bitmap b = ModComms.asset(iv.getContext(), ModWeapons.ICONS[f]);
            return ModWeapons.extraRange((LaserSpec) g) > 1.0f ? gold(f, b) : b;   // Vanguard and Paragon
        } catch (Throwable e) {
            return null;
        }
    }
}
