const assert=require('node:assert/strict');
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
function model(N,p){
 const n=N-1,star=n,edges=[],idx=new Map();for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){idx.set(i+','+j,edges.length);edges.push([i,j])}
 const eb=(i,j)=>1n<<BigInt(idx.get([Math.min(i,j),Math.max(i,j)].join(',')));
 const E=(a,b,c,d)=>eb(a,b)^eb(b,c)^eb(c,d)^eb(d,a);
 function evalWord(w){let at=Array.from({length:N},(_,i)=>i),bits=0n;for(const j of w){bits^=eb(at[j],at[star]);[at[j],at[star]]=[at[star],at[j]]}return {at,bits}}
 function swapWord(a,b){return a===star?[b]:b===star?[a]:[a,b,a]}
 function permWord(target){let cur=Array.from({length:N},(_,i)=>i),word=[];for(let i=0;i<N;i++)if(cur[i]!==target[i]){let j=cur.indexOf(target[i]);word.push(...swapWord(i,j));[cur[i],cur[j]]=[cur[j],cur[i]]}assert.equal(cur.join(),target.join());return word}
 const all=(1n<<BigInt(edges.length))-1n;
 const cutPlus=u=>edges.reduce((b,[i,j],z)=>b|BigInt(((u>>i)&1)^((u>>j)&1)^(pc(u)%2))<<BigInt(z),0n);
 const kernel=[];
 if(p!==1&&p!==N-1){
  if(N%2===1){if(N%4===1&&(p%4===0||p%4===1))kernel.push(all)}
  else if(p%2===1){for(let i=0;i<N;i++)kernel.push(cutPlus(N%4===2&&p%4===1?1<<i:(1<<i)^(1<<star)))}
 }
 const piv=new Map();for(let x of kernel)while(x){let i=x.toString(2).length-1;if(piv.has(i))x^=piv.get(i);else{piv.set(i,x);break}}
 const pivs=[...piv.entries()].sort((a,b)=>b[0]-a[0]);
 function normal(w){const {at,bits}=evalWord(w),u=permWord(at);let r=bits^evalWord(u).bits;if(p===1||p===N-1)r=0n;else for(const [i,v] of pivs)if((r>>BigInt(i))&1n)r^=v;
 return {at,r,u,key:at.join(',')+':'+r.toString(16)}}
 // Word of length <=32 with identity permutation and specified 4-cycle odd-token swaps.
 function four(a,b,c,d){
   // template ABACABAC edges: A-star-B-C-A. Set at[0]=a, at[star]=b, at[1]=c, at[2]=d.
   const want=new Map([[0,a],[star,b],[1,c],[2,d]]);
   let cur=Array.from({length:N},(_,i)=>i),v=[];
   for(const [i,val] of want)if(cur[i]!==val){let j=cur.indexOf(val);v.push(...swapWord(i,j));[cur[i],cur[j]]=[cur[j],cur[i]]}
   let w=[...v,0,1,0,2,0,1,0,2,...v.slice().reverse()];
   const out=evalWord(w);assert.equal(out.at.join(),Array.from({length:N},(_,i)=>i).join());assert.equal(out.bits,E(a,b,c,d));assert.ok(w.length<=32);return w
 }
 function emit(w){let {r,u}=normal(w);if(!r)return u;
   let tri=[];for(let a=0;a<star;a++)for(let b=a+1;b<star;b++)if(r&eb(a,b))tri.push([a,b]);
   assert.equal(tri.length%2,0);let out=[];
   function pair(a,b,c,d){let shared=[a,b].filter(x=>x===c||x===d);if(shared.length){let z=shared[0],x=a===z?b:a,y=c===z?d:c;return four(star,x,z,y)}
    return [...pair(a,b,a,c),...pair(a,c,c,d)]
   }
   for(let i=0;i<tri.length;i+=2)out.push(...pair(...tri[i],...tri[i+1]));
   let check=evalWord(out);assert.equal(check.bits,r);return [...out,...u]
 }
 function action(w){let a=[];for(let S=0;S<1<<N;S++)if(pc(S)===p){let s=S,b=0;for(const j of w){let x=(s>>j)&1,y=(s>>star)&1;if(x!==y){b^=pc((s&((1<<star)-1))>>>(j+1))%2;s^=(1<<j)|(1<<star)}}a.push(s+':'+b)}return a.join(';')}
 return {normal,emit,action}
}
const f=model(5,2),map=new Map(),rev=new Map(),queue=[[]];let maxEmit=0,tested=0;
for(let k=0;k<queue.length;k++){let w=queue[k],key=f.normal(w).key,a=f.action(w);
 if(map.has(key)){assert.equal(map.get(key),a);continue}
 assert.ok(!rev.has(a));map.set(key,a);rev.set(a,key);
 const u=f.emit(w);assert.equal(f.action(u),a);maxEmit=Math.max(maxEmit,u.length);tested++;
 for(let j=0;j<4;j++)queue.push([...w,j])
}
assert.equal(tested,3840);let seed=123,random=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};
let randomTests=0,strict=0,maxLen=0;
for(let N=4;N<=9;N++)for(let p=1;p<N;p++){const m=model(N,p);for(let t=0;t<40;t++){let w=Array.from({length:100+(random()%400)},()=>random()%(N-1));let u=m.emit(w);assert.equal(m.normal(w).key,m.normal(u).key);assert.equal(m.action(w),m.action(u));randomTests++;if(u.length<w.length)strict++;maxLen=Math.max(maxLen,u.length)}}
console.log(JSON.stringify({exhaustiveN5:tested,transitionWords:queue.length,randomTests,strictShorter:strict,maxEmit,maxLen},null,2))
