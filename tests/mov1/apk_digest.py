"""Digest of an APK's content without its signature and classes.dex: `python3 -I apk_digest.py APK`. Two builds of one
commit differ there only (another key; dx output is not byte-reproducible, prepare.sh compares its disassembly)."""
import hashlib
import sys
import zipfile

z = zipfile.ZipFile(sys.argv[1])
h = hashlib.sha256()
names = sorted(n for n in z.namelist() if not n.startswith("META-INF/") and n != "classes.dex")
for n in names:
    h.update(("%s %s\n" % (n, hashlib.sha256(z.read(n)).hexdigest())).encode())
print("%s %d entries" % (h.hexdigest(), len(names)))
