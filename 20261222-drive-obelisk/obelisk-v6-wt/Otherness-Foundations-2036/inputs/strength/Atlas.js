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

function home(){start(...[[24,22],[28,36],[25,32],[25,26],[33,29],[21,34]][view]);draw()}
const series=[rgb[4],rgb[2],rgb[0]],rr=175927;
const face=(pts,c,op,stroke='#abcde9')=>{
 const pp=pts.map(proj),d=pp.reduce((s,a)=>s+a[2],0)/pts.length;
 marks.push([d,'<polygon points="'+pp.map(p=>coord(p[0])+','+coord(p[1])).join(' ')+'" fill="'+c+'" fill-opacity="'+op+'" stroke="'+stroke+'" stroke-width=".5" stroke-opacity=".44"/>'])
};
function bright(a,t,c,x=0,y=-12,sz=13,an='middle'){
 label(a,t,x,y,c,sz,an);
 labels[labels.length-1]=labels[labels.length-1].replace('<text ','<text stroke="#0c1a29" stroke-width="3.4" paint-order="stroke" ')
}
const tone=[rgb[0],rgb[1],rgb[2],rgb[4]];
const pct=t=>(100*t).toFixed(2)+'%',dec=t=>String(+t.toFixed(4));
function frac(a,b){let x=a,y=b;while(y){let t=x%y;x=y;y=t}return x===b?String(a/b):a/x+'/'+b/x}
const gain=(j,t)=>2**(j-4)*(1+Math.ceil((2**(8-j)-1)*t/600));
function G(q,f){
 if(q<=1||f<=1/q)return 0;
 if(f>=1)return Math.log2(q);
 if(q>2&&f>=4*(q-1)/q**2)return Math.log2(q)-q*Math.log2(q-1)/(q-2)*(1-f);
 let u=Math.min(1,(Math.sqrt(f)+Math.sqrt((q-1)*(1-f)))**2/q);
 return u>=1?0:-u*Math.log2(u)-(1-u)*Math.log2((1-u)/(q-1))
}
function energy(j,b){let m=2**(8-j);return j-4+G(m,(1+(m-1)*b)/m)}
function rank(){
 const t=num('floor'),b=t/600,smooth=num('measure'),q=frac(t,600),x=2.26,y=1.32,z=1.94,top=smooth?4:16;
 numbers('fout',q); setup(x,y,z);grid(x,y,6,3);
 const at=(i,l,v)=>[(2*l-1)*x,(2*(i-4)/3-1)*y,z*v/top];
 for(let i=0;i<=4;i++){
    const v=i*top/4;rule(at(4,0,v),at(7,0,v),'#436079',.7);
    floorlabel(at(4,0,v),v,-12,4,'end')
 }
 for(let i=0;i<=6;i++)floorlabel(at(4,i/6,0),frac(i,6),0,18);
 let legend='';
 for(let j=4;j<=7;j++){
   let c=tone[j-4],n=2**(8-j)-1,p=2**(j-4),v=smooth?energy(j,b):gain(j,t);
   let name=j+' perfect';
   bright(at(j,1,0),name,c,13,4,W<510?10:12,'start');
   if(!smooth){
     for(let u=0;u<n;u++){
       const a1=at(j,u/n,(u+1)*p),a2=at(j,u/n,(u+2)*p),a3=at(j,(u+1)/n,(u+2)*p);
       const off=.105,ext=(v,d)=>[v[0],v[1]+d,v[2]];
       face([ext(a2,-off),ext(a2,off),ext(a3,off),ext(a3,-off)],c,.54,c);
       line(a2,a3,c,2.7);line(a1,a2,c,1.05,.6);
       ball(a1,W<480?2.6:3.7,c,j+' perfect · b = '+frac(u,n)+' · K = '+(u+1)*p)
     }
     ball(at(j,1,16),3.5,c,j+' perfect · b = 1 · K = 16');
   }else{
     for(let u=0;u<100;u++){
       const a=at(j,u/100,energy(j,u/100)),b=at(j,(u+1)/100,energy(j,(u+1)/100));
       line(a,b,c,3);if(u%5===0)ball(a,2.7,c,j+' perfect · b = '+u/100+' · '+dec(energy(j,u/100))+' bits')
     }
   }
   const spot=at(j,b,v);
   rule(at(j,b,0),spot,c,1.15,.8);halo(spot,c);
   if(W>=435)bright(spot,dec(v),'#fafdff',0,-15,14);
   abc.push([proj(spot),j+' perfect · '+q+' floor · '+dec(v)]);
   legend+=key(c,j+' independent',dec(v)+(smooth?' bits':''));
 }
 info(smooth?'Minimum entanglement of formation':'Minimum Schmidt number',
 'Left to right, the required signal rises from zero to one. Each row adds an independent perfect question. Four qubits survive at each station.'+(smooth?' Curves show separate entropy minima.':' Filled dots give the exact values at the jumps.'),
 big(pct((1+b)/2),'worst allowed parity success')+row('Minimum strength',q)+row('Stored qubits','4 + 4')+row('Perfect demands','4 through 7'),
 legend,'The Perfect Span Theorem',smooth?'At seven perfect questions the entropy cost tends to three bits as the other signals fade. You can compare this continuous price with the abrupt change in Schmidt number.':'Seven independent perfect answers force the Schmidt weights into blocks of eight. One block works at zero. Any positive strength on all the other questions requires at least two blocks.');
 finish(W<500?'Floor  ×  independent demands  ×  cost':'Horizontal  /  strength floor      ·      depth  /  independent demands      ·      height  /  '+(smooth?'bits':'Schmidt number'))
}
function lines(){
 const w=num('width'),r=2*w-8,s=8-w,q=2**s,h=2**r,L=MENU.spreads[w-4],f=1/L.length;
 $('line').max=L.length;const see=num('line')-1;
 numbers('wout',w);numbers('lout',(see+1)+' / '+L.length);
 const x=2,y=1.42,z=1.32,rows=Math.max(1,Math.ceil(h*(q-1)/16)),nrows=rows*L.length+Math.ceil((h-1)/16);
 setup(x,y,z);grid(x,y,4,4);
 let a=0;
 function dot(mask,index,c,level,sel,bundle){
   const i=index%16,j=index>>4,l=[(i/15*2-1)*x,(2*j/(nrows-1)-1)*y,0],p=[l[0],l[1],z*level];
   rule(l,p,c,.7,sel?.68:.24);
   ball(p,(sel?6:4.6)*(W<470?.59:1),c,'Mask '+mask+' · '+bundle+' · strength '+(level===1?'1':'1/'+L.length));a++
 }
 const shift=16*Math.ceil((h-1)/16);
 for(let i=1;i<h;i++)dot(i,i-1,'#f6f6f6',1,false,'perfect core');
 for(let i=0;i<L.length;i++){
   const c=i===see?'#ffdf76':'hsl('+Math.round(160+150*i/L.length)+',75%,66%)';
   let ix=shift+16*rows*i;
   for(let t=1;t<q;t++)for(let u=0;u<h;u++)dot(L[i][t]*h+u,ix++,c,f,i===see,'line '+(i+1));
 }
 if(a!==255)throw Error('mask count');
 info('A partition of all 255 questions','Each dot is one mask. Positions within a colored band enumerate lifts of a finite line. Height is signal strength. Spacing has no physical distance interpretation.',
 big('1 / '+L.length,'sharp remaining strength')+row('Per-answer success',pct((1+f)/2))+row('Perfect core',h-1)+row('Residual masks',256-h)+row('Lines',L.length)+row('Masks per line',h*(q-1)),
 key(rgb[4],'Selected line',see+1)+key('#fff','Perfect masks',h-1)+key(rgb[0],'One term per mask','255'),
 'The Residual Lines Theorem','The '+(q*q-1)+' nonzero residual vectors split into '+(q+1)+' lines of '+(q-1)+'. Restoring the perfect coordinates gives '+h+' versions of each. Choosing one line uniformly gives every remaining question the same guarantee. '+(r?'Ordinary bits also attain this floor.':'Four ordinary bits per side cannot keep all questions visible.'));
 finish(W<470?'255 masks  /  '+L.length+' lines':'Color  /  finite line     ·     height  /  answer strength     ·     separable source')
}
function storage(){
 const tech=num('store'),t=num('bound'),b=t/3000,c=tech===2?2:1, x=2.18,y=1.15,z=1.72;
 numbers('bout',frac(t,3000));setup(x,y,z);grid(x,y,5,6);
 const at=(j,v,g)=>[(v*2-1)*x,y*(2*(j-2)/6-1),z*(g-5)/11];
 const col=g=>({6:'#6ee3c4',8:'#79caff',9:'#a2eeb2',10:'#c89cff',12:'#ffb072',14:'#ffdf68',16:'#f18eae'})[g];
 const dd=MENU.cases.filter(r=>r[0]===c&&!(tech===0&&r[1]===16&&r[2]===7)).slice();
 if(!tech)dd.push([1,9,2,0,1/18],[1,16,7,.274,1],[1,14,2,253/765,1/3]);
 if(tech===2)for(let j of [2,3])dd.push([2,6,j,Math.sqrt(945)/255,1/5]);
 let known=0,legend='';
 for(let j=2;j<=8;j++){
   const n=2**j-1;
   bright(at(j,1,5),n,'#d1e6f2',12,4,12,'start');
   const data=dd.filter(r=>r[2]===j);
   const hit=data.find(([_,g,u,a,l])=>b>=a-1e-12&&b<=l+1e-12&&(g!==6||b>a));
   for(let [_,g,u,a,l] of data){
     const p=at(j,a,g),q=at(j,l,g),d=.06,c=col(g);
     face([[p[0],p[1]-d,p[2]],[p[0],p[1]+d,p[2]],[q[0],q[1]+d,q[2]],[q[0],q[1]-d,q[2]]],c,.66,c);
     line(p,q,c,3);ball(q,3.5,c,n+' likely · '+g+' units · through '+dec(l));
     if(W>450)bright(q,g,c,6,-7,12,'start')
   }
   const p=at(j,b,5),q=at(j,b,hit?hit[1]:5);
   if(hit){known++;rule(p,q,col(hit[1]),1,.7);halo(q,col(hit[1]));abc.push([proj(q),n+' likely · '+hit[1]+' units'])}
   else ball(p,3,'#6a7991','No price stated here');
   legend+=key(hit?col(hit[1]):'#6a7991',n+' likely',hit?hit[1]+(tech?' qubits':' bits'):'—')
 }
 for(let i=0;i<=5;i++)floorlabel(at(2,i/5,5),dec(i/5),0,16);
 info('Certified storage intervals','Bands mark proved prices over the indicated ranges. The menu sizes identify probability caps. Gaps carry no claim. The height scale starts at five combined units.',
 big(known+' / 7','caps priced at this floor')+row('Clean trials','175,927')+row('Worst parity',pct((1+b)/2)),legend,
 'The Strength Schedule Theorem','Each displayed width minimizes the full-run storage bill at its cap. Multiply by 175,927 for total reserved uses. The public program and source are free. The proof also tests whether more trials can compensate for less memory.');
 finish(W<470?'Signal  ×  menu  ×  total width':'Horizontal  /  minimum signal    ·    depth  /  likely questions    ·    height  /  total width')
}
function seven(){
 const t=num('error'),b=t/900,on=num('comp');
 numbers('eout',frac(t,900)); const x=2.12,y=1.25,z=1.9;
 setup(x,y,z);grid(x,y,7,2);
 let counts=Array(8).fill(0);
 for(let i=0;i<128;i++)counts[i.toString(2).split('1').length-1]++;
 const ix=Array(8).fill(0);
 for(let v=0;v<128;v++){
  const w=v.toString(2).split('1').length-1,l=ix[w]++,row=2*(l+.5)/counts[w]-1;
  for(let c=0;c<2;c++){
   if(!c&&!v)continue;
   const s=c?b:on?1:1-2*b*w/7;const px=(w/3.5-1)*x+(l%3-1)*.045,py=y*((c?.53:-.53)+.43*row);
   const col=c?rgb[2]:w===1?rgb[4]:rgb[0];
   rule([px,py,0],[px,py,z*s],col,.65,.19);
   ball([px,py,z*s],(w===1&&!c?6:4)*(W<490?.67:1),col,'Mask '+(v+128*c)+' · weight '+w+' · signal '+dec(s))
  }
 }
 for(let w=0;w<=7;w++)floorlabel([x*(w/3.5-1),-y,0],w,0,17);
 const h=on?1:1-2*b/7;
 info('Where the errors go','Horizontal position counts how many of the first seven coordinates enter a parity. The two bands separate questions with and without the eighth. Each point represents one mask.',
 big(pct((1+h)/2),'success on the seven priority tests')+row('Other-mask floor',frac(t,900))+row('Source cap',on?16:8)+row('Worst parity',pct((1+b)/2)),
 key(rgb[4],'Priority questions','7')+key(rgb[0],'In their span','120 more')+key(rgb[2],'Outside their span','128'),
 'The Imperfect Basis Theorem',on?'All 127 masks in the span are perfect. At a positive floor this construction needs Schmidt number 16, although the entanglement cost can be arbitrarily close to three bits.':'Allow a small error on each of seven independent questions. A rank-eight source now suffices. The displayed priority score is optimal when the seven joint readouts commute. The general case has a bounded gap.');
 finish(W<470?'Weight  ×  eighth coordinate  ×  signal':'Horizontal  /  binary weight    ·    depth  /  eighth coordinate    ·    height  /  signal')
}
function allocation(){
 $('other').max=num('likely');const h=num('likely')/300,b=num('other')/300;
 numbers('hout',dec(h));numbers('oout',dec(b));
 const x=1.9,y=1.42,z=1.72,at=(h,b,e)=>[x*(2*h-1),y*(2*b-1),z*e/4],F=(h,b)=>(1+15*(h+16*b))/256;
 setup(x,y,z);grid(x,y,4,4);
 const n=34;
 for(let i=0;i<n;i++)for(let j=0;j<=i;j++){
   let pts=[[i,j],[i+1,j],[i+1,j+1]];if(i!==j)pts.push([i,j+1]);
   let v=pts.map(([i,j])=>at(i/n,j/n,G(16,F(i/n,j/n)))),e=G(16,F(i/n,j/n));
   tile(v,e<1e-9?'#65ffe3':'hsl('+Math.round(206+115*e/4)+',77%,62%)',.93)
 }
 for(let i=0;i<=4;i++){floorlabel(at(i/4,0,0),dec(i/4),0,16);if(i)floorlabel(at(1,i/4,0),dec(i/4),18,3)}
 let e=G(16,F(h,b)),k=Math.ceil((300+15*(num('likely')+16*num('other')))/4800);
 const pos=at(h,b,e);rule(at(h,b,0),pos,rgb[4],1.5,.9);pin(pos,dec(e)+' bits');
 info('The cost of priority','The triangular domain has 0 ≤ other strength ≤ priority strength ≤ 1. Height is the exact minimum entropy, displayed on a sampled mesh. The marker uses the formula directly.',
 big(dec(e)+' bits','minimum entanglement of formation')+row('Minimum Schmidt number',k)+row('Priority success',pct((1+h)/2))+row('Other success',pct((1+b)/2)),
 key(rgb[0],'Separable budget','h + 16b ≤ 1')+key(rgb[4],'Selected spend',dec(h+16*b)),
 'The Seventeen Lines Theorem','Fifteen questions form one priority line. The other 240 occupy sixteen more lines. An increase of 0.01 in their collective floor consumes the same signal budget as a 0.16 increase for the priority line.');
 finish(W<500?'Priority  ×  other  ×  entropy':'Horizontal  /  priority h    ·    depth  /  other b    ·    height  /  entropy in bits')
}
function nested(){
 const i=num('outer')-1,j=num('inner')-1,x=2.67,y=1.25,z=1.25,at=(l,v,k)=>[x*(l/8-1),y*(v/2-1),z*k/2];
 setup(x,y,z);grid(x,y,16,4);
 numbers('group',i+1+' / 17');numbers('slot',j+1+' / 5');
 for(let l=0;l<17;l++){
   const c='hsl('+(167+l*13)%360+',78%,68%)';
   const col=l===i?'#ffde79':c;
   for(let v=0;v<5;v++){
     let hit=l===i&&v===j,coords=MENU.cube[l][v];
     let clr=hit?'#fff9ba':col;
     line(at(l,v,0),at(l,v,2),clr,hit?4:l===i?2.3:1.25,hit?1:l===i?.93:.43);
     for(let k=0;k<3;k++){
       const p=at(l,v,k);
       ball(p,(hit?8:l===i?6:4.75)*(W<450?.6:1),clr,'Class '+(l+1)+' · triple '+(l+17*v+1)+' · mask '+coords[k]);
       if(hit&&W>490)bright(p,coords[k],clr,11,-7,14,'start')
     }
   }
   if(W>=540||l%2===0)bright(at(l,0,0),l+1,col,0,19,11);
 }
 const val=MENU.cube[i][j];
 info('17 classes · 5 triples · 3 members','Every vertical segment connects one triple. Class, position and member are discrete indices. Select a segment to see its three field labels. The spacing carries no metric meaning.',
 big('17 × 5 × 3','255 nonzero labels')+row('Selected class',i+1)+row('Earlier triple',1+i+17*j)+row('Binary sum',val[0]+' ⊕ '+val[1]+' = '+val[2]),
 key('#ffde79','Masks per class','15')+key('#fff9ba','Triples per class','5')+key('#79e3fd','Total triples','85'),
 'The Nested Lines Theorem','The old 85 triples fit inside the 17 commuting classes in compatible field coordinates. The counts 17, 5 and 3 recur because each quadratic field extension has q + 1 lines. The same count sets the sharp separable floor at each scale.');
 finish(W<480?'Class  ×  triple  ×  member':'Horizontal  /  17 classes     ·     depth  /  5 triples per class     ·     height  /  3 members');
}

