const assert=require('node:assert/strict');
const pop=x=>{let n=0;while(x){x&=x-1;n++}return n};
const choices=(n,p)=>Array.from({length:1<<n},(_,i)=>i).filter(x=>pop(x)===p);
const pred=(N,p)=>{if(p===1||p===N-1)return 0;const K=N*(N-3)/2;
 if(N%2===1)return K-+(N%4===1&&(p%4===0||p%4===1));
 if(p%2===0)return K;
 return K-(N%4===2&&p%4===1?N-1:N-2)
}
function rank(vectors){let piv=new Map();for(let x of vectors)while(x){let i=x.toString(2).length-1;if(piv.has(i))x^=piv.get(i);else{piv.set(i,x);break}}return piv.size}
const square=(a,b,c,d)=>[[a,b],[b,c],[c,d],[d,a]];
let rows=[],checks=0;
for(let N=3;N<=12;N++)for(let p=1;p<N;p++){
 const subsets=choices(N,p),vec=[];
 for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)for(let c=b+1;c<N;c++)for(let d=c+1;d<N;d++)for(let edges of [square(a,b,c,d),square(a,b,d,c),square(a,c,b,d)]){
  let bits=0n;for(const [i,s] of subsets.entries()){let k=0;for(const [u,v] of edges)k^=((s>>u)&1)&((s>>v)&1);if(k)bits|=1n<<BigInt(i)}vec.push(bits);
 }
 const r=rank(vec);assert.equal(r,pred(N,p));rows.push({N,p,states:subsets.length,rank:r})
 // Check actual grade/charge law matches signed star swaps for all initial P of size p not including star (p<=N-1).
 if(N<=8){const star=N-1,n=star;for(const init of choices(n,p))for(const s of subsets){
  let M=(s&((1<<n)-1))^init,k=pop(M)%2;assert.equal(k,(s>>star)&1);
  for(let j=0;j<n;j++){
   let hit=((init>>j)&1)^k^((M>>j)&1);let dest=hit?M^(1<<j):M;
   const st=((s>>j)&1)^((s>>star)&1),sw=st?s^((1<<j)|(1<<star)):s;
   assert.equal(st,hit);assert.equal((dest^init)|((pop(dest)%2)<<star),sw);
   let sign=hit?(pop(M>>>(j+1))%2):0;
   let gaugeDelta=hit?(pop(init>>>(j+1))%2):0;
   let orient=st?(pop((s&((1<<star)-1))>>>(j+1))%2):((s>>j)&1);
   let exception=((s>>j)&1)&((s>>star)&1);
   assert.equal(sign^gaugeDelta,orient^exception);checks++;
  }
 }}
}
console.log(JSON.stringify({checks,rows},null,2))
