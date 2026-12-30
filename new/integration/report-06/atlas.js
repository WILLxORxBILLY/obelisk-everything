;(()=>{
const {phase:p,controls:g,pairs:b}=D.six
const n=id=>+$(id).value, put=(id,s)=>$(id).textContent=s, fmt=v=>v.toLocaleString('en-US')
const bind=(ids,f)=>{for(const id of ids.split(' '))$(id).oninput=f;f()}
const L=Math.log2, tag=(x,y,t,c='em',a='middle',z=14)=>text(x,y,t,c,z,a)
const panel=(id,h,s,d)=>svg(id,520,h,s,d)
const colors=['#e2ebe9','#b9dcd1','#70baa7','#188577','#004e4f']
function chart(){
 const t=n('time6'); $('prec6').max=t
 const l=n('prec6'), rows=p.rows.filter(r=>r.t===t), u=rows[l-1]
 put('t6',t);put('l6',l)
 const x=j=>48+11.5*(j-1),y=t=>27+23*(40-t)/4
 let s=tag(48,16,'log₂ T','em','start',13)
 for(let k=8;k<=40;k+=4)s+=tag(39,y(k)+15,k,'','end',13)
 for(const r of p.rows){
   const j=L(r.L),a=x(j),d=y(r.t),h=Math.min(4,Math.ceil(L(r.cu/r.qu)))
   s+='<g data-cell="'+r.t+','+j+'" style="cursor:pointer"><title>log₂ T = '+r.t+' · log₂ L = '+j+' · '+(r.cu/r.qu).toFixed(2)+'×</title>'+rect(a,d,10.6,21,colors[h],1)+'</g>'
 }
 s+='<rect x="'+(x(l)-2)+'" y="'+(y(t)-2)+'" width="14" height="25" rx="3" stroke="'+rust+'" stroke-width="3" fill="none" pointer-events="none"/>'
 for(let k=4;k<=40;k+=4)s+=tag(x(k)+5,253,k,'','middle',12)
 s+=tag(277,275,'log₂ L')+tag(397,159,'Classical budget divided by','em')+tag(397,179,'best quantum budget','em')
 const labels=['1×','≤2×','≤4×','≤8×','>8×']
 colors.forEach((c,i)=>{s+=rect(247+i*51,193,48,25,c,3)+tag(271+i*51,210,labels[i],i>2?'white':'em','middle',12)})
 panel('heat6',291,s,'Certified bit budget ratios by log horizon and log precision')
 $('heat6').onclick=e=>{const a=e.target.closest('[data-cell]');if(a){const [k,j]=a.dataset.cell.split(','); $('time6').value=k;$('prec6').max=k;$('prec6').value=j;chart()}}
 put('choice6','T = '+fmt(2**t)+'   ·   ε = 2⁻ᴸ   ·   L = '+fmt(u.L)+'\nBank log K = '+fmt(u.K)+' bits   ·   tape cap = '+fmt(u.m-1)+' ones\nClassical / quantum budgets = '+(u.cu/u.qu).toFixed(3)+'×')
 const X=k=>46+446*(k-1)/(t-1), Y=v=>253-(L(v)*217/(t+2))
 s=tag(46,17,'log₂ of memory bits','em','start',13)
 for(let k=0;k<=t+1;k+=t<20?3:6)s+=line(46,Y(2**k),493,Y(2**k),'#dde6e3')+tag(37,Y(2**k)+4,k,'','end',12)
 for(let k=0;k<=t;k+=t/4){const r=k||1;s+=tag(X(r),273,r,'','middle',12)}
 s+=tag(269,295,'log₂ L')+line(X(l),32,X(l),253,ink,1,'3 3')
 for(const [key,c,w,d] of [['cu',rust,5,''],['cl',rust,4,'5 4'],['qu',green,2.3,''],['ql',green,2,'5 4']]){
  rows.forEach((r,i)=>{if(i)s+=line(X(i),Y(rows[i-1][key]),X(i+1),Y(r[key]),c,w,d)})
  s+=dot(X(l),Y(u[key]),w>3?6:3.5,c,'white')
 }
 panel('cost6',304,s,'Upper and lower certificates in bits, logarithmic axes')
 put('numbers6','Classical   '+fmt(u.cl)+'  to  '+fmt(u.cu)+' bits\nQuantum     '+fmt(u.ql)+'  to  '+fmt(u.qu)+' bits')
}
bind('time6 prec6',chart)
let s=''
for(let [i,name,key,c] of [[0,'Classical lower','cl',rust],[1,'Quantum upper','qu',green]]){
 const v=p.large[key],w=100*(L(+v)-60)/4,h=7+i*49
 s+=tag(5,h+14,name,'em','start')+tag(509,h+14,BigInt(v).toLocaleString('en-US')+' bits','','end',13)+rect(5,h+22,504,12,light)+rect(5,h+22,w,12,c)
}
s+=tag(6,111,'log₂ bits   /   axis starts at 60','','start',12)+tag(508,111,'Strict gap > 239×','hot','end',14)
panel('strict6',120,s,'Large horizon separation in whole bits')
bind('count6',()=>{
 let k=n('count6'),F=(7/8)**k
 put('k6',k)
 let s=tag(114,22,'Position qubits')+tag(369,22,'Collection overlap')
 const a=111,b=130,r=81,dx=Math.sqrt(15)/8,dz=7/8
 s+=dot(a,b,r,'#f1f7f4',gray)+line(a-r,b,a+r,b)+line(a,b-r,a,b+r)
 for(let j of [-1,1]){
   const x=a+j*dx*r,y=b-r*dz,c=j>0?green:rust
   s+=line(a,b,x,y,c,3)+dot(x,y,5,c)+tag(x+j*18,y-7,j>0?'L':'R',j>0?'cold':'hot')
 }
 s+=tag(111,236,'x = ±√15/8   ·   z = 7/8','','middle',13)
 const X=i=>246+i*15.7,Y=f=>213-f*165
 for(let v of [0,.5,1])s+=line(246,Y(v),497,Y(v),'#dce7e4')+tag(239,Y(v)+4,v,'','end',12)
 s+=line(246,Y(Math.SQRT1_2),497,Y(Math.SQRT1_2),rust,1.7,'4 3')+tag(492,Y(Math.SQRT1_2)-8,'target 1/√2','hot','end',13)
 for(let i=1;i<=16;i++){
   s+=line(X(i-1),Y((7/8)**(i-1)),X(i),Y((7/8)**i),green,2.5)
   if(i%4===0)s+=tag(X(i),234,i,'','middle',12)
 }
 s+=dot(X(k),Y(F),6,ink,'white')+tag(374,255,'gates','','middle',13)+tag(110,255,'Bloch x–z plane','','middle',13)
 panel('probe6',275,s,'Two coherent phase states and product fidelity amplitude')
 put('probeMsg6','Overlap = '+g.gram[k-1][1]+' ≈ '+F.toFixed(6)+'\n'+(k>=3?'Exact terminal conversion available':'Overlap too large for exact conversion'))
})
bind('level6',()=>{
 const k=n('level6'),f=g.family[k]
 put('lev6',k)
 let s=tag(22,20,'A survives through left contexts','em','start')
 for(let i=0;i<k-1;i++){
  let x=22+79*i
  if(i)s+=line(x-20,53,x+1,53,green,2.5)
  s+=rect(x,35,62,36,i===k-2?green:ink,6)+tag(x+31,58,'B'+(k-i),'white')
 }
 let X=x=>52+435*x/48,Y=x=>241-145*x/48
 for(let j of [0,12,24,36,48])s+=line(52,Y(j),487,Y(j),'#e3ebe7')+tag(43,Y(j)+4,j,'','end',12)+tag(X(j),260,j,'','middle',12)
 for(let i=2;i<=7;i++)s+=line(52,Y(0),487,Y(48*(1-1/i)),i===k?rust:gray,i===k?4:1.4)
 s+=tag(50,91,'log₂ Tᵅ','em','start',13)+tag(270,261,'','em')+tag(270,275,'log₂ T','','middle',12)+dot(487,Y(48*(1-1/k)),5,rust)
 panel('nest6',282,s,'Nested levels and the fixed-tolerance powers')
 put('nestMsg6',f.n+' vertices   ·   α = '+(k-1)+'/'+k+'   ·   '+(k-2)+' outer contexts\nShortest A word   '+f.a.join(' '))
})
bind('pair6 swap6',()=>{
 const edge=$('pair6').value==='edge',swap=$('swap6').checked,name=$('pair6').value+(swap?'Flip':''), d=b.cases[name]
 const x=i=>i%2?324:100,y=i=>i<2?56:190
 let s=''
 for(let [i,j] of [[0,1],[0,2],[1,3],[2,3]])s+=line(x(i),y(i),x(j),y(j),gray,1.6,'4 3')
 let u=edge?1:3
 s+=line(x(0),y(0),x(u),y(u),rust,4)
 for(let i=0;i<4;i++){
   const a=x(i),b=y(i),active=i===0||i===u
   s+=rect(a-46,b-31,92,62,active?ink:light,8)+tag(a,b+6,['++','+−','−+','−−'][i],active?'white':'em','middle',21)
   if(active)for(let j=0;j<2;j++){
     let q=(swap&&i===u)?1-j:j
     s+=dot(a+67,b-15+j*30,12,q?rust:green)+tag(a+67,b-11+j*30,q,'white','middle',12)
   }
 }
 s+=tag(260,258,'Colored labels are the bits to guess for origins 0 and 1.','','middle',13)
 panel('square6',273,s,'Commands and the prescribed orientation of each hidden origin')
 put('pairMsg6','Within-label output information ≈ '+(d.rows[0]/b.scale).toFixed(8)+' bits\nCommand information at output ≈ '+(d.output[0]/b.scale).toFixed(8)+' bits')
 s=''
 const X=x=>143+316* Math.log10(x)/5
 for(let j=0;j<=5;j++)s+=line(X(10**j),24,X(10**j),228,'#dde6e3')+tag(X(10**j),249,fmt(10**j),'','middle',12)
 ;['edge','edgeFlip','diagonal','diagonalFlip'].forEach((o,j)=>{
   const y=32+51*j,v=b.cases[o].ppm
   s+=tag(132,y+17,['Adjacent','Adjacent · flip','Opposite','Opposite · flip'][j],name===o?'hot':'em','end',13)+rect(143,y,X(v)-143,24,o===name?rust:green,4)+tag(X(v)+6,y+17,fmt(v),'em','start',13)
 })
 panel('ambiguity6',273,s,'Per-million minimum errors for each command pair and orientation')
 put('priceMsg6','Forced error > '+fmt(d.ppm)+' per million\nA perfect common test costs > '+(Math.floor(d.reuse[0]/100)/1e10).toFixed(10)+' bits')
})
bind('law6',()=>{
 const a=['√(T ln T / 2)','√T log₂ T / (2 log₂ log₂ T)','T³ᐟ⁴ / 2','T log₂ log₂ T / log₂ T','T h₂(0.1)']
 put('lead6','Leading probe cost ≈ '+a[$('law6').selectedIndex]+' bits\nAny L = o(T log T) permits sublinear quantum bits.')
})
bind('shellK6 shellN6',()=>{
 const rows=D.six.determinants.shells.filter(r=>r.K===n('shellK6')&&r.N===n('shellN6'))
 let s=''
 rows.forEach((r,j)=>{
   const [a,b='1']=r.rankLower.split('/'),z=BigInt(a)/BigInt(b)
   const bits=Math.max(0,z.toString(2).length-1),y=16+45*j
   s+=tag(6,y+18,'L = '+r.L,'em','start')+tag(81,y+18,'j = '+r.j,'','start')+rect(148,y,310,26,light)
   if(bits>0)s+=rect(148,y,310*bits/64,26,blue)
   s+=tag(481,y+18,bits,'em')
 })
 panel('shell6',149,s,'Certified extra log ranks for three tolerances')
})
})()
