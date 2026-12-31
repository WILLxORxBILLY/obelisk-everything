"use strict";
const $=id=>document.getElementById(id), wr=(id,s)=>$(id).textContent=s;
const I='#102c3d',S='#456271',G='#08776d',B='#355eb0',R='#b0401c',L='#c8d7d6',P='#edf3f1',W='#fff',Y='#ffdc92';
const line=(x,y,u,v,c=L,k=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+k+'" stroke-dasharray="'+d+'"/>';
const txt=(x,y,s,c=I,size=15,w=475,a='middle')=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" font-size="'+size+'" font-weight="'+w+'" text-anchor="'+a+'">'+s+'</text>';
const rect=(x,y,w,h,c=P,r=5)=>'<rect x="'+x+'" y="'+y+'" rx="'+r+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>';
const pt=(x,y,c=G,r=5,s=W)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+s+'" stroke-width="1.6"/>';
const draw=(id,h,s)=>$(id).innerHTML='<svg role="img" aria-label="'+$(id).closest('article').querySelector('h3').textContent+'" viewBox="0 0 500 '+h+'">'+s+'</svg>';
const curve=(a,c,k=3)=>'<polyline stroke-width="'+k+'" stroke="'+c+'" fill="none" points="'+a.map(x=>x.join(',')).join(' ')+'"/>';
$('export').href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:"application/json"}));
const Pn=data.panel,fmt=z=>z.toLocaleString('en-US'),bin=(a,l)=>a.toString(2).padStart(l,'0'), pc=f=>(100*f).toFixed(3)+'%';
function mul(a,b){let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a>=64)a^=67}return z}
function pairing(a,t){let z=0;for(let i=0;i<8;i++)z^=(a>>i&1)&(t>>(i^1)&1);return z}
let site=26;
function show(){
 const a=+$('actor').value,mode=$('install').value,pr=mode=='prepared',h=$('fault').value;
 let x=0,y=0;for(let j=0;j<4;j++){x|=(a>>(2*j)&1)<<j;y|=(a>>(2*j+1)&1)<<j}
 const ok=pr||pairing(a,Pn.tags[site]),event=['omit','fake','spoof'].includes(h)||!ok?0:site,z=h=='spoof'?26:h=='lose'?0:event;
 const code=z?(mul(y,z)<<4)+y:0,decoded=code?mul(code>>4,Pn.inv[code&15]):0;
 wr('truth',event?'Site '+event:'No event');wr('actorlabel','x = '+bin(x,4)+'  ·  y = '+bin(y,4));
 wr('receipt',bin(code&15,4)+' '+bin(code>>4,6));wr('reason',h=='spoof'?'Compromised input':code?'Division gives '+decoded:'Null observation');
 wr('verdict',decoded==26?'Fulfilled':decoded?'Wrong site':'Absent');wr('note',decoded==event?'Matches actual transition':'Wrong on this reality');
 [...$('bank').children].forEach((b,j)=>{let i=j+1;b.className=(i==26?'called ':'')+(site==i?'fired':!pr&&!pairing(a,Pn.tags[i])?'no':'');b.setAttribute('aria-pressed',i==site)});
 const notes={ok:ok?'The actual transition reaches the decoder. Dividing the second field word by the first recovers its site.':'The positive actor misses this tag. The unchanged site produces no event.',fake:'The forged echo claims success. The protected tap still reports no change.',omit:'Nothing acted on this site. The tap cannot distinguish omission from a bypass with no real change.',lose:'A suppressed delivery and an omission can agree on every input to the decoder.',spoof:'A substituted shadow presents the word for site 26. Only a trusted difference across this cut can refute the claim.'}
 wr('expl',notes[h]);$('expl').className='note'+(decoded==event?'':' hot')
 let c=Object.values(data.cost[mode].turns_sums);wr('cost','Installed schedule · '+[0,1].map((j)=>fmt(c.reduce((s,t)=>s+t[j],0))+(j?' sums':' turns')).join(' and ')+'. Exterior activation, protection and issuance are separate.');
 return code
}
function decision(){
 const u=+$('rho').value,r=u/100,t=+$('goal').value,s=t/100;
 const m=63+r, cap=(63-62*r)/m,span=data.game.scores[u];
 const values=span.map(f=>{let [a,b=1]=f.split('/').map(Number);return a/b});
 const d=span.findIndex(f=>{let [a,b=1]=f.split('/').map(Number);return 100*a>=t*b})+1;
 wr('best',pc(cap));wr('dq',d||'Impossible');wr('dc',d?64:'Impossible');wr('rv',u+'%');wr('gv',t+'%');
 const X=i=>47+i*6.9,Y0=v=>220-190*v;
 let g='';
 for(let v of [0,.25,.5,.75,1])g+=line(X(1),Y0(v),X(64),Y0(v))+txt(46,Y0(v)+4,Math.round(v*100)+'%',S,13,500,'end');
 for(let i of [1,16,32,48,64])g+=txt(X(i),244,i,S,14);
 g+=line(X(1),Y0(s),X(64),Y0(s),R,2,'6 4')+line(X(1),Y0(cap),X(64),Y0(cap),B,1.6,'3 2');
 g+=curve(values.map((v,i)=>[X(i+1),Y0(v)]),G,3.5);
 if(d)g+=pt(X(d),Y0(values[d-1]),R,6);
 g+=txt(57,16,'Quantum',G,14,660,'start')+txt(243,16,'Target',R,14,640)+txt(489,16,'Delivery limit',B,14,610,'end');
 draw('curve',256,g);
 wr('trade',d?'The first passing dimension is '+d+'. Its exact success fraction is '+span[d-1]+'. Every classical register below 64 points fails this target.':'The miss channel already prevents this accuracy even at unlimited dimension.');
 let q='';
 for(const [j,[lab,t0,b]] of [['Uniform adversary',1/64,G],['Zero-delivery adversary',r/m,B]].entries()){
   const y=26+j*92;
   q+=txt(10,y,lab,I,16,600,'start')+txt(487,y,'Off '+pc(t0),b,15,620,'end');
   for(let i=0;i<64;i++){
     const height=49*64*(i?(1-t0)/63:t0);
     q+=rect(11+7.5*i,y+64-height,6,height,i?b:R,1)
   }
 }
 draw('adv',200,q+txt(10,198,'Off',R,14,600,'start')+txt(283,198,'63 site alternatives',S,14,550));
 wr('bind','For a fixed intended site known to the comparator, a binary fulfilled check can reach '+pc(1/(1+r))+' with two points. It cannot report which wrong site acted.');
 return d
}
function clock(){
 const z=$('mode').value,unk=$('start').value=='unknown',a=+($('age').value),j=data.game.joint[64];
 const [c,q,comment]=z=='solo'?(unk?[[60,222],[18,48],'Unknown start is supplied once. An eight-dimensional age state in each phase gives the quantum upper bound.']:[[42,42],[18,18],'The original clock separation uses one unmarked step and a known initial phase.']):
 z=='repeat'?(unk?[[13614,13614],[13614,13614],'Every age and possible start must separate. The initial blank in each phase is shared.']:[[2269,2269],[2269,2269],'The first step binds its own site. A shared blank and 36 points per site suffice. The next five tail points are borrowed.']):
 z=='sharp'?(unk?[[3840,14208],[1152,3072],'A sharp persistent label forces 64 disjoint sectors. Unknown-start endpoints remain open.']:[[2688,2688],[1152,1152],'The step preserves the sharp receipt sectors. This direct sum is forced.']):
 unk?[[2688,14208],[720,3072],'These bounds overlap. A quantum advantage for this unknown-start noisy joint task remains open.']:[[2688,2688],[720,1152],'The classical optimum survives joint noise. Even the quantum upper bound is below it. The quantum minimum is open.'];
 let g='',top=Math.max(c[1],q[1]),X=u=>13+467*u/top;
 for(let [i,[v,name,color]] of [[c,'Classical',B],[q,'Quantum',G]].entries()){
  let y=i*82+24;
  g+=txt(12,y,name,I,17,620,'start')+txt(483,y,v[0]==v[1]?fmt(v[0])+' exact':v.map(fmt).join(' – '),color,17,660,'end');
  g+=rect(13,y+13,467,22,P)+rect(13,y+13,X(v[0])-13,22,color)+rect(X(v[0]),y+13,X(v[1])-X(v[0]),22,Y)+line(X(v[1]),y+9,X(v[1]),y+39,color,2);
 }
 draw('prices',189,g+txt(250,179,'Solid · proved floor       Gold · unresolved interval',S,14,500));
 wr('scope',comment);wr('av',a);
 let v='',X1=k=>47+k*12,Y1=e=>215-965*e;
 for(let e of [0,.05,.1,.15,.2])v+=line(47,Y1(e),482,Y1(e))+txt(40,Y1(e)+4,Math.round(e*100)+'%',S,13,510,'end');
 for(let k of [0,6,12,18,24,30,36])v+=txt(X1(k),236,k,S,14);
 data.game.clockErrors.forEach((t,k)=>v+=rect(X1(k)-4.5,Y1(t[1]/1e16),9,215-Y1(t[1]/1e16),a==k?R:k<6?B:G,2));
 v+=line(41,Y1(2/11),487,Y1(2/11),R,1.8,'5 4')+txt(473,16,'2/11 threshold',R,13,600,'end');
 draw('errors',248,v);
 const t=data.game.clockErrors[a];wr('interval',(a<6?'Unfinished':'Completed')+' · error lies between '+t[0]+' and '+t[1]+' in units of 10⁻¹⁶.');
}
function history(){
 let k=$('test').selectedIndex;
 let [a,b,c]=[[[[1,1],[2,2]],[[3,3]],'The first two words match. The chosen two-moment bank cannot detect the extra site.'],[[[26,5],[26,5]],[],'Every moment vanishes. Repeating the same effective turn restores the recipient.'],[[[5,2],[26,7]],[[26,7],[5,2]],'Order changes without changing any site moment. A late order question defeats this record.'],[[[4,1],[5,1]],[[6,1],[7,1]],'Both satisfy the two-site promise. Three initial moments fail. The fourth separates them.']][k];
 const M=(w,k)=>w.reduce((r,[i,y])=>{for(let t=0;t<k;t++)y=mul(i,y);return r^y},0);
 let g='';
 for(let [j,w] of [a,b].entries()){
    g+=txt(15,26+j*32,(j?'B    ':'A    ')+(w.map(([i,y])=>'site '+i+' / y '+y).join('   →   ')||'No event'),I,16,580,'start');
    for(let l=0;l<4;l++){
       let x=32+l*113,y=118+j*58;
       const same=M(a,l)==M(b,l);
       if(!j)g+=txt(x+48,101,'M'+l,S,15,600);
       g+=rect(x,y,96,47,same?P:'#ffeadc')+txt(x+48,y+31,M(w,l),same?G:R,22,660);
    }
 }
 draw('moment',263,g+txt(250,252,'Green · identical      Orange · distinguished',S,14));
 wr('explain',c);
 const t=+$('t').value;wr('tv',t);
 const H=data.history[t-1];let u='';
 for(let [i,[lab,h,col]] of [['Distinct sites',0,G],['With payload',1,B],['Ever fired',2,R],['Ordered',4,I]].entries()){
    let y=24+i*60,U=H.bits[h];
    u+=txt(10,y,lab,I,15,630,'start')+txt(485,y,U+' bits',col,16,690,'end')+rect(10,y+9,475,15,P)+rect(10,y+9,475*U/H.bits[4],15,col)
 }
 draw('grow',249,u);
 wr('summary','Exact ever-fired support needs '+BigInt(H.counts[2]).toLocaleString('en-US')+' states at this horizon. A full count vector attains it.');
}
for(let j=1;j<=63;j++){let b=document.createElement('button');b.textContent=j;b.onclick=()=>{site=j;show()};$('bank').append(b)}
for(let a of Pn.actors)$('actor').add(new Option('Actor '+a,a));$('actor').value='192';
for(let h of ['actor','install','fault'])$(h).onchange=show;
$('rho').oninput=$('goal').oninput=decision;
$('mode').onchange=$('start').onchange=$('age').oninput=clock;
$('test').onchange=$('t').oninput=history;
show();decision();clock();history()
function orbit(){
 const i=+$('slot').value,n=+$('length').value,j=n%6,{word,steps}=data.tours[i-1];
 wr('sv',i);wr('lv',n);
 let s='',t='',sum=0,xy=k=>[250+Math.sin(k*Math.PI/3)*171,162-Math.cos(k*Math.PI/3)*123];
 const hi=(j+5)%6;
 for(let k=0;k<6;k++){
   let [x,y]=xy(k),[X,Z]=xy(k+1),c=n&&k===hi?G:L;
   s+=line(x,y,X,Z,c,5)
 }
 for(let k=0;k<6;k++){
   let [x,y]=xy(k),on=k===j;
   s+=pt(x,y,on?G:I,31)+txt(x,y+7,steps[k][0],W,20,700);
 }
 s+=txt(250,135,'Current phase',S,16)+txt(250,176,j,G,34,700)+txt(250,205,n>=6?'Complete':'Unfinished',I,17,660);
 draw('wheel',324,s);
 [ ['Step',46],['Before',127],['Actor',222],['After',311],['Word',434] ].forEach(([k,x])=>t+=txt(x,29,k,S,16,700));
 for(let k=0;k<6;k++){
   let y=43+36*k,row=[k+1,...steps[k],word],hot=n&&k===hi;
   t+=rect(4,y,492,33,hot?G:k%2?W:P);
   [46,127,222,311,434].forEach((x,l)=>t+=txt(x,y+23,row[l],hot?W:l===4?G:I,17,600));
 }
 draw('trace15',267,t);
 for(let k=0;k<n;k++)sum^=word;
 wr('net15','After '+n+' steps the XOR is '+sum+'. '+(!n?'No occurrence yet.':!j?'Both the recipient and the aggregate match an omitted tour.':n%2?'The aggregate matches one hit.':'The aggregate matches omission.'));
 return sum
}
$('slot').oninput=$('length').oninput=orbit;
orbit()
function endpoint(){
 let n=+$('tries').value,d=1+63*n;
 wr('triesval',n);
 for(let e of [0,1]){
   let x=k=>65+(k-1)*11.8, y=v=>e?17+5.4*v:218-.083*v;
   let pts=[],g='';
   for(let u of (e?[0,9,18,27,36]:[0,600,1200,1800,2400])){
     g+=line(x(1),y(u),x(36),y(u))+txt(57,y(u)+5,e?(u?'10⁻'+(''+u).split('').map(v=>'⁰¹²³⁴⁵⁶⁷⁸⁹'[+v]).join(''):'1'):fmt(u),S,14,500,'end')
   }
   for(let j=1;j<=36;j++){
     let p=[x(j),y(e?Math.log10(10**j+1/63):1+63*j)];pts.push(p);
     if([1,6,12,18,24,30,36].includes(j))g+=txt(x(j),242,j,S,14);
   }
   g+=curve(pts,e?B:G,2.5);
   for(let [t,p] of pts.entries())g+=pt(...p,t===n-1?R:e?B:G,t===n-1?6:3.3);
   draw(e?'floor15':'ladder',258,g)
 }
 wr('lastprice',fmt(d)+' points or dimensions for '+n+' opportunities. One common blank and '+n+' private positions per site suffice.');
 wr('lastrate','Exact error at this horizon is 63 / '+(63n*10n**BigInt(n)+1n).toLocaleString('en-US')+'.');
 return d
}
$('tries').oninput=endpoint;
endpoint()
