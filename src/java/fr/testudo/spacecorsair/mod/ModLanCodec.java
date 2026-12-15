package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.engine.Vector2;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import static fr.testudo.spacecorsair.mod.ModLan.*;

/** LAN frame compression, record validation and primitive field encoding. */
final class ModLanCodec {
    private ModLanCodec() {}

    private static final java.util.zip.Deflater zOut = new java.util.zip.Deflater(1);
    private static byte[] zBuf = new byte[65536];

    /** Sender thread of frames (one at a time): [MSG_Z][len][type][raw length][deflated body], or the plain message when that is smaller. */
    static byte[] packed(int type, byte[] raw) {
        rawOut += raw.length + 5;
        if (raw.length >= 256) {
            synchronized (zOut) {
                zOut.reset();
                zOut.setInput(raw);
                zOut.finish();
                if (zBuf.length < raw.length) zBuf = new byte[raw.length + 1024];
                int n = zOut.deflate(zBuf, 0, raw.length - 16);   // only worth it when smaller
                if (zOut.finished()) {
                    byte[] m = new byte[10 + n];
                    int len = 5 + n;
                    m[0] = (byte) MSG_Z;
                    m[1] = (byte) (len >>> 24); m[2] = (byte) (len >>> 16); m[3] = (byte) (len >>> 8); m[4] = (byte) len;
                    m[5] = (byte) type;
                    m[6] = (byte) (raw.length >>> 24); m[7] = (byte) (raw.length >>> 16); m[8] = (byte) (raw.length >>> 8); m[9] = (byte) raw.length;
                    System.arraycopy(zBuf, 0, m, 10, n);
                    return m;
                }
            }
        }
        byte[] m = new byte[5 + raw.length];
        m[0] = (byte) type;
        m[1] = (byte) (raw.length >>> 24); m[2] = (byte) (raw.length >>> 16); m[3] = (byte) (raw.length >>> 8); m[4] = (byte) raw.length;
        System.arraycopy(raw, 0, m, 5, raw.length);
        return m;
    }

    /** Reader thread: the message inside a MSG_Z body. The stated size is bounded before anything is allocated. */
    static void unpack(byte[] b) throws IOException {
        if (b.length < 5) throw new IOException("short packed message");
        int type = b[0] & 255;
        int n = ((b[1] & 255) << 24) | ((b[2] & 255) << 16) | ((b[3] & 255) << 8) | (b[4] & 255);
        if ((type != MSG_FRAME && type != MSG_STATE && type != MSG_LFRAME && type != MSG_LSTATE) || n < 0 || n > MAX_MSG) throw new IOException("bad packed message");
        byte[] raw = new byte[n];
        java.util.zip.Inflater z = new java.util.zip.Inflater();
        try {
            z.setInput(b, 5, b.length - 5);
            int got = z.inflate(raw);
            if (got != n || !z.finished()) throw new IOException("bad packed size");
        } catch (java.util.zip.DataFormatException e) {
            throw new IOException("bad packed data");
        } finally {
            z.end();
        }
        receive(type, raw);
    }

    static byte[] frameBytes(int type, ByteArrayOutputStream body) {
        int n = body.size();
        byte[] m = new byte[5 + n];
        m[0] = (byte) type;
        m[1] = (byte) (n >>> 24); m[2] = (byte) (n >>> 16); m[3] = (byte) (n >>> 8); m[4] = (byte) n;
        System.arraycopy(body.toByteArray(), 0, m, 5, n);
        return m;
    }

    static float fin(float v) throws IOException {
        if (Float.isNaN(v) || Float.isInfinite(v)) throw new IOException("not a number");
        return v;
    }

    /** A texture key this game can resolve: R<stock drawable id>, or L/M<mod art name>. */
    static boolean defOk(String k) {
        if (k == null || k.length() < 2 || k.length() > 96) return false;
        char c = k.charAt(0);
        if (c == 'R') {
            try {
                int id = Integer.parseInt(k.substring(1));
                return (id >>> 16) == 0x7f02 || (id >>> 16) == 0x7f03;   // drawable / raw packages of the stock APK
            } catch (NumberFormatException e) {
                ModFault.log("ModLanCodec.defOk", e);
                return false;
            }
        }
        if (c != 'L' && c != 'M') return false;
        for (int i = 1; i < k.length(); i++) {
            char ch = k.charAt(i);
            if (!(ch >= 'a' && ch <= 'z' || ch >= 'A' && ch <= 'Z' || ch >= '0' && ch <= '9' || ch == '_' || ch == '-' || ch == '.' || ch == '/')) return false;
        }
        return k.indexOf("..") < 0;
    }

