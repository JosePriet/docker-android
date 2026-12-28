// Code-built hull toolkit: every ship is plates, boxes, cylinders and procedural textures, rendered top-down.
// Coordinates are sprite pixels on a 1024 canvas: x from the centre line (right +), y from the top edge (down +).
import * as THREE from 'three';

export const W = (x, y) => new THREE.Vector2(x, 512 - y);

// ---------- seeded random ----------
export function rng(seed) {
  let s = seed >>> 0 || 1;
  return () => { s ^= s << 13; s ^= s >>> 17; s ^= s << 5; return ((s >>> 0) % 1000000) / 1000000; };
}

// ---------- outlines ----------
// right half from nose to stern (x >= 0) -> closed symmetric outline
export function M(right) {
  const pts = right.map(([x, y]) => [x, y]);
  const left = right.slice().reverse().filter(([x]) => x !== 0).map(([x, y]) => [-x, y]);
  return pts.concat(left);
}
export const flipX = (pts) => pts.map(([x, y]) => [-x, y]).reverse();
export const shift = (pts, dx, dy) => pts.map(([x, y]) => [x + dx, y + dy]);
// shrink an outline towards a centre point (cx, cy) by factor (crude inset)
export const scaleAbout = (pts, sx, sy, cx = 0, cy = null) => {
  if (cy === null) { cy = pts.reduce((a, p) => a + p[1], 0) / pts.length; }
  return pts.map(([x, y]) => [cx + (x - cx) * sx, cy + (y - cy) * sy]);
};

function shapeOf(pts) {
  const s = new THREE.Shape();
  pts.forEach(([x, y], i) => { const v = W(x, y); i ? s.lineTo(v.x, v.y) : s.moveTo(v.x, v.y); });
  s.closePath();
  return s;
}

// planar UVs (sprite space) so panel textures run continuously across every part
function planarUV(geo, matrix) {
  const p = geo.attributes.position, uv = new Float32Array(p.count * 2), v = new THREE.Vector3();
  for (let i = 0; i < p.count; i++) {
    v.fromBufferAttribute(p, i); if (matrix) v.applyMatrix4(matrix);
    uv[i * 2] = (v.x + 512) / 1024; uv[i * 2 + 1] = (v.y + 512) / 1024;
  }
  geo.setAttribute('uv', new THREE.BufferAttribute(uv, 2));
  return geo;
}

