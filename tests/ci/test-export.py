"""Exercise the exported runner workflow definitions without a hosted run."""
from pathlib import Path
import subprocess
import tempfile
import yaml

here = Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as tmp:
    out = Path(tmp) / 'runner'
    subprocess.run(['python3', '-I', here / 'export-runner.py', out], check=True)
    workflows = out / '.github/workflows'
    emulator = yaml.safe_load((workflows / 'emulator-test.yml').read_text())
    net = yaml.safe_load((workflows / 'netcloud.yml').read_text())
    assert emulator[True]['push']['branches'] == ['emulator-tests']
    steps = emulator['jobs']['run']['steps']
    assert steps[1]['with']['ref'] == '${{ github.sha }}'
    assert 'capture.sh' in next(s['with']['script'] for s in steps if 'android-emulator-runner' in s.get('uses',''))
    assert steps[-2]['if'] == steps[-1]['if'] == 'always()'
    assert 'upload-artifact' in steps[-2]['uses'] and 'verdict.py' in steps[-1]['run']
    for name in ('capture.sh', 'verdict.py'):
        assert (out / 'tests/ci' / name).read_bytes() == (here / name).read_bytes()
    assert 'push' not in net[True] and net[True]['workflow_dispatch']['inputs']['candidate_sha']['required']
    assert net['env']['CANDIDATE_SHA'] == '${{ inputs.candidate_sha }}'
    for job in ('peer', 'selfrelay'):
        steps = net['jobs'][job]['steps']
        assert steps[0]['with']['ref'] == '${{ env.CANDIDATE_SHA }}'
        assert 'git rev-parse HEAD' in steps[1]['run']
print('RUNNER EXPORT OK')
