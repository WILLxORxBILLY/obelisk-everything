
const assert=require('node:assert/strict');
assert.deepEqual(P,[1,0,1,0]);assert.deepEqual(H,[36,96,67,99,100]);
assert.deepEqual(slots[1].map(i=>stock(1,7).a[i]),H);
const h=new Map(),ends=[],fx=new Set(),seen=new Map();let local=0;
function visit(w,s){
 local++;
 let keep=sum(s.c)===8;
 for(const a of alphabet){
  const z=attempt(s,a);
  if(z.valid&&visit(w+a,z.out))keep=true;
 }
 if(keep){
  if(w.length===9)ends.push(w);
  h.set(w,s);for(let i=0;i<=w.length;i++)fx.add(w.slice(i));
 }
 return keep
}
visit('',start());
assert.equal(local,251);assert.equal(h.size,231);assert.equal(ends.length,44);assert.equal(fx.size,820);
let keys=new Set(),dead=0;
for(const [w,s] of h){
 let a=input(w);
 assert.equal(word(a),w);assert.deepEqual(a.c,s.c);assert.equal(a.p,s.p);
 let k=s.c.join()+s.p+s.e;
 let used=seen.get(k)||new Set;used.add(Number(a.r));seen.set(k,used);
 keys.add(gr(s.c)+':'+panel(s));
 for(const b of alphabet){
  let z=attempt(s,b);
  if(z.valid&&z.trap)dead++;
  assert.equal(z.ok,h.has(w+b));
 }
}
assert.equal(dead,18);assert.equal(keys.size,85);
for(const [w,s] of h){
 const I=seen.get(s.c.join()+s.p+s.e);
 assert.deepEqual(seq(Number(ways(s))),[...I].sort((a,b)=>a-b));
}
assert.deepEqual(exactComplete(4,2).pair,[28n,16n]);
console.log('E and U agree. Verified 251 local paths, 231 live paths, 85 signed keys, 18 trap edges and every signed rank/pop.');
let signed=new Set,plain=new Set,domains=new Set;
for(const f of [...fx,'AACC','EEE','AAA','ABECDABCD']){
 const x=signature(f),q=domain(x),d=capacity(P,[2,2,2,2],x,4);
 assert.equal(!!d.chosen,fx.has(f),f);assert.equal(!!q.witness,fx.has(f),f);
 const rows=[];
 for(const [w,s] of h){
  const b=accepts(s,x);assert.equal(b,h.has(w+f));
  if(b)rows.push(w)
 }
 domains.add(JSON.stringify(rows));
 if(!fx.has(f))continue;
 plain.add([x.f,x.a,x.t].join());signed.add([x.f,x.a,x.t,x.p].join());
 for(let i=0;i<=f.length;i++)assert.deepEqual(compose(signature(f.slice(0,i)),signature(f.slice(i))),x);
}
assert.deepEqual([plain.size+1,signed.size+1,domains.size],[328,453,114]);
console.log('All 820 factors and four negative controls matched direct concatenation. Recovered 328 legal and 453 signed classes including denial, with 114 domains.');
// Independent small exhaustive arbitrary quota tests. Compare the existence of
// an occurrence against direct construction with every placement of the marker.
let tests=0;
for(let n=1;n<=3;n++)for(let value=0;value<2**n;value++)for(let idx=0;idx<4**n;idx++){
 const ps=seq(n).map(i=>(value>>i)&1), Q=seq(n).map(i=>Math.floor(idx/4**i)%4);
 const samples=[[],[n],[0],[n,0],[0,0],[0,n],[0,n,0],[0,n-1],[0,n-1,n]];
 const yes=seq(sum(Q)+1).map(()=>new Set);
 const full=(c,w)=>{
  let k=w.length;
  if(k===sum(Q))for(let m=0;m<=k;m++){
   const v=w.slice(0,m)+n+w.slice(m);
   for(const a of samples)if(v.includes(a.join('')))yes[m].add(a.join(''));
  }
  for(let j=0;j<n;j++)if(c[j]<Q[j]&&(ps[j]^odd(k+c[j])))full(c.map((u,i)=>u+(i===j)),w+j);
 };
 full(Q.map(()=>0),'');
 for(const [m,F] of yes.entries())for(const a of samples){
  const x=signature(a,n);if(!x.ok)continue;
  const d=capacity(ps,Q,x,m);
  assert.equal(!!d.chosen,F.has(a.join('')),JSON.stringify({a,ps,Q,m,d}));tests++
 }
}
console.log(tests,'quota and marker tests passed, including odd lengths and zero capacities.');