// ---------- parts ----------
export class Hull {
  constructor() { this.group = new THREE.Group(); }
  add(mesh, glow) {
    mesh.castShadow = true; mesh.receiveShadow = true;
    if (glow) mesh.userData.glow = glow;
    mesh.updateMatrixWorld(true);
    if (!glow && mesh.geometry && !mesh.userData.keepUV) planarUV(mesh.geometry, mesh.matrixWorld);
    this.group.add(mesh); return mesh;
  }
  // extruded armour plate with chamfered edges
  // spans z .. z+h; the chamfer grows the outline by bevel*0.5 and slopes inward by bevel*0.5 (reads as 3D from above)
  plate(pts, z, h, mat, bevel = 3, glow, segs = 3, inset = 0) {
    const bt = Math.min(bevel, h * 0.45);
    const geo = new THREE.ExtrudeGeometry(shapeOf(pts), { depth: Math.max(0.3, h - 2 * bt), bevelEnabled: true, bevelThickness: bevel > 0 ? bt : 0.01,
      bevelSize: Math.max(0.01, bevel * 2.6), bevelOffset: -Math.max(0.01, bevel * 2.6) - inset, bevelSegments: bevel > 0 ? segs : 1, curveSegments: 6 });
    const m = new THREE.Mesh(geo, mat); m.position.z = z + bt;
    return this.add(m, glow);
  }
  // the same outline shrunk by `inset` px, stacked on top: layered armour
  inset(pts, inset, z, h, mat, bevel = 2, glow) { return this.plate(pts, z, h, mat, bevel, glow, 3, inset); }
  insetPair(pts, inset, z, h, mat, bevel = 2) { this.inset(pts, inset, z, h, mat, bevel); this.inset(flipX(pts), inset, z, h, mat, bevel); }
  // recessed glowing vent: dark frame with lit slats (the painted hulls' orange vents)
  glowVent(x, y, w, l, n, z, frameMat, glow, rot = 0) {
    this.box(x, y, w + 4, l + 4, z, 2.5, frameMat, rot);
    this.box(x, y, w, l, z + 2.5, 0.6, glow, rot, 'l');
    for (let i = 1; i < n; i++) {
      const t = -l / 2 + i * l / n, c = Math.cos(rot), s = Math.sin(rot);
      this.box(x - s * t, y + c * t, w, 1.6, z + 2.5, 1.2, frameMat, rot);
    }
  }
  glowVentPair(x, y, w, l, n, z, frameMat, glow, rot = 0) { this.glowVent(x, y, w, l, n, z, frameMat, glow, rot); this.glowVent(-x, y, w, l, n, z, frameMat, glow, -rot); }
  // mirrored pair of plates (pts given on the right side)
  pair(pts, z, h, mat, bevel = 2, glow) { this.plate(pts, z, h, mat, bevel, glow); this.plate(flipX(pts), z, h, mat, bevel, glow); }
  box(x, y, w, l, z, h, mat, rot = 0, glow) {
    const m = new THREE.Mesh(new THREE.BoxGeometry(w, l, h), mat);
    const v = W(x, y); m.position.set(v.x, v.y, z + h / 2); m.rotation.z = -rot;
    return this.add(m, glow);
  }
  boxPair(x, y, w, l, z, h, mat, rot = 0, glow) { this.box(x, y, w, l, z, h, mat, rot, glow); this.box(-x, y, w, l, z, h, mat, -rot, glow); }
  // cylinder lying along the ship axis (image y)
  tube(x, y, r1, r2, len, z, mat, glow, seg = 24) {
    const m = new THREE.Mesh(new THREE.CylinderGeometry(r1, r2, len, seg, 1, false), mat);
    const v = W(x, y); m.position.set(v.x, v.y, z); // CylinderGeometry axis = Y = ship axis
    return this.add(m, glow);
  }
  // standing disc / pillar
  disc(x, y, r, z, h, mat, glow, seg = 32) {
    const m = new THREE.Mesh(new THREE.CylinderGeometry(r, r, h, seg), mat);
    m.rotation.x = Math.PI / 2; const v = W(x, y); m.position.set(v.x, v.y, z + h / 2);
    return this.add(m, glow);
  }
  dome(x, y, r, z, sx, sy, sz, mat, glow) {
    const m = new THREE.Mesh(new THREE.SphereGeometry(r, 32, 16, 0, Math.PI * 2, 0, Math.PI / 2), mat);
    m.rotation.x = Math.PI / 2; m.scale.set(sx, sz, sy); const v = W(x, y); m.position.set(v.x, v.y, z);
    return this.add(m, glow);
  }
  // turret pad: armoured ring with a recessed bearing plate (the game draws the turret on top)
  pad(x, y, r, z, ringMat, wellMat, trimMat) {
    const v = W(x, y);
    const ring = (ro, ri, zz, hh, mat, bev) => {
      const sh = new THREE.Shape(); sh.absarc(0, 0, ro, 0, Math.PI * 2, false);
      const hole = new THREE.Path(); hole.absarc(0, 0, ri, 0, Math.PI * 2, true); sh.holes.push(hole);
      const g = new THREE.ExtrudeGeometry(sh, { depth: Math.max(0.3, hh - 2 * bev), bevelEnabled: true, bevelThickness: bev, bevelSize: bev, bevelOffset: -bev, bevelSegments: 2, curveSegments: 40 });
      const m = new THREE.Mesh(g, mat); m.position.set(v.x, v.y, zz + bev); return this.add(m);
    };
    this.disc(x, y, r * 1.08, z - 2, 2, wellMat);         // dark seat ring under everything
    ring(r * 1.02, r * 0.66, z, 7, ringMat, 1.5);        // armoured collar
    ring(r * 0.92, r * 0.8, z + 7, 1.5, trimMat || wellMat, 0.4);
    this.disc(x, y, r * 0.66, z - 1, 4, wellMat);        // bearing well
    this.disc(x, y, r * 0.3, z + 3, 1, ringMat);
    for (let i = 0; i < 10; i++) {
      const a = i / 10 * Math.PI * 2;
      this.disc(x + Math.cos(a) * r * 0.74, y + Math.sin(a) * r * 0.74, 1.5, z + 7, 1.2, wellMat, null, 8);
    }
  }
  // engine nozzle at the stern: bell + hot core visible from above
  nozzle(x, y, r, len, z, shellMat, coreMat, ringMat) {
    r *= 1.3; z += r * 0.3;
    this.box(x, y - len * 0.55, r * 2.5, len * 0.7, z - r * 0.8, r * 1.3, shellMat);
    this.tube(x, y - len * 0.5, r * 0.82, r * 0.9, len * 0.6, z, ringMat);
    this.tube(x, y, r * 0.95, r * 1.1, len * 0.45, z, shellMat);
    for (let i = 0; i < 3; i++) this.tube(x, y - len * 0.05 + i * len * 0.12 - len * 0.12, r * 1.12, r * 1.12, 1.6, z, ringMat);
    const core = new THREE.Mesh(new THREE.CircleGeometry(r * 0.88, 32), coreMat);
    const v = W(x, y + len * 0.23); core.position.set(v.x, v.y, z); core.rotation.x = Math.PI / 2 - 1.0;
    this.add(core, 'e');
    const inner = new THREE.Mesh(new THREE.CircleGeometry(r * 0.5, 24), coreMat);
    inner.position.set(v.x, v.y + 0.5, z + 0.6); inner.rotation.x = Math.PI / 2 - 1.0; this.add(inner, 'e');
  }
  light(x, y, r, z, mat) { const m = new THREE.Mesh(new THREE.SphereGeometry(r, 12, 8), mat); const v = W(x, y); m.position.set(v.x, v.y, z); return this.add(m, 'l'); }
  // emissive strip (a light bar or window band)
  strip(x, y, w, l, z, mat, rot = 0) { return this.box(x, y, w, l, z, 1.2, mat, rot, 'l'); }
  // rows of vent slats
  vents(x, y, w, l, n, z, mat, rot = 0) {
    for (let i = 0; i < n; i++) this.box(x, y - l / 2 + (i + 0.5) * l / n, w, l / n * 0.45, z, 1.6, mat, rot);
  }
  // random machinery inside a rectangle (mirrored)
  greebles(x0, y0, x1, y1, n, z, mats, seed, mirror = true, hmax = 5) {
    const r = rng(seed);
    for (let i = 0; i < n; i++) {
      const w = 3 + r() * 9, l = 3 + r() * 12, x = x0 + r() * (x1 - x0), y = y0 + r() * (y1 - y0), h = 1 + r() * hmax;
      const mat = mats[Math.floor(r() * mats.length)];
      if (r() < 0.25) { this.disc(x, y, Math.min(w, l) * 0.45, z, h, mat, null, 12); if (mirror) this.disc(-x, y, Math.min(w, l) * 0.45, z, h, mat, null, 12); }
      else { this.box(x, y, w, l, z, h, mat); if (mirror) this.box(-x, y, w, l, z, h, mat); }
    }
  }
}

