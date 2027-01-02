/* Renderer, studio lighting, camera rig and an on-demand frame loop. Agent-written. */
import * as THREE from 'three';

const V3 = THREE.Vector3;

/* A small light studio, rendered once into an environment map: big soft boxes over a dome. Every light is a pure grey, so a colour that
   shows in a picture comes from the thing itself. No image files. */
export function studio(renderer, dark) {
  const s = new THREE.Scene();
  const dome = new THREE.Mesh(new THREE.SphereGeometry(40, 32, 20), new THREE.ShaderMaterial({
    side: THREE.BackSide, depthWrite: false,
    uniforms: { a: { value: new THREE.Color(dark ? 0x646464 : 0xffffff) }, b: { value: new THREE.Color(dark ? 0x131313 : 0xb2b2b2) }, k: { value: dark ? 0.75 : 0.95 } },
    vertexShader: 'varying vec3 p;void main(){p=normalize(position);gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}',
    fragmentShader: 'varying vec3 p;uniform vec3 a,b;uniform float k;void main(){gl_FragColor=vec4(mix(b,a,smoothstep(-.55,.85,p.y))*k,1.);}'
  }));
  s.add(dome);
  const box = (w, h, x, y, z, i, c) => {
    const m = new THREE.Mesh(new THREE.PlaneGeometry(w, h), new THREE.MeshBasicMaterial({ color: new THREE.Color(c || 0xffffff).multiplyScalar(i), side: THREE.DoubleSide }));
    m.position.set(x, y, z);
    m.lookAt(0, 0, 0);
    s.add(m);
  };
  box(16, 12, -14, 16, 14, dark ? 7 : 6);
  box(9, 18, 20, 6, 6, dark ? 3.4 : 2.6);
  box(22, 5, 0, 10, -20, dark ? 3.2 : 2.2);
  box(30, 30, 0, -24, 0, dark ? 0.12 : 0.6);
  const g = new THREE.PMREMGenerator(renderer);
  const t = g.fromScene(s, 0.035).texture;
  g.dispose();
  s.traverse((o) => { if (o.geometry) { o.geometry.dispose(); o.material.dispose(); } });
  return t;
}

/* Camera rig. 'span' is the world height seen at the target, so zooming means changing span; 'persp' 0 is a true parallel projection
   (orthographic), 1 is a 32 degree lens. Going between them keeps the size of things at the target, so a 3D scene can settle into a drawing. */
