'use strict'
const range=n=>Array.from({length:n},(_,i)=>i)
const sum=a=>a.reduce((x,y)=>x+y,0), xor=a=>a.reduce((x,y)=>x^y,0)
const bit=(v,i)=>v>>i&1, pop=v=>{let n=0;while(v){v&=v-1;n++}return n}
const dot=(v,w)=>pop(v&w)&1
const select=(arr,m)=>xor(arr.filter((a,i)=>bit(m,i)))
const ok=(b,s)=>{ if(!b) throw Error(s) }
function installation(n){
 const rows=n===6?[36,20,11,4,2,1]:[22,41,73,134,97,146,148,104]
 const D=[]
 range(1<<n).forEach(x=>D[select(rows,x)]=x)
 const B=(a,b)=>dot(select(rows,a),b)
 const turn=(a,b)=>b^(a*B(a,b))
 return {D,B,turn}
}
const engine={6:installation(6),8:installation(8)}
function contact(rec,trial) {
 const {n}=rec,{D,B,turn}=engine[n]
 const [X,Y,Z,truth,wire]=trial, x=D[X], y=D[Y], reader=D[Z]
 const pulses=n===6?[D[63]]:[3,252]
 const lanes=rec.frame.map(v=>{
   let p=v
   const pulsed=pulses.map(a=>p=turn(a,p))
   const back=[...pulses].reverse().map(a=>p=turn(a,p))
   ok(p===v&&pulsed.at(-1)!==v,'pulse')
   let h=y
   const legs=[p,x,p,p,x,p].map(a=>h=turn(a,h))
   ok(h===y,'restoration')
   const delta=legs[1]^legs[2], read=B(reader,delta)
   return {v,pulsed,back,legs,delta,read}
 })
 const raw=xor(lanes.map(l=>l.delta))
 const correction=Y^(B(x,y)*X), decoded=raw^correction
 const answer=B(reader,decoded)
 ok(answer===+truth,'scalar')
 ok(decoded===xor(rec.frame.map(v=>v*dot(X,v)*dot(Y,v))),'correction')
 return {n,X,Y,Z,x,y,reader,lanes,raw,correction,decoded,answer,wire:+wire,pulses}
}
const choose2=n=>n*(n-1)/2, choose3=n=>choose2(n)*(n-2)/3
function curves(N){
 const H=[0,0,0,0],D=range(N+1).map(()=>new Float64Array(N+1))
 for(let k=1;k<=N;k++)for(let i=0;i<=k;i++){
   const j=k-i,u=(2**i-1)/(2**k-1),v=(2**j-1)/(2**k-1)
   D[i][j]=k-1+(i?u*D[i-1][j]:0)+(j?v*D[i][j-1]:0)+(i&&j?(1-u-v)*D[i-1][j-1]:0)
 }
 const F=[0,0,0,0],P=[0,0,0,0],info=[0,0,0,0]
 for(let s=4;s<=N;s++){
   let hcost=0,binom=1,a=0,b=0,h=s*(s-1)/2
   for(let i=1;i<s;i++){
     binom*=(s-i+1)/i
     hcost+=binom*(H[i]+H[s-i]+D[i-1][s-i-1])
     a+=binom*(F[i]+F[s-i]); b+=binom*(P[i]+P[s-i])
   }
   H[s]=hcost/(2**s-2)
   F[s]=choose2(s-2)+a/(2**s-2);P[s]=choose2(s-1)+b/(2**s-2)
   for(let t=1;t<=s;t++)h-=Math.log2(t)
   for(let t=1;t<=(s-1)/2;t++)h+=Math.log2(1-4**-t)
   info[s]=h
 }
 return {F,P,H,info}
}
const series=curves(256)
const basisMasks=k=>{
 const m=range(k).map(i=>1<<i),par=[]
 for(let j=1,i=0;i<k;j++){
   if((j&(j-1))===0){par.push(0);continue}
   par.forEach((_,h)=>par[h]|=bit(j,h)<<i); i++
 }
 return m.concat(par)
}
const mat=(k,fn)=>range(k).map(i=>range(k).map(j=>fn(i,j)))
const encode=(A,m)=>mat(m.length,(i,j)=>dot(m[i],select(A,m[j])))
const pairs=k=>range(k).flatMap(i=>range(k).slice(i+1).map(j=>[i,j]))
function makeSquare(k,x){
 const A=range(k).fill(0)
 pairs(k).forEach(([i,j],t)=>{if(bit(x,t)){A[i]|=1<<j; A[j]|=1<<i}})
 return encode(A,basisMasks(k))
}
const word=A=>pairs(A.length).map(([i,j])=>A[i][j]).join('')
const hamming=(a,b)=>sum(range(a.length).map(j=>+(a[j]!==b[j])))
const squareTable=range(64).map(x=>makeSquare(4,x)),upperWords=squareTable.map(word)
function findNearest(received) {
 const n=received.length,k=n===7?4:6
 let best=1e6,count=0,at
 const M=word(received)
 for(let u=0;u<2**choose2(k);u++){
    const A=squareTable[u],d=hamming(upperWords[u],M)
    if(d<best){best=d;count=1;at=A}
    else if(d===best)count++
 }
 return {best,count,at}
}
function rowBoard(x=19,changes=[0,1,2]){
 const A=makeSquare(4,x),R=A.map(a=>a.slice())
 changes.forEach(t=>{const [i,j]=pairs(7)[t];R[i][j]^=1;R[j][i]^=1})
 return {x,A,R,changes,...findNearest(R)}
}
const A='#102c45',mid='#486277',line='#c8d7dd',jade='#00695d',mint='#d6f1e6',amber='#aa4118',cream='#ffe8d3',blue='#365ca6',sky='#e1ebfe',white='#ffffff'
const rect=(x,y,w,h,fill,r=0,decor='')=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" fill="${fill}" rx="${r}" ${decor}/>`
const txt=(x,y,v,size=17,c=A,anchor='start',weight=500,mono=false)=>`<text x="${x}" y="${y}" font-size="${size}" font-weight="${weight}" fill="${c}" text-anchor="${anchor}"${mono?' font-family="DejaVu Sans Mono,monospace"':''}>${v}</text>`
const bar=(x1,y1,x2,y2,c=line,w=1,dec='')=>`<path d="M${x1} ${y1}L${x2} ${y2}" stroke="${c}" stroke-width="${w}" fill="none" ${dec}/>`
const circ=(x,y,r,c)=>`<circle cx="${x}" cy="${y}" r="${r}" fill="${c}"/>`
const plate=(title,s,H=462)=>`<svg role="img" aria-label="${title}" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 ${H}" font-family="Arial, sans-serif"><title>${title}</title>${rect(0,0,1120,H,white)}${s}</svg>`
const label=(x,y,v,c=mid)=>txt(x,y,v,14,c,'start',700)
const center=(x,y,v,c=A,b=500)=>txt(x,y,v,17,c,'middle',b,true)
function drawQuery(q){
 const {x,y,reader,X,Y,Z,n,lanes}=q
 let s=rect(22,18,1076,58,A,8)
 ;[[44,'SELECTOR',X,x],[302,'SIGNAL',Y,y],[570,'READER',Z,reader]].forEach(([x,col,i,o])=>{
   s+=label(x,51,col,'#a6dcd4')+txt(x+103,53,i+' → '+o,18,white,'start',600,true)
 })
 s+=txt(1075,52,'D = B⁻¹',18,white,'end',600)
 const keys=['Site','Pulse','Return','Start','Turn 1','Turn 2','Turn 3','Δ last','Read','Undo 1','Undo 2','Undo 3']
 keys.forEach((k,j)=>s+=txt(65+j*90,109,k,15,j===7?jade:mid,'middle',700))
 const step=264/n
 lanes.forEach(({v,pulsed,legs,delta,read},i)=>{
   const top=118+i*step,d=top+step/2+6
   s+=rect(23,top,1074,step,i%2?'#f3f7f9':white)
   const cells=[v,pulsed.at(-1),v,y,...legs.slice(0,3),delta,read,...legs.slice(3)]
   cells.forEach((h,j)=>{
     let col=j===7&&delta?jade:j===8&&read?amber:j===1?blue:A
     const px=65+j*90
     if(col!==A)s+=rect(px-39,top+2,78,step-4,col===jade?mint:col===amber?cream:sky,4)
     s+=center(px,d,h,col,j===0||col!==A?700:500)
   })
 })
 for(let i of [3,7,9])s+=bar(20+90*i,119,20+90*i,382)
 s+=rect(22,394,1076,50,mint,7)+label(39,425,'LAST SUM',jade)+txt(138,427,`${q.raw} ⊕ ${q.correction} = ${q.decoded}`,19,jade,'start',700,true)
 s+=label(437,425,'READ',jade)+txt(504,427,`B(${reader}, ${q.decoded}) = ${q.answer}`,18,jade,'start',700,true)
 s+=label(853,425,'DELIVERED',q.answer===q.wire?jade:amber)+center(1053,426,q.wire,q.answer===q.wire?jade:amber,700)
 return plate('Three resident turns and three inverse turns with protected pulse capture',s)
}
function drawSplit(st){
 const {basis,columns,complement,left,right,x}=st,k=basis.length,c=xor(basis)
 let s=label(30,39,'01     REFERENCE CELL')+label(367,39,'02     PRODUCT MATRIX')+label(767,39,'03     ORTHOGONAL CHILDREN')
 s+=txt(30,84,'Dimension '+k,26,A,'start',700)+txt(30,120,'Cell basis',17,mid)
 const pack=(arr,x,y,col,bg)=>{
   let r=''
   arr.forEach((v,j)=>r+=rect(x+(j%4)*67,y+Math.floor(j/4)*38,60,32,bg,5)+center(x+(j%4)*67+30,y+Math.floor(j/4)*38+22,v,col,600))
   return r
 }
 s+=pack(basis,30,132,A,'#ebf1f5')
 s+=txt(30,245,'Radical contains',17,mid)+txt(30,275,`x = ${x}  ·  c = ${c}`,19,amber,'start',700,true)
 s+=txt(30,316,'Complement basis',17,mid)+pack(complement,30,330,jade,mint)
 s+=bar(327,30,327,411)+bar(737,30,737,411)
 const size=288/k
 for(let i=0;i<k;i++){
   const u=420+size*(i+0.5)
   s+=center(u,90,basis[i],mid)+center(388,104+size*(i+0.5)+6,basis[i],mid)
   for(let j=0;j<k;j++){
     const b=dot(columns[j],basis[i]),cx=420+size*j,cy=104+size*i
     s+=rect(cx+1,cy+1,size-2,size-2,b?jade:'#edf2f5',3)+center(cx+size/2,cy+size/2+6,b,b?white:mid)
   }
 }
 for(let b of [1,0]){
   const vals=b?left:right, top=b?77:247, col=b?jade:blue,bg=b?mint:sky
   s+=txt(767,top+10,b?'Image of M':'Image of I + M',22,col,'start',700)
   s+=txt(1085,top+9,'dim '+vals.length,16,mid,'end',600)
   s+=pack(vals,767,top+28,col,bg)
   s+=txt(767,top+132,vals.length<=3?'Terminal cell':'Recurse on this cell',17,col)
 }
 s+=bar(767,224,1084,224)
 s+=txt(30,439,`Clean split   ·   ${choose2(k-1)} off-diagonal reads → ${choose2(k-2)} after both radical directions are removed`,18,A,'start',700)
 return plate('Splitting a cell by reconstructing the multiplication projection',s)
}
function drawNoise(b){
 const masks=basisMasks(4)
 let s=''
 ;[b.A,b.R,b.at].forEach((G,j)=>{
   const x=59+j*371,pass=b.best<=3
   s+=label(x-14,39,['01     ENCODED RESIDUAL','02     RECEIVED WORD',pass?'03     UNIQUE IN RADIUS':'03     NO WORD IN RADIUS'][j])
   if(j===2&&!pass){s+=txt(x,154,'Refuse',33,amber,'start',700)+txt(x,203,`Nearest distance   ${b.best}`,19)+txt(x,237,`Words tied   ${b.count}`,19);return}
   masks.forEach((m,i)=>{
     s+=center(x+20+i*41,82,m,mid)+center(x-21,117+i*41,m,mid)
     masks.forEach((_,k)=>{
       let tone=i===k?'#f1f4f5':i>k?'#e8edf2':j===1&&G[i][k]!==b.A[i][k]?amber:G[i][k]?jade:mint
       const xx=x+k*41,yy=91+i*41
       s+=rect(xx,yy,39,39,tone,4)+center(xx+20,yy+26,i===k?'·':G[i][k],i>=k?mid:[amber,jade].includes(tone)?white:jade,600)
     })
   })
 })
 const cols=[`6 bits   →   21 reads`,`${b.changes.length} flipped   ·   3 guaranteed`,b.best>3?'Outside radius':word(b.A)===word(b.at)?'Original restored':'Accepted wrong word']
 cols.forEach((str,i)=>s+=txt(195+i*371,424,str,19,i===1||i===2&&word(b.A)!==word(b.at)?amber:jade,'middle',700))
 return plate('Shortened Hamming product with only the upper triangle acquired',s)
}
function plotWalk(w,j){
 const events=w.events,selected=events[j]
 let s=label(35,43,'TESTED PREFIX DEPTH')+label(811,43,'THIS ROUND')
 const mx=Math.max(4,...events.map(e=>e.depth)),scale=Math.ceil(mx/4)
 const X=i=>74+(i*680/events.length), Y=d=>355-(d*65/scale)
 for(let k=0;k<5;k++){
    s+=bar(74,Y(k*scale),754,Y(k*scale))+txt(56,Y(k*scale)+6,k*scale,16,mid,'end')
 }
 let xx=74,yy=Y(0)
 for(const [i,e] of events.entries()){
    const x=X(i+1),y=Y(e.depth)
    if(e.flips)s+=rect(xx,64,x-xx,309,cream)
    s+=bar(xx,yy,x,y,e.failed?amber:jade,2.4)
    if(e.failed)s+=circ(x,y,3.6,amber)
    xx=x; yy=y
 }
 const x=X(j+1),y=Y(selected.depth)
 s+=bar(x,71,x,367,A,1.2,'stroke-dasharray="5 4"')+circ(x,y,8,A)+circ(x,y,4,white)
 for(let k=0;k<=4;k++){
   const i=Math.round(k*events.length/4)
   s+=txt(X(i),398,i,16,mid,'middle')
 }
 s+=label(367,434,'ROUND')+bar(784,28,784,426)
 s+=txt(811,98,`${j+1}   /   ${events.length}`,26,A,'start',700)
 ;[['Action',selected.action],['After step',selected.depth],['Flips',selected.flips],['Mismatches',selected.failed],['Calls so far',(j+1)*45]].forEach(([a,b],i)=>{
   s+=txt(811,155+46*i,a,18,mid)+txt(1080,155+46*i,b,19,i===0&&selected.failed?amber:A,'end',700,true)+bar(811,172+46*i,1080,172+46*i)
 })
 s+=rect(811,384,21,18,cream)+txt(846,399,'Flips in this round',16,mid)+circ(821,424,5,amber)+txt(846,430,'Check failed',16,mid)
 return plate('Verified prefix, rewind and resumption under corruption',s)
}
function drawCost(at){
 const {P,F,H,info}=series
 const lines=[[A,'General defect',r=>choose3(r-1)],[blue,'Packet decoder',r=>P[r]],[jade,'Two directions',r=>F[r]],['#92399b','Paired columns',r=>H[r]],[amber,'Frame entropy',r=>info[r]]]
 let s=label(31,36,'SCALAR READS OR BITS    /    LOG SCALE')+label(817,36,'RANK    '+at)
 const X=r=>95+663*(Math.log2(r)-2)/6,Y=n=>385-Math.log2(Math.max(1,n))*14.6
 for(let i=0;i<=21;i+=3){
   s+=bar(95,Y(2**i),758,Y(2**i))+txt(78,Y(2**i)+5,(2**i).toLocaleString('en-US'),15,mid,'end')
 }
 for(let i=2;i<=8;i++)s+=txt(X(2**i),412,2**i,16,mid,'middle')
 s+=label(395,444,'RANK')+bar(790,34,790,423)+bar(X(at),60,X(at),390,mid,1,'stroke-dasharray="4 3"')
 lines.forEach(([c,name,f],k)=>{
   const path=range(253).map(i=>[X(i+4),Y(f(i+4))].join(',')).join(' ')
   s+=`<polyline points="${path}" stroke="${c}" fill="none" stroke-width="${k===1?5:2.9}" ${k===1?'stroke-dasharray="6 4"':''}/>`
   s+=circ(X(at),Y(f(at)),k===1?6:4,c)
   s+=bar(817,70+k*74,850,70+k*74,c,4)+txt(863,76+k*74,name,17,mid)
   s+=txt(817,109+k*74,f(at).toLocaleString('en-US',{maximumFractionDigits:2}),28,c,'start',700)
 })
 return plate('Clean adaptive reads compared with frame entropy and the unrestricted alternating defect dimension',s)
}