// ---------- procedural surface detail (shared by every material of a ship) ----------
export function surfaceMaps(seed, opts = {}) {
  const N = 2048, r = rng(seed);
  const mk = () => { const c = document.createElement('canvas'); c.width = c.height = N; return c; };
  const alb = mk(), hgt = mk(), rough = mk();
  const A = alb.getContext('2d'), H = hgt.getContext('2d'), R = rough.getContext('2d');
  A.fillStyle = '#e6e6e6'; A.fillRect(0, 0, N, N);
  H.fillStyle = '#808080'; H.fillRect(0, 0, N, N);
  R.fillStyle = '#8c8c8c'; R.fillRect(0, 0, N, N);
  const minP = (opts.panel || 34) * 1.8;
  // recursive panel split
  const panels = [];
  (function split(x, y, w, h, d) {
    if ((w < minP * 2 && h < minP * 2) || (w < minP * 7 && h < minP * 7 && r() < 0.3)) { panels.push([x, y, w, h]); return; }
    if (w > h) { const k = w * (0.3 + r() * 0.4); split(x, y, k, h, d + 1); split(x + k, y, w - k, h, d + 1); }
    else { const k = h * (0.3 + r() * 0.4); split(x, y, w, k, d + 1); split(x, y + k, w, h - k, d + 1); }
  })(0, 0, N, N, 0);
  for (const [x, y, w, h] of panels) {
    const t = 205 + Math.floor((r() - 0.5) * 60);
    A.fillStyle = `rgb(${t},${t},${t})`; A.fillRect(x + 1, y + 1, w - 2, h - 2);
    const q = 120 + Math.floor((r() - 0.5) * 60);
    R.fillStyle = `rgb(${q},${q},${q})`; R.fillRect(x, y, w, h);
    // seams
    A.strokeStyle = 'rgba(25,25,25,0.95)'; A.lineWidth = 3; A.strokeRect(x + 0.5, y + 0.5, w, h);
    H.strokeStyle = '#202020'; H.lineWidth = 3.5; H.strokeRect(x + 0.5, y + 0.5, w, h);
    // rivets along some seams
    if (r() < 0.35 && w > 50) for (let k = x + 8; k < x + w - 4; k += 10) {
      H.fillStyle = '#c8c8c8'; H.beginPath(); H.arc(k, y + 6, 1.6, 0, 7); H.fill();
      A.fillStyle = 'rgba(70,70,70,0.6)'; A.beginPath(); A.arc(k, y + 6, 1.4, 0, 7); A.fill();
    }
    // small hatch / sub panel
    if (r() < 0.18 && w > 60 && h > 60) {
      const hw = w * 0.4, hh = h * 0.35, hx = x + (w - hw) * r(), hy = y + (h - hh) * r();
      H.strokeStyle = '#4a4a4a'; H.lineWidth = 2; H.strokeRect(hx, hy, hw, hh);
      A.strokeStyle = 'rgba(50,50,50,0.7)'; A.lineWidth = 1.5; A.strokeRect(hx, hy, hw, hh);
    }
  }
  // grime and wear: soft blotches + streaks towards the stern
  const grime = opts.grime ?? 0.35;
  A.filter = 'blur(18px)';
  for (let i = 0; i < 260; i++) {
    A.fillStyle = `rgba(${opts.grimeRGB || '45,38,32'},${(r() * 0.22 * grime).toFixed(3)})`;
    A.beginPath(); A.ellipse(r() * N, r() * N, 20 + r() * 90, 20 + r() * 90, r() * 3, 0, 7); A.fill();
  }
  A.filter = 'blur(2px)';
  for (let i = 0; i < 500; i++) { // stern-ward streaks
    const x = r() * N, y = r() * N, l = 20 + r() * 120;
    A.strokeStyle = `rgba(${opts.grimeRGB || '45,38,32'},${(r() * 0.25 * grime).toFixed(3)})`; A.lineWidth = 1 + r() * 3;
    A.beginPath(); A.moveTo(x, y); A.lineTo(x + (r() - 0.5) * 4, y + l); A.stroke();
  }
  A.filter = 'none';
  if (opts.rust) { // chipped paint / rust flecks
    for (let i = 0; i < 2600 * opts.rust; i++) {
      const x = r() * N, y = r() * N, s = 1 + r() * 5;
      A.fillStyle = r() < 0.5 ? 'rgba(90,50,30,0.55)' : 'rgba(150,150,150,0.45)'; A.fillRect(x, y, s, s * (0.5 + r()));
      R.fillStyle = 'rgba(220,220,220,0.6)'; R.fillRect(x, y, s, s);
    }
  }
  // scratches
  for (let i = 0; i < 160; i++) {
    const x = r() * N, y = r() * N, a = r() * 6.28, l = 6 + r() * 30;
    A.strokeStyle = 'rgba(255,255,255,0.18)'; A.lineWidth = 0.8; A.beginPath(); A.moveTo(x, y); A.lineTo(x + Math.cos(a) * l, y + Math.sin(a) * l); A.stroke();
  }
  // height -> normal map
  const hd = H.getImageData(0, 0, N, N).data, nrm = mk(), NC = nrm.getContext('2d'), out = NC.createImageData(N, N), od = out.data;
  const g = (x, y) => hd[((Math.min(N - 1, Math.max(0, y)) * N) + Math.min(N - 1, Math.max(0, x))) * 4] / 255;
  const S = opts.bump || 5.0;
  for (let y = 0; y < N; y++) for (let x = 0; x < N; x++) {
    const dx = (g(x + 1, y) - g(x - 1, y)) * S, dy = (g(x, y + 1) - g(x, y - 1)) * S;
    const l = Math.hypot(dx, dy, 1), i = (y * N + x) * 4;
    od[i] = (-dx / l * 0.5 + 0.5) * 255; od[i + 1] = (dy / l * 0.5 + 0.5) * 255; od[i + 2] = (1 / l * 0.5 + 0.5) * 255; od[i + 3] = 255;
  }
  NC.putImageData(out, 0, 0);
  const tex = (c, srgb) => { const t = new THREE.CanvasTexture(c); t.flipY = true; t.anisotropy = 8; if (srgb) t.colorSpace = THREE.SRGBColorSpace; return t; };
  return { map: tex(alb, true), normalMap: tex(nrm), roughnessMap: tex(rough) };
}

export function paint(maps, color, { metal = 0.35, rough = 0.6, detail = true, normal = 0.8 } = {}) {
  const m = new THREE.MeshStandardMaterial({ color, metalness: metal, roughness: rough });
  if (detail) { m.map = maps.map; m.normalMap = maps.normalMap; m.normalScale = new THREE.Vector2(normal, normal); m.roughnessMap = maps.roughnessMap; }
  return m;
}
export const glowMat = (color, k = 1.6) => new THREE.MeshStandardMaterial({ color: 0x000000, emissive: color, emissiveIntensity: k, roughness: 0.4 });
export const glassMat = (color) => new THREE.MeshPhysicalMaterial({ color, metalness: 0.1, roughness: 0.05, clearcoat: 1, clearcoatRoughness: 0.05, emissive: color, emissiveIntensity: 0.6 });