export class Rig {
  constructor(stage) {
    this.stage = stage;
    this.cam = new THREE.PerspectiveCamera(30, 1, 0.1, 1e5);
    this.cur = { yaw: 0, pitch: 0, span: 10, persp: 1, x: 0, y: 0, z: 0 };
    this.goal = { ...this.cur };
    this.home = null;
    this.limits = { minSpan: 0.02, maxSpan: 1e4, pitch: Math.PI / 2 };
    this.stiff = 9;
    this.panFirst = false;
    this.right = new V3(1, 0, 0);
    this.up = new V3(0, 1, 0);
    this.fwd = new V3(0, 0, -1);
    this._bind();
  }
  set(s) { Object.assign(this.goal, s); Object.assign(this.cur, s); this.stage.invalidate(); }
  go(s, now) { if (s.yaw != null) { const d = s.yaw - this.cur.yaw; s = { ...s, yaw: this.cur.yaw + Math.atan2(Math.sin(d), Math.cos(d)) }; } Object.assign(this.goal, s); if (now || this.stage.reduced) Object.assign(this.cur, this.goal); this.stage.invalidate(); }
  axes(yaw, pitch) {
    const cy = Math.cos(yaw), sy = Math.sin(yaw), cp = Math.cos(pitch), sp = Math.sin(pitch);
    return { back: new V3(sy * cp, sp, cy * cp), right: new V3(cy, 0, -sy), up: new V3(-sy * sp, cp, -cy * sp) };
  }
  /* frame a box: the smallest view that holds it, from a given direction. Found by projecting its corners and correcting, so it also holds in perspective */
  frame(box, dir, pad) {
    const d = { yaw: this.goal.yaw, pitch: this.goal.pitch, persp: this.goal.persp, ...(dir || {}) }, a = this.axes(d.yaw, d.pitch), c = box.getCenter(new V3()), asp = this.cam.aspect || 1.6;
    const P = [];
    for (let i = 0; i < 8; i++) P.push(new V3(i & 1 ? box.max.x : box.min.x, i & 2 ? box.max.y : box.min.y, i & 4 ? box.max.z : box.min.z));
    const fov = THREE.MathUtils.lerp(0.6, 32, d.persp), t = Math.tan(THREE.MathUtils.degToRad(fov / 2));
    /* a band at the foot of the picture stays free: there stands the hint on how to move, and no label may lie under it. A page can ask for a band at the top too */
    const part = (px) => Math.min(0.2, (px || 0) / Math.max(1, this.stage.h || 1)), foot = part(this.stage.foot), roof = part(this.stage.roof);
    let span = box.getSize(new V3()).length();
    for (let k = 0; k < 14; k++) {
      const dist = span / (2 * t);
      let x0 = 1e9, x1 = -1e9, y0 = 1e9, y1 = -1e9;
      for (const p of P) { const q = p.clone().sub(c), z = Math.max(dist * 0.05, dist - q.dot(a.back)), x = q.dot(a.right) / (z * t), y = q.dot(a.up) / (z * t); x0 = Math.min(x0, x); x1 = Math.max(x1, x); y0 = Math.min(y0, y); y1 = Math.max(y1, y); }
      c.addScaledVector(a.right, ((x0 + x1) / 2) * span * 0.5).addScaledVector(a.up, ((y0 + y1) / 2) * span * 0.5);
      span *= Math.max((x1 - x0) / 2 / asp, (y1 - y0) / 2 / (1 - foot - roof)) * (pad || 1.05);
    }
    c.addScaledVector(a.up, (roof - foot) * span * 0.5);
    return { ...d, span, x: c.x, y: c.y, z: c.z };
  }
  step(dt) {
    const k = 1 - Math.exp(-dt * this.stiff), c = this.cur, g = this.goal;
    let moving = false;
    for (const n of ['yaw', 'pitch', 'persp', 'x', 'y', 'z']) { const d = g[n] - c[n], eps = n.length > 1 ? 1e-4 : c.span * 2e-5; if (Math.abs(d) > eps) { c[n] += d * k; moving = true; } else c[n] = g[n]; }
    const r = Math.log(g.span / c.span);
    if (Math.abs(r) > 1e-4) { c.span *= Math.exp(r * k); moving = true; } else c.span = g.span;
    this.apply();
    return moving;
  }
  apply() {
    const c = this.cur, a = this.axes(c.yaw, c.pitch), cam = this.cam;
    const fov = THREE.MathUtils.lerp(0.6, 32, c.persp), dist = c.span / (2 * Math.tan(THREE.MathUtils.degToRad(fov / 2)));
    cam.fov = fov;
    cam.position.set(c.x + a.back.x * dist, c.y + a.back.y * dist, c.z + a.back.z * dist);
    cam.up.copy(a.up);
    cam.matrix.makeBasis(a.right, a.up, a.back).setPosition(cam.position);
    cam.quaternion.setFromRotationMatrix(cam.matrix);
    const R = this.stage.radius || c.span * 4;
    cam.near = Math.max(dist * 0.02, dist - R * 2.2);
    cam.far = dist + R * 2.6;
    cam.updateProjectionMatrix();
    if (c.persp < 0.004) { const q = c.span / 2; cam.projectionMatrix.makeOrthographic(-q * cam.aspect, q * cam.aspect, q, -q, cam.near, cam.far); cam.projectionMatrixInverse.copy(cam.projectionMatrix).invert(); } // a true parallel projection: the front view is the plate
    cam.updateMatrixWorld();
    this.right.copy(a.right); this.up.copy(a.up); this.fwd.copy(a.back).negate();
    this.dist = dist;
  }
  get pxPerUnit() { return this.stage.h / this.cur.span; }
  pan(dx, dy) { const k = this.goal.span / this.stage.h, a = this.axes(this.goal.yaw, this.goal.pitch); for (const n of ['x', 'y', 'z']) this.goal[n] += (-dx * a.right[n] + dy * a.up[n]) * k; this.stage.invalidate(); }
  zoom(f, px, py) {
    const g = this.goal, s = THREE.MathUtils.clamp(g.span * f, this.limits.minSpan, this.limits.maxSpan), k = (g.span - s) / this.stage.h, a = this.axes(g.yaw, g.pitch);
    const dx = (px == null ? 0 : px - this.stage.w / 2) * k, dy = (py == null ? 0 : this.stage.h / 2 - py) * k;
    for (const n of ['x', 'y', 'z']) g[n] += a.right[n] * dx + a.up[n] * dy;
    g.span = s;
    this.stage.invalidate();
  }
  turn(dyaw, dpitch) { this.goal.yaw += dyaw; this.goal.pitch = THREE.MathUtils.clamp(this.goal.pitch + dpitch, -this.limits.pitch, this.limits.pitch); if (this.goal.persp < 1 && this.autoPersp !== false) this.goal.persp = Math.min(1, this.goal.persp + Math.abs(dyaw) + Math.abs(dpitch)); this.stage.invalidate(); }
  _bind() {
    const el = this.stage.canvas, P = new Map();
    let moved = 0, last = null;
    const pos = (e) => { const r = el.getBoundingClientRect(); return [e.clientX - r.left, e.clientY - r.top]; };
    el.addEventListener('contextmenu', (e) => e.preventDefault());
    el.addEventListener('pointerdown', (e) => { el.setPointerCapture(e.pointerId); P.set(e.pointerId, pos(e)); moved = 0; last = null; this.dragging = true; });
    el.addEventListener('pointermove', (e) => {
      if (!P.has(e.pointerId)) return;
      const a = P.get(e.pointerId), b = pos(e), dx = b[0] - a[0], dy = b[1] - a[1];
      moved += Math.abs(dx) + Math.abs(dy);
      P.set(e.pointerId, b);
      if (P.size === 1) {
        const alt = e.buttons & 2 || e.buttons & 4 || e.shiftKey;
        if (!!alt !== this.panFirst) this.pan(dx, dy); else this.turn(-dx * 0.0052, dy * 0.0052);
      } else if (P.size === 2) {
        const [u, v] = [...P.values()], c = [(u[0] + v[0]) / 2, (u[1] + v[1]) / 2], l = Math.hypot(u[0] - v[0], u[1] - v[1]);
        if (last) { this.zoom(last.l / Math.max(l, 1), c[0], c[1]); this.pan(c[0] - last.c[0], c[1] - last.c[1]); }
        last = { c, l };
      }
    });
    const end = (e) => { if (!P.delete(e.pointerId)) return; last = null; if (!P.size) this.dragging = false; if (moved < 5 && e.type === 'pointerup' && this.stage.onclick) this.stage.onclick(...pos(e), e); };
    el.addEventListener('pointerup', end);
    el.addEventListener('pointercancel', end);
    el.addEventListener('wheel', (e) => { e.preventDefault(); const [x, y] = pos(e); if (e.ctrlKey || Math.abs(e.deltaY) >= Math.abs(e.deltaX)) this.zoom(Math.exp(THREE.MathUtils.clamp(e.deltaY * (e.deltaMode ? 18 : 1) * (e.ctrlKey ? 3 : 1), -240, 240) * 0.0016), x, y); else this.pan(-e.deltaX, 0); }, { passive: false });
    el.addEventListener('keydown', (e) => {
      const k = e.key, s = e.shiftKey;
      if (k === 'ArrowLeft') s ? this.pan(60, 0) : this.turn(0.14, 0); else if (k === 'ArrowRight') s ? this.pan(-60, 0) : this.turn(-0.14, 0); else if (k === 'ArrowUp') s ? this.pan(0, 60) : this.turn(0, 0.14); else if (k === 'ArrowDown') s ? this.pan(0, -60) : this.turn(0, -0.14);
      else if (k === '+' || k === '=') this.zoom(0.8); else if (k === '-' || k === '_') this.zoom(1.25); else if (k === '0' && this.home) this.go(this.home()); else return;
      e.preventDefault();
      e.stopPropagation();
    });
  }
}