function draw(){
 for(let i=0;i<6;i++)$('panel'+i).hidden=view!==i;
 $('tip').hidden=true;[rank,lines,storage,seven,allocation,nested][view]()
}
function redraw(){cancelAnimationFrame(frame);frame=requestAnimationFrame(draw)}
document.querySelectorAll('[data-view]').forEach(btn=>btn.onclick=()=>{
 document.querySelectorAll('[data-view]').forEach(t=>{t.classList.toggle('active',t===btn);t.setAttribute('aria-pressed',String(t===btn))});
 view=+btn.dataset.view;home()
});
document.querySelectorAll('#lab select,#lab input').forEach(t=>t.oninput=redraw);
for(let [id,ctr,v] of [['zero','floor',0],['faint','floor',1],['third','floor',200],['half','floor',300],['weak','bound',150],['fifth','bound',600],['base','bound',1000],['all','bound',3000],['perm','likely',300]])$(id).onclick=()=>{$(ctr).value=v;draw()};
$('sep').onclick=()=>{$('likely').value=204;$('other').value=6;draw()};
for(let id of ['prev','next'])$(id).onclick=()=>{let t=$('line');t.value=(+t.value-1+(id==='prev'?-1:1)+(+t.max))%(+t.max)+1;draw()};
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
$('vector').onclick=()=>save(vector(),'Obelisk-'+['rank','lines','storage','basis','allocation','nesting'][view]+'.svg');
$('raster').onclick=()=>{
 const img=new Image(),src=URL.createObjectURL(vector());img.onload=()=>{
 const c=document.createElement('canvas');c.width=7680;c.height=Math.round(7680*H/W);
 c.getContext('2d').drawImage(img,0,0,c.width,c.height);
 c.toBlob(b=>{if(b)save(b,'Obelisk-'+['rank','lines','storage','basis','allocation','nesting'][view]+'-8K.png');URL.revokeObjectURL(src)},'image/png')};img.src=src
};
window.addEventListener('resize',redraw);
home()
})();

