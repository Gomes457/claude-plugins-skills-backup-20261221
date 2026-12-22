// Geometry check without rendering: steps the whole video and measures the real meshes. Run with: node check.mjs
import React from 'react';
import * as THREE from 'three';
import {delayRender} from 'remotion';
import {ThreeCanvas} from '@remotion/three';
import {useThree} from '@react-three/fiber';
import {Scene, camAt} from './world';
import {DURATION} from './Video';

const STEP = 0.1; // seconds of video
const DEEP = 0.04; // metres; shallower contact is not visible
// contact that is meant to happen: entity or entity/part, in any order
const OK: [string, string][] = [['rope', 'truck'], ['rope', 'bed'], ['rope', 'hero'], ['rope', 'moon'], ['rope', 'fach'], ['rope', 'home'], ['tij', 'fach'], ['tij', 'bed'], ['tij', 'rope'], ['tij', 'truck'], ['tij', 'hero'], ['hero', 'truck'], ['bed', 'cop'], ['bed', 'st'], ['cop', 'st'], ['esquina', 'bed'], ['esquina', 'praca'], ['esquina', 'guin'], ['esquina', 'esq'], ['esquina', 'dust'], ['dust', 'bed'], ['dust', 'praca'], ['dust', 'esq'], ['dust', 'guin'], ['dust', 'lua'], ['dust', 'moon'], ['dust', 'quintal'], ['dust', 'amigo'], ['dust', 'conv'], ['moon', 'amigo'], ['moon', 'quintal/chao'], ['risco', 'flan'], ['risco', 'lua'], ['risco', 'moon'], ['moon', 'flan'], ['moon', 'bed'], ['mola', 'praca'], ['mola', 'hero'], ['hero', 'praca/igreja'], ['lev', 'hero'], ['lev', 'guin'], ['hero', 'guin'], ['teia', 'velho'], ['teia', 'pot'], ['pot', 'k'], ['poof', 'conv'], ['poof', 'hero'], ['flan', 'lua'], ['cop', 'quintal/chao'], ['conv', 'quintal/chao'], ['hero', 'quintal/chao'], ['esq', 'guin']];

type Part = {mesh: THREE.Mesh; ent: string; label: string; c: THREE.Vector3; ax: THREE.Vector3[]; h: number[]; rad: number; color: string; soft: boolean};
type Face = {part: Part; o: THREE.Vector3; n: THREE.Vector3; u: THREE.Vector3; v: THREE.Vector3; hu: number; hv: number};

const partOf = (mesh: THREE.Mesh): Part | null => {
  // shortcut: the far scenery is not measured, nobody gets near it; measure it if a scene ever goes there
  for (let o: THREE.Object3D | null = mesh; o; o = o.parent) if (o.name === 'longe') return null;
  if (Math.abs(mesh.matrixWorld.determinant()) < 1e-9) return null;
  const g = mesh.geometry;
  if (!g.boundingBox) g.computeBoundingBox();
  const size = g.boundingBox!.getSize(new THREE.Vector3()).toArray();
  const c = g.boundingBox!.getCenter(new THREE.Vector3()).applyMatrix4(mesh.matrixWorld);
  const ax = [0, 1, 2].map((i) => new THREE.Vector3().setFromMatrixColumn(mesh.matrixWorld, i));
  // shortcut: round shapes are boxes shrunk 15%, use exact spheres if corners start to raise false alarms
  const k = /Sphere|Icosa/.test(g.type) ? [0.85, 0.85, 0.85] : /Cylinder/.test(g.type) ? [0.85, 1, 0.85] : [1, 1, 1];
  const h = ax.map((a, i) => (a.length() * size[i] * k[i]) / 2);
  ax.forEach((a) => a.normalize());
  let ent = '', name = '';
  for (let o: THREE.Object3D | null = mesh; o; o = o.parent) {
    if (o.name.startsWith('#')) { ent = o.name.slice(1); break; }
    if (o.name && !name) name = o.name;
  }
  const m = mesh.material as THREE.MeshLambertMaterial;
  // shortcut: ropes and the blanket are curved sheets, their boxes are mostly air; look at them in the stills
  const soft = g.type === 'TubeGeometry' || (g.type === 'PlaneGeometry' && Math.min(...size) > 0.05);
  return {mesh, soft, ent, label: name ? `${ent}/${name}` : `${ent}(${g.type.replace('Geometry', '')} ${h.map((q) => (2 * q).toFixed(1)).join('x')} em ${c.toArray().map((q) => q.toFixed(1)).join(',')})`, c, ax, h, rad: Math.hypot(...h), color: m.map ? mesh.uuid : m.color.getHexString() + m.emissive?.getHexString()};
};

