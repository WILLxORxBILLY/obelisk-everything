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
let n=14,key,cert,src,p0,word,count;
const choose=(id,on)=>$(id).setAttribute('aria-pressed',!!on),decimal=x=>'0.'+x;
function stairs(p,mode=2,label=''){
 const k=n/2-1,m=2*n-k,saved=mode!==2?k-(mode>0):p<=.5?n:p<=p0?k:k-1;
 const d=2*n-saved;
 wr('pv',mode==0?(n==14?'p₁₄':'p₁₆'):mode<0?'Below':mode===1?'Above':label||p.toFixed(4));wr('error',(50*(1-Math.sqrt(p))).toFixed(6)+'% maximum error');wr('dim',d+' dimensions');wr('saving',saved+' saved');wr('class',2*n+' points');
 const X=x=>55+2430*(x-.5), Z=y=>y==n?222:y==m?140:58;
 let g=txt(6,18,'Dimension',S,14,610,'start');
 for(let j of [n,m,m+1])g+=line(55,Z(j),460,Z(j))+txt(25,Z(j)+5,j,S,15);
 for(let j of [.5,.55,.60,.65])g+=txt(X(j),255,j.toFixed(2),S);
 g+=line(X(p),23,X(p),225,B,1.7,'4 4')+pt(55,Z(n));
 const ends=[.5,p0,2/3];
 for(let i=0;i<2;i++){
   const x=X(ends[i]),z=X(ends[i+1]),y=Z(m+i);
   g+=line(x,y,z,y,G,3)+pt(x,y,W,4,G)+pt(z,y);
 }
 draw('steps',290,g+pt(X(p),Z(d),R,7)+txt(250,285,'Squared bias',S,14)+txt(X(p0),177,n==14?'p₁₄':'p₁₆',R,16,700));
 const j=BigInt(cert.p[0]);
 g=txt(10,19,'Last grid value below the contact',S,14,600,'start')+txt(10,50,decimal(j),I,18,650,'start');
 g+=rect(210,78,80,148,'#fef3db')+line(50,190,210,190,G,4)+line(290,100,450,100,B,4);
 g+=txt(21,195,m,G,16,680)+txt(21,105,m+1,B,16,680)+txt(250,72,'Contact',R,14,600);
 for(let i=-2;i<=3;i++){
   const x=210+i*80;
   g+=line(x,217,x,223,S)+txt(x,245,(j+BigInt(i)).toString().slice(-3),S,15)+pt(x,i<=0?190:100,i<=0?G:B,4)
 }
 if(mode!==2)g+=pt(250+mode*40,mode>0?100:190,R,7);
 draw('zoom',290,g+line(50,217,450,217,S)+txt(250,275,'Last three digits · one grid unit is 10⁻³²',S,14));
 wr('box',mode===0?'Equality costs '+m+' dimensions. The primal and dual meet in '+cert.variables+' scalar equations.':mode===2?'The jump from '+m+' to '+(m+1)+' is magnified here.':'p = '+decimal(mode<0?j:j+1n)+' costs '+d+' dimensions.');
 for(let [i,id] of ['lo','at','hi'].entries())choose(id,i-1===mode);
 for(let a of $('marks').children)choose(a.id,a.textContent===label&&mode===2);
}
function contact(i){$('p').value=Math.round(p0*1e4);stairs(p0,i)}
$('p').oninput=()=>stairs(+$('p').value/10000);
['lo','at','hi'].forEach((q,i)=>$(q).onclick=()=>contact(i-1));
function operate(){
 const bit=+$('bit').value,caseId=$('edge').selectedIndex,u=src.cases[caseId],e=src.edges[caseId];
 const parity=x=>{let t=0;while(x){x&=x-1;t^=1}return t};
 const psi=u.psi.map((x,i)=>x*(-1)**(parity(src.masks[i]&word)^(bit&&i>=src.A)));
 const hubs=n/2-1,labels='ABCDEFG'.split('');
 const coords=[[250,101],[164,101],[73,101],[336,101],[427,101],[250,186]];
 if(n===16)coords.push([250,272]);
 const offsets=[[[250,29]],[[164,29]],[[64,29],[64,173]],[[336,29]],[[436,29],[436,173]],[[159,206],[341,206]],[[159,285],[341,285]]];
 for(const [i,j] of src.edges.slice(hubs-1))coords[j]=offsets[i].shift();
 let g='';
 for(let [i,[v,w]] of src.edges.entries())g+=line(...coords[v],...coords[w],i===caseId?'#e8a338':L,i===caseId?7:3);
 coords.forEach(([x,y],i)=>{
    const s=src.slots.indexOf(i),neg=parity(word&src.masks[s]);
    if(e.includes(i))g+=pt(x,y,Y,i<hubs?31:27);
    g+=pt(x,y,neg?R:G,i<hubs?25:21)+txt(x,y+5,(i<hubs?labels[i]:uKey(i))+(neg?'−':'+'),W,14,650)
 });
 draw('chain',353,g+txt(250,337,'Command phases · gold rings mark the loaded case',S,14));
 let m='',cx=56,cy=36,pitch=n===14?41:35;
 let exp=0;
 function name(i){const j=src.slots[i];return j<hubs?labels[j]+'·'+(1+i-src.slots.indexOf(j)):uKey(j)}
 src.K.forEach((row,i)=>{
    const y=cy+i*pitch;
    m+=txt(27,y+5,name(i),S,13,580)
    row.forEach((v,j)=>{
        const x=cx+j*pitch;
        const z=src.A+j;
        if(!i)m+=txt(x,13,name(z),S,13,580);
        if(e.includes(src.slots[i])&&e.includes(src.slots[z]))m+=rect(x-pitch/2,y-pitch/2,pitch,pitch,'#e7a226');
        m+=rect(x-pitch/2+2,y-pitch/2+2,pitch-4,pitch-4,Math.abs(v)<1e-9?P:v>0?G:R,4);
        m+=txt(x,y+4,Math.abs(v)<1e-9?'0':v.toFixed(2).replace(/^(-?)0[.]/,'$1.'),Math.abs(v)<1e-9?S:W,12,590);
        exp+=2*psi[i]*psi[z]*v;
    })
 });
 draw('matrix',cy+src.A*pitch,m);
 wr('answer','Answer '+(exp<0?1:0)+' · Expectation '+exp.toFixed(7)+' · Correct '+(50+50*Math.abs(exp)).toFixed(5)+'%');
 wr('amplitudes',psi.map(x=>x.toFixed(5)).join(', '));wr('count',count+(count===1?' command':' commands'));
 return exp;
}
function uKey(j){return src.cases[j-1].key}
function clearWord(){word=count=0;operate()}
$('reset').onclick=$('bit').onchange=$('edge').onchange=clearWord;
function loadN(i){
 n=i;key=n==14?'fourteen':'sixteen';cert=data[key+'-bounds'];src=data[key+'-matrix'];p0=Number(decimal(cert.p[0]));
 choose('n14',n==14);choose('n16',n==16);
 for(let id of ['calls','edge','marks'])$(id).replaceChildren();
 for(let [j,[a,b]] of [[1,2],[3,5],[16,25],[2,3]].entries()){
    const btn=document.createElement('button');btn.id='mark'+j;btn.textContent=b===1?'1':a+'/'+b;btn.onclick=()=>{$('p').value=Math.round(1e4*a/b);stairs(a/b,2,btn.textContent)};$('marks').append(btn)
 }
 src.cases.forEach((u,j)=>{
   $('edge').add(new Option(u.key));let e=document.createElement('button');e.textContent=u.key;
   e.onclick=()=>{word^=1<<j;count++;operate()};$('calls').append(e)
 });
 wr('status',n+' cases at the exact crossing · '+src.A+' + '+(src.slots.length-src.A)+' paid dimensions. The edge labels are commands. Change the case count above to switch devices.');
 $('edge').selectedIndex=4;contact(0);clearWord();
}
$('n14').onclick=()=>loadN(14);$('n16').onclick=()=>loadN(16);loadN(14);
function shapes(){
 const k=+$('ks').value,r=+$('degree').value;
 for(let j of [1,2]){
  const n=(r-1)*k+j;
  const a=j===1?Array.from({length:k},(_,i)=>[46+408*i/(k-1),139]):[[250,102],[151,102],[52,102],[349,102],[448,102],[250,191],[250,274]].slice(0,k);
  const par=j===1?Array.from({length:k-1},(_,i)=>i):[0,1,0,3,0,5].slice(0,k-1);
  let g='',neigh=a.map(()=>[]);
  par.forEach((p,i)=>{g+=line(...a[p],...a[i+1],S,3);neigh[p].push(i+1);neigh[i+1].push(p)});
  a.forEach(([x,y],i)=>{
    const num=r+Number(!i&&j==2)-neigh[i].length;
    const angles=neigh[i].map(h=>Math.atan2(a[h][1]-y,a[h][0]-x));
    const cand=Array.from({length:48},(_,j)=>j*Math.PI/24);
    for(let h=0;h<num;h++){
      const dist=t=>Math.min(...angles.map(z=>1-Math.cos(z-t)));
      const t=cand.reduce((x,z)=>dist(x)>=dist(z)?x:z);
      angles.push(t);
      let u=x+32*Math.cos(t),v=y+32*Math.sin(t);
      g+=line(x,y,u,v,S,1.6)+pt(u,v,G,5);
    }
    g+=pt(x,y,j==2&&!i?R:I,17)+txt(x,y+5,String.fromCharCode(i+65),W,14,650)
  });
  const name=j===1?'Path on '+k+' hubs':'Arms '+({5:'2 + 2',6:'2 + 2 + 1',7:'2 + 2 + 2'}[k]);
  g+=txt(250,22,name,j==2?R:G,17,650);
  draw(j===1?'plain':'branch',320,g);
  wr(j===1?'one':'two',n+' cases · '+(2*n-k)+' dimensions · test order '+(3*k-2))
 }
}
$('ks').onchange=$('degree').onchange=shapes;shapes();
for(const r of [3,6,16,64,256,1024,4096,65536,1048576,16777216])$('degree2').add(new Option(r));
$('degree2').value='65536';
function law(){
 const j=+$('res').value,r=+$('degree2').value,p=+$('ratio').value,u=2**p,k=u*j,A=2/Math.PI;
 wr('resv',j);wr('rat',u.toLocaleString('en-US'));
 const X=x=>65+25*x,T=v=>34-7*Math.log2(v);
 let g='';
 for(let i=0;i<=32;i+=8)g+=line(65,34+7*i,465,34+7*i)+txt(55,39+7*i,i?'2⁻'+String(i).split('').map(d=>'⁰¹²³⁴⁵⁶⁷⁸⁹'[d]).join(''):'1',S,14,500,'end');
 for(let i=0;i<=16;i+=4)g+=txt(X(i),282,2**i,S,14);
 g+=txt(65,17,'1/r',G,15,680,'start')+txt(145,17,'(j/k)²',B,15,680,'start')+txt(465,17,'k/j →',S,14,600,'end');
 g+=line(65,T(1/r),465,T(1/r),G,3)+line(65,34,465,258,B,3)+line(X(p),29,X(p),262,R,1.8,'5 4')+pt(X(p),T(1/r),G,6)+pt(X(p),T(1/u/u),B,6);
 draw('scales',300,g);
 wr('terms','k = '+k.toLocaleString('en-US')+' · n = '+((r-1)*k+j).toLocaleString('en-US')+'. '+(u*u===r?'The two scales coincide.':u*u<r?'The residue term is larger.':'The degree term is larger.'));
 const M=Math.max(4,2*Math.ceil(u/2)),b=2/M/Math.sin(Math.PI/M),lower=Math.max(A+1/(4000*r),b-8/(r-1)),upper=Math.min(1,A+24/r+500*Math.PI*Math.PI/u/u);
 wr('range','Bound on V at these inputs, rounded outward · '+(Math.floor(lower*1e10)/1e10).toFixed(10)+' to '+(Math.ceil(upper*1e10)/1e10).toFixed(10)+'.');
}
function cycles(){
 let g='',X=m=>58+67*(Math.log2(m)-2),Y=y=>42+190*(.71-y)/.13;
 const z=data.cycles.filter(u=>u.r===65);
 for(let y of [.58,.61,.64,.67,.70])g+=line(58,Y(y),460,Y(y))+txt(48,Y(y)+5,y.toFixed(2),S,14,450,'end');
 for(let i=2;i<=8;i++)g+=txt(X(2**i),260,2**i,S,14);
 g+=txt(58,21,'Cycle overlap',G,15,660,'start')+txt(460,21,'Weighted path',B,15,660,'end')+line(58,Y(2/Math.PI),460,Y(2/Math.PI),I,1.7,'5 4')+txt(96,Y(2/Math.PI)+17,'2/π',I,14,650);
 for(const [id,c] of [['bank',G],['weighted',B]]){
   const pts=z.map(r=>[X(r.M),Y(r[id])]);g+=curve(pts,c,2);
   for(let i=0;i<pts.length;i++)if(i<8||[32,64,128,256].includes(z[i].M))g+=pt(...pts[i],c,4.3);
 }
 draw('polar',306,g+txt(250,294,'Even cycle size M · logarithmic scale',S,14))
}
$('res').oninput=$('ratio').oninput=$('degree2').onchange=law;law();cycles();
