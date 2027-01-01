/* Solid glyphs for the claim roles, and the paper and glass of the 3D views. Shapes repeat the 2D glyphs of atlas.js. Agent-written. */
import * as THREE from 'three';
import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';
import { RoundedBoxGeometry } from 'three/addons/geometries/RoundedBoxGeometry.js';

const part = (g, k) => { const h = g.index ? g.toNonIndexed() : g; for (const n of Object.keys(h.attributes)) if (n !== 'position' && n !== 'normal') h.deleteAttribute(n); h.setAttribute('part', new THREE.BufferAttribute(new Float32Array(h.attributes.position.count).fill(k), 1)); return h; };
const join = (...g) => mergeGeometries(g.flat(), false);

/* unit glyphs: radius about 1, face towards +z. part 0 takes the role colour, part 1 the second colour */
export const GLYPH = {
  derived: () => { const bars = []; for (let i = -2; i <= 2; i++) bars.push(part(new THREE.BoxGeometry(0.3, 0.17, 0.3).translate(i * 0.46, -1.42, 0), 1)); return join(part(new THREE.SphereGeometry(0.94, 40, 28), 0), bars); },
  supplied: () => {
    // corner brackets of a box: a place held open, not a solid thing
    const a = 0.84, t = 0.16, L = 0.5, g = [];
    for (const x of [-1, 1]) for (const y of [-1, 1]) for (const z of [-1, 1]) {
      g.push(part(new THREE.BoxGeometry(L, t, t).translate(x * (a - L / 2 + t / 2), y * a, z * a), 0), part(new THREE.BoxGeometry(t, L, t).translate(x * a, y * (a - L / 2 + t / 2), z * a), 0), part(new THREE.BoxGeometry(t, t, L).translate(x * a, y * a, z * (a - L / 2 + t / 2)), 0));
    }
    return join(g);
  },
  countermodel: () => {
    // one case solid, the other the same shape as a cage: the same outline, a different inside
    const d = new THREE.SphereGeometry(0.98, 32, 28, 0, Math.PI).rotateY(-Math.PI / 2), c = new THREE.CircleGeometry(0.98, 40).rotateY(Math.PI / 2), t = 0.085, R = 0.98 - t;
    const arc = () => new THREE.TorusGeometry(R, t, 10, 40, Math.PI).rotateZ(-Math.PI / 2);
    return join([d, c].map((g) => part(g.translate(-0.16, 0, 0), 0)), [arc(), arc().rotateX(Math.PI / 2), new THREE.TorusGeometry(R, t, 10, 64).rotateY(Math.PI / 2)].map((g) => part(g.translate(0.16 + t, 0, 0), 0)));
  },
  price: () => join([-1, 0, 1].map((k) => part(new THREE.CylinderGeometry(0.96, 0.96, 0.5, 44).translate(0, k * 0.68, 0), 0))),
  open: () => { const a0 = 0.15, arc = 5.1, r = 0.8, t = 0.21, cap = (a) => new THREE.SphereGeometry(t, 16, 12).translate(r * Math.cos(a), r * Math.sin(a), 0); return join([new THREE.TorusGeometry(r, t, 18, 72, arc), cap(0), cap(arc)].map((g) => part(g.rotateZ(a0), 0))); },
  control: () => join(part(new THREE.TorusGeometry(0.72, 0.14, 16, 56), 0), part(new THREE.CylinderGeometry(0.14, 0.14, 2.56, 16).rotateZ(-0.73), 0)),
  revision: () => { const P = (k) => [[0, 1.03], [1, -0.69], [-1, -0.69]].map(([x, y]) => new THREE.Vector2(x * k, y * k + (k - 1) * 0.1)), s = new THREE.Shape(P(1)); s.holes.push(new THREE.Path(P(0.78).reverse())); return join(part(new THREE.ExtrudeGeometry(s, { depth: 0.16, bevelEnabled: false }), 0)); },
  full: () => join(part(new THREE.TorusGeometry(1.5, 0.085, 12, 72), 0)),
  part: () => join(part(new THREE.TorusGeometry(1.5, 0.085, 12, 40, Math.PI).rotateZ(-Math.PI / 2), 0))
};

/* a standard material whose instances can fade into the background, with two colours chosen by the 'part' attribute. With opt.table, a list of
   [colour, metalness, roughness], each instance picks a row of the table by its 'tone', so one material serves metal, white and black alike */
