'use strict';
const range = n=>Array.from({length:n},(_,i)=>i)
const bit = (m,i)=>(m>>>i)&1
function observe(w,d,cfg){
 const taps=w.taps.filter((_,j)=>bit(cfg.t,j)).join('')
 const signs=w.phase.map(b=>b^d).filter((_,j)=>bit(cfg.s,j)).join('')
 return [taps,signs]
}
// Save one pair of admitted histories for each local relation edge.
function measure(words,cfg){
 const pairs=Array(4).fill(null)
 const obs=words.map(w=>[observe(w,0,cfg).join('/'),observe(w,1,cfg).join('/')])
 for(let i=0;i<words.length;i++)for(let j=i;j<words.length;j++)for(const a of [0,1]){
  if(obs[i][0]!==obs[j][a]) continue
  const b=a^words[i].q^words[j].q
  if(!pairs[2*a+b])pairs[2*a+b]=[words[i],words[j]]
 }
 return {pairs,mask:pairs.reduce((z,u,i)=>z|((u!==null)<<i),0)}
}
function prune(masks){
 const m=masks.length,F=[1],R=Array(m+1).fill(0)
 R[m]=1
 for(const h of masks){
  let next=0
  for(let e=0;e<4;e++)if(bit(h,e)&&bit(F.at(-1),e>>1))next|=1<<(e&1)
  F.push(next)
 }
 for(let i=m-1;i>=0;i--)for(let e=0;e<4;e++)if(bit(masks[i],e)&&bit(R[i+1],e&1))R[i]|=1<<(e>>1)
 const live=masks.map((h,i)=>range(4).reduce((z,e)=>z|(bit(h,e)&&bit(F[i],e>>1)&&bit(R[i+1],e&1)?1<<e:0),0))
 const pins=F.map((f,i)=>(f&R[i])===1)
 const groups=[];let open=[]
 for(let i=0;i<m;i++){
   if(live[i]&6)open.push(i)
   else groups.push([i])
   if(pins[i+1]&&open.length){groups.push(open);open=[]}
 }
 groups.sort((a,b)=>a[0]-b[0])
 let N=1n,C=1n
 for(const g of groups){
  const k=BigInt(g.length)
  N*=2n*3n**k-2n**k
  const a=6n**k,b=8n**k/2n
  C*=a>b?a:b
 }
 return {pins,live,groups,N,C}
}
function allowed(groups,mask){return groups.every(g=>g.every(i=>bit(mask,g[0])===bit(mask,i)))}
function path(live,mask){
 let states=[{cost:0,list:[]},null,null,null]
 for(let i=0;i<live.length;i++){
  const next=[null,null,null,null]
  for(let u=0;u<4;u++)if(states[u])for(let b=0;b<2;b++){
    const a=u>>1,e=2*a+b
    if(!bit(live[i],e))continue
    const p=(u&1)^((a^b)&bit(mask,i)),v=2*b+p,cost=states[u].cost+b
    if(!next[v]||next[v].cost>cost)next[v]={cost,list:[...states[u].list,e]}
  }
  states=next
 }
 return states[1]?.list||null
}
function solve(data,cfg,mask){
 const local=cfg.map(c=>measure(data.words,c))
 const raw=local.map(z=>z.mask),z=prune(raw)
 const route=path(z.live,mask)
 if(allowed(z.groups,mask)!==(route===null))throw Error('query mismatch')
 const examples=[];let p=0,r=0
 if(route)route.forEach((e,i)=>{
    const [a,b]=local[i].pairs[e]
    const o=observe(a,p,cfg[i]),u=observe(b,r,cfg[i])
    if(o.join('/')!==u.join('/')||(p^r)!==(e>>1))throw Error('invalid route')
    p^=a.q;r^=b.q
    examples.push({a,b,obs:o,end:p^r})
 })
 if(p!==r)throw Error('unequal terminal signs')
 return {...z,mask,raw,route,examples,p}
}
function fixture(name,n=6){
 const cfg=range(n).map(_=>({t:0,s:0}))
 if(name==='cuts')cfg.forEach((c,i)=>{if(i%2===1)c.s=1<<9})
 if(name==='all')cfg.forEach(c=>c.t=106)
 if(name==='mixed'){
   if(n>2)cfg[1].t=106
   if(n>3)cfg[Math.ceil(n/2)].s=1<<9
 }
 return cfg
}
const fmt=x=>x.toLocaleString('en-US')

