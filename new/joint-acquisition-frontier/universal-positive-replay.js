// Universal positive-production presentation over F2, exact Gaussian elimination.
const pc=x=>{let n=0;while(x){n+=x&1;x>>>=1}return n};
const B=(x,y,r)=>{const m=(1<<(r/2))-1;return pc(((x&m)&((y>>>(r/2))&m))^((y&m)&((x>>>(r/2))&m)))&1};
function rankTest(r,d){
 const N=(1<<(r+d))-1, mask=(1<<r)-1, rows=Array(N).fill(0n), free=Array.from({length:N},(_,i)=>1n<<BigInt(i));
 let rank=0,relations=0;
 for(let x=1;x<=N;x++)for(let y=x+1;y<=N;y++){
  if(!B(x&mask,y&mask,r))continue;
  let z=x^y;if(z<y)continue; // one per positive triangle
  relations++;let a=free[x-1]^free[y-1]^free[z-1];
  for(let i=z>x?Math.max(y,z)-1:y-1;i>=0&&a;i--)if(a&free[i]){
   if(rows[i])a^=rows[i];else {rows[i]=a;rank++;break}
  }
 }
 let dimension=N-rank,expected=r===0?N:r+d+(r>=4?1:0)+(1<<d)-1;
 if(dimension!==expected)throw Error(JSON.stringify({r,d,dimension,expected}));
 return {r,d,N,relations,rank,dimension,expected};
}
let tests=[];for(let [r,d] of [[0,3],[2,0],[2,1],[2,2],[4,0],[4,1],[4,2],[6,0],[6,1],[8,0]])tests.push(rankTest(r,d));
console.log(JSON.stringify(tests,null,2));
