'use strict'
const el=k=>document.getElementById(k),v=k=>Number(el(k).value),set=(k,s)=>el(k).textContent=s
const G='#087367',B='#3654bf',R='#b54420',I='#142942',S='#48617a',P='#e9f0f3',W='#fff',Y='#ffe0a5',L='#c4d2da'
const range=n=>Array.from({length:n},(_,i)=>i),fmt=n=>Number(n.toFixed(3)).toLocaleString('en-US')
const txt=(x,y,t,c=I,s=15,a='middle',w=550)=>'<text x="'+x+'" y="'+y+'" font-size="'+s+'" fill="'+c+'" text-anchor="'+a+'" font-weight="'+w+'">'+t+'</text>'
const box=(x,y,w,h,c,r=5)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'
const ln=(x,y,u,w,c=L,r=1,d='')=>'<line x1="'+x+'" x2="'+u+'" y1="'+y+'" y2="'+w+'" stroke="'+c+'" stroke-width="'+r+'" stroke-dasharray="'+d+'"/>'
const pt=(x,y,c=G,r=5)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'"/>'
const draw=(k,h,s)=>el(k).innerHTML='<svg role="img" aria-label="'+el(k).closest('article').querySelector('h3').textContent+'" viewBox="0 0 500 '+h+'">'+s+'</svg>'
const weight=x=>x.toString(2).split('1').length-1,dot=(x,y)=>weight(x&y)%2
const A=data.small.six,labels=range(32)
function decode(frame,errors){
 let index=0,offset=0,trace=[],budget=labels.map(()=>2)
 while(A.nodes[index].next){
  let node=A.nodes[index],m=node.mask,q=A.masks[m],clean=A.frames[frame].reduce((a,f)=>a^(dot(q[0],f)&dot(q[1],f)&dot(q[2],f)),0),
  raw=clean^Number(errors.includes(trace.length+1)),seen=raw^(weight(q[0]&q[1]&q[2])%2)
  budget=labels.map(j=>Math.max(-1,budget[j]-Number(dot(j,m)!==seen)))
  trace.push({q,clean,raw,m,budget})
  let next=node.next[seen^dot(m,offset)]
  index=next[0];offset^=next[1]
  if(trace.length>12)throw Error('deadline')
 }
 if(offset!==frame||budget.filter(j=>j>=0).length!==1||budget[offset]<0)throw Error('wrong terminal label')
 return trace
}
let errors=[2,5]
function tree(){
 let f=v('frame'),t=decode(f,errors);el('step').max=t.length
 let k=v('step'),a=t[k-1];set('stepN',k);set('frameN',f)
 el('positions').innerHTML=range(12).map(i=>'<button aria-label="Toggle error '+(i+1)+'" aria-pressed="'+errors.includes(i+1)+'" onclick="toggleAt('+(i+1)+')">'+(i+1)+'</button>').join('')
 let h='',g=''
 ;['Step','True bit','Delivered','Viable'].forEach((s,j)=>h+=txt(5,24+32*j,s,S,14,'start'))
 for(let i=0;i<12;i++){
  let x=105+33*i,u=t[i];if(i+1===k)h+=box(x-15,3,31,129,'#eff3fc')
  h+=txt(x,24,i+1,S,14)
  if(!u)continue
  ;[u.clean,u.raw,u.budget.filter(j=>j>=0).length].forEach((d,j)=>{
   let c=j===1&&u.raw!==u.clean?R:j===2?G:I
   if(j===1&&u.raw!==u.clean)h+=box(x-12,68,24,26,R)
   h+=txt(x,56+j*32,d,c===R?W:c,16,'middle',650)
  })
 }
 draw('query',138,h)
 set('querytxt','Step '+k+' asks C('+a.q.join(', ')+'). The true bit is '+a.clean+' and the delivered bit is '+a.raw+'. The tree finishes in '+t.length+' calls.')
 labels.forEach(i=>{
  let x=9+i%8*61,y=13+Math.floor(i/8)*62,b=a.budget[i],c=b<0?P:[Y,B,G][b]
  if(i===f)g+=box(x-4,y-4,60,60,I,25)+box(x-2,y-2,56,56,W,23)
  g+=box(x,y,52,52,c,i===f?22:7)+txt(x+26,y+33,i,b<0?'#7a8e9f':b===0?I:W,18)
 })
 ;['Eliminated','0 left','1 left','2 left'].forEach((s,j)=>{let x=12+j*125;g+=box(x,277,16,16,[P,Y,B,G][j])+txt(x+22,290,s,S,14,'start')})
 draw('alive',310,g);set('aliveNote',a.budget.filter(x=>x>=0).length+' of 32 frames '+(a.budget.filter(x=>x>=0).length===1?'remains':'remain')+' possible after step '+k+'. The final label is '+f+'.')
}
function toggleAt(i){errors=errors.includes(i)?errors.filter(j=>j!==i):errors.slice(-1).concat([i]);tree()}
function fixed(){
 let k=v('row'),C=data.fixed,j=C.words[k],g='',h='';set('rown',k)
 C.words.forEach((w,i)=>{
  let x=6+i%8*62,y=4+Math.floor(i/8)*68,d=weight(w^j);
  g+=box(x,y,53,60,d===0?I:d===5?R:d<=7?B:G)+txt(x+26,y+18,i,W,12)+txt(x+26,y+46,d||'·',W,23)
 })
 draw('dist',275,g);set('distnote','Row '+k+' has '+C.words.filter(w=>weight(w^j)===5).length+' nearest neighbours at distance five. Red cells mark those pairs. Small numbers identify the rows.')
 ;[['Odd',34],['After symmetry',212],['Demand',371],['Full',466]].forEach(([s,x])=>h+=txt(x,22,s,S,14))
 C.stages.forEach(([a,b,c,d],i)=>{
  let y=35+i*40;h+=txt(33,y+20,a)+box(70,y,227,28,P)+box(70,y,227*b/400078,28,'#b7c9fa')+txt(288,y+20,fmt(b),I,15,'end')+txt(380,y+20,c,B)+txt(465,y+20,d,R)
 });draw('exclude',360,h)
}
function listed(k,rows,scale=1){
 let mx=Math.max(...rows.map(x=>x[1]))*scale,h=''
 rows.forEach(([s,q,c],i)=>{let y=i*72+26;h+=txt(8,y,s,I,16,'start')+txt(489,y,fmt(q),c,17,'end',700)+box(8,y+12,480,19,P)+box(8,y+12,480*q/mx,19,c)})
 draw(k,rows.length*72,h)
}
function prices(){
 let t=v('T'),[_,a,b,c]=data.small.five.prices[t],d=2*t+1,q=data.verify6.prices[t][1];set('TN',t)
 listed('bills',[['Fixed identification',b,B],['Adaptive identification',a,G],['Fixed verification',c,R]])
 set('billnote','Feedback saves '+(b-a)+(b-a===1?' call':' calls')+'. The fixed list must give all fifteen nonzero differences weight at least '+d+'.')
 let j=d===1?1:3+(d-3)%6,n=(d-j)/6,u=data.verify6.weights[j].map((x,i)=>x+n*data.verify6.weights['6'][i]),mx=Math.max(...u)
 let h=txt(8,23,'Disagreements with each rival',I,16,'start')+txt(489,23,q+' calls',G,17,'end',700)
 u.forEach((x,i)=>h+=box(9+i*15.6,183-136*x/mx,11,136*x/mx,i<15?B:i===30?R:G,2))
 let y=183-136*d/mx;h+=ln(8,y,491,y,I,2,'4 3')+txt(9,211,'15 two-axis rivals',B,14,'start')+txt(323,211,'15 others',G,14)+txt(485,211,'J',R,14)
 draw('sixbill',220,h)
 set('sixnote','Minimum distance '+Math.min(...u)+', shown dashed. Use the distance-'+j+' list and '+n+' copies of the distance-six list. The resulting '+q+' calls are optimal.')
}
function walk(){
 let d=data.walk.trials[el('trial').selectedIndex],h='',p=d.trace
 p.forEach((a,i)=>{
  let y=32+i*45,x=35+75*a.at,c=['reject','back','stay'].includes(a.action)?R:a.action==='accept'?G:B
  if(i<p.length-1)h+=ln(x,y,35+75*p[i+1].at,y+45,L,2)
  let detail=a.mismatch!==undefined?fmt(a.mismatch)+' differences':a.parts?a.parts.join(' + '):a.bad?a.bad+' failed checks':''
  h+=pt(x,y,c,8)+txt(292,y+5,a.action,c,15,'start',690)+txt(490,y+5,detail,S,14,'end')
 })
 draw('route',p.length*45+24,h);set('rnote',fmt(d.flips)+' flipped replies among '+fmt(d.q)+' scalar calls. The final candidate is the original frame.')
 let names=['split','check','finish','verify']
 listed('bars',names.map((n,i)=>[['Coded slice','Whole-path checks','Local products','Candidate verification'][i],d.events.filter(a=>a.phase===n).reduce((s,e)=>s+e.q,0),[B,G,I,R][i]]))
 let change=d.events.filter(e=>e.flips.length)
 set('barNote',change.length?'Damage was concentrated in '+change.map(e=>e.phase+' ('+fmt(e.flips.length)+')').join(', ')+'.':'All responses agree with the underlying trilinear form.')
}
const ratio=x=>{let [n,d=1]=x.split('/');return Number(BigInt(n)*1000000000n/BigInt(d))/1e9}
function scaling(){
 let r=v('r'),a=data.audit.profile.map(([j,x,y,z,t])=>[j,Math.log2(Number(x)),ratio(y),ratio(z),t]),q=a[r-4];set('rn',r)
 const X=n=>52+(n-4)*7.1,Y=n=>270-54*Math.log10(n)
 let h=''
 ;[1,10,100,1000,10000].forEach(y=>h+=ln(51,Y(y),484,Y(y))+txt(45,Y(y)+4,y>=1000?y/1000+'k':y,S,13,'end'))
 ;[4,16,32,48,64].forEach(x=>h+=txt(X(x),295,x,S,14))
 h+=ln(X(r),7,X(r),272,S,1,'3 3')
 ;[I,B,G,R].forEach((c,j)=>{
  h+='<polyline points="'+a.map(p=>X(p[0])+','+Y(p[j+1])).join(' ')+'" fill="none" stroke="'+c+'" stroke-width="2.5" stroke-dasharray="'+(j?'':'5 4')+'"/>'+pt(X(r),Y(q[j+1]),c,5)
 })
 draw('growth',307,h);set('costnote','Logarithmic vertical scale. At rank '+r+', the smaller slice saves '+fmt(q[2]-q[3])+' queries in expectation.')
 listed('table',[['Arbitrary calibrated tensor',q[4],R],['Pinned decoder',q[2],B],['Quotient slice decoder',q[3],G],['Log₂ frame count',q[1],I]])
}
el('export').href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:'application/json'}))
for(let [ids,fn] of [['frame step',tree],['row',fixed],['T',prices],['trial',walk],['r',scaling]]){
 for(let id of ids.split(' '))el(id).oninput=fn
 fn()
}
function pairs(){
 const m=v('pairsM'),{k,tests,forced}=data.pairs.charts[m-2],cost=tests.length,e=i=>1<<(2*i),u=i=>3*e(i)
 el('pairsQ').max=cost
 const q=v('pairsQ'),bits=[k,...forced.map(t=>k-t)],known=k-bits[q],now=q?bits[q-1]-bits[q]:0
 set('Mval',m);set('Qval',q+' / '+cost)
 const pos=i=>[250+168*Math.sin(2*Math.PI*i/m),194-168*Math.cos(2*Math.PI*i/m)]
 let lanes=['','','',''],d=''
 for(let i=0;i<m;i++)for(let j=0;j<i;j++){
  let t=tests.findIndex(z=>z.includes(i)&&z.includes(j))+1
  let c=t===q?3:t>q?0:q&&tests[q-1].includes(i)&&tests[q-1].includes(j)?2:1
  lanes[c]+=ln(...pos(i),...pos(j),[L,G,B,R][c],[1.4,2.3,6,6][c],c?'':'3 4')
 }
 d=lanes.join('')
 for(let i=0;i<m;i++){
  let [x,y]=pos(i);d+=pt(x,y,I,17)+txt(x,y+5,i,W,15)
 }
 ;[['Unknown',L,18],['Forced',G,140],['Reused',B,250],['New',R,371]].forEach(([s,c,x])=>d+=ln(x,409,x+24,409,c,5)+txt(x+31,414,s,I,14,'start'))
 draw('diagram',430,d)
 let [i,j,l]=tests[Math.max(0,q-1)],probe=q<2?[u(i),e(i),e(j)]:[e(i)^u(j),e(j)^u(l),e(l)^u(i)]
 set('pairNote',q?'C('+probe.map(x=>x>>>0).join(', ')+') forces '+now+' new '+(now===1?'edge':'edges')+' to zero. '+known+' of '+k+' edges are settled.':'All edges are free. Each vertex is a pair of coordinate axes.')
 const X=i=>48+430*i/cost,Y=b=>221-171*b/k
 let g=txt(10,20,'Log₂ of surviving frame count',I,16,'start')
 Array.from(new Set([0,Math.floor(k/2),k])).forEach(t=>g+=ln(47,Y(t),481,Y(t))+txt(37,Y(t)+4,t,S,14,'end'))
 Array.from(new Set([0,Math.floor(cost/2),cost])).forEach(t=>g+=txt(X(t),243,t,S,14))
 bits.forEach((b,t)=>{if(t)g+=ln(X(t-1),Y(bits[t-1]),X(t),Y(b),t<=q?G:L,3)})
 g+=ln(X(q),45,X(q),224,I,1,'4 3')+pt(X(q),Y(bits[q]),R,6)+txt(252,268,'Questions',S,14)
 draw('curve',280,g)
 let n=(1n<<BigInt(bits[q])).toLocaleString('en-US')
 set('leftNote',n+(bits[q]?' frames remain possible in the paired family.':' frame remains. The proposal is verified within the family.'))
 set('endNote','At rank '+2*m+' the exact clean cost in this family is '+cost+'. The full orbit needs at least '+cost+' + 2T calls in the worst case with T flips. Additional frames may require more.')
}
el('pairsM').oninput=el('pairsQ').oninput=pairs
pairs()