// separating axis test; returns how deep the boxes overlap, 0 when apart
const depth = (a: Part, b: Part) => {
  const d = b.c.clone().sub(a.c);
  const axes = [...a.ax, ...b.ax];
  for (const x of a.ax) for (const y of b.ax) { const z = x.clone().cross(y); if (z.lengthSq() > 1e-4) axes.push(z.normalize()); }
  let min = Infinity;
  for (const x of axes) {
    const reach = [0, 1, 2].reduce((s, i) => s + a.h[i] * Math.abs(x.dot(a.ax[i])) + b.h[i] * Math.abs(x.dot(b.ax[i])), 0);
    min = Math.min(min, reach - Math.abs(d.dot(x)));
    if (min <= 0) return 0;
  }
  return min;
};

const facesOf = (p: Part): Face[] => {
  const t = p.mesh.geometry.type;
  if (!/Box|Plane|Circle/.test(t)) return [];
  const out: Face[] = [];
  for (const i of t === 'BoxGeometry' ? [0, 1, 2] : [2]) for (const s of t === 'BoxGeometry' ? [1, -1] : [1]) {
    const n = p.ax[i].clone().multiplyScalar(s), j = (i + 1) % 3, k = (i + 2) % 3;
    out.push({part: p, n, o: p.c.clone().addScaledVector(n, p.h[i]), u: p.ax[j], v: p.ax[k], hu: p.h[j], hv: p.h[k]});
  }
  return out;
};
// points of the smaller face that also lie on the other one, within the depth-buffer error
const shared = (a: Face, b: Face, eps: number) => {
  if (a.n.dot(b.n) < 0.9999 || Math.abs(b.o.clone().sub(a.o).dot(a.n)) > eps) return [];
  const [s, g] = a.hu * a.hv < b.hu * b.hv ? [a, b] : [b, a];
  const pts: THREE.Vector3[] = [];
  for (let i = -0.9; i <= 0.91; i += 0.36) for (let j = -0.9; j <= 0.91; j += 0.36) {
    const p = s.o.clone().addScaledVector(s.u, i * s.hu).addScaledVector(s.v, j * s.hv), d = p.clone().sub(g.o);
    if (Math.abs(d.dot(g.u)) < g.hu && Math.abs(d.dot(g.v)) < g.hv) pts.push(p);
  }
  return pts;
};

const selfTest = () => {
  const box = (x: number, z: number, c: string) => {
    const m = new THREE.Mesh(new THREE.BoxGeometry(1, 1, 1), new THREE.MeshLambertMaterial({color: c}));
    m.position.set(x, 0, z); m.updateMatrixWorld(true);
    return partOf(m)!;
  };
  const a = box(0, 0, 'red'), b = box(0.9, 0, 'blue'), c = box(1.1, 0, 'blue');
  const z = (p: Part, q: Part) => facesOf(p).some((f) => facesOf(q).some((g) => shared(f, g, 0.001).length));
  if (Math.abs(depth(a, b) - 0.1) > 1e-6 || depth(a, c) !== 0 || !z(a, b) || z(a, c)) throw new Error('self-test failed');
  const tilted = box(0.9, 0.01, 'blue');
  if (facesOf(a).filter((f) => Math.abs(f.n.z) > 0.9).some((f) => facesOf(tilted).some((g) => shared(f, g, 0.001).length))) throw new Error('self-test: 1 cm apart is not z-fighting');
};

