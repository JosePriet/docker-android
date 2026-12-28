# beauty+mask (2048) -> 1024 (or 512) RGBA sprite with premultiplied downsample; glow masks likewise
import sys, numpy as np
from PIL import Image
src, dst, name, size = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
b = np.asarray(Image.open(f'{src}/{name}.beauty.png').convert('RGB')).astype(np.float32) / 255
m = np.asarray(Image.open(f'{src}/{name}.mask.png').convert('RGBA')).astype(np.float32)[..., 3:4] / 255
pre = np.concatenate([b * m, m], -1)
img = Image.fromarray((pre * 255).round().astype(np.uint8), 'RGBA')
# downsample premultiplied channels separately
ch = [Image.fromarray((pre[..., i] * 65535).astype(np.uint16).astype(np.int32), 'I').resize((size, size), Image.LANCZOS) for i in range(4)]
arr = np.stack([np.asarray(c).astype(np.float32) / 65535 for c in ch], -1).clip(0, 1)
a = arr[..., 3:4]; rgb = np.where(a > 1e-4, arr[..., :3] / np.maximum(a, 1e-4), 0).clip(0, 1)
out = np.concatenate([rgb, a], -1)
Image.fromarray((out * 255).round().astype(np.uint8), 'RGBA').save(f'{dst}/{name}.png')
for k in ('glow_e', 'glow_l'):
    g = Image.open(f'{src}/{name}.{k}.png').convert('RGB').resize((size, size), Image.LANCZOS)
    g.save(f'{dst}/{name}_{k}.png')
