// Standalone Node.js exact replay. No dependencies; integer fraction-free elimination.
const assert=(c,m)=>{if(!c)throw new Error(m||'assertion failed')};
const perms=a=>a.length?a.flatMap((v,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[v,...p])):[[]];
const E=perms([0,1,2,3]), n=E.length, idx=new Map(E.map((p,i)=>[p.join(''),i]));
const mul=E.map(a=>E.map(b=>idx.get(b.map(j=>a[j]).join(''))));
const H=['0123','2301'],K=['0123','1320','3021'],Rplus=['0123','2130','3102'],Rminus=['0123','0231','0312'];
const zero=()=>Array(n).fill(0n);
function conv(a,b){let c=zero();for(let i=0;i<n;i++)if(a[i])for(let j=0;j<n;j++)if(b[j])c[mul[i][j]]+=a[i]*b[j];return c}
function generated(gs){let s=new Set([0,...gs.flat().map(x=>idx.get(x))]);for(;;){let t=new Set(s);for(let i of s)for(let j of s)t.add(mul[i][j]);if(t.size===s.size)return t;s=t}}
function histogram(g){return E.map(p=>g.includes(p.join(''))?1n:0n)}
function moments(a,b){let c=conv(histogram(a),histogram(b)),d=c,out=[];for(let j=1;j<=Math.min(n/a.length,n/b.length);j++){out.push(d[0].toString());d=conv(d,c)}return out}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function primitive(a){let g=a.reduce((z,v)=>gcd(z,v),0n);return g?a.map(x=>x/g):a}
function add(B,v){v=v.slice();for(let {p,b} of B)if(v[p]){let a=v[p],d=b[p];v=primitive(v.map((x,i)=>d*x-a*b[i]))}let p=v.findIndex(x=>x!==0n);if(p<0)return false;B.push({p,b:primitive(v)});B.sort((a,b)=>a.p-b.p);return true}
function rank(rows){let b=[];rows.forEach(x=>add(b,x));return b.length}
function cosets(h){let seen=new Set(),c=[];for(let i=0;i<n;i++)if(!seen.has(i)){let s=h.map(x=>mul[i][idx.get(x)]);s.forEach(j=>seen.add(j));c.push(E.map((_,j)=>s.includes(j)?1n:0n))}return c}
function apply(C,v){return E.map((_,i)=>C.reduce((z,w)=>w[i]?z+w.reduce((a,x,j)=>a+x*v[j],0n):z,0n))}
function cyclic(C,j){const b=[];C[j].forEach(x=>add(b,x));let track=[b.length];for(;;){let old=b.length,basis=b.map(x=>x.b);for(let v of basis)for(let K of C)add(b,apply(K,v));track.push(b.length);if(b.length===old)return track}}
const systems=[Rplus,Rminus].map(R=>[H,K,R]);
const info=systems.map(gs=>{let C=gs.map(cosets),ps=[];for(let [i,j] of [[0,1],[0,2],[1,2]]){assert(generated([gs[i],gs[j]]).size===12,'common A4');ps.push(moments(gs[i],gs[j]))}let tr=conv(conv(histogram(gs[0]),histogram(gs[1])),histogram(gs[2]))[0];return {subgroups:gs,orders:gs.map(x=>x.length),pairIdentityCounts:ps,commonGeneratedOrder:generated(gs).size,cyclicIdentityCount:String(tr),globalSpanRank:rank(C.flat()),closureFromEach:C.map((_,j)=>cyclic(C,j))}})
assert(JSON.stringify(info[0].pairIdentityCounts)===JSON.stringify(info[1].pairIdentityCounts));
assert(info[0].globalSpanRank===24&&info[1].globalSpanRank===18);
assert(info[0].cyclicIdentityCount==='2'&&info[1].cyclicIdentityCount==='1');
assert(info[0].closureFromEach[0].at(-1)===24&&info[1].closureFromEach[0].at(-1)===18);
function incidence(v,edges,signs){let B=Array.from({length:v},()=>Array(edges.length).fill(0n));edges.forEach(([i,j],k)=>{B[i][k]=1n;B[j][k]=BigInt(signs[k])});return B}
function balanced(v,edges,signs){let adj=Array.from({length:v},()=>[]);edges.forEach(([i,j],k)=>{adj[i].push([j,-signs[k]]);adj[j].push([i,-signs[k]])});let val=Array(v).fill(0),b=0;for(let i=0;i<v;i++)if(!val[i]){let ok=true;val[i]=1;let q=[i];for(let x=0;x<q.length;x++)for(let [j,s] of adj[q[x]]){let w=val[q[x]]*s;if(!val[j]){val[j]=w;q.push(j)}else if(val[j]!==w)ok=false}if(ok)b++}return b}
let testCount=0,cycleTests=[];for(let m=3;m<=12;m++){let ed=Array.from({length:m},(_,i)=>[i,(i+1)%m]);let s1=Array(m).fill(-1),s2=s1.slice();s2[0]=1;let B1=incidence(m,ed,s1),B2=incidence(m,ed,s2);assert(rank(B1)===m-1&&rank(B2)===m);let k=0;for(let mask=0;mask<(1<<m)-1;mask++){let a=B1.filter((_,i)=>mask>>i&1),b=B2.filter((_,i)=>mask>>i&1);assert(rank(a)===a.length&&rank(b)===b.length);k++}cycleTests.push({m,balancedRank:rank(B1),unbalancedRank:rank(B2),properSubsets:k});}
for(let v=2;v<=5;v++){let ed=[];for(let i=0;i<v;i++)for(let j=i+1;j<v;j++)ed.push([i,j]);for(let mask=0;mask<1<<ed.length;mask++){let s=ed.map((_,i)=>mask>>i&1?1:-1);assert(rank(incidence(v,ed,s))===v-balanced(v,ed,s));testCount++;}}
console.log(JSON.stringify({S4:info,signedCycleControls:cycleTests,completeGraphSignings:testCount},null,2));
