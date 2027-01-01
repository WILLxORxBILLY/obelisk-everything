'use strict';
// Geometry, commissioned paths and quota contract only.
const roots=[[1,2,4,8,16,32,64,128],[14,13,11,7,16,32,64,128]],
 gram=[22,41,73,134,97,146,148,104], alphabet="ABCDE",
 plans=[[[8,5],[0,1],[5,1],[1,2],[2,6]],[[8,5],[5,3],[3,6],[0,1],[5,1]]],
 slots=[[6,1,8,5,2],[6,1,8,5,3]];
const seq=n=>Array.from({length:n},(_,i)=>i),sum=a=>a.reduce((p,x)=>p+x,0),odd=x=>x&1;
function guard(x,y){let s=0;for(const [i,r] of gram.entries())if(x>>i&1)s^=r&y;return odd(s.toString(2).split('1').length-1)}
function stock(u,k){
 const a=roots[u].slice(),z=[];
 for(const [i,j] of [[0,1],[6,8],...plans[u]].slice(0,k)){
  const b=guard(a[i],a[j]),t=i===6&&j===8;
  z.push([i,j,b,a.length===8?8:j]);
  if(b===Number(t))throw Error('incompatible plan');
  if(a.length===8)a.push(a[i]^a[j]);else a[j]^=a[i];
 }
 return {a,z}
}
const H=slots[0].map(i=>stock(0,7).a[i]), P=H.slice(0,4).map(x=>guard(x,128));
const panel=({c,e,p})=>{const [a,b,d,f]=c.map(x=>+(x===2));return [e,b^f,d^p,a^b^d].join('')}
const gr=c=>c.reduce((g,v,i)=>odd(v)?g^H[i]:g,128);
function mask(t,v){return t?(v<2?1:0):(v===1?2:v===0?4:0)}
const blocked=(ps,c)=>c.reduce((m,v,i)=>m|mask(ps[i],v),0)===4;
const start=()=>({c:[0,0,0,0],e:0,p:0,r:0n});
function attempt(s,a){
 const j=alphabet.indexOf(a),{c,e,p}=s,k=sum(c),g=gr(c),b=guard(g,H[j]),marker=j===4,
 phase=marker?(k===4&&!e):(k<4||(k>=4&&!!e)),room=marker?!e:c[j]<2,
 hit=marker?!b:!!b,valid=phase&&room&&hit;
 const out={c:c.map((x,i)=>x+(i===j)),e:e|+marker,p:p^odd(sum(c.slice(j+1)))};
 const trap=valid&&blocked(P,out.c);
 return {phase,room,b,g,hit,valid,out,trap,ok:valid&&!trap};
}
// Canonical P-before-N. Deleting one actor falls into four families.
function aggregate(m,n){
 let memo=new Map,work=0;
 function F(u,o,v,h){
  let z=[u,o,v,h],key=z.join(),total=[0n,0n];
  if(memo.has(key))return memo.get(key);
  const k=2*(m+n-u-v)-o-h;
  function add(z,pos,neg){
   if(!pos&&!neg)return;
   const [a,b]=F(...z);work++;
   total[0]+=a*BigInt(pos)+b*BigInt(neg);total[1]+=b*BigInt(pos)+a*BigInt(neg)
  }
  function opening(z,x,above){
   let lo=Math.floor(x/2),hi=x-lo;
   odd(above)?add(z,lo,hi):add(z,hi,lo)
  }
  if(k===0)total=[1n,0n];
  else if(o-h===odd(k)){
   if(odd(k)){
    opening([u+1,o-1,v,h],o,h);
    add([u,o,v,h+1],n-v-h,0)
   }else{
    opening([u,o,v+1,h-1],h,0);
    const d=m-u-o;add([u,o+1,v,h],odd(h)?0:d,odd(h)?d:0)
   }
  }
  memo.set(key,total);return total
 }
 return {F,memo,work:()=>work}
}
function countPair({c,e},ps=P,counter=tiny){
 if(ps===P&&((sum(c)<4&&e)||(sum(c)>4&&!e)))return [0n,0n];
 let oddN=0,b=0,z=[0,0,0,0];
 c.forEach((x,i)=>{
  if(x<2)z[2*(1-ps[i])+x]++;
  if(x===1){if(ps[i])b^=oddN;else oddN^=1}
 });
 const pair=counter.F(...z);return b?[pair[1],pair[0]]:pair
}
const tiny=aggregate(2,2),ways=s=>countPair(s)[s.p];
function incoming(s){
 const {c,e,p}=s;let left=0n,intervals=[];
 for(let j=0;j<5;j++){
  if(j<4?!c[j]:!e)continue;
  const pred={c:c.map((x,i)=>x-(i===j)),e:j===4?0:e,p:p^odd(sum(c.slice(j+1)))};
  const a=alphabet[j],n=ways(pred);
  if(!n||!attempt(pred,a).ok)continue;
  intervals.push({a,pred,low:left,n});left+=n
 }
 return intervals
}
function push(s,a){
 const z=attempt(s,a);if(!z.ok)return;
 const part=incoming(z.out).find(x=>x.a===a);return {...z.out,r:s.r+part.low}
}
function undo(s){
 let x=incoming(s).find(x=>x.low<=s.r&&s.r<x.low+x.n);
 return x&&[x.a,{...x.pred,r:s.r-x.low}]
}
function word(s){let w='',t;while((t=undo(s))){w=t[0]+w;s=t[1]}return w}
function input(w){let s=start();for(const a of w){s=push(s,a);if(!s)return}return s}
function signature(w,n=4){
 let f=seq(n).map(()=>0),a=f.map(()=>-1),k=0,p=0,t=-1,ok=true;
 for(const j of (typeof w==='string'?[...w].map(x=>alphabet.indexOf(x)):w)){
  if(j===n){if(t>=0)ok=false;t=k;continue}
  if(f[j]===0)a[j]=odd(k);
  else if(f[j]===2||a[j]===odd(k))ok=false;
  p^=odd(sum(f.slice(j+1)));k++;f[j]++
 }
 return {f,a,k,p,t,ok}
}
function compose(x,y){
 const f=x.f.map((z,i)=>z+y.f[i]),a=x.a.map((z,i)=>z>=0?z:y.a[i]<0?-1:y.a[i]^odd(x.k)),
 k=x.k+y.k,t=x.t>=0?x.t:y.t<0?-1:x.k+y.t;
 let p=x.p^y.p,ok=x.ok&&y.ok&&(x.t<0||y.t<0)&&f.every(x=>x<=2),higher=0;
 for(let i=f.length-1;i>=0;i--){
  if(x.f[i]&&y.f[i]&&x.a[i]===odd(y.a[i]+x.k))ok=false;
  p^=higher&odd(y.f[i]);higher^=odd(x.f[i])
 }
 return {f,a,k,p,t,ok}
}
function accepts(s,x,ps=P,m=4){
 const k=sum(s.c);
 if(!x.ok||(x.t>=0?(s.e||k+x.t!==m):!s.e&&k+x.k>m))return false;
 const d=s.c.map((v,i)=>v+x.f[i]);
 return d.every((u,i)=>u<=2&&(!x.f[i]||(ps[i]^odd(k+x.a[i]+s.c[i]))))&&!blocked(ps,d)
}

