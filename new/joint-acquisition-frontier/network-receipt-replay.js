// Exact combinatorial controls for signed contact networks, optimal receipt basis.
const assert=(c,m)=>{if(!c)throw Error(m||'assertion failed')};
function Eall(n){let r=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)r.push([i,j]);return r}
function components(n,ed){let a=Array.from({length:n},()=>[]);for(let [i,j] of ed){a[i].push(j);a[j].push(i)}let seen=new Set(),r=[];for(let i=0;i<n;i++)if(!seen.has(i)){let q=[i];seen.add(i);for(let k=0;k<q.length;k++)for(let j of a[q[k]])if(!seen.has(j)){seen.add(j);q.push(j)}r.push(q)}return r}
function cycles(n,ed){let a=Array.from({length:n},()=>[]);ed.forEach(([i,j],k)=>{a[i].push([j,k]);a[j].push([i,k])});let out=new Map();for(let start=0;start<n;start++){function rec(cur,verts,mask,len){for(let [v,e] of a[cur]){if(v===start&&len>=2){let q=mask|(1n<<BigInt(e));out.set(q.toString(),{mask:q,len:len+1});}else if(v>start&&!verts.has(v)){verts.add(v);rec(v,verts,mask|(1n<<BigInt(e)),len+1);verts.delete(v)}}}rec(start,new Set([start]),0n,0)}return [...out.values()]}
function gfadd(B,x){while(x){let p=x.toString(2).length-1;if(B.has(p))x^=B.get(p);else{B.set(p,x);return true}}return false}
function parity(x){let y=0;while(x){x&=x-1n;y^=1}return y}
function stats(n,ed){let cyc=cycles(n,ed).sort((a,b)=>a.len-b.len),B=new Map(),cost=0;for(let c of cyc)if(gfadd(B,c.mask))cost+=c.len;let beta=ed.length-n+components(n,ed).length;assert(B.size===beta);return{n,edges:ed.length,beta,basisCost:cost,cycles:cyc}}
function signedDistance(n,ed,sign,root){let a=Array.from({length:n},()=>[]);ed.forEach(([i,j],k)=>{let s=Number(sign>>BigInt(k)&1n);a[i].push([j,s]);a[j].push([i,s])});let q=[[root,0]],d=new Map([[root+',0',0]]);for(let k=0;k<q.length;k++){let [i,s]=q[k],v=d.get(i+','+s);if(i===root&&s)return v;for(let [j,t] of a[i]){let qk=j+','+(s^t);if(!d.has(qk)){d.set(qk,v+1);q.push([j,s^t])}}}return Infinity}
let graphCount=0,signCount=0;
for(let n=2;n<=5;n++){let all=Eall(n);for(let mask=0;mask<(1<<all.length);mask++){let ed=all.filter((_,i)=>mask>>i&1),r=stats(n,ed);graphCount++;if(n<=4)for(let s=0;s<1<<ed.length;s++){let neg=r.cycles.filter(c=>parity(c.mask&BigInt(s)));let g=neg.length?Math.min(...neg.map(c=>c.len)):Infinity;let d=Math.min(...Array.from({length:n},(_,i)=>signedDistance(n,ed,BigInt(s),i)));assert(d===g);signCount++;}}}
function ring(n){return Array.from({length:n},(_,i)=>[i,(i+1)%n])}
function ladder(n){let ed=[];for(let i=0;i<n;i++){ed.push([i,i+n]);if(i+1<n)ed.push([i,i+1],[i+n,i+n+1])}return ed}
let example=[stats(8,Eall(8)),stats(10,ring(10)),stats(12,ladder(6))].map(({cycles,...r})=>r);
assert(example[0].beta===21&&example[0].basisCost===63);
assert(example[1].beta===1&&example[1].basisCost===10);
assert(example[2].beta===5&&example[2].basisCost===20);
console.log(JSON.stringify({graphsAllSubsetsThroughFiveVertices:graphCount,signedGraphsAllSignsThroughFourVertices:signCount,examples:example},null,2));