export class Stage {
  constructor(host, opt) {
    opt = opt || {};
    this.host = host;
    this.reduced = matchMedia('(prefers-reduced-motion: reduce)').matches;
    const r = (this.renderer = new THREE.WebGLRenderer({ antialias: true, alpha: false, stencil: false, powerPreference: 'high-performance', preserveDrawingBuffer: !!opt.keep }));
    r.outputColorSpace = THREE.SRGBColorSpace;
    r.toneMapping = THREE.NeutralToneMapping;
    r.toneMappingExposure = 1;
    r.shadowMap.enabled = opt.shadows !== false;
    r.shadowMap.type = THREE.PCFShadowMap;
    r.info.autoReset = false;
    this.canvas = r.domElement;
    this.canvas.tabIndex = 0;
    this.canvas.setAttribute('role', 'application');
    if (opt.label) this.canvas.setAttribute('aria-label', opt.label);
    host.append(this.canvas);
    this.scene = new THREE.Scene();
    this.bg = new THREE.Color(0xffffff);
    this.scene.background = this.bg;
    this.radius = 0;
    this.ticks = [];
    this.before = [];
    this.texts = [];
    (window.atlasStages = window.atlasStages || []).push(this);
    this.w = this.h = 1;
    this.rig = new Rig(this);
    this.camera = this.rig.cam;
    this.key = new THREE.DirectionalLight(0xffffff, 1.25);
    this.key.castShadow = opt.shadows !== false;
    this.key.shadow.mapSize.set(opt.shadowSize || 2048, opt.shadowSize || 2048);
    this.key.shadow.radius = 5;
    this.key.shadow.bias = -0.0006;
    this.key.shadow.normalBias = 0.02;
    this.scene.add(this.key, this.key.target);
    this.maxDpr = opt.maxDpr || 2;
    this._need = true;
    this._last = 0;
    this._frame = this._frame.bind(this);
    new ResizeObserver(() => this.resize()).observe(host);
    this.canvas.addEventListener('webglcontextlost', (e) => { e.preventDefault(); this.lost = true; });
    this.canvas.addEventListener('webglcontextrestored', () => { this.lost = false; this.theme(this.dark, this._bgHex); this.invalidate(); });
    this.resize();
  }
  /* for the tests: the labels that lie under the hint, and those that the edge of the picture cuts */
  hidden() {
    const e = this.host.querySelector('.hint'), R = this.canvas.getBoundingClientRect(), q = e && e.offsetHeight ? e.getBoundingClientRect() : null, L = this.texts.flatMap((t) => t.boxes());
    return { under: q ? L.filter((b) => b[2] > q.left - R.left + 1 && b[0] < q.right - R.left - 1 && b[3] > q.top - R.top + 1 && b[1] < q.bottom - R.top - 1).map((b) => b[4]) : [], cut: L.filter((b) => b[0] < -1 || b[1] < -1 || b[2] > this.w + 1 || b[3] > this.h + 1).map((b) => b[4]), all: L.length };
  }
  /* the height of the band at the foot of the picture that stays free for the hint. Nothing when the page shows no hint, as on a phone */
  get foot() { const e = this.host.querySelector('.hint'); return e && e.offsetHeight ? e.offsetHeight + 20 : 0; }
  theme(dark, bgHex) {
    this.dark = dark;
    this._bgHex = bgHex;
    this.bg.set(bgHex);
    if (this.scene.environment) this.scene.environment.dispose();
    this.scene.environment = studio(this.renderer, dark);
    this.scene.environmentIntensity = dark ? 0.9 : 0.82;
    this.key.intensity = dark ? 1.5 : 1.35;
    this.invalidate();
  }
  aim(dir, size, at) {
    // point the key light from a direction and fit its shadow frustum to the scene
    const c = at || new V3();
    this.key.target.position.copy(c);
    this.key.position.copy(c).addScaledVector(dir.clone().normalize(), size * 2);
    const s = this.key.shadow.camera;
    s.left = s.bottom = -size; s.right = s.top = size; s.near = size * 0.2; s.far = size * 4;
    s.updateProjectionMatrix();
    this.key.target.updateMatrixWorld();
  }
  resize() {
    const b = this.host.getBoundingClientRect(), w = Math.max(1, Math.round(b.width)), h = Math.max(1, Math.round(b.height));
    if (w === this.w && h === this.h && this._dpr === devicePixelRatio) return;
    this.w = w; this.h = h; this._dpr = devicePixelRatio;
    this.renderer.setPixelRatio(Math.min(devicePixelRatio || 1, this.maxDpr));
    this.renderer.setSize(w, h, false);
    this.canvas.style.width = '100%'; this.canvas.style.height = '100%';
    this.camera.aspect = w / h;
    if (this.onresize) this.onresize();
    this.invalidate();
  }
  invalidate() { if (!this._queued) { this._queued = true; requestAnimationFrame(this._frame); } }
  _frame(t) {
    this._queued = false;
    if (this.lost) return;
    const dt = Math.min(0.05, this._last && t - this._last < 200 ? (t - this._last) / 1000 : 1 / 60);
    this._last = t;
    let more = this.rig.step(dt);
    for (const f of this.ticks) if (f(dt, t)) more = true;
    for (const f of this.before) f();
    this.draw();
    this.frames = (this.frames || 0) + 1;
    if (more) this.invalidate(); else { this.settled = true; if (this.onsettle) this.onsettle(); }
  }
  draw() { this.renderer.info.reset(); this.renderer.render(this.scene, this.camera); }
  /* run every animation to its end at once: used for still images and by the check script */
  settle() { Object.assign(this.rig.cur, this.rig.goal); for (let i = 0; i < 240; i++) { let m = this.rig.step(0.05); for (const f of this.ticks) if (f(0.05, performance.now())) m = true; if (!m) break; } for (const f of this.before) f(); this.draw(); }
  stats() { const i = this.renderer.info; return { calls: i.render.calls, triangles: i.render.triangles, geometries: i.memory.geometries, textures: i.memory.textures, programs: i.programs ? i.programs.length : 0 }; }
  project(v) { const p = v.clone().project(this.camera); return [(p.x * 0.5 + 0.5) * this.w, (0.5 - p.y * 0.5) * this.h, p.z]; }
}
