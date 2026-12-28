// Renders one code-built hull top-down: beauty (lit, AO, shadows), silhouette mask, engine glow mask, light glow mask.
import * as THREE from 'three';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';
import { EffectComposer } from 'three/addons/postprocessing/EffectComposer.js';
import { RenderPass } from 'three/addons/postprocessing/RenderPass.js';
import { GTAOPass } from 'three/addons/postprocessing/GTAOPass.js';
import { OutputPass } from 'three/addons/postprocessing/OutputPass.js';
import { SHIPS } from './ships.js';

const SIZE = 2048;
const renderer = new THREE.WebGLRenderer({ antialias: false, alpha: true, preserveDrawingBuffer: true });
renderer.setSize(SIZE, SIZE); renderer.setPixelRatio(1);
renderer.shadowMap.enabled = true; renderer.shadowMap.type = THREE.PCFSoftShadowMap;
renderer.toneMapping = THREE.ACESFilmicToneMapping; renderer.toneMappingExposure = 1.35;
document.body.appendChild(renderer.domElement);

// near-orthographic camera (far away, narrow field) so AO works and the view stays top-down
const D = 60000, fov = 2 * Math.atan(512 / D) * 180 / Math.PI;
function camera(tilt = 0) {
  const c = new THREE.PerspectiveCamera(fov, 1, D - 2000, D + 2000);
  c.position.set(0, -Math.sin(tilt) * D, Math.cos(tilt) * D); c.up.set(0, 1, 0); c.lookAt(0, 0, 0); return c;
}

function stage(hull, look) {
  const scene = new THREE.Scene();
  const pm = new THREE.PMREMGenerator(renderer);
  scene.environment = pm.fromScene(new RoomEnvironment(), 0.04).texture;
  scene.environmentIntensity = look.env ?? 1.1;
  const key = new THREE.DirectionalLight(0xfff4e6, look.key ?? 2.6);
  key.position.set(-650, 800, 700); key.castShadow = true;
  Object.assign(key.shadow.camera, { left: -560, right: 560, top: 560, bottom: -560, near: 10, far: 3000 });
  key.shadow.mapSize.set(4096, 4096); key.shadow.bias = -0.0004; key.shadow.normalBias = 0.6; key.shadow.radius = 3;
  scene.add(key);
  const rim = new THREE.DirectionalLight(look.rimColor ?? 0x9fb8ff, look.rim ?? 0.7); rim.position.set(600, -500, 400); scene.add(rim);
  scene.add(new THREE.HemisphereLight(0xcfd8ff, 0x201810, look.hemi ?? 0.2));
  hull.group.scale.z = look.zs ?? 2.2;
  scene.add(hull.group);
  return scene;
}

function shot(scene, cam, ao) {
  renderer.setClearColor(0x000000, 0);
  if (!ao) { renderer.render(scene, cam); return renderer.domElement.toDataURL('image/png'); }
  const comp = new EffectComposer(renderer, new THREE.WebGLRenderTarget(SIZE, SIZE, { type: THREE.HalfFloatType }));
  comp.setPixelRatio(1); comp.setSize(SIZE, SIZE);
  comp.addPass(new RenderPass(scene, cam));
  const g = new GTAOPass(scene, cam, SIZE, SIZE);
  g.updateGtaoMaterial({ radius: 16, distanceExponent: 1.2, thickness: 10, scale: 1.0, samples: 16 });
  g.updatePdMaterial({ lumaPhi: 10, depthPhi: 2, normalPhi: 3, radius: 6, rings: 2, samples: 16 });
  g.blendIntensity = 1.0;
  comp.addPass(g); comp.addPass(new OutputPass());
  comp.render();
  return renderer.domElement.toDataURL('image/png');
}

function override(scene, fn) {
  const saved = [];
  scene.traverse((o) => { if (o.isMesh) { saved.push([o, o.material]); o.material = fn(o); } });
  return () => saved.forEach(([o, m]) => { o.material = m; });
}

window.renderShip = async (name, opts = {}) => {
  const def = SHIPS[name];
  const hull = def.build();
  const scene = stage(hull, def.look || {});
  const cam = camera(opts.tilt || 0);
  const out = {};
  out.beauty = shot(scene, cam, opts.ao !== false);
  const prevTM = renderer.toneMapping; renderer.toneMapping = THREE.NoToneMapping;
  const white = new THREE.MeshBasicMaterial({ color: 0xffffff }), black = new THREE.MeshBasicMaterial({ color: 0x000000 });
  let undo = override(scene, () => white); out.mask = shot(scene, cam, false); undo();
  for (const k of ['e', 'l']) {
    undo = override(scene, (o) => (o.userData.glow === k ? new THREE.MeshBasicMaterial({ color: o.material.emissive || 0xffffff }) : black));
    renderer.setClearColor(0x000000, 1); renderer.render(scene, cam); out['glow_' + k] = renderer.domElement.toDataURL('image/png'); undo();
  }
  renderer.toneMapping = prevTM;
  return out;
};
window.ready = true;
