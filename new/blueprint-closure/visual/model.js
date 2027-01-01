// The calculator takes a comparison matrix and orientation assumptions as data.
// Binary positions 0,1,2,3 correspond to xz, xw, yz, yw.
const bit=(n,j=0)=>(n>>j)&1, pop=n=>n===0?0:1+pop(n&(n-1)),
      glyph=b=>b?'−':'+', basis=['xz','xw','yz','yw'], names=['x','y','z','w'],
      pair=x=>''+bit(x)+bit(x,1), digits=x=>pair(x)+pair(x>>2);
function state(){return {rev:false,dimension:8,chart:2,m:15,signs:0,a:'UV',b:'VU',cut:1,flip:1,fix:0,c:1,
  scenario:'new',quota:3,live:false,step:2,metric:0,r:6,proof:0}}
function classes(o) {
  const co=basis.map((_,i)=>bit(o.signs,i>>1)^bit(o.signs,(i&1)+2));
  return {uv:co,vu:co.map((b,i)=>b^bit(o.m,i)),
          k:o.m===0?'Silent':o.m===15?'Graded':'Mixed'}
}
// Exponents and coefficient of the normal form (-1)^z U^x V^y.
function walk(w,c=1){
  let x=0,y=0,z=0;
  return [...w].map(l=>{
    const cost=l==='U'?c*y:0;
    z^=cost;
    if(l==='U')x^=1;else y^=1
    return {l,x,y,z,cost,p:x+2*y,id:x+2*y+4*z}
  })
}
const effect=(w,c)=>walk(w,c).at(-1)||{x:0,y:0,z:0,p:0,id:0},
  normal=p=>['1','U','V','UV'][p],
  literal=h=>glyph(h.z)+normal(h.p),
  pref=(w,o)=>effect(w.slice(0,o.cut),o.c).p,
  post=(w,o)=>effect(w.slice(o.cut),o.c).p;
function lease(o){
  const a=effect(o.a,o.c), b=effect(o.b,o.c), eq=a.p===b.p, d=a.z^b.z,
        before=pref(o.a,o)^pref(o.b,o), after=post(o.a,o)^post(o.b,o),
        val=h=>d^(pop(after&h)&1), actual=val(o.flip),
        possible=[0,1,2,3].map(h=>({h,z:val(h),
          valid:o.fix===4?(pop(h^o.flip)&1)===0:!(o.fix&(h^o.flip))})),
        fixed=eq&&possible.every(r=>!r.valid||r.z===actual)
  return {eq,a,b,d,actual,possible,before,after,fixed}
}

// Counterfactual lease illustration. Requests do not create events.
const situations={stable:'Original remains',new:'Joint substitution',copy:'Copy misses fixed tap',stop:'No occurrence',revoked:'Grant withdrawn'};
function history(o){
  let closed=false, k=o.quota
  return Array.from({length:5},(_,i)=>{
    const event=i+1===o.step, changed=i+1>=o.step, s=changed?o.scenario:'stable',
      source=s==='new'?'B':(s==='copy'&&event)?'B':s==='stop'&&event?'—':'A',
      requested=o.live&&!closed&&k>0&&s!=='revoked',
      original=source==='A', tap=requested?(original||s==='new'?1:0):null,
      ok=!closed&&k>0&&s!=='revoked'&&tap!==0,
      ans=closed?'halt':!k?'end':s==='revoked'?'deny':!ok?'miss':o.live?'pass':'read';
    closed=!ok
    if(ok) k--
    return {source,requested,original,tap,ok,ans,k}
  })
}
const metrics=['sites','captures','turns','compares','change','produce','assignments','ports','bytes','peak','allocated'],
      modes=['separate','silent','shared','replay','renew','fresh'],
      modeLabels=['Separate','Silent','Shared','Replay','Renew','Fresh'];
function prices(o){
  const key=metrics[o.metric], rows=modes.map(m=>data.find(a=>a.rank===o.r&&a.mode===m));
  return {key,rows,values:rows.map(r=>r[key])}
}

// Rank-eight columns are pinned in Blueprint 20, bank.py.
const tables={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]};
function origin(o) {
 const columns=tables[o.dimension],
 cmp=(x,y)=>columns.reduce((v,c,i)=>v^(bit(x,i)&(pop(c&y)&1)),0),
 turn=(x,y)=>y^(x*cmp(x,y));
 const hi=o.dimension===8,p=hi?3:1,q=turn(32,p),b=hi?64:16;
 const [P,Q]=o.rev?[q,p]:[p,q], l=turn(P,7),k=turn(39,Q),r=turn(l,k);
 const loop=[7];for(let h of [32,b,32,b])loop.push(turn(h,loop.at(-1)));
 const pairs=[[7,39,39,loop[2]],[p,q,39,loop[2]],[p,q,r,turn(b,r)],[p,q,r^32,turn(b,r^32)]].concat(hi?[[1,2,64,128]]:[]).map(values=>{
   const [x,y,z,w]=values,m=[cmp(x,z),cmp(x,w),cmp(y,z),cmp(y,w)].reduce((s,v,i)=>s+(v<<i),0);
   let span=[0];for(let v of values) span.push(...span.map(a=>a^v))
   return {m,values,rank:Math.log2(new Set(span).size),int:[cmp(x,y),cmp(z,w)],actors:[x^y,z^w]}
 });
 return {P,Q,l,k,r,b,loop,pairs}
}