// Direct peer domain test. At the exact E boundary an unmarked nonempty
// fragment must use e=1. Issuance on the boundary is otherwise optional.
function domain(x,ps=P,m=4){
 let work=0,peak=0,by=[],witness=null;
 const n=ps.length;
 if(x.ok)for(let k=0;k<=2*n-x.k;k++){
  if(x.t>=0&&k+x.t!==m)continue;
  const e=+(k>m||x.t<0&&k+x.k>m);
  if(x.t<0&&e&&k<m)continue;
  let states=new Map([[0,[0,0,0,0,0,[]]]]),widths=[1];
  for(let j=0;j<n;j++){
   let fresh=new Map;
   for(const [s,b,f,r,d,v] of states.values())for(let h=0;h<=2-x.f[j];h++){
    work++;
    const t=ps[j],u=s+h;if(u>k||u+2*(n-j-1)<k)continue;
    if(x.f[j]&&!(t^odd(k+x.a[j]+h)))continue;
    const q=[u,b+(2*t-1)*odd(h),f|mask(t,h),r|mask(t,2-h),d|mask(t,h+x.f[j])];
    const key=q.join();
    if(!fresh.has(key))fresh.set(key,[...q,[...v,h]])
   }
   states=fresh;widths.push(states.size);peak=Math.max(peak,states.size)
  }
  const ok=[...states.values()].find(([s,b,f,r,d])=>s===k&&b===odd(k)&&![f,r,d].includes(4));
  if(ok&&!witness)witness={c:ok[5],e};
  by.push({k,e,widths,ok:!!ok})
 }
 return {work,peak,by,witness}
}
function equivalent(x,y){
 const a=domain(x),b=domain(y),fx=a.witness,fy=b.witness;
 let reason=!fx&&!fy?'both impossible':!fx||!fy?'one impossible':
  x.f.join()!==y.f.join()||(x.t<0)!==(y.t<0)?'different histogram':
  x.a.join()!==y.a.join()||x.t!==y.t?'different start domain':
  x.p!==y.p?'opposite parity':'same signed action';
 return {a,b,reason,ok:['both impossible','same signed action'].includes(reason)}
}
