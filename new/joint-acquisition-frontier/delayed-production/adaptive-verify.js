// exact D3 block certificates and original fixture controls
{
const G={A:[[1,"A"],[2,"B"]],B:[[1,"D"],[3,"C"]],C:[[1,"D"],[3,"D"]],D:[[1,"A"],[2,"B"],[3,"A"]]};
function M(d){let a=Array.from({length:4},()=>Array(4).fill(0n));a[0][0]=a[0][d]=1n;for(let i=1;i<4;i++)a[i][i-1]=1n;return a}
function row(v,A){return Array.from({length:A[0].length},(_,j)=>v.reduce((s,x,i)=>s+x*A[i][j],0n))}
function mul(A,B){return A.map(r=>row(r,B))}
let base=Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>BigInt(i===j))),embed=[[1n,0n,1n],[1n,0n,0n],[0n,1n,0n],[0n,0n,1n]];function Q(seq){let p=base;for(let d of seq)p=mul(M(d),p);return mul(p,embed).slice(1)}
let den=10000000000n,muLo=38311772072n,muHi=38311772073n,lamLo=13990494338n,lamHi=13990494339n;
function p(t){return t**3n-5n*den*t*t+5n*den*den*t-2n*den**3n}
if(p(muLo)>=0n||p(muHi)<=0n||lamLo**4n>=muLo*den**3n||lamHi**4n<=muHi*den**3n)throw Error("root bracket");
let lo=[den,3532099641n,14779672428n],hi=[den,3532099643n,14779672433n];
if(lo[1]*(muHi-den)>den**2n||hi[1]*(muLo-den)<den**2n)throw Error("b bracket");
if(lo[2]*(muHi-den)*(muHi-2n*den)>2n*muLo*den**2n||hi[2]*(muLo-den)*(muLo-2n*den)<2n*muHi*den**2n)throw Error("c bracket");
if(lamHi*lamHi>lamLo*den+den*den)throw Error("induction lambda");
const target=Q([3,3,3,2]);if(JSON.stringify(target.map(r=>r.map(String)))!==JSON.stringify([["2","1","2"],["1","1","2"],["1","0","2"]]))throw Error("matrix");
let words=[[1,2],[3,3,2]];
for(let k=0;k<=3;k++){words.push([1,3,...Array(k).fill(1),2]);if(k)words.push([3,3,3,...Array(k).fill(1),2])}
let checks=[];
for(let q of words){let P=Q(q),b=row(lo,P).map((x,i)=>x*den**BigInt(q.length)-hi[i]*lamHi**BigInt(q.length));let k=q.join("");let tests;if(k==="12"){tests=[b[0],b[0]+b[1],5n*b[0]+4n*b[1]+4n*b[2]]}else if(k==="33312"){tests=[b[0]<0n?2n*b[0]+b[1]+b[2]:b.reduce((a,x)=>a+x,0n)]}else {tests=b.map((_,i)=>b.slice(0,i+1).reduce((a,v)=>a+v,0n))}if(tests.some(x=>x<=0n))throw Error("inequality "+k);checks.push(k)}
const masks=[22,41,73,134,97,146,148,104];function pop(a){let n=0;while(a){a&=a-1;n++}return n}function B(a,b){let z=0;for(let i=0;i<8;i++)if(a>>i&1)z^=masks[i];return pop(z&b)%2}
let fixtures=[];for(let [bank,a,b] of [["E",1,2],["U",14,13]]){let q=[a,b,a^b,a];for(let n=3;n<12003;n++){let d=[2,3,3,3][(n-3)%4];if(B(q[n],q[n-d])!==1)throw Error("illegal");q.push(q[n]^q[n-d])}fixtures.push({bank,hits:12000})}
console.log(JSON.stringify({characteristic:"mu^3-5mu^2+5mu-2",rootBounds:[String(muLo),String(muHi),String(den)],exactBlockChecks:checks,fixtures},null,2))
}
// Complete adjacent-positive comparison graph census and cyclic rank.
{
function rank(rows){let M=new Map;for(let r of rows){while(r){let p=31-Math.clz32(r);if(!M.has(p)){M.set(p,r);break}r^=M.get(p)}}return M.size}
function graph(D){let n=D+1,pairs=[];for(let i=0;i<n;i++)for(let j=i+2;j<n;j++)pairs.push([i,j]);let N=1<<pairs.length,adj=Array.from({length:N},()=>[]),ranks=[];
for(let s=0;s<N;s++){let g=Array(n).fill(0);for(let i=0;i<D;i++){g[i]|=1<<(i+1);g[i+1]|=1<<i}pairs.forEach(([i,j],k)=>{if(s>>k&1){g[i]|=1<<j;g[j]|=1<<i}});ranks[s]=rank(g);
for(let d=1;d<=D;d++)if(g[0]>>d&1){let v=0;pairs.forEach(([i,j],k)=>{let b=i===0?((g[0]^g[d])>>(j-1)&1):(g[i-1]>>(j-1)&1);v|=b<<k});adj[s].push({v,d})} }
let rev=Array.from({length:N},()=>[]);for(let s=0;s<N;s++)for(let e of adj[s]){if(ranks[e.v]>ranks[s])throw Error("rank grew");rev[e.v].push(s)}
let seen=new Uint8Array(N),order=[];for(let i=0;i<N;i++)if(!seen[i]){let p=[[i,0]];seen[i]=1;while(p.length){let [u,k]=p.at(-1);if(k<adj[u].length){p.at(-1)[1]++;let v=adj[u][k].v;if(!seen[v]){seen[v]=1;p.push([v,0])}}else{p.pop();order.push(u)}}}
seen.fill(0);let comps=[],cyclic=[];for(let k=N-1;k>=0;k--){let x=order[k];if(seen[x])continue;let p=[x],c=[];seen[x]=1;while(p.length){let u=p.pop();c.push(u);for(let v of rev[u])if(!seen[v]){seen[v]=1;p.push(v)}}comps.push(c);if(c.length>1||adj[c[0]].some(e=>e.v===c[0]))cyclic.push(c)}
let h={};for(let c of cyclic){let r=ranks[c[0]];if(c.some(s=>ranks[s]!==r))throw Error("SCC rank");if(!h[r])h[r]=[0,0,0];h[r][0]++;h[r][1]+=c.length;h[r][2]=Math.max(h[r][2],c.length)}
return {D,states:N,edges:adj.reduce((a,b)=>a+b.length,0),scc:comps.length,cyclicScc:cyclic.length,cyclicByRank:h,adj,ranks,cyclic}}
let results=[];for(let D=1;D<=6;D++){let{adj,ranks,cyclic,...r}=graph(D);results.push(r)}
console.log(JSON.stringify(results,null,2))
}