export function dimmable(stage, opt) {
  const table = opt && opt.table;
  if (table) { opt = { ...opt }; delete opt.table; }
  const u = { uGhost: { value: 0 }, c0: { value: new THREE.Color(1, 1, 1) }, c1: { value: new THREE.Color(1, 1, 1) }, ...(table ? { tC: { value: table.map((t) => new THREE.Color(...t[0])) }, tM: { value: table.map((t) => new THREE.Vector2(t[1], t[2])) } } : {}) };
  const m = new (opt && opt.clearcoat ? THREE.MeshPhysicalMaterial : THREE.MeshStandardMaterial)({ roughness: 0.42, metalness: 0, ...opt });
  m.userData.u = u;
  m.onBeforeCompile = (s) => {
    Object.assign(s.uniforms, u);
    s.vertexShader = s.vertexShader.replace('#include <common>', '#include <common>\nattribute float part;\n#ifdef USE_INSTANCING\nattribute float dim;\n#endif\nvarying float vPart,vDim;').replace('#include <begin_vertex>', '#include <begin_vertex>\nvPart=part;\n#ifdef USE_INSTANCING\nvDim=dim;\n#else\nvDim=1.;\n#endif\n');
    s.fragmentShader = s.fragmentShader.replace('#include <common>', '#include <common>\nuniform vec3 c0,c1;uniform float uGhost;varying float vPart,vDim;').replace('#include <color_fragment>', 'if(vDim<.01||(uGhost>.5)==(vDim>.6))discard;diffuseColor.rgb*=vPart>.5?c1:c0;if(uGhost>.5)diffuseColor.a=vDim;');
    if (table) {
      const n = table.length;
      s.vertexShader = s.vertexShader.replace('varying float vPart,vDim;', 'varying float vPart,vDim;\n#ifdef USE_INSTANCING\nattribute float tone;\n#endif\nflat varying int vTone;').replace('vPart=part;', 'vPart=part;\n#ifdef USE_INSTANCING\nvTone=int(tone+.5);\n#else\nvTone=0;\n#endif\n');
      s.fragmentShader = s.fragmentShader.replace('varying float vPart,vDim;', `varying float vPart,vDim;flat varying int vTone;uniform vec3 tC[${n}];uniform vec2 tM[${n}];`).replace('diffuseColor.rgb*=vPart>.5?c1:c0;', 'diffuseColor.rgb=tC[vTone];').replace('#include <roughnessmap_fragment>', 'float roughnessFactor=tM[vTone].y;').replace('#include <metalnessmap_fragment>', 'float metalnessFactor=tM[vTone].x;');
    }
  };
  if (table) m.customProgramCacheKey = () => 'toned' + table.length;
  return m;
}
/* the same material for faded instances: blended, and it writes no depth, so nothing faded can hide something in focus */
export function ghostOf(m) {
  const g = m.clone(), u = { ...m.userData.u, uGhost: { value: 1 } };
  g.userData = { u };
  const f = m.onBeforeCompile;
  g.onBeforeCompile = (s, r) => { f(s, r); Object.assign(s.uniforms, u); };
  g.customProgramCacheKey = () => 'ghost' + m.uuid;
  g.transparent = true;
  g.depthWrite = false;
  return g;
}

/* instances of one geometry with a place, a size and a fade each */
export class Crowd {
  constructor(stage, geometry, material, n) {
    this.stage = stage;
    this.mesh = new THREE.InstancedMesh(geometry, material, n);
    this.mesh.frustumCulled = false;
    this.dim = new THREE.InstancedBufferAttribute(new Float32Array(n).fill(1), 1);
    geometry.setAttribute('dim', this.dim);
    if (material.userData.u && material.userData.u.tC) geometry.setAttribute('tone', (this.tone = new THREE.InstancedBufferAttribute(new Float32Array(n), 1)));
    this.goal = new Float32Array(n).fill(1);
    this.m = new THREE.Matrix4();
    stage.scene.add(this.mesh);
    if (material.userData.u && material.colorWrite !== false) {
      this.ghost = new THREE.InstancedMesh(geometry, ghostOf(material), n);
      this.ghost.instanceMatrix = this.mesh.instanceMatrix;
      this.ghost.frustumCulled = false;
      this.ghost.renderOrder = 6;
      this.ghost.visible = false;
      stage.scene.add(this.ghost);
    }
    stage.ticks.push((dt) => this._tick(dt));
  }
  put(i, x, y, z, s, q) { const k = typeof s === 'number' ? new THREE.Vector3(s, s, s) : s; this.m.compose(new THREE.Vector3(x, y, z), q || Crowd.Q, k); this.mesh.setMatrixAt(i, this.m); this.mesh.instanceMatrix.needsUpdate = true; }
  paint(i, t) { if (this.tone.array[i] === t) return; this.tone.array[i] = t; this.tone.needsUpdate = true; this.stage.invalidate(); }
  /* hide or show the whole set; a hidden set is not drawn and cannot be picked */
  show(on) { this.off = !on; this.mesh.visible = on; if (this.ghost) this.ghost.visible = on && this.dim.array.some((v) => v <= 0.6); this.stage.invalidate(); }
  fade(i, a) { if (this.goal[i] === a) return; this.goal[i] = a; this._go = true; this.stage.invalidate(); }
  _tick(dt) {
    if (!this._go) return false;
    const k = this.stage.reduced ? 1 : 1 - Math.exp(-dt * 12), d = this.dim.array;
    let more = false;
    for (let i = 0; i < d.length; i++) { const e = this.goal[i] - d[i]; if (Math.abs(e) > 0.004) { d[i] += e * k; more = true; } else d[i] = this.goal[i]; }
    this.dim.needsUpdate = true;
    if (this.ghost) this.ghost.visible = !this.off && d.some((v) => v <= 0.6);
    this._go = more;
    return more;
  }
}
Crowd.Q = new THREE.Quaternion();

