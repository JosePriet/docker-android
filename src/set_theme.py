# v99: gives one <activity> of a binary AndroidManifest.xml (in place) an android:theme, so its start window uses it.
#   python3 -I src/set_theme.py <AndroidManifest.xml> .activity.Main 0x0103000a
# 0x0103000a = @android:style/Theme.Black.NoTitleBar.Fullscreen (framework style: resources.arsc stays as it is).
# An attribute name is found through the resource map, which covers the first strings of the pool: "theme" goes in at the
# end of that map and every string index from there on moves up by one.
import struct, sys
THEME = 0x01010000
path, activity, style = sys.argv[1], sys.argv[2], int(sys.argv[3], 0)
b = open(path, 'rb').read()
u16 = lambda d, o: struct.unpack_from('<H', d, o)[0]
u32 = lambda d, o: struct.unpack_from('<I', d, o)[0]

chunks, o = [], u16(b, 2)
while o < len(b):
    sz = u32(b, o + 4)
    chunks.append(bytearray(b[o:o + sz])); o += sz
pool, resmap = chunks[0], chunks[1]
assert u16(pool, 0) == 0x0001 and u16(resmap, 0) == 0x0180
at = (len(resmap) - 8) // 4
assert THEME not in struct.unpack_from('<%dI' % at, resmap, 8), 'the manifest already uses android:theme'

cnt, scnt, flags, sstart = u32(pool, 8), u32(pool, 12), u32(pool, 16), u32(pool, 20)
assert scnt == 0 and u16(pool, 2) == 28
utf8 = bool(flags & 0x100)
offs = list(struct.unpack_from('<%dI' % cnt, pool, 28))
data = bytes(pool[sstart:])


def text(i):
    o = offs[i]
    if utf8:
        o += 2 if data[o] & 0x80 else 1
        n = data[o]; o += 1
        if n & 0x80: n = ((n & 0x7f) << 8) | data[o]; o += 1
        return data[o:o + n].decode('utf-8')
    return data[o + 2:o + 2 + 2 * u16(data, o)].decode('utf-16-le')


names = [text(i) for i in range(cnt)]
names.insert(at, 'theme')
enc = b'\x05\x05theme\0' if utf8 else struct.pack('<H', 5) + 'theme'.encode('utf-16-le') + b'\0\0'
offs.insert(at, len(data))
data += enc
data += b'\0' * (-len(data) % 4)
head = 28 + 4 * len(offs)
chunks[0] = struct.pack('<HHIIIIII', 1, 28, head + len(data), len(offs), 0, flags & ~1, head, 0) \
    + struct.pack('<%dI' % len(offs), *offs) + data   # flag 1 = sorted pool: no longer true
chunks[1] = struct.pack('<HHI', 0x0180, 8, len(resmap) + 4) + bytes(resmap[8:]) + struct.pack('<I', THEME)


def shift(c, o):
    i = u32(c, o)
    if i != 0xffffffff and i >= at: struct.pack_into('<I', c, o, i + 1)


done = 0
for k, c in enumerate(chunks[2:], 2):
    t = u16(c, 0)
    assert t in (0x0100, 0x0101, 0x0102, 0x0103), 'unexpected chunk %#x' % t
    for o in (8 + 4, 16, 20): shift(c, o)          # comment, then prefix + uri or namespace + name
    if t != 0x0102: continue
    ast, asz, n = struct.unpack_from('<HHH', c, 24)
    main = False
    for i in range(n):
        a = 16 + ast + i * asz
        for o in (a, a + 4, a + 8): shift(c, o)    # namespace, name, raw value
        if c[a + 15] == 0x03: shift(c, a + 16)     # string value
        if names[u32(c, a + 4)] == 'name' and c[a + 15] == 0x03 and names[u32(c, a + 16)] == activity: main = True
    if not (main and names[u32(c, 20)] == 'activity'): continue
    assert asz == 20 and struct.unpack_from('<HHH', c, 30) == (0, 0, 0)   # no id/class/style attribute index to move
    first = 16 + ast
    ns = u32(c, first)
    # attributes are read in ascending resource id order: theme has the lowest id, so it comes first
    c[first:first] = struct.pack('<IIIHBBI', ns, at, 0xffffffff, 8, 0, 0x01, style)
    struct.pack_into('<I', c, 4, len(c))
    struct.pack_into('<H', c, 28, n + 1)
    done += 1
assert done == 1, 'activity %s found %d times' % (activity, done)
body = b''.join(bytes(c) for c in chunks)
open(path, 'wb').write(struct.pack('<HHI', u16(b, 0), 8, 8 + len(body)) + body)
print('theme %#x -> %s' % (style, activity))
