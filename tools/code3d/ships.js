// The five test hulls, built from code. Footprints, turret rings and nozzles sit where the painted hulls have them,
// so the game's hardpoints, engine flames and hit areas still line up.
import * as THREE from 'three';
import { Hull, M, flipX, surfaceMaps, paint, glowMat, glassMat } from './lib.js';

// ---------------------------------------------------------------- Viper: red three-prong assault frigate
function viper() {
  const h = new Hull(), mp = surfaceMaps(11, { panel: 26, grime: 0.4, rust: 0.25 });
  const red = paint(mp, 0xa3201a, { metal: 0.25, rough: 0.45 });
  const red2 = paint(mp, 0x7a1612, { metal: 0.3, rough: 0.5 });
  const dark = paint(mp, 0x3c3d43, { metal: 0.55, rough: 0.45 });
  const steel = paint(mp, 0x6d6f75, { metal: 0.9, rough: 0.35 });
  const orange = glowMat(0xff7a1a, 1.8), canopy = glassMat(0x2a1208);
  // spine
  const spine = M([[0, 182], [9, 206], [20, 258], [28, 330], [33, 420], [46, 470], [46, 560], [36, 620], [40, 700], [36, 790], [28, 832], [0, 832]]);
  h.plate(spine, 0, 10, dark, 2);
  h.plate(M([[0, 190], [7, 212], [16, 262], [23, 330], [26, 410], [34, 470], [34, 548], [26, 600], [0, 600]]), 12, 8, red, 2.5);
  h.plate(M([[0, 620], [26, 626], [30, 700], [26, 780], [0, 780]]), 12, 6, red2, 2);
  h.dome(0, 300, 14, 20, 1, 3.2, 0.7, canopy);
  h.box(0, 430, 10, 70, 20, 3, steel);
  h.vents(0, 500, 30, 36, 6, 20, dark);
  for (const y of [470, 520]) { h.strip(29, y, 4, 22, 20, orange); h.strip(-29, y, 4, 22, 20, orange); }
  // outer blades
  const blade = [[150, 262], [168, 300], [194, 380], [210, 470], [216, 560], [206, 650], [188, 735], [166, 800], [152, 832], [140, 795], [148, 700], [156, 600], [150, 520], [138, 440], [130, 360], [136, 300]];
  h.pair(blade, 0, 9, dark, 2);
  const bladeTop = [[152, 280], [166, 312], [188, 385], [201, 470], [206, 556], [197, 645], [181, 725], [163, 785], [153, 760], [157, 690], [163, 600], [158, 515], [147, 440], [141, 365], [146, 312]];
  h.pair(bladeTop, 11, 8, red, 2.5);
  h.pair([[170, 480], [188, 480], [190, 600], [174, 640], [166, 600]], 21, 3, red2, 1);
  for (const s of [1, -1]) {
    h.strip(s * 158, 420, 3, 40, 21, orange, s * -0.12);
    h.strip(s * 175, 690, 3, 34, 21, orange, s * 0.2);
    h.box(s * 152, 820, 14, 26, 6, 8, steel);
  }
  // struts joining blades to spine
  for (const [y, a] of [[455, 0.18], [610, -0.12]]) {
    h.boxPair(95, y, 112, 26, 2, 9, dark, a);
    h.boxPair(95, y, 104, 12, 11, 4, red2, a);
    h.boxPair(95, y + 9, 70, 3, 15.5, 1, orange, a, 'l');
  }
  h.greebles(36, 640, 46, 780, 10, 12, [steel, dark], 3);
  // engines: two in the spine, one per blade
  for (const x of [-17, 17]) h.nozzle(x, 832, 16, 44, 8, dark, glowMat(0xff8a2a, 1.8), steel);
  for (const x of [-152, 152]) h.nozzle(x, 836, 9, 26, 7, dark, glowMat(0xff8a2a, 1.8), steel);
  h.light(-212, 520, 3, 12, glowMat(0xff3030, 1.8)); h.light(212, 520, 3, 12, glowMat(0x30ff60, 1.8));
  // layered armour + vents
  h.insetPair(bladeTop, 9, 19, 4, red, 1.5);
  h.inset(M([[0, 190], [7, 212], [16, 262], [23, 330], [26, 410], [34, 470], [34, 548], [26, 600], [0, 600]]), 8, 20, 4, red, 1.5);
  h.glowVentPair(30, 360, 5, 34, 4, 14, dark, orange, 0.08);
  h.glowVentPair(146, 560, 7, 46, 5, 13, dark, orange, -0.04);
  h.glowVentPair(192, 430, 5, 30, 4, 13, dark, orange, -0.2);
  h.box(0, 800, 66, 46, 10, 8, dark); h.boxPair(24, 760, 14, 40, 18, 3, steel);
  return h;
}

