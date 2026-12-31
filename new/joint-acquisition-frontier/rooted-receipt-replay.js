// Exact A5 integral-homology obstruction and rooted fundamental-cycle cost controls.
const assert=(c,m)=>{if(!c)throw Error(m||'assertion failed')};
const I=[0,1,2,3,4],a=[1,0,3,2,4],b=[2,1,4,3,0];
const mul=(a,b)=>b.map(j=>a[j]),inv=a=>a.map((_,i)=>a.indexOf(i)),eq=(a,b)=>a.join(',')===b.join(',');
const c=inv(mul(a,b)),z=mul(mul(a,b),c);
function power(x,k){let y=I;for(let j=0;j<k;j++)y=mul(y,x);return y}
const rels=[mul(power(a,2),inv(z)),mul(power(b,3),inv(z)),mul(power(c,5),inv(z))];
assert(rels.every(x=>eq(x,I)));
const M=[[1,-1,-1],[-1,2,-1],[-1,-1,4]];
const det=M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]);assert(det===-1);
let q=[I],seen=new Set([I.join(',')]);for(let k=0;k<q.length;k++)for(let g of [a,b,c]){let x=mul(q[k],g);if(!seen.has(x.join(','))){q.push(x);seen.add(x.join(','))}}assert(q.length===60);
function allEdges(n){let out=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)out.push([i,j,1]);return out}
function shortest(n,ed,r){let d=Array(n).fill(Infinity),used=Array(n).fill(false),pred=Array(n).fill(-1);d[r]=0;for(let i=0;i<n;i++){let u=-1;for(let j=0;j<n;j++)if(!used[j]&&(u<0||d[j]<d[u]))u=j;if(u<0||!isFinite(d[u]))break;used[u]=true;ed.forEach(([x,y,w],k)=>{let v=x===u?y:y===u?x:-1;if(v>=0&&d[u]+w<d[v]){d[v]=d[u]+w;pred[v]=k}})}return {d,pred}}
function cost(n,ed,r){let {d,pred}=shortest(n,ed,r);if(d.some(x=>!isFinite(x)))return null;let T=new Set(pred.filter(x=>x>=0));let a=ed.reduce((s,[u,v,w],k)=>s+(T.has(k)?0:d[u]+d[v]+w),0),b=ed.reduce((s,[u,v,w])=>s+d[u]+d[v]+w,0)-2*d.reduce((s,x)=>s+x,0);assert(a===b);return a}
function subsets(n,k,f){function rec(i,a){if(a.length===k){f(a);return}for(let j=i;j<=n-(k-a.length);j++)rec(j+1,[...a,j])}rec(0,[])}
let checked=0;for(let n=2;n<=5;n++){let ae=allEdges(n);for(let mask=0;mask<1<<ae.length;mask++){let ed=ae.filter((_,i)=>mask>>i&1);for(let r=0;r<n;r++){let opt=cost(n,ed,r);if(opt===null)continue;let best=Infinity;subsets(ed.length,n-1,ids=>{let tree=ids.map(j=>ed[j]),d=shortest(n,tree,r).d;if(d.some(x=>!isFinite(x)))return;let T=new Set(ids);best=Math.min(best,ed.reduce((s,[u,v,w],j)=>s+(T.has(j)?0:d[u]+w+d[v]),0))});assert(opt===best);checked++;}}}
function ladder(n){let ed=[];for(let i=0;i<n;i++){ed.push([i,i+n,1]);if(i+1<n)ed.push([i,i+1,1],[i+n,i+n+1,1])}return ed}
let ladderCosts=Array.from({length:12},(_,r)=>cost(12,ladder(6),r));assert(ladderCosts[0]===40);
console.log(JSON.stringify({A5:{a,b,c,determinant:det,allReceiptWordsIdentity:rels.every(x=>eq(x,I)),generatedOrder:q.length},rootedGraphsComparedAllSpanningTrees:checked,ladderCosts},null,2));
