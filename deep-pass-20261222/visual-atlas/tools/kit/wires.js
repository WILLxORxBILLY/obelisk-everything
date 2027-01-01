/* Wires: rounded tubes along polylines, dashed in the shader by arc length, with a solid end mark per relation. One mesh, one draw call.
   The third coordinate of a point is a layer number; the shader multiplies it by the layer spacing, so the sheets can open and close freely. Agent-written. */
import * as THREE from 'three';
const V3 = THREE.Vector3;

export function roundPolyline(pts, r, seg) {
  const out = [pts[0].clone()];
  for (let i = 1; i < pts.length - 1; i++) {
    const a = pts[i - 1], b = pts[i], c = pts[i + 1], u = a.clone().sub(b), v = c.clone().sub(b), q = Math.min(r, u.length() / 2, v.length() / 2);
    u.setLength(q); v.setLength(q);
    for (let k = 0; k <= seg; k++) { const t = k / seg, s = 1 - t; out.push(new V3().copy(b).addScaledVector(u, s * s).addScaledVector(v, t * t)); }
  }
  out.push(pts[pts.length - 1].clone());
  return out.filter((p, i) => !i || p.distanceTo(out[i - 1]) > 1e-6);
}

function frames(P) {
  const T = P.map((p, i) => P[Math.min(i + 1, P.length - 1)].clone().sub(P[Math.max(i - 1, 0)]).normalize());
  let n = new V3(0, 0, 1);
  if (Math.abs(T[0].dot(n)) > 0.9) n.set(1, 0, 0);
  n.addScaledVector(T[0], -n.dot(T[0])).normalize();
  const N = [n.clone()];
  for (let i = 1; i < P.length; i++) {
    const ax = T[i - 1].clone().cross(T[i]), s = ax.length();
    if (s > 1e-7) n.applyAxisAngle(ax.divideScalar(s), Math.atan2(s, T[i - 1].dot(T[i])));
    n.addScaledVector(T[i], -n.dot(T[i])).normalize();
    N.push(n.clone());
  }
  return { T, N, B: T.map((t, i) => t.clone().cross(N[i])) };
}

export class MeshBuilder {
  constructor() { this.p = []; this.n = []; this.ax = []; this.id = []; this.arc = []; this.dash = []; this.ix = []; }
  tube(P, rad, id, dash, sides) {
    const F = frames(P), base = this.p.length / 3, m = sides || 8;
    let s = 0;
    for (let i = 0; i < P.length; i++) {
      if (i) s += P[i].distanceTo(P[i - 1]);
      for (let k = 0; k < m; k++) {
        const a = (k / m) * Math.PI * 2, c = Math.cos(a), d = Math.sin(a), nx = F.N[i].x * c + F.B[i].x * d, ny = F.N[i].y * c + F.B[i].y * d, nz = F.N[i].z * c + F.B[i].z * d;
        this.p.push(P[i].x + nx * rad, P[i].y + ny * rad, nz * rad);
        this.n.push(nx, ny, nz);
        this.ax.push(P[i].x, P[i].y, P[i].z);
        this.id.push(id); this.arc.push(s); this.dash.push(...dash);
      }
    }
    for (let i = 0; i < P.length - 1; i++) for (let k = 0; k < m; k++) { const a = base + i * m + k, b = base + i * m + ((k + 1) % m); this.ix.push(a, b, a + m, b, b + m, a + m); }
  }
  /* any geometry, placed at 'at' with its +y axis along dir (the layer number is at.z) */
  solid(geo, at, dir, scale, id) {
    const g = geo.index ? geo.toNonIndexed() : geo, q = new THREE.Quaternion().setFromUnitVectors(new V3(0, 1, 0), dir), v = new V3(), base = this.p.length / 3, c = g.attributes.position.count;
    for (let i = 0; i < c; i++) {
      v.fromBufferAttribute(g.attributes.position, i).multiplyScalar(scale).applyQuaternion(q);
      this.p.push(at.x + v.x, at.y + v.y, v.z);
      v.fromBufferAttribute(g.attributes.normal, i).applyQuaternion(q);
      this.n.push(v.x, v.y, v.z);
      this.ax.push(at.x, at.y, at.z); this.id.push(id); this.arc.push(-1); this.dash.push(0, 0, 0, 0);
      this.ix.push(base + i);
    }
  }
  geometry() {
    const g = new THREE.BufferGeometry(), A = (n, a, k) => g.setAttribute(n, new THREE.BufferAttribute(new Float32Array(a), k));
    A('position', this.p, 3); A('normal', this.n, 3); A('axis', this.ax, 3); A('wire', this.id, 1); A('arc', this.arc, 1); A('dash', this.dash, 4);
    g.setIndex(this.ix);
    return g;
  }
}

/* end marks: +y points at the claim the wire touches, tip at the origin. Kinds without a direction carry their mark at both ends */
const ENDS = {
  rests: () => new THREE.ConeGeometry(0.72, 1.75, 18).translate(0, -0.875, 0),
  refines: () => { const P = (k) => [[0, 0], [0.78, -1.75], [-0.78, -1.75]].map(([x, y]) => new THREE.Vector2(x * k, -1.14 + (y + 1.14) * k)), s = new THREE.Shape(P(1)); s.holes.push(new THREE.Path(P(0.5).reverse())); return new THREE.ExtrudeGeometry(s, { depth: 0.5, bevelEnabled: false }).translate(0, 0, -0.25); },
  restricts: () => new THREE.BoxGeometry(2, 0.5, 0.9).translate(0, -0.3, 0),
  agrees: () => new THREE.SphereGeometry(0.62, 16, 12).translate(0, -0.7, 0),
  analogy: () => new THREE.TorusGeometry(0.52, 0.16, 10, 28).translate(0, -0.72, 0)
};
const BACK = { rests: 1.5, refines: 1.7, restricts: 0.3, agrees: 0.7, analogy: 1.3 }, BOTH = { agrees: 1, analogy: 1 };