// ---------------------------------------------------------------- Hornet: Spartan shield destroyer (white, navy, gold)
function hornet() {
  const h = new Hull(), mp = surfaceMaps(23, { panel: 30, grime: 0.18 });
  const white = paint(mp, 0xd9dde2, { metal: 0.2, rough: 0.38 });
  const navy = paint(mp, 0x24365e, { metal: 0.4, rough: 0.45 });
  const gold = paint(mp, 0xc99b3c, { metal: 1.0, rough: 0.28, normal: 0.3 });
  const dark = paint(mp, 0x24262b, { metal: 0.8, rough: 0.4 });
  const steel = paint(mp, 0x8b9099, { metal: 0.95, rough: 0.3 });
  const blue = glowMat(0x7fd6ff, 1.8);
  const hullO = M([[0, 52], [20, 128], [40, 200], [92, 292], [160, 380], [236, 528], [222, 600], [176, 700], [150, 780], [120, 850], [84, 880], [84, 958], [0, 958]]);
  h.plate(hullO, 0, 10, navy, 2);
  // white armour wings
  h.pair([[46, 214], [96, 298], [160, 386], [226, 528], [212, 594], [168, 690], [140, 770], [110, 840], [70, 860], [64, 700], [72, 560], [56, 420], [40, 300]], 12, 9, white, 3);
  h.pair([[120, 560], [196, 560], [178, 640], [140, 720], [120, 690]], 23, 4, navy, 1.5);
  h.pair([[196, 548], [222, 548], [208, 600], [174, 680], [160, 680]], 23, 3, gold, 1);
  // gold edge trim
  h.pair([[42, 204], [48, 214], [98, 296], [162, 384], [234, 528], [228, 538], [156, 390], [92, 304]], 12, 10, gold, 1);
  // central spine with light bar
  h.plate(M([[0, 60], [14, 130], [24, 200], [30, 300], [30, 820], [22, 900], [0, 905]]), 12, 14, white, 3);
  h.plate(M([[0, 100], [6, 140], [9, 220], [9, 780], [0, 790]]), 29, 2, dark, 1);
  h.strip(0, 450, 6, 640, 31, blue);
  h.pair([[30, 260], [44, 300], [44, 520], [30, 540]], 26, 3, gold, 1);
  h.box(0, 690, 34, 30, 28, 6, steel); h.disc(0, 690, 8, 34, 3, dark);
  h.dome(0, 170, 12, 26, 1, 2.6, 0.8, glassMat(0x0f2a44));
  // turret rings (painted ones at 196,252 / 314,252 on the 512 sprite)
  for (const x of [-118, 118]) h.pad(x, 504, 42, 21, steel, dark, gold);
  h.greebles(44, 600, 74, 840, 18, 21, [steel, dark, navy], 5, true, 4);
  h.vents(150, 470, 40, 40, 5, 21, dark, -0.5); h.vents(-150, 470, 40, 40, 5, 21, dark, 0.5);
  for (const s of [1, -1]) for (let i = 0; i < 5; i++) h.strip(s * (100 + i * 6), 640 + i * 26, 6, 4, 24, blue);
  // engines
  for (const x of [-46, 46]) h.nozzle(x, 935, 27, 70, 10, dark, glowMat(0x8fdcff, 2.6), steel);
  h.light(-232, 534, 4, 14, glowMat(0xff3030, 1.8)); h.light(232, 534, 4, 14, glowMat(0x30ff60, 1.8));
  h.insetPair([[46, 214], [96, 298], [160, 386], [226, 528], [212, 594], [168, 690], [140, 770], [110, 840], [70, 860], [64, 700], [72, 560], [56, 420], [40, 300]], 12, 21, 3, white, 1.5);
  h.glowVentPair(56, 360, 6, 40, 5, 26, dark, blue, 0.1);
  h.box(0, 880, 120, 50, 8, 12, dark);
  // break up the white wings: navy insets, gold seams, sensor blisters, hull lights
  h.pair([[70, 300], [110, 330], [130, 400], [96, 420], [72, 380]], 24, 3, navy, 1);
  h.pair([[150, 420], [190, 470], [196, 500], [168, 470]], 24, 2.5, gold, 0.8);
  h.pair([[78, 760], [120, 740], [104, 820], [76, 840]], 24, 3, navy, 1);
  for (const s of [1, -1]) { h.box(s * 100, 610, 70, 3, 24, 1.5, gold, s * -0.9); h.box(s * 120, 430, 4, 60, 24, 1.5, gold, s * -0.55);
    h.dome(s * 84, 470, 7, 24, 1, 1, 0.8, steel); h.dome(s * 150, 640, 6, 26, 1, 1.6, 0.7, steel); }
  h.greebles(60, 360, 120, 440, 14, 24, [steel, dark], 31, true, 3);
  h.greebles(32, 880, 80, 920, 10, 20, [steel, dark], 33, true, 5);
  return h;
}