type Hit = {kind: string; a: string; b: string; from: number; to: number; max: number; at: number};
const hits: Hit[] = [];
const note = (t: number, kind: string, a: string, b: string, v: number) => {
  const [x, y] = kind === 'camera' ? [a, b] : [a, b].sort();
  const key = (q: string) => q.replace(/\((\w+) .*\)/, '$1');
  const h = hits.find((q) => q.kind === kind && key(q.a) === key(x) && key(q.b) === key(y) && t - q.to < 0.25);
  if (!h) hits.push({kind, a: x, b: y, from: t, to: t, max: v, at: t});
  else { h.to = t; if (v > h.max) { h.max = v; h.at = t; h.a = x; h.b = y; } }
};
const allowed = (a: Part, b: Part) => {
  const is = (p: Part, k: string) => p.ent.replace(/\d+$/, '') === k || p.label.replace(/\d+\//, '/') === k || p.label.endsWith('/' + k);
  return OK.some(([x, y]) => (is(a, x) && is(b, y)) || (is(a, y) && is(b, x)));
};
const SETS = ['fach', 'home', 'ave', 'praca', 'k', 'esq', 'ar', 'lua', 'orb', 'quintal'];

const measure = (scene: THREE.Object3D, t: number) => {
  scene.updateMatrixWorld(true);
  const cam = new THREE.PerspectiveCamera(50, 9 / 16, 0.05, 600), v = camAt(t);
  cam.fov = v.fov; cam.position.set(...v.p); cam.lookAt(...v.l); cam.updateProjectionMatrix(); cam.updateMatrixWorld(true);
  const inFrame = (p: THREE.Vector3) => { const q = p.clone().project(cam); return q.z < 1 && Math.abs(q.x) < 1 && Math.abs(q.y) < 1; };
  const meshes: THREE.Mesh[] = [];
  scene.traverse((o) => { if ((o as THREE.Mesh).isMesh) meshes.push(o as THREE.Mesh); });
  const ps = meshes.map(partOf).filter((p): p is Part => !!p && !!p.ent);
  const byMesh = new Map(ps.map((p) => [p.mesh as THREE.Object3D, p]));
  const ray = new THREE.Raycaster();
  const firstHit = (p: THREE.Vector3) => {
    ray.set(cam.position, p.clone().sub(cam.position).normalize());
    return ray.intersectObjects(meshes, false)[0];
  };

  for (let i = 0; i < ps.length; i++) for (let j = i + 1; j < ps.length; j++) {
    const a = ps[i], b = ps[j];
    if (a.soft || b.soft || a.ent === b.ent || a.c.distanceToSquared(b.c) > (a.rad + b.rad) ** 2 || (SETS.includes(a.ent) && SETS.includes(b.ent)) || allowed(a, b)) continue;
    const d = depth(a, b);
    if (d >= DEEP && inFrame(a.rad < b.rad ? a.c : b.c)) note(t, 'colisao', a.label, b.label, d);
  }

  const fs = ps.filter((p) => !p.soft).flatMap(facesOf);
  for (let i = 0; i < fs.length; i++) for (let j = i + 1; j < fs.length; j++) {
    const a = fs[i], b = fs[j];
    if (a.n.x * b.n.x + a.n.y * b.n.y + a.n.z * b.n.z < 0.9999) continue;
    if (Math.abs((b.o.x - a.o.x) * a.n.x + (b.o.y - a.o.y) * a.n.y + (b.o.z - a.o.z) * a.n.z) > 0.01) continue;
    if (a.part === b.part || a.part.color === b.part.color) continue;
    const z = cam.position.distanceTo(a.o);
    // 24-bit depth buffer: one step is z^2 / (near * 2^24); four steps, at least 0.2 mm
    const pts = shared(a, b, Math.max(0.0002, (4 * z * z) / (0.05 * 2 ** 24)));
    const seen = pts.filter((p) => inFrame(p) && a.n.dot(cam.position.clone().sub(p)) > 0 && Math.abs((firstHit(p)?.distance ?? 0) - p.distanceTo(cam.position)) < 0.003);
    if (seen.length) note(t, 'z-fighting', `${a.part.label} #${a.part.color.slice(0, 6)}`, `${b.part.label} #${b.part.color.slice(0, 6)}`, seen.length / 36);
  }

  scene.traverse((o) => {
    if (o.name !== 'cabeca') return;
    const P = (x: number, y: number, z: number) => o.localToWorld(new THREE.Vector3(x, y, z));
    const pts = [P(-0.16, 0.42, 0.47), P(0.16, 0.42, 0.47), P(0, 0.33, 0.5), P(0, 0.2, 0.42)];
    const front = P(0, 0.4, 1).sub(P(0, 0.4, 0));
    if (front.dot(cam.position.clone().sub(pts[2])) < 0 || !pts.every(inFrame)) return;
    const ent = (() => { let q: THREE.Object3D | null = o; while (q && !q.name.startsWith('#')) q = q.parent; return q?.name.slice(1) ?? '?'; })();
    const block = pts.map((p) => { const h = firstHit(p), q = h && byMesh.get(h.object); return h && q && q.ent !== ent && h.distance < p.distanceTo(cam.position) - 0.02 ? q.label : ''; }).filter(Boolean);
    if (block.length >= 2) note(t, 'camera', ent + '/rosto', block[0], block.length / 4);
  });
};

const Probe: React.FC = () => {
  const scene = useThree((s) => s.scene);
  const [i, setI] = React.useState(0);
  React.useState(() => delayRender('check')); // never released: check.mjs closes the page once it has the result
  const t = i * STEP, end = DURATION / 30;
  React.useLayoutEffect(() => {
    try {
      if (!i) selfTest();
      if (i % 50 === 0) console.log(`CHECKING ${t.toFixed(0)} of ${end.toFixed(0)} s`);
      if (t < end) { measure(scene, t); const id = setTimeout(() => setI(i + 1), 0); return () => clearTimeout(id); }
      console.log('CHECK ' + JSON.stringify({samples: i, hits}));
    } catch (e) { console.log('CHECK ' + JSON.stringify({error: String((e as Error).stack)})); }
  }, [i]);
  return t < end ? <Scene t={t} /> : null;
};
export const Check: React.FC = () => <ThreeCanvas width={90} height={160}><Probe /></ThreeCanvas>;
