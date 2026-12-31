// Independent finite model, separate from the native evaluator.
const names=Array.from({length:63},(_,k)=>k+1),axes=[1,2,4,8,16,32];
const e=64,f=128;
const need=(v,text)=>{if(!v)throw Error(text)};
const parity=x=>{let r=0;while(x){r^=1;x&=x-1}return r};
const dual=x=>((x&85)<<1)|((x&170)>>1);
const hit=(x,y)=>parity(dual(x)&y);
const turn=(a,b)=>hit(a,b)?a^b:b;
const xor=l=>l.reduce((a,b)=>a^b,0);
const axis=x=>dual(x)&-dual(x);
function describe(c){
 const o=literal.openCode(c);
 if(o.n<2)return {...o,trail:o.n?[o.x,o.z]:[o.x],shape:o.n?String(o.a):'empty'};
 const t=literal.split(c),l=describe(t.l),r=describe(t.r);
 need(l.z===r.x&&literal.join(t.l,t.r)===c,'Invalid literal junction.');
 return {...o,trail:l.trail.concat(r.trail.slice(1)),shape:'('+l.shape+' '+r.shape+')',t,l,r};
}
function routing(x){
 const rows=Array.from({length:64},()=>[]);
 for(let a=0;a<64;a++)for(let b=0;b<64;b++){
   const u=turn(a,x),j=turn(b,u);
   need(turn(a,turn(b,j))===x,'Inverse turn failed.');
   rows[j].push([a,b]);
 }
 return rows;
}
function install(j,bit){
 const r=Array(64).fill(0);r[1]=1;
 let balance=0;
 if(j&&r[j]!==bit){
    r[j]^=1;
    if(j<=7){balance=j===1?2:1;r[balance]^=1}
 }
 const tag=r.map((b,x)=>x+e*b);
 need(xor(tag.slice(1,8))===e,'The seven-tag frame is invalid.');
 return {tag,balance};
}
function stage(tag,j,occ=0){
 const lanes=[0,1].map(c=>names.map(i=>{
    const y=axis(i),t=tag[i],g=i===j&&c===occ?y:0;
    const active=turn(g,t),restored=turn(g,active),reply=turn(restored,g)^g;
    const ack=hit(active,restored);
    need(restored===t&&Boolean(g)===(active!==t)&&ack===Number(Boolean(g)),'Bad restoration');
    return {i,y,t,g,active,restored,reply,ack}
 }));
 const rows=lanes[occ],answer=xor(lanes.flat().map(x=>x.reply));
 const privateRail=turn(e^f,turn(f,answer)^answer);
 need(answer===tag[j]&&privateRail===(answer&e),'Bad readout');
 const receipt=answer^(f*xor(lanes[1].map(x=>x.ack)));
 return {lanes,rows,answer,bit:Number(privateRail===e),handle:answer^privateRail,receipt};
}
function second(tag,h){
 const mask=axes.map((x,k)=>{
   const t=tag[axes[k^1]];
   return turn(t,h)^turn(t^e,h)
 });
 const j=xor(mask.map((v,i)=>v===e?axes[i]:0));
 const read=stage(tag,j);
 const y=xor(read.rows.map(u=>u.g)),z=read.handle^y;
 const lines=names.map(i=>{
   const a=axis(i),r=i^a;
   need(hit(i,a)&&hit(a,r)&&i!==r,'Unlawful callback triangle');
   return {i,a,r}
 });
 const at=(k,i)=>Number(j===i&&(i===k||lines[i-1].r===k));
 return {...read,mask,j,y,z,lines,at};
}
function session(c,a,b,bit,occ,bBit,lift){
 need([a,b].every(t=>Number.isInteger(t)&&t>=0&&t<64),'Choose two whole actor values from 0 through 63.');
 const o=describe(c),x=o.z,u=turn(a,x),j=turn(b,u);
 const left=install(j,bit),right=install(j,bBit),first=stage(left.tag,j,occ),h=first.handle^(lift?e:0);
 const callback=second(right.tag,h),receipt=first.receipt;
 const replay=turn(a,turn(b,receipt&63));
 need(callback.j===j&&replay===x,'Reuse or reversal failed.');
 return {c,o,a,b,x,u,j,occ,bit,bBit,left,right,first,h,callback,receipt,replay};
}

// A typed leaf is fresh. Every internal node has positive incidence and is marked.
function typed(t){
 const Q=x=>parity(x&(x>>1)&21);
 if(typeof t==='number'){
   need(names.includes(t)&&!Q(t),'Leaf '+t+' must be fresh.');
   return {root:t,leaves:[t],depth:0};
 }
 const [l,r]=t.map(typed),z=l.root^r.root;
 need(hit(l.root,r.root)&&Q(z)===1,'A typed join must be positive and marked.');
 return {root:z,leaves:l.leaves.concat(r.leaves),l,r,depth:1+Math.max(l.depth,r.depth)};
}
function translate(tree){
 let p=0;
 const eqs=tree.leaves.map(v=>{
   const lhs=dual(v),rhs=1^hit(p,v);
   const before=p;p^=v;return {v,before,lhs,rhs};
 });
 const pivots=Array(6).fill(0);
 for(const eq of eqs){
   let v=eq.lhs;
   for(let k=0;k<6;k++)if(v&axes[k]){
     if(pivots[k])v^=pivots[k];else {pivots[k]=v;break}
   }
 }
 const rank=pivots.filter(Boolean).length;
 function build(s,t){
   if(!t.depth)return literal.load(s,t.root);
   return literal.join(build(s,t.l),build(s^t.l.root,t.r));
 }
 const starts=names.filter(s=>eqs.every(q=>parity(q.lhs&s)===q.rhs));
 need(!starts.length||starts.length===2**(6-rank),'Linear start count mismatch.');
 return {eqs,rank,starts,build:s=>build(s,tree)};
}

