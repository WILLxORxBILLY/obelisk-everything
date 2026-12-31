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
let n=11,key,cert,src,p0,word,count;
const choose=(id,on)=>$(id).setAttribute('aria-pressed',!!on),decimal=x=>'0.'+x;
function stairs(p,mode=2,label=''){
 const m=2*n-5,saved=mode!==2?5-(mode>0):p<=.5?2*n-12:p<=p0?5:p<=2/3?4:p<=.75?3:p<=5/6?2:p<=1-1/n?1:0;
 const d=2*n-saved;
 wr('pv',mode==0?(n==11?'p₁₁':'p₁₂'):mode<0?'Below':mode===1?'Above':label||p.toFixed(4));wr('error',(50*(1-Math.sqrt(p))).toFixed(6)+'% maximum error');wr('dim',d+' dimensions');wr('saving',saved+' saved');wr('class',2*n+' points');
 const X=x=>46+846*(x-.5),Z=y=>y==12?235:177-29*(y-m);
 let g=txt(6,18,'Dimension',S,14,610,'start');
 for(let j of [12,m,m+1,m+2,m+3,m+4,m+5])g+=line(46,Z(j),469,Z(j))+txt(23,Z(j)+5,j,S,15);
 for(let j=0;j<=5;j++)g+=txt(X(.5+j/10),261,(.5+j/10).toFixed(1),S);
 g+=line(X(p),23,X(p),238,B,1.7,'4 4')+pt(46,Z(12));
 const ends=[.5,p0,2/3,.75,5/6,1-1/n,1];
 for(let i=0;i<6;i++){
    let x=X(ends[i]),z=X(ends[i+1]),y=Z(m+i);
    g+=line(x,y,z,y,G,3)+pt(x,y,W,4,G)+pt(z,y)
 }
 draw('steps',290,g+pt(X(p),Z(d),R,7)+txt(250,285,'Squared bias',S,14)+txt(X(p0),202,'p'+(n===11?'₁₁':'₁₂'),R,15,700));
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
 const labels=['A','B','C','D','E'],coords=labels.map((l,j)=>[46+102*j,128]);
 let up=Array(5).fill(true);
 for(let [i,j] of src.edges.slice(4)){
    coords[j]=[coords[i][0],up[i]?42:214];up[i]=false
 }
 let g='';
 for(let [i,[v,w]] of src.edges.entries())g+=line(...coords[v],...coords[w],i===caseId?'#e8a338':L,i===caseId?7:3);
 coords.forEach(([x,y],i)=>{
    const s=src.slots.indexOf(i),neg=parity(word&src.masks[s]);
    if(e.includes(i))g+=pt(x,y,Y,i<5?31:27);
    g+=pt(x,y,neg?R:G,i<5?25:21)+txt(x,y+5,(i<5?labels[i]:uKey(i))+(neg?'−':'+'),W,14,650)
 });
 draw('chain',278,g+txt(250,267,'Command phases · gold rings mark the loaded case',S,14));
 let m='',cx=62,cy=40,pitch=n===11?47:42;
 let exp=0;
 function name(i){const j=src.slots[i];return j<5?labels[j]+'·'+(1+i-src.slots.indexOf(j)):uKey(j)}
 src.K.forEach((row,i)=>{
    const y=cy+i*pitch;
    m+=txt(27,y+5,name(i),S,13,580)
    row.forEach((v,j)=>{
        const x=cx+j*pitch;
        const z=src.A+j;
        if(!i)m+=txt(x,13,name(z),S,13,580);
        if(e.includes(src.slots[i])&&e.includes(src.slots[z]))m+=rect(x-pitch/2,y-pitch/2,pitch,pitch,'#e7a226');
        m+=rect(x-pitch/2+2,y-pitch/2+2,pitch-4,pitch-4,Math.abs(v)<1e-9?P:v>0?G:R,4);
        m+=txt(x,y+4,Math.abs(v)<1e-9?'0':v.toFixed(2),Math.abs(v)<1e-9?S:W,12,590);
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
 n=i;key=n==11?'eleven':'twelve';cert=data[key+'-bounds'];src=data[key+'-matrix'];p0=Number(decimal(cert.p[0]));
 choose('n11',n==11);choose('n12',n==12);
 for(let id of ['calls','edge','marks'])$(id).replaceChildren();
 for(let [j,[a,b]] of [[1,2],[2,3],[3,4],[5,6],[n-1,n],[1,1]].entries()){
    const btn=document.createElement('button');btn.id='mark'+j;btn.textContent=b===1?'1':a+'/'+b;btn.onclick=()=>{$('p').value=Math.round(1e4*a/b);stairs(a/b,2,btn.textContent)};$('marks').append(btn)
 }
 src.cases.forEach((u,j)=>{
   $('edge').add(new Option(u.key));let e=document.createElement('button');e.textContent=u.key;
   e.onclick=()=>{word^=1<<j;count++;operate()};$('calls').append(e)
 });
 wr('status',n+' cases at the exact crossing · '+src.A+' + '+(src.slots.length-src.A)+' paid dimensions. The edge labels are commands. Change the case count above to switch devices.');
 $('edge').selectedIndex=1;contact(0);clearWord();
}
$('n11').onclick=()=>loadN(11);$('n12').onclick=()=>loadN(12);loadN(11);
const samples=data.wave;
for(let q of samples){$('r').add(new Option(q.r));$('rr').add(new Option(q.r))}
function shape(){
 const k=+$('k').value,r=+$('r').value,n=k*(r-1)+1;
 wr('kv',k);
 let t=txt(10,23,'Hubs in one path',S,15,600,'start')+line(28,69,472,69,G,3);
 for(let i=0;i<k;i++)t+=pt(28+444*i/(k-1),69,i%2?I:G,Math.min(15,195/k))
 const values=[['Minimum cases',n],['Test slots',3*k-2],['Charged dimensions',2*n-k]]
 values.forEach(([label,val],i)=>{
    let y=117+i*50;
    t+=txt(10,y,label,S,15,560,'start')+txt(480,y,val.toLocaleString('en-US'),I,17,630,'end')+rect(10,y+10,470,9,P)+rect(10,y+10,Math.max(1,470*val/(2*n)),9,i===1?B:G)
 });
 draw('shape',255,t);
 wr('charge','At the optimal k-saving contact, '+n.toLocaleString('en-US')+' cases require '+(2*n-k).toLocaleString('en-US')+' dimensions. The path test has order '+(3*k-2)+'.');
}
function branch(){
 const m=$('fork').selectedIndex,d=+$('distance').value;
 $('dis').style.visibility=m==1?'visible':'hidden';wr('dist',d);
 const points=[],edges=[];
 function add(x,y,i){if(i>=0)edges.push([i,points.length]);points.push([x,y]);return points.length-1}
 if(m===1){
   for(let j=0;j<=d;j++)add(78+344*j/d,112,j-1);
   for(let j of [0,d])for(let y of [38,186])add(j?444:56,y,j);
 }else{
   const arms=[[11,1,1],[],[3,3,1],[6,1,1],[3,1,1]][m],u=arms[0]==3&&arms[1]==3;
   const x=u?233:84;
   add(x,111,-1);
   arms.forEach((a,i)=>{
     let j=0;
     for(let h=1;h<=a;h++){
       const a1=[[475,111],[30,31],[30,191]][i],a2=[[460,53],[30,53],[233,192]][i];
       const [X,y]=u?a2:a1;
       j=add(x+(X-x)*h/a,111+(y-111)*h/a,j)
     }
   });
 }
 let t='';
 edges.forEach(([a,b])=>t+=line(...points[a],...points[b],L,4));
 points.forEach(([x,y],j)=>{
     const mark=edges.filter(e=>e.includes(j)).length===3;
     t+=pt(x,y,mark?R:I,mark?15:11);
 });
 draw('branch',253,t+txt(250,240,points.length+' hubs · red marks a branching vertex',S,15,560));
 wr('reason',['Arms 11, 1, 1 fail at the path construction’s guaranteed bias for every r ≥ 4.','Two branches at distance '+d+' fail at the guaranteed bias for every r ≥ 4.','Arms 3, 3, 1 fail at the guaranteed bias for every r ≥ 4.','Arms 6, 1, 1 fail at v = 0.652 for r ≥ 4. A path of fifteen hubs passes.','At r = 3, arms 3, 1, 1 fail at v = 0.6562. A seven-hub path exceeds v = 2/3.'][m]);
}
$('k').oninput=$('r').onchange=shape;$('fork').onchange=$('distance').oninput=branch;shape();branch();
function wave(){
 const j=$('rr').selectedIndex,v=samples[j];
 const X=r=>74+393*Math.log(r/3)/Math.log(1000/3),U=x=>254-(x-.635)*9600;
 let s=txt(12,19,'Guaranteed offset v',S,15,580,'start');
 for(let u of [.636,.64,.644,.648,.652,.656])s+=txt(38,U(u)+4,u.toFixed(3),S,14)+line(74,U(u),467,U(u));
 for(let r of [3,5,10,32,100,1000])s+=txt(X(r),274,r,S,14);
 s+=curve(samples.map(d=>[X(d.r),U(d.v)]),G);
 samples.forEach((d,k)=>s+=pt(X(d.r),U(d.v),k===j?R:G,k===j?7:4.5));
 draw('curve',310,s+txt(250,303,'Degree r · logarithmic scale',S,15));
 wr('selectwave','r = '+v.r+' · v = '+v.v.toFixed(8)+' · p = '+v.p.toFixed(8));
 s=txt(12,23,'Each row uses its own local scale',S,15,600,'start');
 let gaps=[];
 for(const [i,[a,b,name]] of [[v.p,v.actual,'Internal link'],[v.demand,v.bank,'Private bank']].entries()){
    let y=54+i*132;gaps.push(b-a);
    s+=txt(12,y,name,I,16,640,'start')+line(40,y+56,455,y+56,L,2)+line(118,y+38,118,y+72,R,2)+line(118,y+56,390,y+56,G,5)+pt(390,y+56,G,6)+txt(118,y+30,a.toFixed(9),R,14,550)+txt(390,y+30,b.toFixed(9),G,14,600)+txt(118,y+91,'Demand',S,14)+txt(390,y+91,'Attained',S,14);
 }
 draw('bars',310,s);
 wr('gap','Surpluses at r = '+v.r+' · Link '+gaps[0].toExponential(3)+' · Bank '+gaps[1].toExponential(3));
}
$('rr').onchange=wave;wave();
