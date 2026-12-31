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
const n=id=>Number($(id).value),frac=f=>{let [a,b=1]=f.split('/').map(Number);return a/b},pc=v=>(v*100).toFixed(4)+'%',fmt=v=>v.toLocaleString('en-US');
const F=data.fold,C=data.clock,canon=F.canonical;
function grid(r,q,t){
 let a=Array.from({length:6},()=>Array(6).fill(0)),p=0;
 for(let i=0;i<6;i++)for(let j=i;j<6;j++)a[i][j]=data.mass[r][p++];
 a[5][5]+=q-21;let taps=[];
 for(let k=1;k<=t;k++){
   let b=a.map(row=>row.map(()=>0));
   for(let i=0;i<6;i++)for(let j=i;j<6;j++)for(let [u,v] of [[i+1,j],[i-1,j],[i,j+1],[i,j-1]]){
    if(u<0||v<0||u>5||v>5){u=i;v=j}
    b[Math.min(u,v)][Math.max(u,v)]+=a[i][j]
   }
   a=b;
   for(let c=0;c<3;c++)taps.push(a.reduce((s,row)=>s+row.slice(0,c+1).reduce((x,y)=>x+y,0),0)*4**(4-k))
 }
 return {a,taps}
}
function board(a,x,y,w,ht,scale=1,sz=16){
 let g='',max=Math.max(...a.flat())*scale;
 for(let i=0;i<6;i++)for(let j=i;j<6;j++){
   let v=a[i][j]*scale,c=v/max;
   g+=rect(x+j*w,y+i*ht,w-2,ht-2,c>.62?G:c>.35?'#88c8ba':c>0?'#d0eae4':P,3)+txt(x+(j+.5)*w,y+(i+.5)*ht+4,v,c>.62?W:I,sz,580)
 }
 return g
}
const maps=data.carrier.map(g=>new Map(g.map(([c,v,d])=>[c+','+v,d]))),last=new Map();
function runCode(o){
 let j=0,c=0,res=[[0,'Start']];
 for(let i=1;i<=14;i++){
  if(data.service.paid[i]===j){res.push([c,'Fold']);continue}
  let k=canon[j],a=o[k],v=a-F.base[k],key=c+','+v;
  c=(j===9?last:maps[j]).get(key);
  if(c===undefined)throw Error('illegal word');
  res.push([c,'Read '+a]);j++
 }
 return res
}
for(let r=0;r<25532;r++){
 let o=grid(r,21,4).taps,c=0;
 for(let j=0;j<9;j++)c=maps[j].get(c+','+(o[canon[j]]-F.base[canon[j]]));
 last.set(c+','+(o[10]-F.base[10]),r)
}
if(last.size!==25532)throw Error('terminal collision');
const A=data.interfaces,inks=[G,B,R,'#8c57b4'],mid=(x,y,r,a)=>[x+r*Math.cos(a),y+r*Math.sin(a)];
function clock(){
 let t=n('age'),j=Math.floor(t/6),k=n('cell')-1;
 let x=i=>89+61*i,y=s=>161-93000*(s-9/11);
 let g='';
 for(let s of [.8185,.819,.8195])g+=line(75,y(s),490,y(s))+txt(70,y(s)+4,(100*s).toFixed(2)+'%',S,15,450,'end');
 g+=line(75,161,490,161,R,2,'5 3')+txt(70,165,'9/11',R,14,640,'end');
 C.success.forEach((s,i)=>{let v=y(frac(s));g+=rect(x(i)-12,v,24,161-v,j===i?G:B,3)+txt(x(i),183,i)});
 C.slopes.forEach((u,i)=>{
  let X=99+150*i,a=-2*Math.atan(u/10000)*j,b=mid(X,237,34,a);
  g+=pt(X,237,W,35,L)+line(X-34,237,X+34,237)+line(X,202,X,272)+line(X,237,...b,inks[i],3)+pt(...b,inks[i],6)+txt(X,298,'Rank '+C.sizes[i],inks[i],16,640)
 });
 draw('scores',310,g);wr('ag',t);wr('cv',k+1);
 wr('atage','Phase '+t%6+' · '+(j?'complete':'unfinished')+'. Joint success '+pc(frac(C.success[j]))+'. Wrong site or off label '+pc(frac(C.siteLoss))+'.');
 let H=txt(10,22,'Zero',I,15,640,'start')+line(54,18,494,18,I,2);
 let a0=0;
 data.residuals.forEach(([a,b,c],i)=>c.forEach(f=>{let y=24+42*(5+Math.log10(-frac(f))); H+=rect(54+5.48*a0++,19,4.4,y,i===k?R:G,1)}));
 for(let i=0;i<4;i++)H+=txt(47,48+42*i,'−1e'+(i-5),S,13,450,'end');
 H+=txt(10,226,'Candidate minimum by dimension',S,16,600,'start')+line(25,257,475,257,L,3);
 for(let i=0;i<=8;i++){let c=i===0?R:i===8?G:B;H+=pt(25+56*i,257,c,7)+txt(25+56*i,287,1044+i*6,c,15,600)}
 draw('dual',310,H);let [a,b,f]=data.residuals[k];wr('witness','Trace from '+a+' to '+b+'. Largest control '+Math.max(...f.map(frac)).toExponential(5)+'. Red excludes 1,044. Green attains 1,092. Blue candidates are open.');
}
function walk(){
 let r=Math.min(25531,Math.max(0,Math.floor(n('rid')))),q=n('q'),s=n('slot'),j=[1,5,8,12].filter(i=>s>=i).length,loss=s&&$('lose').checked;
 let {a}=grid(r,q,j),o=grid(r,q,4).taps,route=runCode(o),z=route[s][1],c=data.service.paid[s];
 let g=board(a,38,8,74,38,1,16)+txt(48,130,'Tick '+j,S,17,600,'start')+txt(48,160,'÷ '+fmt(q*4**j),G,20,650,'start');
 canon.forEach((k,i)=>{let color=i<c?(i===c-1&&z!='Fold'?(loss?R:G):B):P;g+=rect(6+49*i,252,46,35,color,4)+txt(29+49*i,275,o[k],i<c?W:S,14,600)});
 draw('mass',298,g);wr('capture','The ten captures are shown at scale 256Q. Grey values lie ahead. This panel shows the intended walk, including the current step.');wr('sv',s);
 let {lower,widths}=data.transport,x=i=>53+30*i,y=v=>187-37*Math.log10(v);
 let h=rect(x(s)-12,6,24,204,P,4);
 for(let i=0;i<=4;i++){let v=10**i;h+=line(46,y(v),486,y(v))+txt(42,y(v)+5,fmt(v),S,13,460,'end')}
 for(let [w,col] of [[widths,G],[lower,R]]){h+=curve(w.map((v,i)=>[x(i),y(v)]),col,2); w.forEach((v,i)=>{h+=pt(x(i),y(v),col,col===G?6:3)})}
 widths.forEach((v,i)=>{h+=txt(x(i),209,i,s===i?I:S,14,s===i?720:430)});
 h+=txt(10,234,'Green  •  device',G,15,660,'start')+txt(490,234,'Red  •  single suffix',R,15,660,'end');
 for(let i=0;i<5;i++){let v=i+27556;h+=rect(6+98*i,250,94,39,i===4?G:i<2?'#e0e6fc':Y)+txt(53+98*i,275,fmt(v),i===4?W:I,16,620)}
 draw('widths',298,h);$('lose').disabled=s===0;
 wr('step',loss?'Loss at slot '+s+' holds point '+route[s-1][0]+' on layer '+(s-1)+'. Even arbitrary later packets reach at most layer 13. Reject.':z+' · point '+fmt(route[s][0])+' of '+fmt(widths[s])+' (zero-based). Suffix bound '+fmt(lower[s])+'. '+(s===14?'Accept table '+fmt(r)+'.':'Clean prefix.'));
 $('step').classList.toggle('hot',!!loss);
 wr('exclusion','At slot 10 a 55-clique beats the suffix bound of 52. Only two of 45 early width patterns survive through three excess dimensions. Both fail classically. Blue prices remain open only for quantum devices. Gold prices remain open in both models.');
 return route
}
let sidx=0;
$('swap').onclick=()=>{$('rid').value=[4731,2780,5052,162,223,2549][sidx++%6];walk()};
function graphs(){
 let q=n('load'),i=n('vertex'),d=Math.ceil(5*q/2),g='',G0=A.graph;
 let p=Array.from({length:5},(_,v)=>mid(250,140,108,-Math.PI/2+v*2*Math.PI/5));
 p.forEach((z,v)=>g+=line(...z,...p[(v+1)%5],L,4));
 let sets=G0.cycle.map((pair,v)=>{let s=[]; for(let k=0;k*2+2<=q;k++)s.push(...pair.map(b=>5*k+b));if(q%2)s.push(d-3+[0,1,0,1,2][v]);return s});
 p.forEach(([x,y],v)=>{
   g+=rect(x-56,y-27,112,54,I,7)+txt(x,y-5,'V'+v,W,15,660);
   let w=Math.min(18,98/q);
   sets[v].forEach((b,i)=>{g+=rect(x+w*(i-q/2),y+4,w-1,15,['#80d5c2',Y,'#a7c8ff','#f9b1ad','#d0b4ff'][b%5],2);if(q<=4)g+=txt(x+w*(i+.5-q/2),y+16,b,I,13,650)})
 });
 g+=txt(250,135,'Middle cost',S,15,500)+txt(250,166,d,G,27,700)+txt(250,286,'Labels 0–'+(d-1)+'   ·   one tile per payload unit',S,15);
 draw('cycle',302,g);wr('lv',q);wr('vv',i);
 wr('loadprice',q+' blank + '+d+' intermediate + '+10*q+' final = '+(11*q+d)+' states in both models. Independent copies use '+14*q+'.'+(q>4?' Tile hues repeat every five labels.':''));
 let ps=G0.rays.map((v,k)=>k<3?mid(250,151,48,k*2*Math.PI/3-.45):mid(250,151,132,(k-3)*Math.PI/5));
 let h='',near=[];
 for(let [a,b] of G0.edges){let f=i===a||i===b;if(f)near.push(i===a?b:a);else h+=line(...ps[a],...ps[b],L,1.6)}
 for(let v of near)h+=line(...ps[i],...ps[v],I,3);
 ps.forEach(([x,y],k)=>{if(i===k)h+=pt(x,y,Y,21);h+=pt(x,y,inks[G0.colors[k]],15)+txt(x,y+5,k,W,14,640)});
 draw('rays',302,h);
 wr('point','Ray '+i+' = ('+G0.rays[i].join(', ')+'). Perpendicular to '+near.join(', ')+'. Four colors give 53 points. Three coordinates give 52 quantum dimensions.');
}
let mask=5,u=1;
function face(){
 let k=mask-1+14*u,w=A.aperture[k],s=n('call'),r=A.device.paths[k],seq=w.bits.concat(u),f='';
 wr('frame',u?'Complement triples':'Unit actors');wr('av',s);
 for(let i=0;i<4;i++){
  let active=mask>>i&1,x=73+117*i;
  $('a'+i).setAttribute('aria-pressed',active?'true':'false');$('a'+i).disabled=[0,15].includes(mask^(1<<i));
  f+=pt(x,36,I,25)+txt(x,42,16<<i,W,16,600);
  for(let j=0;j<4;j++)if(u!==Number(i===j))f+=line(x,62,73+117*j,142,mask>>j&1?G:L,mask>>j&1?2.8:1.5);
  f+=pt(x,167,active?G:P,25)+txt(x,172,(1<<i)^(15*u),active?W:S,18,640)+txt(x,219,w.hits[i]+' hits',active?G:S,16,640)
 }
 seq.forEach((v,i)=>{f+=rect(12+96*i,244,91,41,i<s?i===4?B:G:P)+txt(57+96*i,270,(i<4?'d'+i:'u')+' = '+v,i<s?W:S,17,620)});
 draw('face',300,f);
 wr('use','Pin numbers above, actor masks below. The first four replies select launch '+16*w.check[0]+' and comparison '+16*w.check[1]+'. Counts include this fifth launch. Grey replies are still hidden.');
 let path='',dots='',x=j=>29+j*88,lev=[1,2,4,7,14,28],off=0,ys=[];
 lev.forEach((d,j)=>{
  let y=a=>151+(a-(d-1)/2)*Math.min(25,238/d);
  ys.push(y(r[j]-off));for(let i=0;i<d;i++)dots+=pt(x(j),y(i),j<=s&&off+i===r[j]?G:'#c5d5df',j<=s&&off+i===r[j]?6:4.2);
  dots+=txt(x(j),20,d,I,16,680)+txt(x(j),297,j<=s?'#'+r[j]:'·',G,16,680);off+=d
 });
 for(let j=0;j<s;j++)path+=line(x(j),ys[j],x(j+1),ys[j+1],seq[j]?B:G,3);
 draw('apath',310,path+dots);wr('end','Layer sizes above. Global state numbers below. '+(s===5?'Accept frame '+(u?'U':'E')+', mask '+mask+'.':'No verdict yet. Point '+r[s]+' is live.'));
}
$('frame').onclick=()=>{u^=1;face()};for(let i=0;i<4;i++)$('a'+i).onclick=()=>{mask^=1<<i;face()};
function channel(){
 let p=n('src'),q=n('dst'),o=n('over'),a=p>=q?p:12-p,v=Math.abs(p-q),ok=!v||o*a<=12*(a-v),c=v?1-v/a:1;
 for(let [id,val] of [['pv',p],['qv',q],['ov',o]])wr(id,val+'/12');
 let s='';
 for(let [j,r] of [p,q].entries()){
   let y=15+j*49;s+=txt(12,y+23,j?'Target':'Source',S,15,600,'start')+rect(92,y,384,33,B,0)+rect(92,y,r*32,33,G,0);
   if(r)s+=txt(92+r*16,y+23,'+',W,22,650);if(r<12)s+=txt(284+r*16,y+23,'−',W,22,650)
 }
 s+=txt(10,141,'Allowed overlap for exact transfer',S,16,600,'start')+rect(12,158,476,16,'#f7dbcd',0)+rect(12,158,476*c,16,G,0)+pt(12+476*o/12,166,I,9)+txt(12,201,0,S,15)+txt(484,201,1,S,15);
 draw('sectors',212,s);
 $('bound').classList.toggle('hot',!ok);wr('bound','Without a program, error = '+(v/36).toFixed(5)+' at unit radius. Program overlap must be at most '+c.toFixed(5)+'. '+(ok?'Exact transfer possible.':'Exact transfer impossible.'));
 let j=n('dim'),[d,f,z]=data.program.exterior[j],h='';
 wr('dv',d);
 data.program.exterior.forEach(([b,x],i)=>{
   let X=78+i*89,y=r=>224-188*r;
   if(i===j)h+=rect(X-10,8,78,249,P);
   h+=rect(X,y(Math.min(1,b/4)),26,224-y(Math.min(1,b/4)),G,2)+rect(X+29,y(frac(x)),26,224-y(frac(x)),B,2)+txt(X+28,248,b,i===j?I:S,16,650);
 });
 for(let a of [0,.25,.5,.75,1])h+=txt(64,229-a*188,100*a+'%',S,14,480,'end')+line(68,224-a*188,490,224-a*188,L,1,'4 3');
 h+=txt(125,285,'Name success',G,16,660)+txt(341,285,'Entanglement fidelity',B,16,660);
 draw('exterior',302,h);wr('fe','Register '+d+'. Name success '+100*Math.min(1,d/4)+'%. Coherent fidelity '+f+'. '+(z===null?'Half diamond error at least '+(1-frac(f)).toFixed(5)+'.':'Optimal half diamond error '+z+'.'));
 return ok
}
for(let [keys,fn] of [['age cell',clock],['rid q slot lose',walk],['vertex load',graphs],['call',face],['src dst over dim',channel]]){
 for(let id of keys.split(' '))$(id).addEventListener('input',fn);fn()
}
function price(){
 let a=n('names'),q=n('payload'),fast=$('fast').checked,sel=n('case'),t=fast?data.joint.early:data.joint;
 let rows=t.words.filter(w=>w.seq.slice(0,2)==='0'+w.tag).sort((u,v)=>Number(u.seq.slice(2))-Number(v.seq.slice(2))),w=rows[sel];
 let d=q*(1+a*56),s=q*Math.floor(a/2);
 wr('total',fmt(d-s));wr('sharp',fmt(d));wr('saved',fmt(s));wr('bv',q);wr('casev',sel);
 let h='',X=[36,138,252,371,474];
 let points=[[155],[90,220],[48,116,195,263],[28,70,112,154,196,238,280],[17,38,59,80,101,122,143,164,185,206,227,248,269,290]];
 // order by parent, with the two small children moved to the common centre
 let ed=[[[0,0],[0,1]],[[0,0],[0,1],[1,2],[1,3]],[[0,3],[0,0],[1,1],[1,2],[2,4],[2,3],[3,5],[3,6]],Array.from({length:14},(_,i)=>[i>>1,i])];
 let chosen=[0,w.tag,2*w.tag,3,6+Number(w.seq[2])];
 ed.forEach((list,j)=>list.forEach(([a,b],i)=>{
  let hot=chosen[j]===a&&chosen[j+1]===b;
  h+=line(X[j],points[j][a],X[j+1],points[j+1][b],hot?(i%2?B:G):L,hot?4:1.8)
 }));
 points.forEach((ls,j)=>ls.forEach((y,i)=>{
  let hot=chosen[j]===i;
  h+=pt(X[j],y,hot?(j===3?R:I):P,j<3?15:j===3?12:7,hot?W:L);
  if(j===1)h+=txt(X[j],y+5,i,hot?W:I,15,650)
 }));
 h+=rect(295,81,33,21,W,2)+txt(311,97,'00',G,15,680)+rect(295,174,33,21,W,2)+txt(311,190,'01',B,15,680);
 X.forEach((x,i)=>h+=txt(x,320,['Start','Tag','1','2','3'][i],S,15,640));
 draw('join',335,h);wr('where','Red point · incoming replies 0 and 1. The two paths use different gates. At reply two the name is recoverable with success ½ in the worst case and 13/14 under uniform hidden cases and names for this pair.');
 let g='',xs=[40,125,210,320,439];
 ['Name','Frame','Mask','Prefix','Suffix'].forEach((v,i)=>g+=txt(xs[i],23,v,S,16,650));
 rows.forEach((u,j)=>{
   let y=33+37*j;if(j===sel)g+=rect(2,y,496,34,I);
   [u.tag,u.frame?'U':'E',u.mask,u.seq.slice(0,2),u.seq.slice(2)].forEach((v,i)=>g+=txt(xs[i],y+23,v,j===sel?W:i===0||i===4?(u.tag?B:G):I,18,i===4?720:540))
 });
 draw('suffix',335,g);wr('route','Selected probes '+w.prog.map(t=>'('+t.join(', ')+')').join(' → ')+'. '+(fast?'First suffix bit gives the name.':'XOR the first two suffix bits to recover the name.'));
 return [d-s,d]
}
for(let id of ['names','payload','case','fast'])$(id).addEventListener('input',price);
price();