// Origin 37. Continue with the first positive unused ordered pair by birth order.
function twins(count){
 const left=[],right=[],usedLeft=new Set(),usedRight=new Set(),v=[1,2];
 const pairsAt=n=>{const list=[];for(let i=0;i<n;i++)list.push([i,n],[n,i]);return list};
 const key=([x,y])=>x+'_'+y;
 for(let n=0;n<count;n++){
   const possible=Array.from({length:v.length},(_,i)=>i).flatMap(pairsAt).filter(([x,y])=>hit(v[x],v[y]));
   const p=n===0?[1,0]:n===1?[1,2]:n===2?[3,1]:possible.find(k=>key(k)!=='0_1'&&!usedRight.has(key(k)));
   const [x,y]=p;
   const q=n===2?[0,1]:possible.find(([a,b])=>!usedLeft.has(key([a,b]))&&v[a]===v[x]&&v[b]===v[y]);
   need(q&&p&&key(p)!=='0_1','Twin schedule exhausted.');
   usedLeft.add(key(q));usedRight.add(key(p));left.push(q);right.push(p);v.push(v[x]^v[y]);
 }
 return {left,right,v};
}

// Evaluate the actual residual policy only on laws compatible with five hits.
// The seven later hits are outside this experiment.
function policyExperiment(branch){
 const tri=Array.from({length:64},(_,x)=>{
   let i=0,a=0;
   for(let k=0;k<6;k++)for(let l=k+1;l<6;l++,i++)if((x&axes[k])&&(x&axes[l]))a|=1<<i;
   return a;
 });
 function disclose(B,Q){
   const c=axes.slice(1).find(y=>B(1,y));
   const basis=axes.slice(1).filter(y=>y!==c).map(y=>y^(B(1,y)*c)^B(c,y)).concat([1,c]);
   let addr=[0];for(const a of basis)addr=addr.concat(addr.map(x=>x^a));
   const a=Q(1),d=Q(c^addr[1]);
   const hits=[[1,c]];
   for(let p=0;p>=0;){
     const [i,j,l,r]=branch[a*d][p];
     let u;
     if(j>0){u=B(addr[i],addr[j]);if(u)hits.push([addr[i],addr[j]])}
     else {const k=a^Number(j<0);u=Q(addr[i^a]^(k*c))^(k*d)}
     p=u?r:l;
     need(p!==-2,'Incorrect policy branch.');
   }
   need(hits.length===5,'Wrong positive count.');
   return hits;
 }
 const labels=disclose(hit,x=>parity(x&(x>>1)&21)),ref=labels.flat().join();
 const lawList=[],kept=[],counts=Array(6).fill(0);
 for(let m=0;m<32768;m++){
   const B=(x,y)=>parity(m&(tri[x]^tri[y]^tri[x^y]));
   if(names.some(x=>!axes.some(y=>B(x,y))))continue;
   let k=0;counts[0]++;
   while(k<labels.length&&B(...labels[k]))counts[++k]++;
   if(k!==5)continue;
   lawList.push(m);
   for(let q=0;q<64;q++){
     const Q=x=>parity(tri[x]&m)^parity(x&q);
     if(names.reduce((s,y)=>s+Q(y),0)!==28)continue;
     if(disclose(B,Q).flat().join()===ref)kept.push([m,q]);
   }
 }
 need(counts[0]===13888&&lawList.length===424&&kept.length>0&&kept.every(v=>v[0]===16897),'Policy replay failed.');
 return {labels,counts,lawList,kept};
}

// Identify the linear action from observed input / output pairs only.
// The extra applications to arbitrary profiles are a separately charged access.
const routeFunction=(a,b)=>v=>turn(b,turn(a,v));
function possibleFunctions(row){
 const keys=new Set();
 for(const [a,b] of row)keys.add(axes.map(routeFunction(a,b)).join());
 return keys.size
}
function recoverFunction(x,j,probe){
 const d=x^j,queries=[];
 function ask(v){const u=probe(v);queries.push([v,u]);return u}
 if(d&&!hit(x,j)){
   const w=axis(d),s=w^ask(w),other=s^d;
   need(hit(d,w)&&!hit(s,other),'Invalid silent recovery');
   const pair=[s,other].sort((a,b)=>a-b);
   return {queries,pair,d,s,U:routeFunction(...pair)}
 }
 const pivot=x&-x,images=axes.map(z=>z===pivot?0:ask(z));
 let out=j;
 for(let i=0;i<6;i++)if(x&axes[i])out^=images[i];
 images[axes.indexOf(pivot)]=out;
 return {queries,pivot,U:v=>{
   let r=0;
   for(let i=0;i<6;i++)if(v&axes[i])r^=images[i];
   return r
 }}
}
