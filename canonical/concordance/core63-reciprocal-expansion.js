function wt(x){let n=0;while(x){x&=x-1;n++}return n}
function rank(xs){let B=new Map;for(let x of xs){while(x){let i=x.toString(2).length-1;if(B.has(i))x^=B.get(i);else{B.set(i,x);break}}}return B.size}
function B(a,b,n){let s=0;for(let i=0;i<n;i+=2)s^=((a>>i&1)*(b>>(i+1)&1))^((a>>(i+1)&1)*(b>>i&1));return s}
const out=[];
for(const n of [2,4,6,8]){
 const N=1<<n;for(const d of new Set([1,2,n])){
  const mons=Array.from({length:N-1},(_,i)=>i+1).filter(m=>wt(m)<=d).filter(m=>wt(m)>=2),h=mons.length,D=n+h;
  const mask=(1n<<BigInt(n))-1n,hm=(1n<<BigInt(h))-1n;
  const ev=x=>BigInt(x)|mons.reduce((w,m,i)=>w|((x&m)===m?1n<<BigInt(n+i):0n),0n);
  const W=Array.from({length:N},(_,x)=>ev(x));if(rank(W)!==D)throw Error("eval rank");
  const defects=[];for(let x=0;x<N;x++)for(let i=0;i<n;i++)defects.push(W[x]^W[1<<i]^W[x^(1<<i)]);
  if(rank(defects)!==h||defects.some(x=>x&mask))throw Error("defect span");
  const dot=(x,y)=>wtBig(x&y)&1;
  function wtBig(x){let k=0;while(x){x&=x-1n;k++}return k}
  const pairing=(a,b)=>B(Number(a&mask),Number(b&mask),n)^dot((a>>BigInt(n))&hm,b>>BigInt(n+h))^dot(a>>BigInt(n+h),(b>>BigInt(n))&hm);
  for(let x=0;x<N;x++)for(let y=0;y<N;y++)if(pairing(W[x],W[y])!==B(x,y,n))throw Error("old law");
  for(let i=0;i<h;i++){const query=1n<<BigInt(n+h+i);for(let x=0;x<N;x++)if(pairing(query,W[x])!==+((x&mons[i])===mons[i]))throw Error("nonlinear evaluation");}
  out.push({n,d,questionDim:D,minReciprocalDim:n+2*h,radical:h,pointChecks:N*N,queryChecks:h*N});
 }
}
console.log(JSON.stringify(out,null,2));