function plate(data,cfg,mask,focus=-1){
 const ink='#132f3d',teal='#006e63',bg='#ecf2ef',rust='#af441e',gold='#ffcc76',grey='#47636e'
 const g=solve(data,cfg,mask),m=cfg.length
 const x=i=>121+i*(928/m),y=a=>a?307:214,mid=i=>(x(i)+x(i+1))/2
 const W=1100,H=560+g.groups.length*38
 let v=[`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" role="img" aria-label="Boundary differences and generated incidence for ${m} sign bits"><title>Observed sign differences and parity groups</title>`]
 const box=(a,b,w,h,c,r=8)=>v.push(`<rect x="${a}" y="${b}" width="${w}" height="${h}" rx="${r}" fill="${c}"/>`)
 const text=(a,b,s,n=18,c=ink,d=500,anchor='start')=>v.push(`<text x="${a}" y="${b}" font-size="${n}" font-weight="${d}" text-anchor="${anchor}" font-family="DejaVu Sans,sans-serif" fill="${c}">${s}</text>`)
 const line=(a,b,c,d,col,w=2,dash='')=>v.push(`<path d="M${a} ${b} L${c} ${d}" stroke="${col}" stroke-width="${w}" stroke-dasharray="${dash}" fill="none"/>`)
 box(0,0,W,H,bg)
 box(10,10,1080,104,ink)
 const metrics=[['SEMANTIC ROWS   N',g.N],['HISTORY ALPHABET   C',g.C],['INDEPENDENT ROWS',g.groups.length+' of '+m],['REQUEST',g.route?'Collision':'Forced']]
 metrics.forEach(([a,b],i)=>{
   const u=[39,317,622,893][i]
   text(u,46,a,15,'#b7e5db',700)
   text(u,88,fmt(b),33,i===3&&g.route?gold:'white',700)
 })
 box(10,127,1080,270,'white')
 if(focus>=0)box(x(focus)+8,140,x(1)-x(0)-16,205,'#f0f7f5')
 text(29,170,'Gate',17,grey,600)
 for(let i=0;i<m;i++)text(mid(i),170,'q'+(i+1),20,focus===i?teal:ink,700,'middle')
 text(29,220,'δ = 0',19,teal,700);text(29,313,'δ = 1',19,ink,700)
 for(let i=0;i<m;i++)for(const e of [0,1,2,3])if(bit(g.raw[i],e)){
    const ok=bit(g.live[i],e)
    line(x(i),y(e>>1),x(i+1),y(e&1),ok?'#60968c':'#c8d4d7',ok?3:2,ok?'':'5 5')
 }
 if(g.route)g.route.forEach((e,i)=>line(x(i),y(e>>1),x(i+1),y(e&1),rust,5))
 for(let i=0;i<=m;i++){
   if(g.pins[i])box(x(i)-15,199,30,30,teal,4)
   for(let j=0;j<2;j++){
     const active=j===0||!g.pins[i]
     const inRoute=g.route&&(i===0?j===0:j===(g.route[i-1]&1))
     if(j===0&&g.pins[i])text(x(i),220,'0',16,'white',700,'middle')
     else v.push(`<circle cx="${x(i)}" cy="${y(j)}" r="${active?8:5}" stroke="white" stroke-width="1" fill="${!active?'#dce5e6':inRoute?rust:ink}"/>`)
   }
 }
 box(32,361,15,15,teal,2);text(56,374,'Pinned boundary',16,grey)
 ;[['Live pair','#60968c',270],['Pruned pair','#becdd1',440],['Disagreement path',rust,637]].forEach(([label,c,a],j)=>{
   if(j===2&&!g.route)return
   line(a,368,a+35,368,c,3,j===1?'5 5':'')
   text(a+44,374,label,16,grey)
 })
 box(10,410,1080,H-420,'white')
 text(30,446,'Basis',19,ink,700)
 for(let i=0;i<m;i++)text(mid(i),446,'q'+(i+1),17,grey,600,'middle')
 const row=(a,i,tags,c)=>{
   text(30,a+22,i,16,c,700)
   for(let j=0;j<m;j++){
     const on=tags.includes(j)
     box(x(j)+4,a,x(1)-x(0)-8,30,on?c:bg,5)
     text(mid(j),a+21,on?'1':'0',16,on?'white':'#66828a',on?700:400,'middle')
   }
 }
 g.groups.forEach((t,i)=>row(460+38*i,'B'+(i+1),t,teal))
 row(H-82,'Ask',range(m).filter(i=>bit(mask,i)),g.route?rust:ink)
 text(30,H-27,g.route?'The request splits a group. Two equal records give opposite answers.':'The request is a union of complete groups. XOR their answers to recover it.',16,grey,600)
 v.push('</svg>');return v.join('')
}
if(typeof module!=='undefined')module.exports={range,bit,observe,measure,prune,allowed,path,solve,fixture,plate}


