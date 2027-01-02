/* Text inside the 3D views: one draw call, multi-channel signed distance field glyphs (Inter). Agent-written.
   Each label sits in a plane (right, up) or faces the viewer; its state lives in a small data texture, so moving or fading a label costs four texels. */
import * as THREE from 'three';
const ROW = 5;
export class Labels {
  constructor(stage, font, cap) {
    this.stage = stage;
    this.font = font;
    this.items = [];
    this.glyphs = [];
    stage.texts.push(this);
    this.cap = cap || 512;
    this.data = new Float32Array(this.cap * ROW * 4);
    this.tex = new THREE.DataTexture(this.data, ROW, this.cap, THREE.RGBAFormat, THREE.FloatType);
    const img = new Image();
    this.atlas = new THREE.Texture(img);
    this.atlas.colorSpace = THREE.NoColorSpace;
    this.atlas.generateMipmaps = false;
    this.atlas.minFilter = this.atlas.magFilter = THREE.LinearFilter;
    this.atlas.flipY = false;
    this.ready = new Promise((ok) => { img.onload = () => { this.atlas.needsUpdate = true; stage.invalidate(); ok(); }; });
    img.src = font.png;
    this.mat = new THREE.RawShaderMaterial({
      glslVersion: THREE.GLSL3, transparent: true, depthWrite: false, depthTest: true, side: THREE.DoubleSide,
      uniforms: { uD: { value: this.tex }, uA: { value: this.atlas }, uV: { value: new THREE.Vector2(1, 1) }, uBg: { value: new THREE.Color() }, uR: { value: font.range }, uS: { value: font.size }, uAS: { value: new THREE.Vector2(font.w, font.h) }, uNear: { value: 0.0 } },
      vertexShader: `precision highp float;precision highp sampler2D;
in vec3 position;in vec4 gR;in vec4 gU;in float gL;uniform sampler2D uD;uniform mat4 viewMatrix,projectionMatrix;uniform vec2 uV;uniform float uNear;
out vec2 vUv;out vec2 vQ;flat out vec4 vC;flat out vec3 vK;out float vPx;
void main(){int i=int(gL+.5);vec4 a=texelFetch(uD,ivec2(0,i),0),c=texelFetch(uD,ivec2(1,i),0),o=texelFetch(uD,ivec2(2,i),0),r=texelFetch(uD,ivec2(3,i),0),u=texelFetch(uD,ivec2(4,i),0);
vec2 e=gR.xy+position.xy*gR.zw;vUv=gU.xy+position.xy*gU.zw;vQ=position.xy;vC=vec4(c.rgb,a.w);vK=vec3(gU.z<0.?1.:0.,gR.z,gR.w);
if(a.w<.004){gl_Position=vec4(2.,2.,2.,1.);vPx=1.;return;}
if(o.w<.5){vec4 p=projectionMatrix*viewMatrix*vec4(a.xyz,1.);vec2 px=(e*c.w+o.xy)*2./uV;p.xy+=px*p.w;p.z-=uNear*p.w;gl_Position=p;vPx=c.w;}
else{vec3 w=a.xyz+r.xyz*(e.x*c.w+o.x)+u.xyz*(e.y*c.w+o.y);vec4 p=projectionMatrix*viewMatrix*vec4(w,1.);p.z-=uNear*p.w;gl_Position=p;vPx=c.w*projectionMatrix[1][1]/p.w*uV.y*.5;}}`,
      fragmentShader: `precision highp float;precision highp sampler2D;
in vec2 vUv;in vec2 vQ;flat in vec4 vC;flat in vec3 vK;in float vPx;uniform sampler2D uA;uniform vec3 uBg;uniform float uR,uS;uniform vec2 uAS;out vec4 o;
float md(vec3 m){return max(min(m.r,m.g),min(max(m.r,m.g),m.b));}
void main(){if(vK.x>.5){vec2 s=vK.yz,p=(vQ-.5)*s;float r=.38;vec2 q=abs(p)-s*.5+r;float d=length(max(q,0.))+min(max(q.x,q.y),0.)-r;float a=clamp(.5-d/max(fwidth(d),1e-5),0.,1.);o=vec4(uBg,a*vC.a*.86);if(o.a<.004)discard;return;}
float sp=max(.5*dot(vec2(uR)/uAS,1./max(fwidth(vUv),vec2(1e-6))),1.);
float d=md(texture(uA,vUv).rgb)-.5;float a=clamp(d*sp+.5+.06,0.,1.);a*=vC.a;if(a<.004)discard;o=vec4(vC.rgb,a);}`
    });
    this.geo = new THREE.InstancedBufferGeometry();
    this.geo.setAttribute('position', new THREE.BufferAttribute(new Float32Array([0, 0, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0]), 3));
    this.geo.setIndex([0, 1, 2, 0, 2, 3]);
    this.mesh = new THREE.Mesh(this.geo, this.mat);
    this.mesh.frustumCulled = false;
    this.mesh.renderOrder = 20;
    stage.scene.add(this.mesh);
    stage.before.push(() => this._sync());
  }
  width(s, track) { let x = 0, p = 0; for (const ch of s) { const c = this.font.chars[ch.codePointAt(0)] || this.font.chars[63]; x += c[6] + (this.font.kern[p + ',' + ch.codePointAt(0)] || 0); p = ch.codePointAt(0); } return x / this.font.size; }
  wrap(s, max, lines) {
    const out = [];
    let l = '';
    for (const w of String(s).split(/\s+/)) { const t = l ? l + ' ' + w : w; if (l && this.width(t) > max) { out.push(l); l = w; } else l = t; }
    if (l) out.push(l);
    if (lines && out.length > lines) { out.length = lines; let k = out[lines - 1]; while (k && this.width(k + '\u2026') > max) k = k.slice(0, -1); out[lines - 1] = k.trimEnd() + '\u2026'; }
    return out;
  }
  /* o: {text | lines, at:[x,y,z], size, color, align 'left|center|right', valign 'top|middle|bottom', world:true (size in world units, in the plane right, up), pill, line (line height in em)} */
  add(o) {
    const F = this.font, i = this.items.length, lines = o.lines || String(o.text).split('\n'), lh = o.line || 1.22, H = lines.length * lh;
    if (i >= this.cap) throw new Error('label capacity');
    const CAP = 0.7273, widths = lines.map((l) => this.width(l)), W = Math.max(...widths);
    const top = o.valign === 'top' ? (lh - CAP) / 2 : o.valign === 'bottom' ? H - (lh - CAP) / 2 : H / 2; // capitals, not line boxes, touch the anchor
    if (o.pill) { const x0 = o.align === 'center' ? -W / 2 : o.align === 'right' ? -W : 0; this.glyphs.push([x0 - 0.45, top - H - 0.12, W + 0.9, H + 0.24, -1, -1, -1, -1, i]); }
    lines.forEach((l, k) => {
      let x = o.align === 'center' ? -widths[k] / 2 : o.align === 'right' ? -widths[k] : 0, p = 0;
      const base = top - k * lh - lh / 2 - CAP / 2;
      for (const ch of l) {
        const id = ch.codePointAt(0), c = F.chars[id] || F.chars[63];
        x += (F.kern[p + ',' + id] || 0) / F.size;
        if (c[2] && c[3]) this.glyphs.push([x + c[4] / F.size, base + (F.base - c[5] - c[3]) / F.size, c[2] / F.size, c[3] / F.size, c[0] / F.w, (c[1] + c[3]) / F.h, c[2] / F.w, -c[3] / F.h, i]);
        x += c[6] / F.size;
        p = id;
      }
    });
    const it = { i, at: new THREE.Vector3(...o.at), size: o.size, min: o.min, max: o.max, color: new THREE.Color(o.color || '#000'), alpha: o.alpha == null ? 1 : o.alpha, off: o.off || [0, 0], world: !!o.world, right: o.right || [1, 0, 0], up: o.up || [0, 1, 0], w: W, h: H, x0: o.align === 'center' ? -W / 2 : o.align === 'right' ? -W : 0, top, text: lines.join(' '), data: o.data, token: o.token };
    this.items.push(it);
    this._dirtyG = this._dirty = true;
    return it;
  }
  /* the rectangle of each visible label on the screen, in pixels from the upper left corner of the picture: [left, top, right, bottom, text] */
  boxes() {
    const s = this.stage, ppu = s.rig.pxPerUnit, out = [];
    if (!this.mesh.visible) return out;
    for (const t of this.items) {
      if (t.alpha < 0.05) continue;
      let size = t.size;
      if (t.world && (t.min || t.max)) size = Math.min(Math.max(size * ppu, t.min || 0), t.max || 1e9) / ppu;
      const P = [];
      for (const a of [t.x0, t.x0 + t.w]) for (const b of [t.top, t.top - t.h]) {
        const u = a * size + t.off[0], v = b * size + t.off[1];
        if (t.world) P.push(s.project(t.at.clone().addScaledVector(new THREE.Vector3(...t.right), u).addScaledVector(new THREE.Vector3(...t.up), v)));
        else { const p = s.project(t.at); P.push([p[0] + u, p[1] - v]); }
      }
      const X = P.map((p) => p[0]), Y = P.map((p) => p[1]);
      out.push([Math.min(...X), Math.min(...Y), Math.max(...X), Math.max(...Y), t.text]);
    }
    return out;
  }
  touch() { this._dirty = true; this.stage.invalidate(); }
  clear() { this.items.length = 0; this.glyphs.length = 0; this._dirtyG = this._dirty = true; }
  _sync() {
    const s = this.stage;
    this.mat.uniforms.uV.value.set(s.w, s.h);
    this.mat.uniforms.uBg.value.copy(s.bg);
    if (this._dirtyG) {
      const n = this.glyphs.length, R = new Float32Array(n * 4), U = new Float32Array(n * 4), L = new Float32Array(n);
      this.glyphs.forEach((g, k) => { R.set(g.slice(0, 4), k * 4); U.set(g.slice(4, 8), k * 4); L[k] = g[8]; });
      this.geo.setAttribute('gR', new THREE.InstancedBufferAttribute(R, 4));
      this.geo.setAttribute('gU', new THREE.InstancedBufferAttribute(U, 4));
      this.geo.setAttribute('gL', new THREE.InstancedBufferAttribute(L, 1));
      this.geo.instanceCount = n;
      this.geo._maxInstanceCount = undefined; // three.js keeps the count of the first, shorter text otherwise, and cuts the rest off
      this._dirtyG = false;
    }
    const ppu = s.rig.pxPerUnit;
    if (this._dirty || this._ppu !== ppu) {
      const d = this.data;
      const c = new THREE.Color();
      for (const t of this.items) {
        const k = t.i * ROW * 4;
        let size = t.size;
        if (t.world && (t.min || t.max)) size = Math.min(Math.max(size * ppu, t.min || 0), t.max || 1e9) / ppu;
        c.copy(t.color).convertLinearToSRGB();
        d[k] = t.at.x; d[k + 1] = t.at.y; d[k + 2] = t.at.z; d[k + 3] = t.alpha;
        d[k + 4] = c.r; d[k + 5] = c.g; d[k + 6] = c.b; d[k + 7] = size;
        d[k + 8] = t.off[0]; d[k + 9] = t.off[1]; d[k + 10] = 0; d[k + 11] = t.world ? 1 : 0;
        d[k + 12] = t.right[0]; d[k + 13] = t.right[1]; d[k + 14] = t.right[2];
        d[k + 16] = t.up[0]; d[k + 17] = t.up[1]; d[k + 18] = t.up[2];
      }
      this.tex.needsUpdate = true;
      this._dirty = false;
      this._ppu = ppu;
    }
  }
}
