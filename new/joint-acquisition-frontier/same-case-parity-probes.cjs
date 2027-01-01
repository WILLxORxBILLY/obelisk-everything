const assert=require('node:assert/strict');
const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
function rank(rows){let A=rows.map(r=>r.map(BigInt)),k=0;for(let j=0;j<A[0].length;j++){let s=A.findIndex((r,i)=>i>=k&&r[j]!==0n);if(s<0)continue;[A[s],A[k]]=[A[k],A[s]];let p=A[k][j];for(let i=k+1;i<A.length;i++)if(A[i][j]){let q=A[i][j];for(let l=j;l<A[i].length;l++)A[i][l]=p*A[i][l]-q*A[k][l]}k++}return k}
// Gaussian elimination with integer cross multiplication and gcd normalization to prevent growth.
function rankExact(rows){let A=rows.map(r=>r.map(BigInt)),k=0;const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
 for(let j=0;j<A[0].length;j++){let s=A.findIndex((r,i)=>i>=k&&r[j]!==0n);if(s<0)continue;[A[s],A[k]]=[A[k],A[s]];let p=A[k][j];
 for(let i=k+1;i<A.length;i++)if(A[i][j]){let q=A[i][j];for(let l=j;l<A[i].length;l++)A[i][l]=p*A[i][l]-q*A[k][l];let g=A[i].slice(j).reduce(gcd,0n);if(g>1n)for(let l=j;l<A[i].length;l++)A[i][l]/=g}k++}return k}
let checks=0,rows=[];
for(let d=1;d<=5;d++){let N=1<<d;for(let s=0;s<=d;s++){
 let sets=[...Array(N).keys()].filter(x=>pc(x)<=s);
 let indicators=sets.map(m=>Array.from({length:N},(_,x)=>+( (x&m)===m ))),characters=sets.map(m=>Array.from({length:N},(_,x)=>pc(x&m)%2?-1:1));
 assert.equal(rankExact(indicators),sets.length);assert.equal(rankExact(characters),sets.length);assert.equal(rankExact(indicators.concat(characters)),sets.length);
 let sign=Array.from({length:N},(_,x)=>pc(x)%2?-1:1);let totals=characters.map(row=>row.reduce((a,b,i)=>a+b*sign[i],0));assert.equal(totals.filter(x=>x!==0).length,s===d?1:0);
 checks++;
 }
 // Greedy circuit emits one output per nontrivial new parity; direct independent sum is distinct.
 let gates=0,uncached=0,known=new Set([0,...Array.from({length:d},(_,i)=>1<<i)]);
 for(let m=1;m<N;m++){uncached+=pc(m)-1;if(!known.has(m)){let bit=m&-m;assert.ok(known.has(m^bit)&&known.has(bit));known.add(m);gates++}}
 assert.equal(gates,N-d-1);assert.equal(uncached,d*(N/2)-N+1);
 rows.push({d,N,gates,uncached,measurements:N-1})
}
// Exhaust every nonempty subset of the d=3 raw cube, checking span identity at every order.
for(let mask=1;mask<256;mask++){let X=[...Array(8).keys()].filter(x=>mask>>x&1);for(let j=0;j<=3;j++){
 const sets=[...Array(8).keys()].filter(x=>pc(x)<=j);let a=sets.map(m=>X.map(x=>+( (x&m)===m ))),b=sets.map(m=>X.map(x=>pc(x&m)%2?-1:1));
 let t=rankExact(a);assert.equal(rankExact(b),t);assert.equal(rankExact(a.concat(b)),t);checks++;
}}
console.log(JSON.stringify({checks,rows},null,2))
