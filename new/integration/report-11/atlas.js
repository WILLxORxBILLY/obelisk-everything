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
const src=data.witness, p0=src.p, bb=data.path.boxes.p, big=BigInt(bb[0]),frac=z=>'0.'+z;
const pressed=(e,b)=>e.setAttribute('aria-pressed',!!b);
function stairs(p,mode=2,key=''){
 const d=mode===0||mode===-1?14:mode===1?15:p<=.5?10:p<=p0?14:p<=2/3?15:p<=.8?16:p<=8/9?17:18;
 wr('pv',mode===0?'B²':mode===-1?'Below B²':mode===1?'Above B²':key||p.toFixed(4));wr('err',(50*(1-Math.sqrt(p))).toFixed(6)+'% maximum error');wr('dv',d+' dimensions');
 let x=t=>40+862*(t-.5),y=n=>247-(n-10)*25,s=txt(7,19,'Dimension',S,14,600,'start');
 for(let j of [10,12,14,15,16,17,18])s+=line(40,y(j),471,y(j))+txt(24,y(j)+5,j);
 for(let j of [.5,.6,.7,.8,.9,1])s+=txt(x(j),270,j.toFixed(1),S,14);
 s+=line(x(p),32,x(p),250,B,1.7,'4 5');
 for(let [a,b,n] of [[.5,p0,14],[p0,2/3,15],[2/3,.8,16],[.8,8/9,17],[8/9,1,18]])s+=line(x(a),y(n),x(b),y(n),G,3)+pt(x(a),y(n),W,4,G)+pt(x(b),y(n));
 s+=pt(x(.5),y(10))+pt(x(p),y(d),R,7)+txt(x(p0),172,'B²',R,15,700)+txt(252,293,'Squared bias p',S,15);
 draw('steps',303,s);
 let h=txt(6,19,'Last 24-digit grid point below B²',S,14,580,'start')+txt(6,48,frac(big),I,21,650,'start');
 h+=rect(210,78,80,148,'#fff2d7')+line(50,188,210,188,G,4)+line(290,110,450,110,B,4);
 h+=txt(24,193,'14',G,16,660)+txt(24,115,'15',B,16,660)+txt(250,67,'B² lies inside',R,14,640);
 for(let j=-2;j<=3;j++){
   const u=210+j*80;
   h+=line(u,212,u,218,S)+txt(u,238,(big+BigInt(j)).toString().slice(-3),S,15);
   h+=pt(u,j<=0?188:110,j<=0?G:B,4.5)
 }
 h+=line(50,212,450,212,S)+txt(250,263,'Last three digits · one unit is 10⁻²⁴',S,14);
 if(mode!==2)h+=pt(mode===0?250:mode<0?210:290,mode<=0?188:110,R,7);
 h+=txt(250,294,'Equality belongs to dimension 14',G,15,640);draw('loup',303,h);
 wr('precise',mode===0?'At the algebraic root B, the fourteen-dimensional reflection attains equality.':mode!==2?'p = '+frac(mode<0?big:big+1n)+' gives '+d+' dimensions.':'The lower chart controls select the two certified endpoints or the exact crossing.');
 for(let i=0;i<3;i++)pressed($(['below','at','above'][i]),mode===i-1);
 for(let e of $('marks').children)pressed(e,mode===2&&e.textContent===key);
}
for(let [a,b] of [[1,2],[5,8],[16,25],[2,3],[4,5],[8,9],[1,1]]){
 const e=document.createElement('button');e.textContent=b===1?'1':a+'/'+b;e.onclick=()=>{$('p').value=Math.round(10000*a/b);stairs(a/b,2,e.textContent)};$('marks').append(e)
}
for(let [i,key] of ['below','at','above'].entries())$(key).onclick=()=>{$('p').value=6414;stairs(p0,i-1)};
wr('poly','G(b) = '+data.coords.G.map((n,i)=>n+' b^'+i).reverse().join(' + ').replaceAll('+ -','− '));
$('p').oninput=()=>stairs(+$('p').value/10000);stairs(p0,0);
let word=0,count=0;
function device(){
 const i=$('edge').selectedIndex,bit=$('bit').selectedIndex,E=src.edges[i],sign=j=>((word&src.masks[j]).toString(2).split('1').length-1)%2?-1:1;
 const psi=E.psi.map((v,j)=>v*sign(j)*(bit&&j>6?-1:1));
 let expect=0;
 for(let u=0;u<7;u++)for(let v=0;v<7;v++)expect+=2*psi[u]*psi[7+v]*src.read[u][v];
 const points=[[182,166,0,'L'],[318,166,7,'R'],[52,166,10,'A'],[448,166,3,'D'],[182,48,11,'L₀'],[318,48,4,'R₀'],[52,48,2,'A₀'],[52,284,5,'A₁'],[448,48,9,'D₀'],[448,284,13,'D₁']];
 const pairs=[[0,1],[0,2],[1,3],[0,4],[1,5],[2,6],[2,7],[3,8],[3,9]];
 let t='';
 pairs.forEach(([a,b],j)=>{
   const [x,y]=points[a],[u,v]=points[b];let cx=(x+u)/2,cy=(y+v)/2;
   t+=line(x,y,u,v,j===i?R:L,j===i?6:3)+rect(cx-19,cy-13,38,26,j===i?Y:P)+txt(cx,cy+5,src.edges[j].key,I,14,650);
   pressed($('calls').children[j],word&(1<<j))
 });
 points.forEach(([x,y,j,str],idx)=>{
   if(pairs[i].includes(idx))t+=pt(x,y,Y,37);
   t+=pt(x,y,sign(j)===1?I:R,30)+txt(x,y-2,str+(sign(j)===1?' +':' −'),W,16,650)+txt(x,y+16,idx<4?'2D':'1D',P,13)
 });
 t+=txt(252,289,'4 × 2D   +   6 × 1D',G,18,650)+txt(252,313,'Total dimension 14',S,14);
 draw('tree',337,t);wr('count',count+' calls');
 let s='';['R.a','R.b','D₀','A.a','L₀','A.b','D₁'].forEach((u,j)=>s+=txt(79+63*j,19,u));
 ['L.a','L.b','A₀','D.a','R₀','A₁','D.b'].forEach((u,j)=>{
    s+=txt(22,57+42*j,u);
    src.read[j].forEach((v,k)=>{
       const x=79+63*k,y=52+42*j;
       if(E.x.includes(j)&&E.y.includes(k))s+=rect(x-31,y-21,62,42,'#d59100');
       s+=rect(x-28,y-18,56,36,Math.abs(v)<.00001?P:v>0?G:R)+txt(x,y+5,Math.abs(v)<.00001?'0':v.toFixed(2),Math.abs(v)<.00001?S:W,14,620)
    })
 });
 draw('K',333,s);
 wr('state','Answer '+(expect<0?1:0)+' · Expectation '+expect.toFixed(7)+' · Correct '+(50*(1+Math.abs(expect))).toFixed(5)+'%');
 wr('statevec',psi.map(x=>x.toFixed(6)).join(', '));
}
function reset(){count=word=0;device()}
src.edges.forEach(({key},j)=>{const btn=document.createElement('button');btn.textContent=key;btn.onclick=()=>{word^=1<<j;count++;device()};$('calls').append(btn);$('edge').add(new Option(key))});
$('edge').onchange=reset;$('bit').onchange=reset;$('reset').onclick=reset;reset();
const points=data.breaks.points;
let side=0;
function hubs(){
 let chosen=$('degree').selectedIndex,cur=points[chosen],z=cur.sides[side];
 const X=r=>76+393*Math.log(r/3)/Math.log(1000/3),Y=u=>251-(u-.778)*18000;
 let t=txt(10,18,'Offset at crossing',S,14,600,'start');
 for(let j of [.778,.78,.782,.784,.786,.788,.79])t+=line(76,Y(j),469,Y(j))+txt(42,Y(j)+5,j.toFixed(3),S,14);
 for(let j of [3,5,10,24,50,100,1000])t+=txt(X(j),273,j,S,14);
 t+=line(76,Y(.7787099934),469,Y(.7787099934),R,1.5,'5 4')+txt(415,224,'Cubic limit',R,14,640);
 t+=curve(points.map(d=>[X(d.r),Y(d.lo/1e9)]),G,2);
 points.forEach((d,i)=>t+=pt(X(d.r),Y(d.lo/1e9),i===chosen?R:G,i===chosen?7:4.3));
 draw('trend',303,t+txt(260,298,'Hub degree r',S,14));
 let s=txt(14,20,'Trace-form signatures',S,14,580,'start')+line(250,33,250,182,I);
 const total=z.signature.reduce((a,b)=>a+b,0);
 z.signature.forEach((v,i)=>{
   let y=50+i*36;
   s+=txt(12,y+5,['1','x','1 − v − x²','x(1 − v − x²)'][i],S,14,520,'start')+rect(250+Math.min(0,21*v),y-10,Math.abs(21*v),20,v>=0?G:R)+txt(447,y+5,v,I,16,600);
 });
 draw('sigs',215,s+txt(250,207,'Sum = '+total,total>0?G:R,17,640));pressed($('lower'),!side);pressed($('upper'),side);
 $('admit').className='note'+(side?' hot':'');wr('admit','v = '+(z.v/1e9).toFixed(9)+' · p = '+z.p+' · '+cur.n+' cases need '+z.dim+' dimensions.');
 wr('sturm',z.left.join('  ')+'\n'+z.right.join('  '));
}
points.forEach(d=>$('degree').add(new Option(d.r)));$('degree').onchange=hubs;$('lower').onclick=()=>{side=0;hubs()};$('upper').onclick=()=>{side=1;hubs()};hubs();
function signs(){
 const m=data.signs[2*$('target').selectedIndex+$('variables').selectedIndex];let t='';
 m.signs.forEach(([sig,seq],i)=>{
   let y=21+i*84;
   t+=txt(8,y,'H'+(i?'₁':'₀')+'    signature '+sig,S,15,660,'start');
   seq.forEach((v,j)=>{
    let x=10+j*480/seq.length;
    t+=rect(x,y+14,480/seq.length-2,32,v===1?G:v===-1?R:P,3)+txt(x+240/seq.length-1,y+36,v===1?'+':v===-1?'−':'0',v?W:S,15,650)
   })
 });draw('signs',165,t);wr('answer','Signature sum '+(m.signs[0][0]+m.signs[1][0])+' · '+(m.passes?'Feasible':'Impossible')+' for the compressed star.');
 $('answer').className='note'+(m.passes?'':' hot');
}
function sizes(){
 let n=+$('n').value;$('d').max=2*n-1;
 let d=+$('d').value,m=2*d*d+(7*n+1)*d+n*n+2*n;wr('nv',n);wr('dd',d);
 let s='';['n cases and d charged dimensions','Quadratic equations in '+m+' coordinates','Two trace matrices of order 5^'+m,'First nonzero signs → feasibility'].forEach((l,i)=>{
  if(i)s+=line(250,i*51-16,250,i*51+4,G,2);
  s+=rect(19,3+i*51,462,36,i===3?I:P)+txt(250,26+i*51,l,i===3?W:I,16,610)
 });
 draw('sizes',200,s);wr('size','Each unreduced matrix order has '+(1+Math.floor(m*Math.log10(5))).toLocaleString('en-US')+' decimal digits. The four-center test needs order 10.');
}
$('variables').onchange=signs;$('target').onchange=signs;$('n').oninput=sizes;$('d').oninput=sizes;signs();sizes();
function grid(){
 const k=+$('save').value;
 $('rem').max=k;
 const j=+$('rem').value;
 wr('saveout',k);wr('remout',j);
 let t=txt(35,16,'k',S,14,600);
 for(let i=1;i<=12;i++){
    const y=14+22*i;
    t+=txt(35,y+5,i,S,14);
    for(let l=1;l<=i;l++){
       const x=36+35*l;
       if(i===k&&l===j)t+=rect(x-17,y-11,34,22,I,5);
       t+=rect(x-14,y-8,28,16,2*l>=i?G:'#ffe4b4',4)+txt(x,y+4,l,2*l>=i?W:I,12,600);
    }
 }
 t+=txt(255,59,'Each tile gives j',S,14,600,'start')+rect(255,75,24,15,G,4)+txt(290,88,'Reaches saturation',I,14,520,'start');
 t+=rect(255,102,24,15,'#ffe4b4',4)+txt(290,115,'Strictly below',I,14,520,'start');
 draw('grid',299,t);
 const result=2*j>=k?'V = 1 for every degree.':'V < 1 for every degree and in the limit.';
 wr('bandanswer','k = '+k+' and j = '+j+' · '+result+' Test size at most '+(3*k-2)+'.');
}
$('save').oninput=grid;$('rem').oninput=grid;grid();
function planes(lift){
 const info=data.bands.threeHubLift,vals=lift?info.bankOverQ.map(x=>{let [a,b]=x.split('/');return a/b}):[.8,1.8,.8],v=lift?.75:.8;
 let t=line(42,197,230,197,I,2)+line(42,197,42,15,I,2)+line(42,197,213,26,'#c28023',2,'5 4');
 for(let i of [0,1]){
   let x=42+(2-i)*76,y=197-(1+i)*76;
   t+=line(42,197,x,y,i?B:G,3)+pt(x,y,i?B:G,6)+txt(x+11,y-8,i?'z₂':'z₁',i?B:G,15,650)
 }
 t+=txt(43,213,'0',S,13)+txt(145,227,'Limiting plane',S,14,600);
 t+=txt(263,25,lift?'Finite weight / q':'Limiting weight',I,15,600,'start');
 vals.forEach((z,i)=>{
   let y=54+i*62;
   t+=txt(263,y,['Left','Middle','Right'][i],S,14,600,'start')+txt(463,y,z.toFixed(5),I,14,620,'end');
   t+=rect(263,y+9,200,13,P)+rect(263,y+9,100*z,13,G)+line(263+100*(v+(i===1)),y+5,263+100*(v+(i===1)),y+26,R,2.5);
 });
 draw('plane',266,t+txt(250,255,'Red ticks show the required weights at v = '+v,R,14,550));
 wr('facts',lift?info.n.toLocaleString('en-US')+' cases · '+info.dimension.toLocaleString('en-US')+' dimensions. All three weights exceed their demands.':'Three hubs at the limit v = 4/5. All three projection requirements hold at equality.');
 pressed($('lim'),!lift);pressed($('lift'),lift);
}
$('lim').onclick=()=>planes(false);$('lift').onclick=()=>planes(true);planes(false);