export function card(w, h, d, r) { const s = new THREE.Shape(), x = -w / 2, y = -h / 2; s.moveTo(x + r, y); s.lineTo(x + w - r, y); s.absarc(x + w - r, y + r, r, -Math.PI / 2, 0); s.lineTo(x + w, y + h - r); s.absarc(x + w - r, y + h - r, r, 0, Math.PI / 2); s.lineTo(x + r, y + h); s.absarc(x + r, y + h - r, r, Math.PI / 2, Math.PI); s.lineTo(x, y + r); s.absarc(x + r, y + r, r, Math.PI, 1.5 * Math.PI); return part(new THREE.ExtrudeGeometry(s, { depth: d, bevelEnabled: true, bevelThickness: d * 0.35, bevelSize: d * 0.35, bevelSegments: 3, curveSegments: 10 }).translate(0, 0, -d), 0); }
/* the outline of a rounded rectangle as short bars: dashed (on, off), or whole with one gap in the middle of the top edge. Both are visibly not a solid card */
export function outline(w, h, r, t, opt) {
  const P = [], N = 10, c = [[w / 2 - r, h / 2 - r, 0], [-w / 2 + r, h / 2 - r, 1], [-w / 2 + r, -h / 2 + r, 2], [w / 2 - r, -h / 2 + r, 3]], on = opt.on || 3, off = opt.off || 0;
  for (const [x, y, k] of c) for (let i = 0; i <= N; i++) { const a = (k + i / N) * (Math.PI / 2); P.push(new THREE.Vector2(x + r * Math.cos(a), y + r * Math.sin(a))); }
  P.push(P[0].clone());
  const S = [0];
  for (let i = 1; i < P.length; i++) S.push(S[i - 1] + P[i].distanceTo(P[i - 1]));
  const tot = S[S.length - 1], n = Math.round(tot / (on + off)), pitch = tot / n, g = [];
  const at = (s) => { s = ((s % tot) + tot) % tot; let i = 1; while (i < S.length - 1 && S[i] < s) i++; const t2 = (s - S[i - 1]) / (S[i] - S[i - 1] || 1); return P[i - 1].clone().lerp(P[i], t2); };
  for (let i = 0; i < n; i++) {
    const a = at(i * pitch), b = at(i * pitch + (pitch * on) / (on + off)), l = a.distanceTo(b), m = a.clone().add(b).multiplyScalar(0.5);
    if (opt.gap && m.y > h / 2 - 1 && Math.abs(m.x) < opt.gap / 2) continue;
    g.push(part(new THREE.BoxGeometry(l + (off ? 0 : t * 0.3), t, t).rotateZ(Math.atan2(b.y - a.y, b.x - a.x)).translate(m.x, m.y, 0), 0));
  }
  return join(g);
}
export const dashedFrame = (w, h, r, t, on, off) => outline(w, h, r, t, { on, off });
/* a soft shadow under a flat card, computed in the shader: no shadow map, and it never falls on another sheet */
export function softShadow(w, h, r, blur, strength) {
  const m = new THREE.ShaderMaterial({ transparent: true, depthWrite: false, uniforms: { s: { value: new THREE.Vector2(w, h) }, r: { value: r }, b: { value: blur }, k: { value: strength } },
    vertexShader: 'attribute float dim;uniform vec2 s;uniform float b;varying vec2 p;varying float d;void main(){p=position.xy*(s+b*4.);d=dim;gl_Position=projectionMatrix*modelViewMatrix*instanceMatrix*vec4(p,0.,1.);}',
    fragmentShader: 'uniform vec2 s;uniform float r,b,k;varying vec2 p;varying float d;void main(){vec2 q=abs(p)-s*.5+r;float e=length(max(q,0.))+min(max(q.x,q.y),0.)-r;float a=1.-smoothstep(-b,b*1.6,e);gl_FragColor=vec4(0.,0.,0.,a*a*k*d);}' });
  return { geometry: new THREE.PlaneGeometry(1, 1), material: m };
}
export const roundedBox = (w, h, d, r) => part(new RoundedBoxGeometry(w, h, d, 4, r), 0);
export { join, part };