// ---------------------------------------------------------------- Raptor: Crimson Reaver assault cruiser (rusted, spiked)
function raptor() {
  const h = new Hull(), mp = surfaceMaps(37, { panel: 28, grime: 0.9, rust: 1.0, grimeRGB: '70,32,18' });
  const red = paint(mp, 0xb8452c, { metal: 0.25, rough: 0.55 });
  const red2 = paint(mp, 0x6e2418, { metal: 0.35, rough: 0.66 });
  const iron = paint(mp, 0x6a625b, { metal: 0.5, rough: 0.5 });
  const steel = paint(mp, 0x6a625c, { metal: 0.9, rough: 0.45 });
  const orange = glowMat(0xff7418, 1.8);
  // core hull
  h.plate(M([[0, 110], [36, 170], [64, 260], [104, 330], [150, 400], [205, 470], [232, 500], [214, 570], [170, 640], [150, 720], [140, 800], [146, 860], [104, 930], [80, 965], [0, 965]]), 0, 10, iron, 2);
  // armour blades (layered spikes)
  h.pair([[40, 170], [70, 260], [112, 340], [164, 410], [226, 492], [196, 520], [150, 500], [110, 450], [70, 380], [44, 300]], 12, 9, red, 3);
  h.pair([[150, 520], [222, 506], [204, 570], [160, 640], [140, 700], [126, 640], [130, 580]], 12, 9, red, 3);
  h.pair([[128, 720], [148, 730], [142, 820], [150, 860], [118, 900], [100, 840]], 12, 8, red2, 2);
  h.pair([[160, 404], [236, 455], [246, 500], [226, 500]], 6, 7, red2, 1.5); // side spur
  h.pair([[118, 590], [170, 600], [248, 560], [190, 640], [140, 690]], 4, 6, iron, 1.5); // rear spur
  // forward horns
  h.pair([[62, 60], [82, 140], [96, 240], [86, 300], [60, 230], [50, 150]], 8, 10, red, 3);
  h.pair([[64, 90], [78, 160], [84, 230], [72, 240], [60, 160]], 21, 3, red2, 1);
  // central ram + raised keel
  h.plate(M([[0, 52], [18, 120], [32, 220], [40, 340], [46, 520], [50, 760], [44, 900], [0, 920]]), 12, 14, red, 3);
  h.plate(M([[0, 120], [9, 200], [16, 360], [18, 800], [0, 820]]), 29, 3, iron, 1);
  h.dome(0, 280, 12, 30, 1, 2.5, 0.6, glassMat(0x2a0d05));
  for (let i = 0; i < 6; i++) h.box(0, 380 + i * 22, 30, 8, 30, 3, steel);
  for (const y of [560, 600, 640, 820]) { h.strip(30, y, 4, 18, 28, orange); h.strip(-30, y, 4, 18, 28, orange); }
  // turret rings
  for (const [x, y] of [[-132, 445], [132, 445], [0, 661]]) h.pad(x, y, 38, 23, steel, iron, null);
  h.boxPair(110, 470, 50, 14, 22, 3, iron, 0.6);
  h.greebles(52, 680, 120, 880, 24, 22, [steel, iron, red2], 9, true, 6);
  h.greebles(60, 330, 110, 400, 10, 22, [steel, iron], 13, true, 4);
  for (const s of [1, -1]) { h.vents(s * 175, 455, 30, 30, 5, 22, iron, s * -0.6); h.strip(s * 188, 560, 3, 28, 22, orange, s * 0.5); }
  for (const x of [-46, 0, 46]) h.nozzle(x, 946, 20, 52, 9, iron, glowMat(0xff8030, 2.6), steel);
  h.light(-244, 497, 3.5, 12, glowMat(0xff3030, 1.8)); h.light(244, 497, 3.5, 12, glowMat(0x30ff60, 1.8));
  h.insetPair([[40, 170], [70, 260], [112, 340], [164, 410], [226, 492], [196, 520], [150, 500], [110, 450], [70, 380], [44, 300]], 9, 21, 4, red2, 1.5);
  h.insetPair([[150, 520], [222, 506], [204, 570], [160, 640], [140, 700], [126, 640], [130, 580]], 9, 21, 4, red2, 1.5);
  h.glowVentPair(80, 300, 6, 40, 5, 22, iron, orange, -0.45);
  h.glowVentPair(150, 610, 6, 36, 4, 22, iron, orange, 0.5);
  h.box(0, 905, 150, 50, 8, 12, iron);
  h.greebles(40, 160, 70, 330, 16, 26, [steel, iron], 41, true, 4);
  h.greebles(120, 500, 200, 560, 14, 21, [steel, iron, red2], 43, true, 4);
  for (const s of [1, -1]) { h.box(s * 62, 560, 18, 120, 26, 4, iron); h.box(s * 62, 560, 8, 100, 30, 2, steel); }
  return h;
}

