"""Publish immutable payloads, verify the remote bytes, then switch the signed list."""
import base64
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

# Same public verification key as ModUpdate.PUB. No signing capability.
PUBLIC = 'MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEwwv/CvQj2cg3ChnIOPTfwkLaxXUDJ1dYJ34bPAsZimbvTYn1i7TMod0MIEWB2ijJJWkso+yh4f9pHGetaTA/1Q=='
PREFIX = 'https://github.com/JosePriet/docker-android/releases/download/'


def release(*args):
    return subprocess.check_output(['gh', 'release', *args])


def validate(data, digest, size, name):
    if len(data) != int(size) or hashlib.sha256(data).hexdigest() != digest:
        raise ValueError('wrong bytes for ' + name)


def publish(directory, sha):
    tag = directory.name
    if tag not in ('channel-stable', 'channel-test'):
        raise ValueError('unknown channel')
    manifest, signature = directory / 'manifest.txt', directory / 'manifest.sig'
    with tempfile.TemporaryDirectory() as tmp:
        key = Path(tmp) / 'public.der'
        key.write_bytes(base64.b64decode(PUBLIC))
        subprocess.run(['openssl', 'dgst', '-sha256', '-keyform', 'DER', '-verify', key,
                        '-signature', signature, manifest], check=True)
    payloads = {}
    apk = {}
    for row in manifest.read_text(encoding='utf-8').splitlines():
        key, _, value = row.partition('=')
        if key.startswith('apk.'):
            apk[key] = value
        if key not in ('pack', 'patch'):
            continue
        pos = 3 if key == 'pack' else 1
        url, digest, size = value.split('|')[pos:pos+3]
        name = url.rsplit('/', 1)[-1]
        if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_.-]*[.](zip|scp)', name) or url != PREFIX + tag + '/' + name:
            raise ValueError('unexpected payload URL ' + url)
        if name in payloads:
            raise ValueError('duplicate asset ' + name)
        payloads[name] = digest, size
        path = directory / name
        if path.exists():
            validate(path.read_bytes(), digest, size, name)
    if apk:
        version = apk['apk.version']
        if not re.fullmatch(r'v[0-9][A-Za-z0-9._-]*', version) or apk['apk.url'] != PREFIX + version + '/space-corsair-mod.apk':
            raise ValueError('unexpected APK URL')
        validate(release('download', version, '-p', 'space-corsair-mod.apk', '-O', '-'),
                 apk['apk.sha256'], apk['apk.size'], version)
    try:
        names = release('view', tag, '--json', 'assets', '--jq', '.assets[].name').decode().splitlines()
    except subprocess.CalledProcessError:
        release('create', tag, '--target', sha, '--prerelease', '--latest=false', '--title',
                'In-game update channel (' + tag + ')', '--notes', 'In-game content and update files.')
        names = []
    for name, (digest, size) in payloads.items():
        if name not in names:
            release('upload', tag, str(directory / name))
        # Never overwrite a payload still referenced by a previous signed list.
        validate(release('download', tag, '-p', name, '-O', '-'), digest, size, name)
    # These two names are fixed by existing APKs. During the brief switch a
    # mismatched pair fails client verification. The manifest always goes last.
    for path in (signature, manifest):
        release('upload', tag, str(path), '--clobber')
        if release('download', tag, '-p', path.name, '-O', '-') != path.read_bytes():
            raise ValueError('failed readback ' + path.name)


if __name__ == '__main__':
    publish(Path(sys.argv[1]), os.environ['GITHUB_SHA'])
