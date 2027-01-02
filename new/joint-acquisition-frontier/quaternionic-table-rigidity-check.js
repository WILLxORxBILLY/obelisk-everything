// Exact GF(2) incidence and production certificate checks. Run with Node.
const assert=(ok,msg)=>{if(!ok)throw new Error(msg)};
const par=u=>{let p=0;while(u){p^=1;u&=u-1}return p};
function audit(n,B,q,generate=false){
  const N=1<<n, V=Array.from({length:N-1},(_,i)=>i+1).filter(v=>q(v)), idx=new Map(V.map((v,i)=>[v,i]));
  const bit=v=>1n<<BigInt(idx.get(v));
  const triples=[];
  for(const a of V)for(const b of V)if(a<b&&b<(a^b)&&B(a,b)) {
    assert(q(a^b)===1,"noncharged third point");
    triples.push([a,b,a^b]);
  }
  function rank(rows){const piv=new Map();
    for(let x of rows){while(x){const h=x&-x;if(piv.has(h))x^=piv.get(h);else{piv.set(h,x);break}}}
    return piv.size;
  }
  const rows=triples.map(t=>t.reduce((s,v)=>s^bit(v),0n));
  const r=rank(rows);
  const answer={n,points:V.length,triangles:rows.length,rank:r,nullity:V.length-r};
  if(generate){
    const known=new Set(Array.from({length:n},(_,i)=>1<<i));
    assert([...known].every(v=>q(v)===1),"seed not charged");
    const births=[],waveSizes=[known.size];
    while(true){
      const A=[...known].sort((a,b)=>a-b), next=new Map();
      for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++){
        const a=A[i],b=A[j],c=a^b;
        if(B(a,b)&&!known.has(c)&&!next.has(c))next.set(c,[a,b,c]);
      }
      if(!next.size)break;
      for(const [c,t] of [...next].sort((x,y)=>x[0]-y[0])){known.add(c);births.push(t)}
      waveSizes.push(known.size);
    }
    assert(known.size===V.length,"production did not span");
    assert(rank(births.map(t=>t.reduce((s,v)=>s^bit(v),0n)))===r,"birth rank differs");
    // Check all 256 calibrations and every triangle, not just kernel dimension.
    for(let l=0;l<N;l++){
      const f=new Map(Array.from({length:n},(_,i)=>[1<<i,1^par(l&(1<<i))]));
      for(const [a,b,c] of births)f.set(c,1^f.get(a)^f.get(b));
      assert(V.every(v=>f.get(v)===(1^par(l&v))),"wrong continuation");
      assert(triples.every(([a,b,c])=>(f.get(a)^f.get(b)^f.get(c))===1),"wrong triangle");
    }
    const weightCensus={}; for(let l=0;l<N;l++){ const w=V.filter(v=>par(l&v)).length;weightCensus[w]=(weightCensus[w]||0)+1; }
    Object.assign(answer,{waveSizes,birthCount:births.length,births,calibrations:N,weightCensus});
  }
  return answer;
}
const masks=[22,41,73,134,97,146,148,104];
const B=(a,b)=>{let s=0;for(let i=0;i<8;i++)if(a>>i&1)s^=par(masks[i]&b);return s};
const q=a=>{let x=par(a);for(let i=0;i<8;i++)if(a>>i&1)x^=par(masks[i]&a&~((1<<(i+1))-1));return x};
const native=audit(8,B,q,true);
assert(native.points===120&&native.triangles===1120&&native.rank===112,"native result");
assert(native.weightCensus[0]===1&&native.weightCensus[56]===120&&native.weightCensus[64]===135,"wrong code distance");
assert(native.waveSizes.join()==="8,20,68,120","wrong waves");
const controls=[];
for(let n of [4,6,8,10])for(let minus of [0,1]){
 const polar=(a,b)=>{let x=0;for(let i=0;i<n;i+=2)x^=((a>>i&1)&(b>>(i+1)&1))^((b>>i&1)&(a>>(i+1)&1));return x};
 const quadratic=a=>{let x=minus*par(a&3);for(let i=0;i<n;i+=2)x^=(a>>i&1)&(a>>(i+1)&1);return x};
 controls.push({type:minus?"minus":"plus",...audit(n,polar,quadratic)});
}
assert(controls.map(x=>x.nullity).join()==="4,4,7,6,8,8,10,10","wrong small controls");
console.log(JSON.stringify({native,controls},null,2));
