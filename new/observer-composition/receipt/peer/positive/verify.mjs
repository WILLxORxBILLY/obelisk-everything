// Exact binary receipt-certificate verification. Node.js, no dependencies.
function certificate(t) {
  const d = 2*t, blocks = [], pairs = [];
  for (let o=0; o+4<=d; o+=4) blocks.push({o,dim:4});
  if (d%4) blocks.push({o:d-2,dim:2});
  for (const b of blocks) if (b.dim===4)
    for (const [u,v] of [[2,3],[6,7],[9,11],[11,12]])
      pairs.push([BigInt(u)<<BigInt(b.o),BigInt(v)<<BigInt(b.o)]);
  const basis=[[2,3],[3,2],[6,7],[9,11]];
  for (let i=0;i<blocks.length;i++) for(let j=i+1;j<blocks.length;j++){
    const a=blocks[i],b=blocks[j];
    if(a.dim!==4) throw Error("rank-two block must be last");
    for(const [u,v] of basis)for(let k=0;k<b.dim;k++)
      pairs.push([BigInt(u)<<BigInt(a.o),(BigInt(v)<<BigInt(a.o))^(1n<<BigInt(b.o+k))]);
  }
  return {pairs,d};
}
function wedge(d,u,v){
  let w=0n,k=0n;
  for(let i=0;i<d;i++)for(let j=i+1;j<d;j++,k++)
    if((((u>>BigInt(i))&(v>>BigInt(j)))^((u>>BigInt(j))&(v>>BigInt(i))))&1n)w|=1n<<k;
  return w;
}
function parity(x){let p=0n;while(x){x&=x-1n;p^=1n;}return p;}
function matrixRank(d,c){
  let mat=Array(d).fill(0n),k=0n;
  for(let i=0;i<d;i++)for(let j=i+1;j<d;j++,k++)if((c>>k)&1n){
    mat[i]|=1n<<BigInt(j);mat[j]|=1n<<BigInt(i);
  }
  let r=0;
  for(let j=0;j<d;j++){
    let p=mat.findIndex((v,i)=>i>=r&&((v>>BigInt(j))&1n));
    if(p<0)continue;
    [mat[p],mat[r]]=[mat[r],mat[p]];
    for(let i=r+1;i<d;i++)if((mat[i]>>BigInt(j))&1n)mat[i]^=mat[r];
    r++;
  }
  return r;
}
function check(maxT){
  const out=[];
  for(let t=1;t<=maxT;t++){
    const {pairs,d}=certificate(t),N=d*(d-1)/2;
    let c0=0n,k=0n;
    for(let i=0;i<d;i++)for(let j=i+1;j<d;j++,k++)
      if(i%2===0&&j===i+1)c0|=1n<<k;
    const rows=pairs.map(([u,v])=>wedge(d,u,v));
    if(rows.some(w=>parity(w&c0)!==1n))throw Error("receipt not positive");
    let r=0,piv=[];
    for(let j=0;j<N;j++){
      let p=rows.findIndex((v,i)=>i>=r&&((v>>BigInt(j))&1n));
      if(p<0)continue;
      [rows[p],rows[r]]=[rows[r],rows[p]];
      for(let i=0;i<rows.length;i++)if(i!==r&&((rows[i]>>BigInt(j))&1n))rows[i]^=rows[r];
      piv.push(j);r++;
    }
    const free=Array.from({length:N},(_,j)=>j).filter(j=>!piv.includes(j));
    const kernel=free.map(f=>{
      let v=1n<<BigInt(f);
      for(let i=0;i<r;i++)if((rows[i]>>BigInt(f))&1n)v|=1n<<BigInt(piv[i]);
      return v;
    });
    let nd=0;
    for(let i=0;i<2**free.length;i++){
      let c=c0;
      for(let j=0;j<free.length;j++)if(i>>j&1)c^=kernel[j];
      if(matrixRank(d,c)===d){nd++;if(c!==c0)throw Error("wrong law also compatible");}
    }
    if(pairs.length!==N-t||r!==N-t||free.length!==t||nd!==1)throw Error("certificate failed");
    out.push({d,N,receipts:pairs.length,rank:r,affineDimension:free.length,candidates:2**free.length,nondegenerate:nd});
  }
  return out;
}

const rows=check(10);
const keys=['d','N','receipts','rank','affineDimension','candidates','nondegenerate'];
console.log(keys.join('\t')); for(const row of rows)console.log(keys.map(k=>row[k]).join('\t'));