// ---------------------------------------------------------------- Ironside: Ironclad Militia gun cruiser (olive, slab armour)
function ironside() {
  const h = new Hull(), mp = surfaceMaps(41, { panel: 40, grime: 0.6, rust: 0.4, grimeRGB: '40,38,26' });
  const olive = paint(mp, 0x6e7248, { metal: 0.2, rough: 0.7 });
  const olive2 = paint(mp, 0x555a37, { metal: 0.2, rough: 0.72 });
  const gun = paint(mp, 0x4b4e52, { metal: 0.85, rough: 0.45 });
  const steel = paint(mp, 0x7d8085, { metal: 0.9, rough: 0.4 });
  const amber = glowMat(0xffa630, 1.8);
  // frame
  h.plate(M([[0, 116], [36, 118], [80, 160], [120, 200], [122, 380], [100, 400], [98, 560], [128, 600], [160, 690], [162, 790], [136, 850], [100, 880], [100, 906], [0, 906]]), 0, 12, gun, 2);
  // bow block
  h.plate(M([[0, 124], [32, 126], [74, 166], [110, 206], [110, 374], [0, 374]]), 14, 12, olive, 3);
  h.plate(M([[0, 150], [28, 152], [60, 182], [60, 250], [0, 250]]), 29, 6, olive2, 2);
  h.box(0, 205, 64, 22, 36, 2.5, gun); h.box(0, 232, 64, 8, 36, 2, gun);
  for (const s of [1, -1]) for (let i = 0; i < 4; i++) h.box(s * 92, 230 + i * 34, 18, 18, 27, 4, gun);
  // waist armour bands
  for (let i = 0; i < 4; i++) h.plate(M([[0, 408 + i * 38], [86, 408 + i * 38], [90, 414 + i * 38], [90, 438 + i * 38], [86, 442 + i * 38], [0, 442 + i * 38]]), 14, 8, i % 2 ? olive2 : olive, 2);
  h.box(0, 480, 34, 140, 24, 6, steel); h.strip(0, 480, 4, 120, 30.5, amber);
  // aft block
  h.plate(M([[0, 572], [96, 572], [124, 606], [150, 690], [152, 784], [128, 836], [0, 836]]), 14, 12, olive, 3);
  h.pair([[100, 620], [140, 690], [142, 780], [120, 820], [100, 820]], 29, 4, olive2, 1.5);
  h.plate(M([[0, 660], [30, 660], [30, 820], [0, 820]]), 29, 5, gun, 1.5);
  h.vents(0, 740, 44, 100, 8, 35, steel);
  for (const s of [1, -1]) { h.strip(s * 146, 730, 3, 60, 30, amber); h.box(s * 160, 640, 10, 40, 4, 8, steel); h.box(s * 164, 760, 10, 40, 4, 8, steel); }
  // turret rings
  h.pad(0, 380, 40, 26, steel, gun, null);
  for (const x of [-64, 64]) h.pad(x, 587, 38, 26, steel, gun, null);
  h.greebles(60, 300, 100, 370, 10, 26, [steel, gun], 17, true, 5);
  h.greebles(40, 830, 96, 870, 12, 12, [steel, gun], 19, true, 5);
  for (const x of [-60, 0, 60]) h.nozzle(x, 890, 22, 50, 10, gun, glowMat(0xffa040, 2.6), steel);
  h.light(-120, 210, 3, 27, glowMat(0xff3030, 1.8)); h.light(120, 210, 3, 27, glowMat(0x30ff60, 1.8));
  h.light(-160, 700, 3, 18, amber); h.light(160, 700, 3, 18, amber);
  h.inset(M([[0, 124], [32, 126], [74, 166], [110, 206], [110, 374], [0, 374]]), 14, 26, 4, olive, 1.5);
  h.inset(M([[0, 572], [96, 572], [124, 606], [150, 690], [152, 784], [128, 836], [0, 836]]), 16, 26, 4, olive, 1.5);
  h.glowVentPair(110, 690, 6, 40, 5, 33, gun, amber, 0);
  h.box(0, 862, 190, 40, 8, 12, gun);
  // service detail on the slabs
  for (const s of [1, -1]) {
    for (let i = 0; i < 3; i++) h.box(s * 80, 300 + i * 22, 22, 12, 40, 3, gun);
    h.tube(s * 116, 470, 4, 4, 150, 26, steel, null, 12); h.tube(s * 70, 470, 3, 3, 150, 24, steel, null, 12);
    h.box(s * 120, 650, 30, 50, 40, 3, gun); h.vents(s * 120, 650, 22, 40, 6, 43, steel);
    h.box(s * 60, 800, 40, 24, 40, 3, gun);
  }
  h.greebles(10, 270, 60, 340, 14, 40, [steel, gun], 47, true, 4);
  h.greebles(36, 600, 90, 700, 14, 40, [steel, gun], 49, true, 4);
  h.box(0, 330, 40, 30, 40, 4, gun); h.disc(0, 330, 9, 44, 2, steel);
  return h;
}

