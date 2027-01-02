// Core LXXXIV: coordinate-invariant interface DP, finite GF(2) test.
// All masks are small fixed-width test fixtures, not an unbounded solver.
const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const msb=x=>31-Math.clz32(x);
function basis(rows){let h=[];for(let x of rows){while(x){let i=msb(x);if(h[i])x^=h[i];else{h[i]=x;break}}}return h.filter(Boolean)}
function coord(rows,x){let h=[];for(let j=0;j<rows.length;j++){let y=rows[j],c=1<<j;while(y){const i=msb(y);if(h[i]){y^=h[i][0];c^=h[i][1]}else{h[i]=[y,c];break}}}
let c=0;while(x){let i=msb(x);if(!h[i])return null;x^=h[i][0];c^=h[i][1]}return c}
function intersection(a,b){let h=[],out=[];for(let j=0;j<a.length+b.length;j++){let x=j<a.length?a[j]:b[j-a.length],c= j<a.length?1<<j:0;
while(x){const i=msb(x);if(h[i]){x^=h[i][0];c^=h[i][1]}else{h[i]=[x,c];break}}
if(!x&&c){let y=0;for(let k=0;k<a.length;k++)if(c>>k&1)y^=a[k];out.push(y)}}return basis(out)}
function read(rows,code,x){let c=coord(rows,x);if(c===null)throw Error("not in span");return parity(c&code)}
function sig(rows,code,targets){let s=0;targets.forEach((x,j)=>s|=read(rows,code,x)<<j);return s}
function add(map,k,v){map.set(k,(map.get(k)||0n)+v)}
function count(n,leaves){let peak=0,joins=0;function solve(ls,outside){
const S=basis(ls.flatMap(l=>l.rows)),I=intersection(S,outside);
peak=Math.max(peak,I.length);let table=new Map();
if(ls.length===1){for(let code=0;code<1<<S.length;code++)if(ls[0].ok(ls[0].rows.map(x=>read(S,code,x))))add(table,sig(S,code,I),1n);return {S,I,table}}
let k=ls.length>>1,A=ls.slice(0,k),B=ls.slice(k),SA=basis(A.flatMap(l=>l.rows)),SB=basis(B.flatMap(l=>l.rows));
let a=solve(A,basis([...outside,...SB])),b=solve(B,basis([...outside,...SA]));
let J=intersection(a.I,b.I),combined=[...a.I,...b.I];
for(let [u,p] of a.table)for(let [v,q] of b.table){joins++;if(sig(a.I,u,J)!==sig(b.I,v,J))continue;
let code=u|(v<<a.I.length);add(table,sig(combined,code,I),p*q)}
return {S,I,table}}
let root=solve(leaves,[]);return {count:(root.table.get(0)||0n)*(1n<<BigInt(n-root.S.length)),peak,joins}}
let state=1907;function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return (state>>>8)%n}
let cases=0,grades=0,maxWidth=0;for(let i=0;i<350;i++){let n=2+rnd(9),m=1+rnd(16),leaves=[];for(let j=0;j<m;j++){let a=1+rnd((1<<n)-1),b=1+rnd((1<<n)-1),v=rnd(2);leaves.push({rows:[a,b],ok:([x,y])=>x*y===v})}
let target=1+rnd((1<<n)-1);for(let v of [0,1]){let L=[...leaves,{rows:[target],ok:([x])=>x===v}];let exact=0n;for(let x=0;x<1<<n;x++)if(L.every(l=>l.ok(l.rows.map(a=>parity(a&x)))))exact++;
let dp=count(n,L);if(dp.count!==exact)throw Error("DP disagreement");maxWidth=Math.max(maxWidth,dp.peak);cases++;grades+=1<<n}}
let nativeCases=0,nativeGrades=0;
for(let n of [4,6,8,10]){
 const h=n/2,M=(1<<h)-1,polarRow=a=>(a>>h)|((a&M)<<h),q=a=>parity((a&M)&(a>>h));
 let charged=[];for(let a=1;a<1<<n;a++)if(q(a))charged.push(a);
 for(let trial=0;trial<40;trial++){let L=[];let m=1+rnd(14);for(let j=0;j<m;j++){let a=charged[rnd(charged.length)],bs=charged.filter(b=>parity(polarRow(a)&b));let b=bs[rnd(bs.length)],v=rnd(2);L.push({rows:[polarRow(a),polarRow(b)],ok:([x,y])=>x*y===v})}
 let t=charged[rnd(charged.length)],row=polarRow(t); for(let v of [0,1]){let R=[...L,{rows:[row],ok:([x])=>x===v}],exact=0n;for(let x=0;x<1<<n;x++)if(R.every(l=>l.ok(l.rows.map(a=>parity(a&x)))))exact++;let d=count(n,R);if(d.count!==exact)throw Error("native mismatch");nativeCases++;nativeGrades+=1<<n;}}
}
console.log({cases,grades,maxWidth,nativeCases,nativeGrades});
