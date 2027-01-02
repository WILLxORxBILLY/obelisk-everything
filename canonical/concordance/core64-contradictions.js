const E=[22,41,73,134,97,146,148,104],U=[230,217,185,118,110,157,155,103],n=8,N=256,wt=x=>{let k=0;while(x){x&=x-1;k++}return k},parity=x=>wt(x)&1,mp=(R,x)=>R.reduce((m,z,i)=>x>>i&1?m^z:m,0),B=(R,a,x)=>parity(mp(R,a)&x);
const results=[];
for(const [name,R] of [["E",E],["U",U]])for(const d of [2]){
 const mons=[1,2,4,8,16,32,64,128,...Array.from({length:255},(_,x)=>x+1).filter(x=>wt(x)>=2&&wt(x)<=d)],D=mons.length,h=D-n,K=h*n;
 const ev=Array.from({length:N},(_,x)=>mons.reduce((m,s,i)=>m|((x&s)===s?1n<<BigInt(i):0n),0n));
 const eq=[],labels=[],rhs=1n<<BigInt(K);
 for(let a=1;a<N;a*=2){
  const g=x=>B(R,a,x)?x^a:x;
  const columns=mons.map(m=>{let v=0n;for(let x=m;;x=(x-1)&m){v^=ev[g(x)];if(!x)break}return v});
  for(let i=0;i<h;i++){
   const bit=1n<<BigInt(n+i);let L=[];for(let l=0;l<h;l++)if(columns[n+l]&bit)L.push(l);
   for(let j=0;j<n;j++){let row=0n;for(const l of L)row^=1n<<BigInt(l*n+j);const gj=g(1<<j);for(let k=0;k<n;k++)if(gj>>k&1)row^=1n<<BigInt(i*n+k);if(columns[j]&bit)row^=rhs;eq.push(row);labels.push({a,i:mons[n+i],j});}
  }
 }
 const piv=new Map;let bad=false,proof=0n;for(let ri=0;ri<eq.length;ri++){let x=eq[ri],w=1n<<BigInt(ri);while(x){const p=x.toString(2).length-1;if(p===K){ // augmented highest, eliminate on coefficient part instead
    const c=x^rhs;if(!c){bad=true;proof=w;break}const q=c.toString(2).length-1;if(piv.has(q)){x^=piv.get(q).x;w^=piv.get(q).w;}else{piv.set(q,{x,w});break}
   } else if(piv.has(p)){x^=piv.get(p).x;w^=piv.get(p).w;}else{piv.set(p,{x,w});break}}
 if(bad)break;
 }
 results.push({name,d,D,unknown:K,equations:eq.length,rankProcessed:piv.size,inconsistent:bad,proof:labels.filter((_,i)=>proof>>BigInt(i)&1n),size:labels.filter((_,i)=>proof>>BigInt(i)&1n).length,check:eq.reduce((s,x,i)=>s^(proof>>BigInt(i)&1n?x:0n),0n)===rhs});
}
console.log(JSON.stringify(results,null,2));