/* list: [{points:[[x,y,layer]...], kind, dash:[on,off,on,off], id}] */
export class Wires {
  constructor(stage, list, opt) {
    this.stage = stage;
    opt = { radius: 0.9, round: 7, end: 5, ...opt };
    const b = new MeshBuilder();
    list.forEach((w, i) => {
      const P = w.points.map((p) => new V3(...p)), n = P.length;
      const head = (i, j) => { const d = P[i].clone().sub(P[j]), flat = new V3(d.x, d.y, 0); return flat.length() > 1e-6 ? flat.normalize() : new V3(0, 1, 0); };
      const ends = [[n - 1, head(n - 1, n - 2)], ...(BOTH[w.kind] ? [[0, head(0, 1)]] : [])].map(([k, dir]) => ({ k, dir, tip: P[k].clone() }));
      for (const e of ends) P[e.k].addScaledVector(e.dir, -opt.end * BACK[w.kind]);
      b.tube(roundPolyline(P, opt.round, 7), w.radius || opt.radius, i, w.dash || [0, 0, 0, 0], opt.sides || 8);
      for (const e of ends) b.solid(ENDS[w.kind](), e.tip, e.dir, opt.end, i);
    });
    this.count = list.length;
    this.state = new Float32Array(this.count * 4);
    this.tex = new THREE.DataTexture(this.state, this.count, 1, THREE.RGBAFormat, THREE.FloatType);
    this.uniforms = { uGap: { value: 1 }, uW: { value: this.tex } };
    const m = new THREE.MeshStandardMaterial({ roughness: 0.55, metalness: 0, side: THREE.DoubleSide });
    m.onBeforeCompile = (s) => {
      Object.assign(s.uniforms, this.uniforms);
      s.vertexShader = s.vertexShader.replace('#include <common>', '#include <common>\nattribute vec3 axis;attribute float wire,arc;attribute vec4 dash;uniform float uGap;uniform sampler2D uW;flat varying vec4 vW;flat varying vec4 vD;varying float vA;')
        .replace('#include <begin_vertex>', 'vec3 transformed=vec3(position.xy,position.z+axis.z*uGap);vW=texelFetch(uW,ivec2(int(wire+.5),0),0);vD=dash;vA=arc;');
      s.fragmentShader = s.fragmentShader.replace('#include <common>', '#include <common>\nflat varying vec4 vW;flat varying vec4 vD;varying float vA;')
        .replace('#include <color_fragment>', 'if(vW.a<.01)discard;if(vA>=0.&&vD.x>0.){float q=mod(vA,vD.x+vD.y+vD.z+vD.w);if(!(q<vD.x||(q>vD.x+vD.y&&q<vD.x+vD.y+vD.z)))discard;}diffuseColor.rgb=vW.rgb;')
        .replace('#include <opaque_fragment>', 'diffuseColor.a=vW.a;\n#include <opaque_fragment>');
    };
    m.defines = { SOLID: 1 };
    const wrap = m.onBeforeCompile, gate = (g) => (s) => { wrap(s); s.fragmentShader = s.fragmentShader.replace('if(vW.a<.01)discard;', g); };
    m.onBeforeCompile = gate('if(vW.a<=.6)discard;');
    const faint = m.clone();
    faint.onBeforeCompile = gate('if(vW.a<.01||vW.a>.6)discard;');
    faint.customProgramCacheKey = () => 'faint-wires';
    m.customProgramCacheKey = () => 'solid-wires';
    faint.transparent = true;
    faint.depthWrite = false;
    this.mesh = new THREE.Mesh(b.geometry(), m);
    this.faint = new THREE.Mesh(this.mesh.geometry, faint);
    this.faint.renderOrder = 5;
    for (const q of [this.mesh, this.faint]) { q.frustumCulled = false; q.castShadow = false; stage.scene.add(q); }
    this.cur = list.map(() => ({ c: new THREE.Color(), a: 1 }));
    this.goal = list.map(() => ({ c: new THREE.Color(), a: 1 }));
    stage.ticks.push((dt) => this._tick(dt));
  }
  set(i, color, alpha) { this.goal[i].c.set(color); this.goal[i].a = alpha; this._go = true; this.stage.invalidate(); }
  _tick(dt) {
    if (!this._go) return false;
    const k = this.stage.reduced ? 1 : 1 - Math.exp(-dt * 12);
    let more = false;
    this.goal.forEach((g, i) => {
      const c = this.cur[i];
      c.c.lerp(g.c, k); c.a += (g.a - c.a) * k;
      if (Math.abs(c.a - g.a) > 0.004 || Math.abs(c.c.r - g.c.r) + Math.abs(c.c.g - g.c.g) + Math.abs(c.c.b - g.c.b) > 0.006) more = true; else { c.a = g.a; c.c.copy(g.c); }
      this.state.set([c.c.r, c.c.g, c.c.b, c.a], i * 4);
    });
    this.tex.needsUpdate = true;
    this.faint.visible = this.cur.some((c) => c.a <= 0.6 && c.a >= 0.01);
    this._go = more;
    return more;
  }
}
