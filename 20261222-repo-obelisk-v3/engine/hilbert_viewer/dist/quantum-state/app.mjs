import {PRESETS,simulate,fieldView,xyz,reflection} from './model.mjs';
import {validateDensity} from './quantum.mjs';
import {sectionVertices} from '../golden-reaches/model.mjs';
import {angleBin, cellArms} from './cell-configuration.mjs';
import {cellInspector} from './cell-inspector.mjs';

const $=id=>document.getElementById(id),reduceMotion=matchMedia('(prefers-reduced-motion: reduce)').matches;
const keyframes=[0,4,11,18,25,32,39,46,53,60];
let config={...PRESETS.reversible},run=simulate(config),step=0,probe=0,playing=false,timer=null,rendererAPI=null;
const views = new Map();
const inspector = cellInspector(() => {
  views.clear();
  rendererAPI?.setLayout();
  if ($('placement-coupling').checked) rerun(step);
  else update();
}, () => rendererAPI?.setSelection(), () => rendererAPI?.setHighlight());
function getView(t, p) {
  const key = t + ':' + p;
  if (!views.has(key)) views.set(key, fieldView(inspector.grid, run.rows[t].probes[p]));
  return views.get(key);
}
const parameters=['l2','coupling','pulse','damping','mappingLoss'];
for(const [i,t] of keyframes.entries()){const b=document.createElement('button');b.textContent=i+1;b.setAttribute('aria-label',`Keyframe ${i+1}, step ${t}`);b.addEventListener('click',()=>{pause();select(t);});$('keyframes').append(b);}
function formatComplex([r,i]){const clean=x=>Math.abs(x)<.00005?0:x;return Math.abs(i)<.00005?clean(r).toFixed(4):`${clean(r).toFixed(3)} ${i<0?'−':'+'} ${Math.abs(i).toFixed(3)}i`;}
function update(){
  const row=run.rows[step],m=row.probes[probe];
  $('l3').textContent=m.l3.toFixed(4);$('negativity').textContent=m.negativity.toFixed(4);$('loss').textContent=row.mappingLoss.toFixed(4);
  const {mode, scale, anglePerUpdate} = run.interaction;
  $('effective-coupling').textContent = (mode === 'fixed' ? 'Fixed baseline' : 'Mean pair proximity ' + scale.toFixed(4)) +
    ' · effective ZZ angle ' + anglePerUpdate.toFixed(4) + ' rad per active update.';
  for(const k of parameters){$(k).value=config[k];$(k+'-value').textContent=k==='damping'||k==='mappingLoss'?`${Math.round(config[k]*100)}%`:config[k].toFixed(2)+(k==='l2'?'':' rad');}
  $('continuous').checked=config.continuous;$('preparation').value=config.preparation;$('step').value=step;$('probe').value=probe;
  $('step-label').textContent=`Step ${step} / 60`;$('previous').disabled=step===0;$('next').disabled=step===60;
  $('play').textContent=playing?'Pause':step===60?'Replay':'Play';
  [...$('keyframes').children].forEach((b,i)=>b.setAttribute('aria-pressed',String(keyframes[i]===step)));
  document.querySelectorAll('[data-preset]').forEach(b=>b.setAttribute('aria-pressed',String(Object.keys(PRESETS[b.dataset.preset]).filter(k=>k!=='label').every(k=>PRESETS[b.dataset.preset][k]===config[k]))));
  $('status').textContent=`${step<4?'Before pulse':step===4?'Phase pulse applied':`Route ${row.route} · ${row.switches} switches`} · Δstate ${row.stateChange.toFixed(4)} · run outcome: ${run.outcome.toLowerCase()}`;
  $('accounting').textContent=`χ initial ${run.initialInformation.toFixed(4)} = retained ${row.information.toFixed(4)} + physical loss ${row.dynamicsLoss.toFixed(4)} + mapping loss ${row.mappingLoss.toFixed(4)} bits. Last mapping: ${row.stepMappingLoss.toFixed(4)} bits. Branch prior H = 1 bit.`;
  $('matrix').innerHTML='<tbody>'+row.states[probe].map(r=>'<tr>'+r.map(z=>`<td>${formatComplex(z)}</td>`).join('')+'</tr>').join('')+'</tbody>';
  const valid=validateDensity(row.states[probe]);
  $('state-check').textContent=`Trace ${valid.trace.toFixed(6)} · minimum eigenvalue ${Math.max(0,valid.minimumEigenvalue).toExponential(2)} · joint entropy ${m.jointEntropy.toFixed(4)} bits · quantum mutual information ${m.quantumMutualInformation.toFixed(4)} bits.`;
  const names={'always-call':'Always call','exact-cache':'Ordinary exact cache','contract-router':'Contract-aware routing'};
  $('benchmark').innerHTML=run.benchmark.arms.map(a=>`<tr><td>${names[a.name]}</td><td>${a.calls}</td><td>${a.skipped}/${run.benchmark.requests}</td><td>${a.maxTraceError.toExponential(1)}</td></tr>`).join('');
  $('audit-note').textContent=`Full 60-step audit · ${run.executionAccounting.auditWorkerCalls} audit executions + ${run.executionAccounting.trajectoryWorkerCalls} trajectory executions = ${run.executionAccounting.totalWorkerCalls} total. Complete versioned state keys. Live LLM benchmark: not run.`;
  document.body.dataset.step=step;document.body.dataset.mappingLoss=row.mappingLoss;
  inspector.setFrame(getView(step,probe));
  rendererAPI?.setFrame(row,probe);drawHistory();
}
function select(t){step=Math.max(0,Math.min(60,t));update();}
function pause(){playing=false;clearTimeout(timer);update();}
function advance(){if(!playing)return;if(step===60){pause();return;}select(step+1);timer=setTimeout(advance,reduceMotion?650:500);}
function rerun(nextStep = 0) {
  playing = false; clearTimeout(timer);
  run = simulate($('placement-coupling').checked ? {...config, placementCoupling: inspector.settings} : config);
  step = nextStep; views.clear(); rendererAPI?.clearHistory(); update();
}
$('placement-coupling').addEventListener('change', () => rerun(step));
for(const k of parameters)$(k).addEventListener('input',()=>{config={...config,[k]:Number($(k).value)};rerun();});
$('continuous').addEventListener('change',()=>{config={...config,continuous:$('continuous').checked};rerun();});
$('preparation').addEventListener('change',()=>{config={...config,preparation:$('preparation').value};rerun();});
$('probe').addEventListener('change',()=>{probe=Number($('probe').value);update();});
document.querySelectorAll('[data-preset]').forEach(b=>b.addEventListener('click',()=>{config={...PRESETS[b.dataset.preset]};rerun();}));
$('step').addEventListener('input',()=>{const t=Number($('step').value);pause();select(t);});
$('previous').addEventListener('click',()=>{pause();select([...keyframes].reverse().find(t=>t<step)??0);});
$('next').addEventListener('click',()=>{pause();select(keyframes.find(t=>t>step)??60);});
$('play').addEventListener('click',()=>{if(playing){pause();return;}if(step===60)select(0);playing=true;advance();});
$('rotate').addEventListener('click',()=>rendererAPI?.rotate());
let exportURL=null;
$('export').addEventListener('click',()=>{const payload={...run,display:{step,probe,...inspector.snapshot()},scope:'Finite quantum-state simulation; numerical worker audit, no live LLMs'},text=JSON.stringify(payload,null,2);if(exportURL)URL.revokeObjectURL(exportURL);const blob=new Blob([text],{type:'application/json'});exportURL=URL.createObjectURL(blob);$('export-download').href=exportURL;$('export-data').value=text;$('export-summary').textContent=`${run.rows.length} states · ${(blob.size/1024).toFixed(1)} KiB · selected step ${step} · model version ${run.version}`;$('export-dialog').showModal();});
$('close-export').addEventListener('click',()=>$('export-dialog').close());
function color(token){return getComputedStyle(document.documentElement).getPropertyValue(token).trim();}
function drawHistory(){
  const canvas=$('history'),w=canvas.clientWidth,h=260,ratio=Math.min(devicePixelRatio||1,2);canvas.width=w*ratio;canvas.height=h*ratio;
  const ctx=canvas.getContext('2d');ctx.scale(ratio,ratio);ctx.font='12px system-ui';
  const tracks=[{name:'L3 organization',max:1.8,color:'--purple',value:r=>r.probes[probe].l3},
    {name:'Information · bits',max:1,color:'--blue',value:r=>r.information,second:r=>r.shannonInformation},
    {name:'Δstate · trace distance',max:1,color:'--orange',value:r=>r.stateChange}];
  const left=40,right=w-14,width=right-left;
  tracks.forEach((track,index)=>{
    const top=20+index*76,bottom=top+43;
    ctx.fillStyle=color('--muted');ctx.fillText(track.name,0,top-5);ctx.fillText('0',15,bottom+3);
    ctx.strokeStyle=color('--line');ctx.beginPath();ctx.moveTo(left,bottom);ctx.lineTo(right,bottom);ctx.stroke();
    const plot=(fn,stroke,dashed=false)=>{ctx.strokeStyle=color(stroke);ctx.lineWidth=1.8;ctx.setLineDash(dashed?[4,3]:[]);ctx.beginPath();run.rows.slice(0,step+1).forEach((r,j)=>{const x=left+width*r.t/60,y=bottom-(bottom-top)*Math.min(1,fn(r)/track.max);j?ctx.lineTo(x,y):ctx.moveTo(x,y);});ctx.stroke();ctx.setLineDash([]);};
    plot(track.value,track.color);if(track.second)plot(track.second,'--green',true);
    ctx.fillStyle=color('--text');ctx.textAlign='right';ctx.fillText(track.value(run.rows[step]).toFixed(3),right,top-5);ctx.textAlign='left';
  });
  ctx.fillStyle=color('--muted');ctx.fillText('0',left,255);ctx.fillText('30',left+width/2-8,255);ctx.textAlign='right';ctx.fillText('60 updates',right,255);ctx.textAlign='left';
  canvas.setAttribute('aria-label',`Step ${step}: L3 ${run.rows[step].probes[probe].l3.toFixed(4)}; retained Holevo information ${run.rows[step].information.toFixed(4)} bits; fixed POVM Shannon information ${run.rows[step].shannonInformation.toFixed(4)} bits (dashed green); trace distance ${run.rows[step].stateChange.toFixed(4)}.`);
}
new ResizeObserver(drawHistory).observe($('history'));
update();

