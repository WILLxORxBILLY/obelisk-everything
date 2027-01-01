/* GPU picking: pickable meshes are drawn once more, each instance in the colour of its id, into a few pixels under the pointer. Agent-written. */
import * as THREE from 'three';
const N = 9; // pixels across: small marks get a generous hit area, the nearest id to the pointer wins
export class Picker {
  constructor(stage) {
    this.stage = stage;
    this.scene = new THREE.Scene();
    this.rt = new THREE.WebGLRenderTarget(N, N, { type: THREE.UnsignedByteType, depthBuffer: true, generateMipmaps: false, minFilter: THREE.NearestFilter, magFilter: THREE.NearestFilter });
    this.buf = new Uint8Array(N * N * 4);
    this.twins = [];
    this.ids = [null];
  }
  /* mesh: an InstancedMesh or a Mesh; ids: one value per instance (or one value); grow: how much bigger the hit area is */
  add(mesh, ids, grow) {
    const list = Array.isArray(ids) ? ids : [ids], base = this.ids.length;
    this.ids.push(...list);
    const mat = new THREE.ShaderMaterial({
      uniforms: { base: { value: base }, grow: { value: grow || 1 } },
      vertexShader: `uniform float base,grow;${mesh.geometry.attributes.wire ? 'attribute float wire;attribute vec3 axis;' : ''}flat varying vec3 c;void main(){float i=base;vec4 p=vec4(position,1.);
#ifdef USE_INSTANCING
i+=float(gl_InstanceID);p=instanceMatrix*vec4(position*grow,1.);
#endif
${mesh.geometry.attributes.wire ? 'i+=wire;p.xyz=axis+(position-axis)*grow;' : ''}c=vec3(mod(i,256.),mod(floor(i/256.),256.),floor(i/65536.))/255.;gl_Position=projectionMatrix*modelViewMatrix*p;}`,
      fragmentShader: 'flat varying vec3 c;void main(){gl_FragColor=vec4(c,1.);}', side: THREE.DoubleSide
    });
    let t;
    if (mesh.isInstancedMesh) { t = new THREE.InstancedMesh(mesh.geometry, mat, mesh.count); t.instanceMatrix = mesh.instanceMatrix; } else t = new THREE.Mesh(mesh.geometry, mat);
    t.frustumCulled = false;
    t.matrixAutoUpdate = false;
    t.userData.src = mesh;
    this.scene.add(t);
    this.twins.push(t);
    return t;
  }
  at(x, y) {
    const s = this.stage, r = s.renderer, cam = s.camera, h = (N - 1) / 2;
    for (const t of this.twins) { const m = t.userData.src; m.updateWorldMatrix(true, false); t.matrix.copy(m.matrixWorld); t.matrixWorldNeedsUpdate = true; t.visible = m.visible && (!m.parent || m.parent.visible !== false); }
    cam.setViewOffset(s.w, s.h, x - h, y - h, N, N);
    const old = r.getRenderTarget(), tm = r.toneMapping, sh = r.shadowMap.autoUpdate, a = r.getClearAlpha(), cc = r.getClearColor(new THREE.Color());
    r.toneMapping = THREE.NoToneMapping;
    r.shadowMap.autoUpdate = false;
    r.setRenderTarget(this.rt);
    r.setClearColor(0x000000, 0);
    r.clear();
    r.render(this.scene, cam);
    r.readRenderTargetPixels(this.rt, 0, 0, N, N, this.buf);
    r.setRenderTarget(old);
    r.setClearColor(cc, a);
    r.toneMapping = tm;
    r.shadowMap.autoUpdate = sh;
    cam.clearViewOffset();
    let best = 1e9, id = 0;
    for (let j = 0; j < N; j++) for (let i = 0; i < N; i++) {
      const k = (j * N + i) * 4, v = this.buf[k] + this.buf[k + 1] * 256 + this.buf[k + 2] * 65536;
      if (v) { const d = (i - h) ** 2 + (j - h) ** 2; if (d < best) { best = d; id = v; } }
    }
    return this.ids[id] || null;
  }
}
