const assert=require('node:assert/strict');
const B=[22,41,73,134,97,146,148,104],G=[36,96,67,99,100],L='ABCDE';
const parity=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
const pair=(a,b)=>B.reduce((p,r,i)=>p^(((a>>i)&1)*parity(r&b)),0);
const inv=w=>{let s=0;for(let i=0;i<w.length;i++)for(let j=i+1;j<w.length;j++)if(w[i]!='E'&&w[j]!='E'&&w[i]>w[j])s^=1;return s};
const profile=w=>[...L].map(c=>[...w].filter(x=>x===c).length);
const key=w=>profile(w).join(',');
const grade=w=>[...w].reduce((a,c)=>c==='E'?a:a^G[L.indexOf(c)],128);
let terminal=[];
function walk(w,g,c,k){if(k===8){terminal.push(w);return}if(k===4&&!w.includes('E')){assert.equal(pair(g,G[4]),0);walk(w+'E',g,c,k);return}for(let i=0;i<4;i++)if(c[i]<2&&pair(g,G[i]))walk(w+L[i],g^G[i],c.map((v,j)=>v+(j===i)),k+1)}
walk('',128,[0,0,0,0],0);
assert.equal(terminal.length,44);
const prefixes=[...new Set(terminal.flatMap(w=>Array.from({length:10},(_,i)=>w.slice(0,i))))].sort();
const suffixes=[...new Set(terminal.flatMap(w=>Array.from({length:10},(_,i)=>w.slice(i))))].sort();
const signed=new Map(terminal.map(w=>[w,inv(w)?-1:1]));
const H=prefixes.map(h=>suffixes.map(w=>signed.get(h+w)||0));
const groups=new Map();
for(const [i,h] of prefixes.entries()){const k=key(h);if(!groups.has(k))groups.set(k,{g:grade(h),c:profile(h),rows:[],cols:[]});groups.get(k).rows.push(i)}
for(const [j,w] of suffixes.entries()){const k=profile(w).map((v,i)=>(i===4?1:2)-v).join(',');assert.ok(groups.has(k));groups.get(k).cols.push(j)}
const rowClasses=new Set(H.map(r=>r.join(','))),colClasses=new Set(suffixes.map((w,j)=>H.map(r=>r[j]).join(',')));
let histogram={},rankByGrade={},rowSignsAtProfile=0,edges={};
for(const [k,b] of groups){let {rows,cols,c,g}=b;assert.ok(rows.length&&cols.length);rankByGrade[g]=(rankByGrade[g]||0)+1;rowSignsAtProfile+=new Set(rows.map(i=>inv(prefixes[i]))).size;
 for(const i of rows)for(let j=0;j<suffixes.length;j++){let allowed=cols.includes(j);let cross=0;const d=profile(suffixes[j]);for(let a=0;a<4;a++)for(let z=0;z<a;z++)cross^=(c[a]*d[z])%2;assert.equal(H[i][j],allowed?(-1)**(inv(prefixes[i])^inv(suffixes[j])^cross):0)}
 const n=rows.length,m=cols.length;histogram[n*m]=(histogram[n*m]||0)+1;
 for(const [ell,j] of [...L].map((l,j)=>[l,j])){let dest=c.map((v,i)=>v+(i===j)).join(',');if(rows.some(i=>prefixes.includes(prefixes[i]+ell))){assert.ok(groups.has(dest));assert.ok(rows.every(i=>prefixes.includes(prefixes[i]+ell)));let q=edges[ell]||(edges[ell]=[]);q.push([k,dest]);for(const i of rows){const p=prefixes[i],a=prefixes.indexOf(p+ell);assert.equal(inv(p+ell),inv(p)^(j===4?0:c.slice(j+1,4).reduce((x,y)=>x+y,0)%2));for(let z=0;z<suffixes.length;z++){const u=suffixes.indexOf(ell+suffixes[z]);assert.equal(H[a][z],u<0?0:H[i][u])}}}}
}
for(const q of Object.values(edges))assert.equal(q.length,new Set(q.map(e=>e[1])).size);
assert.equal(prefixes.length,231);assert.equal(suffixes.length,231);assert.equal(groups.size,60);assert.equal(rowClasses.size,85);assert.equal(colClasses.size,85);assert.equal(rowSignsAtProfile,85);
function rankInt(matrix){let A=matrix.map(row=>row.map(BigInt)),r=0;for(let j=0;j<A[0].length;j++){let i=A.findIndex((row,i)=>i>=r&&row[j]!==0n);if(i<0)continue;[A[i],A[r]]=[A[r],A[i]];let pivot=A[r][j];for(let k=r+1;k<A.length;k++)if(A[k][j]){let s=A[k][j];for(let l=j;l<A[k].length;l++)A[k][l]=pivot*A[k][l]-s*A[r][l]}r++}return r}
assert.equal(rankInt(H),60);assert.equal(rankInt(H.map(row=>row.map(v=>Math.abs(v)))),60);
const examples=['AACB','CBAA'].map(w=>({w,profile:profile(w),p:inv(w),grade:grade(w),futures:suffixes.filter((s,j)=>H[prefixes.indexOf(w)][j]!==0),last:w.at(-1)}));
assert.equal(examples[0].futures.join(','),examples[1].futures.join(','));
const fibreHistogram={};let peak=0,total=0;const peaks=[];
for(const [k,{rows,cols,c,g}] of groups){let n=rows.length;peak=Math.max(peak,n);total+=n;fibreHistogram[n]=(fibreHistogram[n]||0)+1;peaks.push({profile:k,n,m:cols.length,grade:g})}
assert.equal(total,231);
console.log(JSON.stringify({terminal:44,positive:terminal.filter(w=>!inv(w)).length,negative:terminal.filter(w=>inv(w)).length,prefixes:231,suffixes:231,rank:60,rowClasses:85,colClasses:85,rankByGrade,transitionCounts:Object.fromEntries(Object.entries(edges).map(([a,q])=>[a,q.length])),singularValueSquaredHistogram:histogram,prefixFibreHistogram:fibreHistogram,largestPrefixFibres:peaks.filter(x=>x.n===peak),projectionTrace:60,projectionLossTrace:171,examples},null,2));

let fractions={},maxDefect={num:0,den:1},maxExamples=[];
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return a}
for(const [j,q] of Object.entries(edges))for(const [source,dest] of q){
 let n=groups.get(source).rows.length,m=groups.get(dest).rows.length;
 // compress appended signed uniform source into the destination's signed uniform history direction
 assert.ok(n<=m);let d=gcd(n,m),frac=(n/d)+'/'+(m/d);fractions[frac]=(fractions[frac]||0)+1;
 const a=m-n;if(a*maxDefect.den>maxDefect.num*m){maxDefect={num:a,den:m};maxExamples=[]}
 if(a*maxDefect.den===maxDefect.num*m)maxExamples.push({j,source,dest,n,m});
}
for(const [k,b] of groups){if(k==='0,0,0,0,0')continue;let n=0;
 for(const q of Object.values(edges))for(const [s,t] of q)if(t===k)n+=groups.get(s).rows.length;
 assert.equal(n,b.rows.length)
}
console.log(JSON.stringify({fractions,maxDefect,maxExamples},null,2));