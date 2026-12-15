"""Prepare the two emulator-tests workflows without changing any remote ref."""
from pathlib import Path
import shutil
import sys

root = Path(__file__).resolve().parents[2]
dest = Path(sys.argv[1])
workflows = dest / '.github/workflows'
tests = dest / 'tests/ci'


def once(text, old, new):
    if text.count(old) != 1:
        raise ValueError('unexpected workflow layout: ' + old)
    return text.replace(old, new)


def read(name):
    return (root / '.github/workflows' / name).read_text()


# The runner branch already owns the scenario. The second checkout places its
# runner under scenario/ to use exactly the same capture and verdict scripts.
emulator = once(read('emulator-test.yml'), 'branches: [sc-mod-workspace]', 'branches: [emulator-tests]')
emulator = once(emulator, "    paths: ['.github/workflows/emulator-test.yml', 'tests/ci/**']\n", '')
emulator = once(emulator, '59c8b3f113bd9669f67089897f4254312dfd73b7', '${{ github.sha }}')
if 'tests/ci/capture.sh' not in emulator or 'tests/ci/verdict.py' not in emulator:
    raise ValueError('missing emulator gates')

# A runner-branch commit isn't a game build. Require an explicit candidate.
# The workspace keeps its existing push triggers. Copy its current NetCloud
# workflow at export time so later verdict changes also travel with the job.
net = read('netcloud.yml')
net = net[:net.index('  push:\n')] + net[net.index('  workflow_dispatch:'):]
net = once(net, 'required: false', 'required: true')
net = once(net, 'Full game commit SHA (defaults to the selected revision)', 'Full game commit SHA')
net = once(net, 'inputs.candidate_sha || github.sha', 'inputs.candidate_sha')
if net.count('test "$(git rev-parse HEAD)" = "$CANDIDATE_SHA"') < 2:
    raise ValueError('missing candidate checks')
dest.mkdir(parents=True, exist_ok=False)
workflows.mkdir(parents=True)
tests.mkdir(parents=True)
for script in ('capture.sh', 'verdict.py'):
    shutil.copyfile(root / 'tests/ci' / script, tests / script)
(workflows / 'emulator-test.yml').write_text(emulator)
(workflows / 'netcloud.yml').write_text(net)
print('Prepared runner files in', dest)