    static Rec[] readRecs(DataInputStream in, int n) throws IOException {
        Rec[] out = new Rec[n];
        for (int i = 0; i < n; i++) {
            Rec r = new Rec();
            r.kind = in.readUnsignedByte();
            if (r.kind == R_SPRITE || r.kind == R_FX) {
                r.id = in.readUnsignedShort();
                r.x = fin(in.readFloat()); r.y = fin(in.readFloat()); r.spin = fin(in.readFloat());
                r.a = in.readUnsignedByte() / 255.0f; r.r = in.readUnsignedByte() / 255.0f; r.g = in.readUnsignedByte() / 255.0f; r.b = in.readUnsignedByte() / 255.0f;
                r.flags = in.readUnsignedByte();
                r.w = Math.max(-20000f, Math.min(20000f, fin(in.readFloat()))); r.h = Math.max(-20000f, Math.min(20000f, fin(in.readFloat())));
                if (r.kind == R_FX) {
                    r.u0 = fin(in.readFloat()); r.v0 = fin(in.readFloat()); r.u1 = fin(in.readFloat()); r.v1 = fin(in.readFloat());
                    if ((r.flags & 16) != 0) { r.e0 = fin(in.readFloat()); r.e1 = fin(in.readFloat()); }
                } else {
                    r.u0 = 0; r.v0 = 0; r.u1 = 1; r.v1 = 1;
                }
            } else if (r.kind == R_TEXT) {
                r.x = fin(in.readFloat()); r.y = fin(in.readFloat());
                r.a = in.readUnsignedByte() / 255.0f; r.r = in.readUnsignedByte() / 255.0f; r.g = in.readUnsignedByte() / 255.0f; r.b = in.readUnsignedByte() / 255.0f;
                r.flags = in.readUnsignedByte();
                r.tsize = in.readUnsignedByte();
                r.text = ModLang.fromWire(clean(in.readUTF(), 200));   // v45: printable, bounded; audit C8: guest translates
            } else if (r.kind == R_POINT) {
                r.x = fin(in.readFloat()); r.y = fin(in.readFloat());
                r.a = in.readUnsignedByte() / 255.0f; r.r = in.readUnsignedByte() / 255.0f; r.g = in.readUnsignedByte() / 255.0f; r.b = in.readUnsignedByte() / 255.0f;
                r.psize = Math.max(0f, Math.min(512f, fin(in.readFloat())));
            } else if (r.kind == R_BAR) {
                r.x = fin(in.readFloat()); r.y = fin(in.readFloat());
                r.u0 = fin(in.readFloat()); r.v0 = fin(in.readFloat());
                r.w = Math.max(1f, Math.min(512f, fin(in.readFloat()))); r.h = Math.max(1f, Math.min(512f, fin(in.readFloat()))); r.psize = fin(in.readFloat());
                r.a = in.readUnsignedByte() / 255.0f; r.r = in.readUnsignedByte() / 255.0f; r.g = in.readUnsignedByte() / 255.0f; r.b = in.readUnsignedByte() / 255.0f;
                r.xa = in.readUnsignedByte() / 255.0f; r.xr = in.readUnsignedByte() / 255.0f; r.xg = in.readUnsignedByte() / 255.0f; r.xb = in.readUnsignedByte() / 255.0f;
            } else {
                throw new IOException("bad record " + r.kind);
            }
            out[i] = r;
        }
        return out;
    }

    static void writeField(DataOutputStream o, Field f, Object p) throws Exception {
        Class<?> t = f.getType();
        if (t == float.class) o.writeFloat(f.getFloat(p));
        else if (t == int.class) o.writeInt(f.getInt(p));
        else if (t == long.class) o.writeLong(f.getLong(p));
        else if (t == boolean.class) o.writeBoolean(f.getBoolean(p));
        else if (t == double.class) o.writeDouble(f.getDouble(p));
        else if (t == short.class) o.writeShort(f.getShort(p));
        else if (t == byte.class) o.writeByte(f.getByte(p));
        else if (t == char.class) o.writeChar(f.getChar(p));
        else if (t == Vector2.class) {
            Vector2 v = (Vector2) f.get(p);
            o.writeBoolean(v != null);
            if (v != null) { o.writeFloat(v.x); o.writeFloat(v.y); }
        }
    }

    static void readField(DataInputStream in, Field f, Object p) throws Exception {
        Class<?> t = f.getType();
        if (t == float.class) f.setFloat(p, in.readFloat());
        else if (t == int.class) f.setInt(p, in.readInt());
        else if (t == long.class) f.setLong(p, in.readLong());
        else if (t == boolean.class) f.setBoolean(p, in.readBoolean());
        else if (t == double.class) f.setDouble(p, in.readDouble());
        else if (t == short.class) f.setShort(p, in.readShort());
        else if (t == byte.class) f.setByte(p, in.readByte());
        else if (t == char.class) f.setChar(p, in.readChar());
        else if (t == Vector2.class) {
            if (in.readBoolean()) {
                float x = in.readFloat(), y = in.readFloat();
                Vector2 v = (Vector2) f.get(p);
                if (v == null) { v = new Vector2(); f.set(p, v); }
                v.set(x, y);
            }
        }
    }
}
