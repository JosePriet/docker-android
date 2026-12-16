"""Offline release fixture. The publisher's GitHub adapter is replaced before any call."""
from pathlib import Path
import sys, subprocess, hashlib, base64, tempfile
import yaml

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root / 'scripts'))
import channel_publish as channel

workflow = yaml.safe_load((root / '.github/workflows/channel.yml').read_text())
assert 'scripts/channel_publish.py' in workflow['jobs']['channel']['steps'][-1]['run']
# Pin the client key from ModUpdate.PUB (sc-mod-workspace ead3528b).
assert hashlib.sha256(base64.b64decode(channel.PUBLIC)).hexdigest() == 'dc3c82faab32e7fabc542917b1ab8b2e203d678468d3f6e60c23f46dde69c240'


def fake(action, tag, *args):
    if action == 'view':
        return '\n'.join(remote).encode()
    if action == 'upload':
        path = Path(args[0])
        assert ('--clobber' in args) == path.name.startswith('manifest.')
        calls.append(path.name)
        remote[path.name] = path.read_bytes()
        return b''
    assert action == 'download'
    if args[1] == broken:
        return b'corrupt'
    return remote[args[1]]


channel.release = fake
with tempfile.TemporaryDirectory() as tmp:
    d = Path(tmp) / 'channel-test'
    d.mkdir()
    key = Path(tmp) / 'fixture'
    subprocess.run(['openssl', 'ecparam', '-name', 'prime256v1', '-genkey', '-noout', '-out', key], check=True)
    channel.PUBLIC = base64.b64encode(subprocess.check_output(['openssl', 'pkey', '-in', key, '-pubout', '-outform', 'DER']))
    sha = lambda b: hashlib.sha256(b).hexdigest()
    url = channel.PREFIX + d.name + '/'
    body = ('sc-manifest=1\nseq=4\napk.version=v60\napk.url=' + channel.PREFIX + 'v60/space-corsair-mod.apk\n'
            + 'apk.size=3\napk.sha256=' + sha(b'apk') + '\npack=0|1|old|' + url + 'old.zip|' + sha(b'old')
            + '|3||\npack=60|1|atlas|' + url + 'atlas.zip|' + sha(b'new') + '|3||\npatch=' + 'a'*64
            + '|' + url + 'patch.scp|' + sha(b'diff') + '|4\n')
    (d / 'manifest.txt').write_text(body)
    (d / 'atlas.zip').write_bytes(b'new')
    (d / 'patch.scp').write_bytes(b'diff')
    subprocess.run(['openssl', 'dgst', '-sha256', '-sign', key, '-out', d / 'manifest.sig', d / 'manifest.txt'], check=True)
    for broken in ('space-corsair-mod.apk', 'old.zip', 'patch.scp', 'atlas.zip', 'manifest.sig', '', 'bad signature'):
        remote = {'old.zip': b'old', 'space-corsair-mod.apk': b'apk'}
        calls = []
        if broken == 'bad signature':
            (d / 'manifest.txt').write_text(body + 'revoked=test\n')
        try:
            channel.publish(d, 'fixture')
        except (ValueError, subprocess.CalledProcessError):
            assert broken and 'manifest.txt' not in calls
        else:
            assert not broken and calls == ['atlas.zip', 'patch.scp', 'manifest.sig', 'manifest.txt']
        print(broken or 'success', calls)
print('CHANNEL ORDER OK')
