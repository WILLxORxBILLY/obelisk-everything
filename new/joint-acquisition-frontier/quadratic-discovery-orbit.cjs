const assert=require('node:assert/strict');
function P(m){let M=1n<<BigInt(2*m);return (M-1n)*(M/2n)/6n}
function fact(m){let r=1n;for(let i=2;i<=m;i++)r*=BigInt(i);return r}
function sp(m){let r=1n<<BigInt(m*m);for(let i=1;i<=m;i++)r*=((1n<<BigInt(2*i))-1n);return r}
const rows=[];for(let m=1;m<=16;m++){let ordered=1n;for(let j=1;j<=m;j++)ordered*=P(j);assert.equal(ordered*6n**BigInt(m),sp(m));assert.equal(ordered%fact(m),0n);const u=ordered/fact(m);rows.push({m,firstPlanes:P(m).toString(),ordered:ordered.toString(),unordered:u.toString(),labelBits:u===1n?0:(u-1n).toString(2).length})}
// Exhaust all symplectic two-planes on four binary coordinates and complementary pair decompositions.
const m=2,N=1<<4,pc=x=>{let p=0;while(x){x&=x-1;p^=1}return p};
const B=(a,b)=>pc(((a&3)&(b>>2))^((a>>2)&(b&3)));
const canon=(a,b)=>[a,b,a^b].sort((x,y)=>x-y).join(',');
let sets=new Map();for(let a=1;a<N;a++)for(let b=a+1;b<N;b++)if(B(a,b)===1)sets.set(canon(a,b),[a,b]);
let decomp=new Set();for(const [k,[a,b]] of sets){let v=[];for(let x=1;x<N;x++)if(!B(x,a)&&!B(x,b))v.push(x);assert.equal(v.length,3);const l=v.join(',');assert.ok(sets.has(l));decomp.add([k,l].sort().join('|'))}
assert.equal(decomp.size,10);console.log(JSON.stringify({rows,m2planes:sets.size,m2decompositions:decomp.size},null,2))