function scaling(z,reps){
 const bits=(n,r)=>r?(n**BigInt(r)-1n).toString(2).length:0
 const N=bits(z.N,reps),C=bits(z.C,reps)
 const w=1020,h=370,ink='#132f3d',teal='#006e63',rust='#af441e'
 const top=Math.ceil(Math.max(bits(z.N,128),bits(z.C,128))/400)*400
 const x=i=>85+i*(890/128),y=b=>288-210*b/top
 const parts=[`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${w} ${h}" role="img" aria-label="Exact joint storage over repeated gate panels"><rect width="100%" height="100%" rx="12" fill="#f0f5f4"/>`]
 const label=(u,v,t,c=ink,align='start',size=17)=>parts.push(`<text x="${u}" y="${v}" fill="${c}" font-size="${size}" font-weight="600" font-family="DejaVu Sans,sans-serif" text-anchor="${align}">${t}</text>`)
 const line=(a,b,c,d,col)=>parts.push(`<path d="M${a} ${b} L${c} ${d}" stroke="${col}" stroke-width="1.4"/>`)
 label(26,39,reps+' independent panels',ink,'start',20)
 label(390,39,'N   ·   '+fmt(N)+' bits',teal,'start',20)
 label(690,39,'C   ·   '+fmt(C)+' bits',rust,'start',20)
 for(let i=0;i<=4;i++){
   label(73,y(top*i/4)+6,fmt(top*i/4),ink,'end')
   line(x(0),y(top*i/4),x(128),y(top*i/4),'#c2d6d1')
 }
 for(let i=0;i<=128;i+=16)label(x(i),315,i,ink,'middle')
 line(x(reps),y(0),x(reps),y(top),ink)
 for(const [val,col] of [[z.N,teal],[z.C,rust]]){
   parts.push(`<polyline fill="none" stroke="${col}" stroke-width="3.5" points="${range(129).map(i=>x(i)+','+y(bits(val,i))).join(' ')}"/><circle cx="${x(reps)}" cy="${y(bits(val,reps))}" r="7" fill="${col}" stroke="white" stroke-width="2"/>`)
 }
 label(510,347,'Number of panels',ink,'middle')
 parts.push('</svg>')
 return parts.join('')
}
if(typeof module!=='undefined')module.exports.scaling=scaling


function wire(cfg,z){
 const order=(v,n)=>range(n).map(i=>bit(v,i)).join('')
 const unary=k=>'1'.repeat(k)+'0'
 const num=x=>unary(x.toString(2).length)+x.toString(2)
 const input=unary(cfg.length)+cfg.map(c=>order(c.t,7)+order(c.s,10)).join('')
 const matrix=z.groups.map(g=>cfg.map((_,i)=>Number(g.includes(i))).join('')).join('')
 return {input,output:'1'+unary(z.groups.length)+matrix+num(z.N)+num(z.C)}
}
if(typeof module!=='undefined')module.exports.wire=wire