// ---------------------------------------------------------------- Sunlance: Varn artillery battlecruiser (violet, gold, spinal lance)
function sunlance() {
  const h = new Hull(), mp = surfaceMaps(53, { panel: 30, grime: 0.2 });
  const violet = paint(mp, 0x63409a, { metal: 0.45, rough: 0.35 });
  const violet2 = paint(mp, 0x351c5c, { metal: 0.5, rough: 0.4 });
  const gold = paint(mp, 0xd4a54c, { metal: 1.0, rough: 0.25, normal: 0.3 });
  const black = paint(mp, 0x1b1a22, { metal: 0.7, rough: 0.35 });
  const steel = paint(mp, 0x8a8794, { metal: 0.95, rough: 0.3 });
  const lance = glowMat(0xffe7a0, 1.8);
  h.plate(M([[0, 60], [22, 90], [30, 170], [34, 290], [76, 330], [82, 370], [150, 420], [188, 480], [192, 590], [176, 650], [140, 700], [140, 760], [170, 830], [172, 880], [140, 930], [100, 968], [0, 968]]), 0, 10, black, 2);
  // violet armour flanks
  h.pair([[36, 300], [74, 340], [80, 376], [146, 426], [180, 482], [184, 586], [168, 644], [132, 692], [96, 700], [70, 640], [70, 420], [40, 360]], 12, 10, violet, 3);
  h.pair([[132, 712], [164, 830], [164, 876], [134, 920], [96, 940], [80, 880], [100, 760]], 12, 9, violet, 3);
  h.pair([[150, 520], [178, 520], [176, 590], [158, 640], [150, 600]], 25, 3, violet2, 1);
  // gold trims
  h.pair([[80, 380], [148, 430], [182, 486], [186, 496], [176, 492], [142, 440], [78, 394]], 12, 11, gold, 1);
  h.pair([[164, 834], [170, 836], [170, 880], [140, 926], [134, 922], [162, 878]], 12, 10, gold, 1);
  for (const s of [1, -1]) h.box(s * 110, 560, 4, 220, 23, 2, gold);
  // spinal lance: long barrel with emitter rings
  h.plate(M([[0, 52], [14, 70], [22, 140], [26, 300], [40, 360], [44, 700], [36, 880], [0, 900]]), 12, 16, violet2, 3);
  h.tube(0, 380, 13, 13, 640, 40, gold, null, 32);
  h.tube(0, 380, 6, 6, 646, 50, lance, 'l', 16);
  for (let i = 0; i < 9; i++) h.tube(0, 100 + i * 62, 17, 17, 8, 40, steel, null, 32);
  h.tube(0, 60, 9, 15, 26, 40, gold, null, 32);
  h.box(0, 760, 64, 90, 30, 8, black); h.box(0, 760, 40, 60, 38, 4, steel);
  h.dome(0, 820, 14, 30, 1, 1.6, 0.7, glassMat(0x2a1650));
  // turret rings
  for (const [x, y] of [[-128, 479], [128, 479]]) h.pad(x, y, 36, 25, steel, black, gold);
  h.pad(0, 658, 36, 32, steel, black, gold);
  h.greebles(50, 400, 72, 660, 16, 30, [steel, black, gold], 23, true, 4);
  for (const s of [1, -1]) { for (let i = 0; i < 6; i++) h.strip(s * (96 + i * 4), 480 + i * 24, 7, 3, 25, lance); h.vents(s * 150, 760, 30, 50, 6, 24, black); }
  for (const x of [-75, -25, 25, 75]) h.nozzle(x, 950, 18, 50, 9, black, glowMat(0xffd27a, 2.6), steel);
  h.light(-190, 535, 3.5, 14, glowMat(0xff3030, 1.8)); h.light(190, 535, 3.5, 14, glowMat(0x30ff60, 1.8));
  h.insetPair([[36, 300], [74, 340], [80, 376], [146, 426], [180, 482], [184, 586], [168, 644], [132, 692], [96, 700], [70, 640], [70, 420], [40, 360]], 10, 22, 3, violet, 1.5);
  h.insetPair([[132, 712], [164, 830], [164, 876], [134, 920], [96, 940], [80, 880], [100, 760]], 10, 21, 3, violet2, 1.5);
  h.glowVentPair(60, 260, 5, 40, 5, 28, black, lance, 0.1);
  h.box(0, 925, 200, 50, 8, 12, black);
  h.greebles(80, 600, 130, 690, 14, 25, [steel, black, gold], 51, true, 4);
  h.greebles(90, 780, 140, 880, 14, 24, [steel, black], 53, true, 4);
  return h;
}

export const SHIPS = {
  viper: { build: viper, look: {} },
  hornet: { build: hornet, look: { rimColor: 0xbfd4ff } },
  raptor: { build: raptor, look: { rimColor: 0xffb080, env: 1.2 } },
  ironside: { build: ironside, look: { env: 1.1 } },
  sunlance: { build: sunlance, look: { rimColor: 0xd0a0ff, env: 0.65 } },
};
