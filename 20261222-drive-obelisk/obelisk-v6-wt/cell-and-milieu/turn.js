'use strict';
// Model units. Angles are in degrees for the controls, radians for the proofs.
const RAD = Math.PI / 180;
const cs = d => Math.cos(RAD * d);
const sn = d => Math.sin(RAD * d);
const mod360 = d => ((d % 360) + 360) % 360;
const light = (angle, source) => 1 + cs(angle - source);
const push = (source, delay) => ({direction:mod360(source + delay), projection:cs(delay)});
function writeBit(earlier) { return earlier < 1 ? 1 : -1; }
function imagine(x, y, u) {
  return [x * cs(u) + y * sn(u), y * cs(u) - x * sn(u)];
}
function forecast(present, retained, u) {
  const x = present - 1;
  // A lost sign gives the midpoint, with no access to the true source.
  const y = retained === null ? 0 : retained * Math.sqrt(Math.max(0,1-x*x));
  return 1 + imagine(x,y,u)[0];
}
function scene(bearing, u, keep) {
  const present = light(0,bearing);
  const earlier = light(270,bearing);
  const bit = keep ? writeBit(earlier) : null;
  return {present, earlier, bit, prediction:forecast(present,bit,u), truth:light(u,bearing)};
}
function slotRows(n){
  return Array.from({length:n},(_,i)=>Array.from({length:2*n},(_,j)=>+(j>=i+1 && j<=i+n)));
}
function classes(rows,mode) {
  const count = rows.length;
  const signatures=rows.map(r=>mode==='total'?r.reduce((a,b)=>a+b,0):
    mode==='early'?r[count/2]:r.join(''));
  return new Set(signatures).size;
}
if (typeof module !== 'undefined' && module.exports) {
  module.exports = {cs,sn,light,push,imagine,forecast,scene,slotRows,classes};
}
function mount(){
  const $ = id => document.getElementById(id);
  const val = id => Number($(id).value);
  const put = (id,s) => $(id).textContent = s;
  const set = (id,attr,value) => $(id).setAttribute(attr,value);
  const fmt = (x,n=2) => (Math.abs(x) < 0.5*10**(-n) ? 0 : x).toFixed(n).replace('-','−');
  const deg = x => String(x).replace('-','−')+'°';
  const spin = (id,d) => set(id,'transform','rotate('+(-d)+')');
  const xPos = phase => 36 + 358 * phase/360;
  const yPos = (phase,theta) => 190 - 84 * light(phase,theta);
  const plot = theta => Array.from({length:181},(_,i) =>
    (i?'L':'M')+xPos(2*i).toFixed(2)+' '+yPos(2*i,theta).toFixed(2)).join(' ');
  let phase=0,running=false,last=null,frame=null;
  function tick(){
    const theta=val('theta'), delay=val('delta');
    spin('axis',phase);
    set('cursor','transform','translate('+(xPos(phase)-36)+' 0)');
    for(const [id,d] of [['read',theta],['act',theta+delay]]){
      set(id,'cx',xPos(phase)); set(id,'cy',yPos(phase,d));
    }
  }
  function refresh(){
    const theta=val('theta'), delay=val('delta'), d=push(theta,delay);
    put('thetaOut',deg(theta)); put('deltaOut',deg(delay));
    spin('sun',theta); spin('push',d.direction);
    set('wave','d',plot(theta)); set('late','d',plot(d.direction));
    put('dir',deg(d.direction)); put('proj',fmt(d.projection));
    put('result', Math.abs(d.projection)<1e-10 ? 'The push is sideways. Its component toward the light is zero.' :
      d.projection>0 ? 'The average push has a component toward the light. The total light over the turn stays fixed.' :
      'The average push has a component away from the light. The total light over the turn stays fixed.');
    tick();
  }
  function step(t){
    if(!running) return;
    if(last!==null) phase=mod360(phase+Math.min(100,t-last)*.06);
    last=t; tick(); frame=requestAnimationFrame(step);
  }
  $('play').onclick=()=>{
    running=!running; put('play',running?'Pause rotation':'Start rotation'); last=null;
    if(running) frame=requestAnimationFrame(step);
    else cancelAnimationFrame(frame);
  };
  for(const [id,d] of [['zero',0],['quarter',90],['half',180]]){
    $(id).onclick=()=>{ $('delta').value=d; refresh(); };
  }
  $('theta').oninput=$('delta').oninput=refresh;
  refresh();
  let mode='lateQ',lastQuestion=4;
  function raster(){
    const n=2**val('count'), rows=slotRows(n), k=classes(rows,mode);
    const j=mode==='total'?-1:mode==='early'?n/2:Math.min(2*n-1,lastQuestion);
    $('ask').max=2*n-1; $('ask').disabled=mode!=='lateQ'; $('ask').value=Math.max(0,j);
    $('jlabel').style.opacity=mode==='total'?'0.5':'1';
    for(const id of ['total','early','lateQ'])set(id,'aria-pressed',String(mode===id));
    put('countOut',n); put('askOut',j<0?'—':j);
    put('kstates',k); put('bits',Math.ceil(Math.log2(k)));
    const w=594/(2*n), h=23, L=68, T=29;
    const label=(x,y,t)=>'<text x="'+x+'" y="'+y+'" text-anchor="middle">'+t+'</text>';
    let drawing=label(25,16,'start')+label(713,16,'reply');
    for(let c=0;c<2*n;c++)drawing+=label(L+(c+.5)*w,16,c);
    rows.forEach((r,i)=>{
      const y=T+i*h;
      drawing+=label(25,y+15,i+1);
      r.forEach((b,c)=>{drawing+='<rect rx="2" x="'+(L+c*w)+'" y="'+y+'" width="'+(w-2)+'" height="20" fill="'+(b?'#c55e35':'#d9dfdc')+'"/>';});
      drawing+=label(713,y+15,j<0?n:r[j]?'yes':'no');
    });
    if(j>=0)drawing+='<rect x="'+(L+j*w-1)+'" y="'+(T-3)+'" width="'+w+'" height="'+(n*h+3)+'" fill="none" stroke="#00433b" stroke-width="3"/>';
    set('raster','viewBox','0 0 760 '+(n*h+T+5)); $('raster').innerHTML=drawing;
    put('verdict',mode==='total'?'Every sweep gives the same total. The reader can answer without retaining any part of this sweep.':
      mode==='early'?'The question was fixed before the turn. One yes or no is enough.':
      'The column was unknown during the turn. Every pair of rows can be separated by some column, so all '+n+' starts must remain distinguishable.');
  }
  for(const id of ['total','early','lateQ'])$(id).onclick=()=>{mode=id;raster();};
  $('count').oninput=raster; $('ask').oninput=()=>{lastQuestion=val('ask');raster();}; raster();
  let keep=true;
  function showWorld(id,b,u){
    // The diagram displays ground truth to the reader of the essay.
    const rot = v => 'transform="rotate('+(-v)+')"';
    $(id).innerHTML='<g transform="translate(135 118)">'+
      '<path d="M-109 0H109 M0 -100V100" stroke="#becbc4" stroke-dasharray="3 5"/>'+
      '<circle class="stroke" r="94"/><circle r="61" stroke="#b2c4ba" fill="#e0eae2"/>'+
      '<g '+rot(b)+'><path d="M0 0H94" stroke="#ab4525" stroke-dasharray="5 4" stroke-width="2.6"/>'+
      '<circle cx="94" r="9" fill="#c4572e"/><circle cx="94" r="13" stroke="#de8e6a" fill="none"/></g>'+
      '<path d="M0 0H61" stroke="#132e30" stroke-width="2.5"/><circle cx="61" r="6.5" fill="#132e30"/>'+
      '<path d="M-5 56L5 66 M-5 66L5 56" stroke="#132e30" stroke-width="2.5"/>'+
      '<g '+rot(u)+'><path d="M0 0H51" stroke="#007160" stroke-width="2.5" stroke-dasharray="3 3"/>'+
      '<circle cx="61" r="10" fill="none" stroke="#007160" stroke-width="3"/></g>'+
      '<circle r="3.5" fill="#132e30"/></g>';
  }
  function update(){
    const beta=val('beta'), u=val('turn');
    put('betaOut',deg(beta)); put('turnOut',deg(u));
    set('keep','aria-pressed',String(keep)); set('forget','aria-pressed',String(!keep));
    showWorld('upper',beta,u); showWorld('lower',-beta,u);
    for(const [suffix,side] of [['a',beta],['b',-beta]]){
      const w=scene(side,u,keep);
      put('past'+suffix.toUpperCase(),'Earlier '+fmt(w.earlier,3));
      put('x'+suffix,fmt(w.present,3)); put('b'+suffix,w.bit===null?'erased':(w.bit>0?'+':'−'));
      put('f'+suffix,fmt(w.prediction,3)); put('t'+suffix,fmt(w.truth,3));
    }
    const error=Math.abs(sn(beta)*sn(u));
    put('gap',error<1e-10?'Both worlds give the same answer to this question. The bit can be present and still make no visible difference.' :
      keep?'The bit resolves a difference of '+fmt(2*error,3)+' between the two possible answers. Both predictions are exact.' :
      'Without the bit, the same prediction must serve both worlds. Even the best common answer misses by '+fmt(error,3)+' in the worse case.');
  }
  $('beta').oninput=$('turn').oninput=update;
  $('keep').onclick=()=>{keep=true;update();}; $('forget').onclick=()=>{keep=false;update();};
  $('other').onclick=()=>{$('turn').value=-val('turn');update();};
  $('blind').onclick=()=>{$('turn').value=180;update();}; update();
}
if (typeof document!=='undefined') mount();
