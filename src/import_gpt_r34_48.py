# v89: owner Keep stage art from GPT review rounds 3 and 4 (pages RopN5Sum5dRN1qDGWiVckj / JBYRoQGB9MWJbx2Sz4zEV8;
# owner 2026-12-16 "Yes, drop-in stage art only"):
#   python3 -I src/import_gpt_r34_48.py /mnt/project-files/space-corsair/gpt-catchup
# Stage images only (work/packart_stages/modart). Not taken: mount sheets, stripped sheets other than the Foundry
# Sentinel set, the Tempest Frontier concept, Kre'tari capital separate eyes, base-hull (form I) variants (helion
# capital, Ironclad/Kre'tari titan, Kre'tari capital) and the Tempest _varA line (needs matching _stripped art for the
# Ironclad armour crossfade). _varA = the variant the owner kept; it replaces the plain stage name.
# Foundry Sentinel (secret_ironclad) s3-s5 = round 4, saved as *_armoured (crossfade partner of the Dec 14 *_stripped).
# 1254 px -> 1024 once (LANCZOS); alpha < 16 cleared; lossless WebP (exact) with a decode check.
import os, sys
import numpy as np
from PIL import Image

G = sys.argv[1].rstrip('/') + '/'
R3 = G + '23-redo-round3/results/'
R4 = G + '24-redo-round4/results/'
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'work', 'packart_stages', 'modart')

JOBS = []
for s in (2, 3, 4): JOBS.append((R3 + 'varn/cobalt/cobalt_stage%d.png' % s, 'cobalt_stage%d' % s))
JOBS.append((R4 + 'varn/cobalt/cobalt_stage5.png', 'cobalt_stage5'))
JOBS.append((R3 + 'varn/bastille/bastille_stage3.png', 'bastille_stage3'))
for s in (4, 5): JOBS.append((R4 + 'varn/bastille/bastille_stage%d.png' % s, 'bastille_stage%d' % s))
for s in (2, 3, 4, 5): JOBS.append((R3 + 'varn/hydra/hydra_stage%d.png' % s, 'hydra_stage%d' % s))
for s in (3, 4, 5): JOBS.append((R3 + 'varn/secret_varn/secret_varn_stage%d.png' % s, 'secret_varn_stage%d' % s))
for s in (1, 3, 5): JOBS.append((R3 + 'varn/sovereign/sovereign_stage%d.png' % s, 'sovereign_stage%d' % s))
JOBS.append((R3 + 'varn/sunlance/sunlance_stage3.png', 'sunlance_stage3'))
for s in (1, 2, 3, 4, 5): JOBS.append((R3 + 'varn/wraith/wraith_stage%d.png' % s, 'wraith_stage%d' % s))
for s in (3, 4, 5): JOBS.append((R3 + 'warden/secret_warden/secret_warden_stage%d.png' % s, 'secret_warden_stage%d' % s))
for s in (1, 2, 3, 4, 5): JOBS.append((R3 + 'warden/seraph/seraph_stage%d_varA.png' % s, 'seraph_stage%d' % s))
JOBS.append((R3 + 'warden/tidewarden/tidewarden_stage3_varA.png', 'tidewarden_stage3'))
for s in (1, 2, 4, 5): JOBS.append((R4 + 'warden/tidewarden/tidewarden_stage%d_varA.png' % s, 'tidewarden_stage%d' % s))
for s in (2, 3): JOBS.append((R3 + 'helion/secret_helion/secret_helion_stage%d.png' % s, 'secret_helion_stage%d' % s))
JOBS.append((R3 + 'helion/secret_helion/secret_helion_stage4_varA.png', 'secret_helion_stage4'))
JOBS.append((R4 + 'helion/secret_helion/secret_helion_stage5.png', 'secret_helion_stage5'))
for s in (4, 5): JOBS.append((R3 + 'kretari/harbinger/harbinger_stage%d.png' % s, 'harbinger_stage%d' % s))
for s in (1, 2, 3, 4, 5): JOBS.append((R3 + 'kretari/secret_kretari/secret_kretari_stage%d_varA.png' % s, 'secret_kretari_stage%d' % s))
JOBS.append((R3 + 'spartan/hornet/hornet_stage4.png', 'hornet_stage4'))
JOBS.append((R3 + 'spartan/secret_spartan/secret_spartan_stage5_varA.png', 'secret_spartan_stage5'))
JOBS.append((R3 + 'spartan/spartan_capital_1/spartan_capital_1_stage5.png', 'spartan_capital_1_stage5'))
for s in (4, 5): JOBS.append((R4 + 'spartan/verdant/verdant_stage%d.png' % s, 'verdant_stage%d' % s))
for s in (3, 4, 5): JOBS.append((R4 + 'ironclad/secret_ironclad/secret_ironclad_stage%d.png' % s, 'secret_ironclad_stage%d_armoured' % s))

for src, name in JOBS:
    im = Image.open(src).convert('RGBA')
    if im.size != (1024, 1024):
        im = im.resize((1024, 1024), Image.LANCZOS)
    a = np.asarray(im).copy()
    a[a[..., 3] < 16, 3] = 0
    a[a[..., 3] == 0, :3] = 0
    p = os.path.join(OUT, name + '.webp')
    Image.fromarray(a, 'RGBA').save(p, 'WEBP', lossless=True, quality=100, method=6, exact=True)
    assert (np.asarray(Image.open(p).convert('RGBA')) == a).all(), name
    print(name, os.path.getsize(p))
print(len(JOBS), 'stage images')