// Load only the renderer from CDN. The quantum model above works independently.
try {
  const THREE=await import('https://cdn.jsdelivr.net/npm/three@0.170.0/build/three.module.js');
  const container=$('scene'),scene=new THREE.Scene(),camera=new THREE.PerspectiveCamera(38,1,.02,30);camera.up.set(0,0,1);
  const renderer=new THREE.WebGLRenderer({alpha:true,antialias:true});renderer.setPixelRatio(Math.min(devicePixelRatio||1,2));renderer.setClearColor(0,0);container.prepend(renderer.domElement);
  let grid=inspector.grid,n=grid.sites.length;
  let azimuth=-1.65,elevation=.45,currentView=null,frameRow=run.rows[0],frameProbe=0,animation=null,raf=null;
  const colored=[];
  function material(token,opacity=1){const m=new THREE.LineBasicMaterial({color:color(token),transparent:true,opacity,depthWrite:false});colored.push([m,token]);return m;}
  function line(points,mat,group=scene){const obj=new THREE.Line(new THREE.BufferGeometry().setFromPoints(points.map(p=>new THREE.Vector3(...p))),mat);group.add(obj);return obj;}
  function ring(r,h){return Array.from({length:97},(_,k)=>xyz(r,2*Math.PI*k/96,h));}
  const wire=material('--text',.18),rim=material('--text',.35);
  for(const h of [0,.2,.4,.6,.8])line(ring(1-h,h),h===0?rim:wire);
  for(let k=0;k<16;k++)line([xyz(1,k*Math.PI/8,0),[0,0,1]],wire);
  line([[0,0,0],[0,0,1]],wire);
  const coneGeometry=new THREE.ConeGeometry(1,1,96,1,true);coneGeometry.rotateX(Math.PI/2);coneGeometry.translate(0,0,.5);
  const coneMat=new THREE.MeshBasicMaterial({color:color('--blue'),transparent:true,opacity:.025,side:THREE.DoubleSide,depthWrite:false});colored.push([coneMat,'--blue']);scene.add(new THREE.Mesh(coneGeometry,coneMat));
  function siteGeometry() {
    const positions = new Float32Array(n * 6), fields = new Float32Array(n * 2);
    grid.sites.forEach((s, j) => {
      positions.set(s.exterior, j * 3); positions.set(s.interior, (j + n) * 3); fields[j + n] = 1;
    });
    const geometry = new THREE.BufferGeometry();
    geometry.setAttribute('position', new THREE.BufferAttribute(positions, 3));
    geometry.setAttribute('field', new THREE.BufferAttribute(fields, 1));
    geometry.setAttribute('density', new THREE.BufferAttribute(new Float32Array(n * 2), 1));
    geometry.setAttribute('emphasis', new THREE.BufferAttribute(new Float32Array(n * 2).fill(1), 1));
    return geometry;
  }
  const pointsMat=new THREE.ShaderMaterial({transparent:true,depthWrite:false,uniforms:{exterior:{value:new THREE.Color(color('--orange'))},interior:{value:new THREE.Color(color('--blue'))},pixelRatio:{value:renderer.getPixelRatio()}},
    vertexShader: `
      attribute float field, density, emphasis;
      uniform float pixelRatio;
      varying float side, strength, highlight;
      void main() {
        side = field; strength = density; highlight = emphasis;
        vec4 mv = modelViewMatrix * vec4(position, 1.0);
        gl_Position = projectionMatrix * mv;
        gl_PointSize = pixelRatio * (1.0 + 6.0 * sqrt(density)) * clamp(3.5 / -mv.z, .6, 1.6);
      }`,
    fragmentShader: `
      uniform vec3 exterior, interior;
      varying float side, strength, highlight;
      void main() {
        float r = length(gl_PointCoord - .5) * 2.0;
        if (r > 1.0) discard;
        float opacity = highlight * (.035 + .90 * pow(strength, .65)) * exp(-3.0 * r * r);
        gl_FragColor = vec4(mix(exterior, interior, side), opacity);
        #include <colorspace_fragment>
      }`
  });
  const sitePoints = new THREE.Points(siteGeometry(), pointsMat); scene.add(sitePoints);
  function halo(token){const m=new THREE.MeshBasicMaterial({color:color(token),transparent:true,opacity:.9,side:THREE.DoubleSide,depthTest:false});colored.push([m,token]);const o=new THREE.Mesh(new THREE.RingGeometry(.025,.033,32),m);scene.add(o);return o;}
  const centerE=halo('--orange'),centerI=halo('--blue');
  const correlations=new THREE.Group(),routes=new THREE.Group(),trails=new THREE.Group();scene.add(correlations,routes,trails);
  const correlationMat=material('--purple',.6),routeMat=material('--green',.85),trailE=material('--orange',.5),trailI=material('--blue',.5);
  const packetMarker=line([[0,.025,0],[-.018,-.018,0],[.018,-.018,0],[0,.025,0]],routeMat);
  const sections = new THREE.Group(), selection = new THREE.Group(); scene.add(sections, selection);
  const sectionMat = material('--reach', .36), activeMat = material('--reach', .95), armMat = material('--arms', 1);
  const cellMarker = halo('--arms');
  const endpoints = [halo('--arms'), halo('--arms')];
  endpoints.forEach(mark => mark.scale.setScalar(.57));
  const sectionFill = new THREE.MeshBasicMaterial({color:color('--reach'), transparent:true, opacity:.09,
    side:THREE.DoubleSide, depthWrite:false});
  colored.push([sectionFill, '--reach']);
  function setHighlight() {
    const highlight = inspector.highlight, attr = sitePoints.geometry.attributes.emphasis;
    attr.array.fill(1);
    if (highlight) {
      const {start, width, sectors} = highlight;
      for (let j = 0; j < n; j++) {
        const bin = angleBin(grid.sites[j].e.theta, sectors);
        attr.array[j] = bin >= start && bin < start + width ? 1 : .06;
        attr.array[n + j] = bin + sectors >= start && bin + sectors < start + width ? 1 : .06;
      }
    }
    attr.needsUpdate = true; requestRender();
  }
  function clear(group){for(const child of [...group.children]){child.geometry?.dispose();group.remove(child);}}
  function setSelection() {
    clear(selection);
    const site = grid.sites[inspector.cell], arms = cellArms(site);
    line([arms.radial, arms.cell, arms.vertical], armMat, selection);
    cellMarker.position.fromArray(arms.cell);
    endpoints[0].position.fromArray(arms.radial); endpoints[1].position.fromArray(arms.vertical);
    const reach = grid.reaches[site.reachIndex];
    if (reach) {
      const v = sectionVertices(reach);
      line(v.boundary, activeMat, selection); line(v.seam, activeMat, selection);
      const face = new THREE.BufferGeometry();
      face.setAttribute('position', new THREE.Float32BufferAttribute([...v.interior, ...v.exterior].flat(), 3));
      selection.add(new THREE.Mesh(face, sectionFill));
    }
    requestRender();
  }
  function rebuildSections() {
    clear(sections);
    for (const reach of grid.reaches) {
      const v = sectionVertices(reach);
      line(v.boundary, sectionMat, sections);
      line(ring(reach.scale, reach.hMin), sectionMat, sections);
    }
    setSelection();
  }
  function routePaths() {
    return [0, 1].map(index => {
      const site = grid.sites.find(s => s.reachIndex === index) ?? grid.sites[index];
      const {exterior, interior} = site;
      return [exterior, exterior.map((x, k) => (x + interior[k]) / 2), interior];
    });
  }
  let routePoints = routePaths();
  function setLayout() {
    grid = inspector.grid; n = grid.sites.length;
    sitePoints.geometry.dispose(); sitePoints.geometry = siteGeometry();
    currentView = null; animation = null;
    routePoints = routePaths(); rebuildSections(); setHighlight();
  }
  function apply(view) {
    const attr = sitePoints.geometry.attributes.density;
    attr.array.set(view.densityE); attr.array.set(view.densityI, n); attr.needsUpdate = true;
    centerE.position.fromArray(view.ce); centerI.position.fromArray(view.ci); currentView = view;
  }
  function setFrame(row,p){
    const view=getView(row.t,p);frameRow=row;frameProbe=p;
    if(currentView&&!reduceMotion)animation={start:performance.now(),from:currentView,to:view};else{animation=null;apply(view);}
    clear(correlations);clear(routes);clear(trails);
    const m=row.probes[p],links=[];
    for(let a=0;a<6;a++)for(let b=0;b<6;b++)links.push({a,b,d:m.jointProbabilities[a][b]-m.exteriorProbabilities[a]*m.interiorProbabilities[b]});
    for(const {a,b,d} of links.sort((x,y)=>Math.abs(y.d)-Math.abs(x.d)).slice(0,12)){if(Math.abs(d)<.0001)continue;const e=grid.centers[a],i=reflection(grid.centers[b]);const link=line([xyz(e.r,e.theta,e.h),xyz(i.r,i.theta,i.h)],correlationMat,correlations);link.visible=true;}
    line(routePoints[row.route==='A'?0:1],routeMat,routes);
    packetMarker.position.fromArray(routePoints[row.route==='A'?0:1][2]);
    if(row.t>0){const history=run.rows.slice(0,row.t+1).map(r=>getView(r.t,p));line(history.map(v=>v.ce),trailE,trails);line(history.map(v=>v.ci),trailI,trails);}
    requestRender();
  }
  function project(id,p,dx=0,dy=0){const v=new THREE.Vector3(...p).project(camera),el=$(id),half=el.offsetWidth/2;el.style.left=`${Math.max(half+3,Math.min(container.clientWidth-half-3,(v.x*.5+.5)*container.clientWidth+dx))}px`;el.style.top=`${Math.max(10,Math.min(container.clientHeight-10,(-v.y*.5+.5)*container.clientHeight+dy))}px`;}
  function draw(now){
    raf=null;
    if(animation){const u=Math.min(1,(now-animation.start)/300),t=u*u*(3-2*u),a=animation.from,b=animation.to;const blend=k=>a[k].map((v,j)=>v+(b[k][j]-v)*t);apply({densityE:blend('densityE'),densityI:blend('densityI'),ce:blend('ce'),ci:blend('ci')});const path=routePoints[frameRow.route==='A'?0:1],part=t<.5?0:1,fraction=t<.5?2*t:2*t-1;packetMarker.position.fromArray(path[part].map((v,k)=>v+(path[part+1][k]-v)*fraction));if(u===1)animation=null;}
    const aspect=container.clientWidth/container.clientHeight,d=aspect<1?3.5/aspect:3.5;
    camera.position.set(d*Math.cos(elevation)*Math.cos(azimuth),d*Math.cos(elevation)*Math.sin(azimuth),.45+d*Math.sin(elevation));camera.lookAt(0,0,.45);camera.updateMatrixWorld();
    endpoints.forEach(mark => mark.quaternion.copy(camera.quaternion));cellMarker.quaternion.copy(camera.quaternion);centerE.quaternion.copy(camera.quaternion);centerI.quaternion.copy(camera.quaternion);packetMarker.quaternion.copy(camera.quaternion);renderer.render(scene,camera);
    project('cell-label',grid.sites[inspector.cell].exterior,-12,-14);project('apex-label',[0,0,1],0,-15);project('base-label',xyz(1,-.7,0),0,18);project('e-label',centerE.position.toArray(),25,-15);project('i-label',centerI.position.toArray(),-25,16);
    $('route-label').textContent=`Route ${frameRow.route} · ${frameRow.route==='A'?'identity':'dephase'}`;project('route-label',routePoints[frameRow.route==='A'?0:1][1],0,30);
    if(animation)requestRender();
  }
  function requestRender(){if(raf===null)raf=requestAnimationFrame(draw);}
  function resize(){renderer.setSize(container.clientWidth,container.clientHeight,false);camera.aspect=container.clientWidth/container.clientHeight;camera.updateProjectionMatrix();requestRender();}
  let drag=null;renderer.domElement.addEventListener('pointerdown',e=>{drag={id:e.pointerId,x:e.clientX,y:e.clientY,startX:e.clientX,startY:e.clientY};renderer.domElement.setPointerCapture(e.pointerId);});
  renderer.domElement.addEventListener('pointermove',e=>{if(!drag||drag.id!==e.pointerId)return;azimuth-=(e.clientX-drag.x)*.007;elevation=Math.max(.08,Math.min(1.2,elevation+(e.clientY-drag.y)*.006));drag.x=e.clientX;drag.y=e.clientY;requestRender();});
  renderer.domElement.addEventListener('pointerup', e => {
    if (drag && Math.hypot(e.clientX-drag.startX, e.clientY-drag.startY) < 4) {
      const box = renderer.domElement.getBoundingClientRect(), picker = new THREE.Raycaster();
      picker.params.Points.threshold = .022;
      picker.setFromCamera(new THREE.Vector2(2*(e.clientX-box.left)/box.width-1, 1-2*(e.clientY-box.top)/box.height), camera);
      const hit = picker.intersectObject(sitePoints)[0];
      if (hit) inspector.selectCell(hit.index % n);
    }
    drag = null;
  });renderer.domElement.addEventListener('pointercancel',()=>drag=null);
  rendererAPI={setFrame,setLayout,setSelection,setHighlight,clearHistory(){clear(trails);},rotate(){azimuth+=.4;requestRender();}};
  new ResizeObserver(resize).observe(container);
  matchMedia('(prefers-color-scheme: dark)').addEventListener('change',()=>{colored.forEach(([m,t])=>m.color.set(color(t)));pointsMat.uniforms.exterior.value.set(color('--orange'));pointsMat.uniforms.interior.value.set(color('--blue'));drawHistory();requestRender();});
  rebuildSections();resize();update();
}catch(error){$('scene').innerHTML='<p class="error">The 3D renderer could not load. Numerical states, controls, and audit remain available. The renderer requires WebGL and access to jsDelivr.</p>';console.error(error);}
