(()=>{
"use strict";
const $=id=>document.getElementById(id), scene=$('scene'), rgb=['#60edce','#7dbeff','#c49aff','#ff9874','#ffcf64','#fc81be','#d5ef76','#68dcf9','#c0b5ff','#ffa9c6','#8ce589','#f9c881','#ee9dff'];
let view=0, yaw=0,pitch=0,timer=null,drag=null, W,H,scale,ox,oy,base=[],marks=[],labels=[],abc=[],frame;
const money=x=>Math.round(x).toLocaleString('en-US');
const short=v=>v>=1e9?(v/1e9).toFixed(2)+'B':v>=1e6?(v/1e6).toFixed(2)+'M':v>=1000?(v/1000).toFixed(1)+'k':String(Math.round(v));
const coord=x=>x.toFixed(3);
function row(a,v){return '<div class="r"><span>'+a+'</span><b>'+v+'</b></div>'}
function tag(c,t){return '<i style="background:'+c+'"></i>'+t}
function txt(x,y,t,col='#c2d4df',size=12,an='middle',weight=400){
 return '<text x="'+coord(x)+'" y="'+coord(y)+'" font-family="Arial, sans-serif" font-size="'+size+'" font-weight="'+weight+'" fill="'+col+'" text-anchor="'+an+'">'+t+'</text>'}
function proj([x,y,z]){
 const a=x*Math.cos(yaw)+y*Math.sin(yaw),b=x*Math.sin(yaw)-y*Math.cos(yaw);
 return [ox+scale*a,oy+scale*(Math.sin(pitch)*b-z*Math.cos(pitch)),Math.cos(pitch)*b+z*Math.sin(pitch)]
}
function setup(x,y,z){
 W=Math.max(290,Math.round($('drawing').clientWidth));H=Math.max(340,Math.min(620,Math.round(W*.65)));
 scene.setAttribute('viewBox','0 0 '+W+' '+H);scene.setAttribute('width',W);scene.setAttribute('height',H);
 scale=1;ox=oy=0;const corners=[];
 for(const a of [-x,x])for(const b of [-y,y])for(const c of [0,z])corners.push(proj([a,b,c]));
 const X=corners.map(v=>v[0]),Y=corners.map(v=>v[1]);
 scale=Math.min((W-(W<500?68:115))/(Math.max(...X)-Math.min(...X)),(H-88)/(Math.max(...Y)-Math.min(...Y)));
 ox=(W-scale*(Math.min(...X)+Math.max(...X)))/2+5;oy=(H-scale*(Math.min(...Y)+Math.max(...Y)))/2-4;
 base=[];marks=[];labels=[];abc=[];
}
function pl(points,col,width=1,opacity=1,extra=''){
 return '<polyline points="'+points.map(v=>coord(v[0])+','+coord(v[1])).join(' ')+'" stroke="'+col+'" stroke-width="'+width+'" stroke-linejoin="round" stroke-linecap="round" fill="none" opacity="'+opacity+'" '+extra+'/>'
}
function point(q,r,c,edge='none',w=0){
 return '<circle cx="'+coord(q[0])+'" cy="'+coord(q[1])+'" r="'+r+'" fill="'+c+'" stroke="'+edge+'" stroke-width="'+w+'"/>'}
function rule(a,b,col='#345066',w=.85,opacity=.8){base.push(pl([proj(a),proj(b)],col,w,opacity))}
function line(a,b,col,w=1,op=1){const f=proj(a),l=proj(b);marks.push([(f[2]+l[2])/2,pl([f,l],col,w,op)])}
function label(a,t,dx=0,dy=0,c='#aec5d0',size=12,an='middle'){const p=proj(a),tw=String(t).length*size*.61;labels.push(txt(Math.min(W-(an==='end'?3:an==='start'?tw+3:tw/2+3),Math.max((an==='end'?tw:an==='start'?0:tw/2)+3,p[0]+dx)),p[1]+dy,t,c,size,an))}
function ball(a,r,c,info,border='#0d1c2a'){
 let p=proj(a);marks.push([p[2]+.012,point(p,r,c,border,Math.min(1.25,r*.25))]); if(info)abc.push([p,info,r])}
function grid(x,y,nx,ny){for(let i=0;i<=nx;i++){const a=-x+2*x*i/nx;rule([a,-y,0],[a,y,0])}
for(let j=0;j<=ny;j++){const b=-y+2*y*j/ny;rule([-x,b,0],[x,b,0])}}
function finish(note){
 const leg=txt(18,22,note,'#b9cdd6',W<500?11:13,'start',500);
 scene.innerHTML='<rect width="100%" height="100%" rx="5" fill="#0c1a29"/>'+base.join('')+marks.sort((a,b)=>a[0]-b[0]).map(a=>a[1]).join('')+labels.join('')+leg
}
function start(a,b){yaw=a*Math.PI/180;pitch=b*Math.PI/180}

const num=id=>+$(id).value;
const key=(i,t,v='')=>'<div class="linekey">'+tag(i,t)+'<b>'+v+'</b></div>';
function info(title,detail,stat,legend,headline,description) {
 $('charttitle').textContent=title;$('detail').textContent=detail;
 $('stats').innerHTML=stat;$('legend').innerHTML=legend;
 $('headline').textContent=headline;$('description').textContent=description;
 scene.setAttribute('aria-label',title+'. '+detail+' Drag or use arrow keys to turn.');
}
function numbers(id,v){$(id).textContent=v}
const big=(t,b)=>'<strong>'+t+'</strong><small>'+b+'</small>';
function heat(a){return 'hsl('+Math.round(260-100*a)+',78%,'+Math.round(55+14*a)+'%)'}
function tile(points,fill,opacity=.86){
 const d=points.map(proj),poly=d.map(p=>coord(p[0])+','+coord(p[1])).join(' ');
 marks.push([d.reduce((s,p)=>s+p[2],0)/d.length,'<polygon points="'+poly+'" fill="'+fill+'" fill-opacity="'+opacity+'" stroke="#c5f0ff" stroke-opacity=".23" stroke-width=".55"/>'])
}
function halo(a,c='#ffe398'){
 const p=proj(a);labels.push(point(p,10,'none',c,1.5)+point(p,5,c,'#111b29',1.6))
}
function pin(a,txtval,c='#ffe398',dx=15,dy=-14){
 halo(a,c);label(a,txtval,dx,dy,c,W<500?11:14,dx<0?'end':'start');labels[labels.length-1]=labels[labels.length-1].replace('<text ','<text stroke="#0c1a29" stroke-width="3" paint-order="stroke" ')
}
function floorlabel(a,t,dx=0,dy=0,an='middle'){label(a,t,dx,dy,'#c9d5df',W<500?10:12,an)}

function home(){start(...[[24,27],[31,39],[24,27],[28,31],[26,25]][view]);draw()}
const series=[rgb[4],rgb[2],rgb[0]],rr=175927;
const face=(pts,c,op,stroke='#abcde9')=>{
 const pp=pts.map(proj),d=pp.reduce((s,a)=>s+a[2],0)/pts.length;
 marks.push([d,'<polygon points="'+pp.map(p=>coord(p[0])+','+coord(p[1])).join(' ')+'" fill="'+c+'" fill-opacity="'+op+'" stroke="'+stroke+'" stroke-width=".5" stroke-opacity=".44"/>'])
};
function bright(a,t,c,x=0,y=-12,sz=13,an='middle'){
 label(a,t,x,y,c,sz,an);
 labels[labels.length-1]=labels[labels.length-1].replace('<text ','<text stroke="#0c1a29" stroke-width="3.4" paint-order="stroke" ')
}
function ladder(){
 const j=num('degree'),u=num('unit'),q=MENU.rows[j-2],s=q.widths;
 numbers('mout',q.m+' questions');
 const x=1.94,y=1.19,z=1.95,pt=(a,i,t)=>[(a-5)*x/3,(1-i)*y,z*t/16];
 setup(x,y,z);grid(x,y,6,4);
 for(let h of [0,4,8,12,16]){
   const a=pt(2,2,h);
   rule(a,pt(2,0,h),'#41677b',.9);
   floorlabel(a,h,-9,4,'end')
 }
 for(let col=0;col<3;col++){
   const color=series[col];
   for(let d of MENU.rows){
    const a=d.j,h=d.widths[col],p=pt(a,col,h),bottom=pt(a,col,0),sel=a===j;
    if(a<8){
      const other=pt(a+1,col,MENU.rows[a-1].widths[col]);
      face([bottom,p,other,pt(a+1,col,0)],color,.082,color);
      line(p,other,color,2.1,.9)
    }
    line(bottom,p,color,sel?2.5:1.05,sel?1:.48);
    ball(p,sel?6:3.9,color,d.m+' choices · '+h+(col?' qubits':' bits')+' per row');
    if(sel){halo(p,color);bright(p,h,color,0,-16,W<500?12:16)}
    else if(W>660)bright(p,h,color,0,-9,11);
   }
   if(W>680)bright(pt(8,col,0),['Bits','Separable','Quantum'][col],color,10,4,11,'start')
 }
 for(let d of MENU.rows)bright(pt(d.j,2,0),d.m,d.j===j?'#fff3c9':'#afc7d9',0,18,d.j===j?15:12);
 floorlabel(pt(5,2,0),'Questions on the menu',0,41);
 info('How much memory must survive?','The seven columns are proved probability caps. Connecting lines guide the eye. Heights give the total width across both stations, with a fixed capacity on every trial. The clock and source are free in this experiment.',
 big((q.cap*100).toFixed(4)+'%','maximum chance of any one question')+
 row('Classical',money(s[0]*u)+' bits')+row('Separable',money(s[1]*u)+' qubits')+row('Unrestricted',money(s[2]*u)+' qubits')+row('Independent pairs','175,927'),
 key(series[0],'Classical records')+key(series[1],'Separable source')+key(series[2],'Entanglement allowed'),
 'The Question Probability Theorem',j===8?'Uniform choice among 255 questions forces 16 binary units without entanglement. Sharing four Bell pairs reduces that to eight qubits. Every design must still use at least 175,927 trials.':'The scheduled menu has '+q.m+' likely questions. Each is chosen after storage. All 255 questions remain answerable, and every one can be assigned a positive probability. The lower bounds also cover adaptive controllers.');
 finish(W<500?'Total width across stations':'Vertical axis  /  binary units per trial     ·     depth  /  storage technology');
}
function clockView(){
 const d=MENU.rows[num('menu')-2],start=num('offset'),x=1.88,y=1.2,z=1.54,m=d.m;
 numbers('menuout',m);numbers('offsetout',start+1);
 const at=(i,h,f=0)=>[x*(2*i/14-1),y*(2*h/254-1),z*(f+.6)/1.2];
 setup(x,y,z);
 for(let i=0;i<=14;i+=2)rule(at(i,0),at(i,254));
 for(let a=0;a<=254;a+=63.5)rule(at(0,a),at(14,a));
 let maxval=0;
 for(let col=0;col<15;col++){
  const i=(start+col)%255;
  for(let h of d.H){
   const a=(i+h)%255,v=h===1?d.delta[i]:h===0?-d.delta[i]:0;
   const rise=v*1000;
   maxval=Math.max(maxval,Math.abs(rise));
   const p=at(col,a,rise);
   if(v)line(at(col,a),p,v>0?rgb[0]:rgb[3],1.7,.9);
   ball(p,v?4.6:m>64?1.38:2.25,v?(v>0?rgb[0]:rgb[3]):'#85b4f2','Menu '+(i+1)+' · mask '+MENU.exp[a]+' · '+((1/m+v)*100).toFixed(5)+'%','none');
  }
  if(col%2===0)floorlabel(at(col,0,-.5),i+1,0,13)
 }
 for(let a of [0,64,128,192,254])floorlabel(at(14,a),a,10,5,'start');
 for(let f of [-.5,0,.5]){rule(at(0,0,f),at(0,254,f));floorlabel(at(0,0,f),f,-8,2,'end')}
 floorlabel(at(7,0,-.39),'Menu group',0,58);
 const i=start;
 info('Balancing the public schedule','Each dot is one possible late question in a group. Depth is the mask’s finite-field exponent. Height is 1,000 times the signed adjustment from equal probabilities within its menu. Use the controls to scan all 255 groups.',
 big(money(MENU.counts[i]),'rows assigned to group '+(i+1))+
 row('Base probability',(100/m).toFixed(4)+'%')+row('Smallest in run',(d.low*100).toFixed(4)+'%')+row('Largest in run',(d.high*100).toFixed(4)+'%')+row('Total per mask','175,927 / 255'),
 key(rgb[0],'Above equal weight')+key(rgb[1],'Equal')+key(rgb[3],'Below equal weight'),
 'The Two-Choice Schedule Theorem',m===255?'Every question has probability 1/255 at every trial. The clock carries no information about which one will be requested.':'A public program narrows the possibilities before writing. The selected starting group repeats its rule for '+MENU.counts[i]+' trials. Small transfers between adjacent masks exactly balance the expected counts across the run.');
 finish(W<500?'Probability adjustment × 1,000':'Vertical axis  /  probability adjustment × 1,000    ·    depth  /  mask exponent');
}
function parity(a,b){let t=a&b,r=0;while(t){r^=1;t&=t-1}return r}
const colPlane=i=>'hsl('+Math.round(360*((i*.61803399)%1))+',77%,68%)';
function labelView(){
 const k=num('setting')-1,t=num('mask'),shade=$('shade').value==='parity',A=MENU.planes[k];
 numbers('setout',(k+1)+' / 85');numbers('maskout',t);
 const x=1.74,y=1.31,z=1.82,at=a=>[x*((a&7)/3.5-1),y*(((a>>3)&7)/3.5-1),z*(a>>6)/3];
 setup(x,y,z);grid(x,y,7,7);
 for(let i=0;i<85;i++){
  const group=MENU.planes[i],selected=i===k,col=colPlane(i);
  if(selected)face(group.map(at),rgb[4],.23,rgb[4]);
  for(let s=0;s<3;s++){
    const a=group[s],p=at(a),b=group[(s+1)%3],r=parity(a,t);
    const c=shade?(r?rgb[3]:rgb[0]):col;
    if(selected||!shade)line(p,at(b),selected?rgb[4]:col,selected?2.7:.57,selected?1:.22);
    ball(p,selected?6.4:3.7,c,'Error '+a+' · setting '+(i+1)+' · '+(r?'flips':'preserves')+' sign');
    if(selected){halo(p,rgb[4]);bright(p,a,rgb[4],0,-16,14)}
  }
 }
 for(let a of [0,3,7])floorlabel(at(a),a,0,17);
 for(let a of [3,7])floorlabel(at((a<<3)+7),a,12,1);
 for(let a of [1,2,3])floorlabel(at(a<<6),a,-10,3,'end');
 const flipped=A.reduce((s,a)=>s+parity(a,t),0);
 info('Partitioning the 255 possible errors','Coordinates group the eight bits of an error into chunks of 3, 3 and 2. Lines connect triples whose binary sum is zero. Their Euclidean lengths carry no physical meaning. Select a question to test its sign.',
 big('85','minimum number of common settings')+
 row('Fixed-length label','7 bits per reader')+row('Entropy floor','6.4094 bits')+
 row('Selected errors',A.join(', '))+row('Sign flips',flipped+' of 3'),
 shade?key(rgb[0],'Sign preserved','127')+key(rgb[3],'Sign flipped','128'):key(rgb[4],'Chosen triple')+key(colPlane(k),'Setting '+(k+1),'3 errors'),
 'The 85 Settings Theorem','At the former source minimum each setting can support only three nonzero errors. Every error must have the same weight. The finite-field partition realizes 85 settings with three errors each, meeting the lower bound exactly.');
 finish(W<500?'255 nonzero errors · 85 triples':'Error coordinates  /  low three bits  ×  middle three bits  ×  high two bits');
}
function signal(){
 const r=num('mixture'),start=num('start')-1;
 numbers('mixout',r);numbers('startout',start+1);
 const x=1.54,y=1.29,z=1.68,pt=(t,l)=>[x*((t&15)/7.5-1),y*((t>>4)/7.5-1),z*l/1.33333334];
 setup(x,y,z);grid(x,y,15,15);
 let perfect=0,lo=1.5,hi=0;
 const eps=(1-.9999974714917364)*255/256;
 for(let t=0;t<256;t++){
   let count=0;
   for(let i=0;i<r;i++)for(let a of MENU.planes[(i+start)%85])count+=parity(t,a);
   const loss=2*count/(3*r),c=t===0?'#f4f3e7':loss===0?rgb[0]:heat(1-loss*.7);
   if(t>0){lo=Math.min(lo,loss);hi=Math.max(hi,loss);if(!count)perfect++}
   const a=pt(t,loss);
   if(count)line(pt(t,0),a,c,.95,.46)
   ball(a,t===0?4.6:3.5,c,t===0?'Constant mask':'Question '+t+' · loss '+(loss*eps*1e6).toFixed(6)+' ppm')
 }
 for(let k of [0,5,10,15])floorlabel(pt(k,0),k,0,17);
 for(let k of [5,10,15])floorlabel(pt(k*16+15,0),k,10,4,'start');
 for(let k of [0,2/3,4/3])floorlabel(pt(0,k),['0','⅔','4/3'][Math.round(k*1.5)],-12,2,'end');
 info('From a fixed quarter to uniform visibility','Each column is a question, with its low and high four bits as coordinates. Height gives signal loss divided by the total Bell error probability. The white constant mask is excluded from the counts.',
 big(perfect+' / 255','perfect nonconstant questions')+
 row('Lowest loss',(lo*eps*1e6).toFixed(6)+' ppm')+row('Highest loss',(hi*eps*1e6).toFixed(6)+' ppm')+row('Mean loss','2.528508 ppm')+row('Settings mixed',r),
 key(rgb[0],'Perfect signal')+key(heat(.06),'Lower signal')+key('#f4f3e7','Constant mask'),
 'The Fixed Quarter Theorem',r===1?'At one setting 63 nonconstant questions plus the constant mask are perfect. The other 192 share the loss. The proof identifies a quarter from the reader alone, even when the competitor uses different encodings.':r===85?'Every nonconstant question now has equal signal. This minimizes the reciprocal sum at the given average. The station needs the setting at both writing and reading.':'This is a uniform mixture of the selected consecutive triples, held at the former optimal source fidelity. It illustrates what averaging does. Intermediate mixtures are not asserted to be optimal.');
 finish(W<500?'Signal loss / total Bell error':'Vertical axis  /  normalized loss    ·    horizontal axes  /  mask coordinates');
}

function switchView(){
 const t=num('micro'),lambda=2+t*1e-6;
 const eq=[0,.9999927327784207,1.9999920161277531,2.9999905724107925,3.9999887542664676];
 const gain=(s,u)=>2e6*(s-eq[s])-u*eq[s],savings=eq.map((v,j)=>gain(j,t)),max=Math.max(...savings),best=savings.indexOf(max);
 const x=1.88,y=1.08,z=1.74,pt=(s,u,v=gain(s,u))=>[x*(u/10-1),y*(s/2-1),z*(v+60)/90];
 numbers('microval',lambda.toFixed(7));
 setup(x,y,z);grid(x,y,10,4);
 for(let s=0;s<=4;s++){
   const color=[rgb[1],rgb[0],rgb[5],rgb[2],rgb[4]][s];
   for(let j=0;j<200;j++){
    const u=j/10;
    let win=gain(s,u)===Math.max(...eq.map((e,i)=>gain(i,u)));
    line(pt(s,u),pt(s,u+.1),color,win?4.5:1.6,win?1:.73);
    if(j%5===0)line(pt(s,u),pt(s,u,-60),color,.75,.26)
   }
   ball(pt(s,t),4,color,'s = '+s+' · '+gain(s,t).toFixed(4));
   if(s===best)halo(pt(s,t));
   bright(pt(s,0),'s = '+s,color,-8,-9,12,'end')
 }
 for(let i=0;i<=4;i++)floorlabel(pt(0,5*i,-60),5*i,-2,17);
 for(let j of [-60,-30,0,30]){rule(pt(0,0,j),pt(4,0,j));floorlabel(pt(0,0,j),j,-10,3,'end')}
 floorlabel(pt(0,10,-60),'Millionths above 2',0,35);
 for(const u of [2.65234483,14.53454878]){
   const a=u<5?4:1, b=u<5?1:0;
   line(pt(a,u),pt(b,u),'#fffcf6',1.05,.86);
   ball(pt(a,u),3,'#fffcf6','Tie at '+u.toFixed(6));ball(pt(b,u),3,'#fffcf6','Tie at '+u.toFixed(6))
 }
 info('The narrow window for one qubit','The plot magnifies a small interval of the entropy price ratio. Height is the saving per row over 16 ordinary units, in millionths of a holding price. Thicker line segments win. The white links mark ties.',
 big(best+' qubit'+(best===1?'':'s'),'per station in an optimal implementation')+
 row('Ordinary bits per arm',8-2*best)+row('Source entropy',eq[best].toFixed(9))+row('Saving × 10⁶',max.toFixed(5))+row('Fresh pairs','175,927'),
 key(rgb[4],'Four qubits','up to 2.65234')+key(rgb[0],'One qubit','to 14.53455')+key(rgb[1],'All classical','above 14.53455'),
 'The Fixed Reader Price Theorem','For the entropy price, one entangled qubit per station can beat both endpoints. Two and three qubits per station always cost more here. The reader has no free setting. This view charges equal holding prices plus the entanglement of formation of the source.');
 finish(W<500?'Saving × 10⁶ · depth is s':'Vertical axis  /  saving × 10⁶     ·     depth  /  qubits per station');
}



function draw(){
 for(let i=0;i<5;i++)$('panel'+i).hidden=view!==i;
 $('tip').hidden=true;[ladder,clockView,labelView,signal,switchView][view]()
}
function redraw(){cancelAnimationFrame(frame);frame=requestAnimationFrame(draw)}
function stop(){clearInterval(timer);timer=null;$('play').textContent='Play rows'}
function advance(d){$('offset').value=(num('offset')+255+d)%255;redraw()}
document.querySelectorAll('[data-view]').forEach(btn=>btn.onclick=()=>{
 stop();
 document.querySelectorAll('[data-view]').forEach(t=>{t.classList.toggle('active',t===btn);t.setAttribute('aria-pressed',String(t===btn))});
 view=+btn.dataset.view;home()
});
document.querySelectorAll('#lab select, #lab input').forEach(t=>t.oninput=()=>{stop();redraw()});
$('few').onclick=()=>{$('degree').value=2;draw()};$('all').onclick=()=>{$('degree').value=8;draw()};
$('prev').onclick=()=>{stop();advance(-1)};$('next').onclick=()=>{stop();advance(1)};
$('play').onclick=()=>{if(timer!==null){stop();return}$('play').textContent='Pause';timer=setInterval(()=>advance(1),650)};
for(let [i,t] of ['single','some','every'].entries())$(t).onclick=()=>{$('mixture').value=[1,5,85][i];draw()};
for(let [i,t] of ['low','mid','high'].entries())$(t).onclick=()=>{$('micro').value=[1,10,18][i];draw()};

$('home').onclick=home;
scene.setAttribute('tabindex','0');
scene.addEventListener('pointerdown',e=>{scene.setPointerCapture(e.pointerId);drag=[e.clientX,e.clientY,yaw,pitch];$('tip').hidden=true});
function hover(e){
 const r=scene.getBoundingClientRect(),x=(e.clientX-r.left)*W/r.width,y=(e.clientY-r.top)*H/r.height;
 let d=16,ans=null;
 for(const [p,s] of abc){const u=Math.hypot(x-p[0],y-p[1]);if(u<d){d=u;ans=s}}
 $('tip').hidden=!ans;if(ans){$('tip').textContent=ans;$('tip').style.left=Math.max(4,Math.min(W-$('tip').offsetWidth-5,x+8))+'px';$('tip').style.top=Math.max(4,y-42)+'px'}
}
scene.addEventListener('pointermove',e=>{
 if(!drag){hover(e);return}
 yaw=drag[2]+.009*(e.clientX-drag[0]);pitch=Math.max(.06,Math.min(1.48,drag[3]-.008*(e.clientY-drag[1])));redraw()
});
scene.addEventListener('pointerup',e=>{const a=drag;drag=null;if(a&&Math.abs(e.clientX-a[0])+Math.abs(e.clientY-a[1])<3)hover(e)});
scene.addEventListener('pointercancel',()=>drag=null);
scene.addEventListener('pointerleave',()=>{$('tip').hidden=true});
scene.onkeydown=e=>{if(!e.key.startsWith('Arrow'))return;e.preventDefault();yaw+=(e.key==='ArrowLeft'?-.1:e.key==='ArrowRight'?.1:0);pitch=Math.max(.06,Math.min(1.48,pitch+(e.key==='ArrowUp'?.1:e.key==='ArrowDown'?-.1:0)));redraw()};
const save=(blob,name)=>{const a=document.createElement('a');a.download=name;a.href=URL.createObjectURL(blob);a.click();setTimeout(()=>URL.revokeObjectURL(a.href),5000)};
const vector=()=>new Blob([new XMLSerializer().serializeToString(scene)],{type:'image/svg+xml;charset=utf-8'});
$('vector').onclick=()=>save(vector(),'Obelisk-'+['memory','schedule','settings','visibility','cost'][view]+'.svg');
$('raster').onclick=()=>{
 const img=new Image(),src=URL.createObjectURL(vector());img.onload=()=>{
 const c=document.createElement('canvas');c.width=7680;c.height=Math.round(7680*H/W);
 c.getContext('2d').drawImage(img,0,0,c.width,c.height);
 c.toBlob(b=>{if(b)save(b,'Obelisk-'+['memory','schedule','settings','visibility','cost'][view]+'-8K.png');URL.revokeObjectURL(src)},'image/png')};img.src=src
};
window.addEventListener('resize',redraw);
home()
})();

