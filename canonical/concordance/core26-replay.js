
// Core XXVI: exact phase lifting of the charge-preserving native transvections.
const parity=n=>{let p=0;while(n){n&=n-1;p^=1}return p};
const bits=(n,d)=>Array.from({length:d},(_,i)=>i).filter(i=>n>>>i&1);
const B=(rows,a,b)=>parity(bits(a,8).reduce((m,i)=>m^rows[i],0)&b);
const E=[22,41,73,134,97,146,148,104],U=[230,217,185,118,110,157,155,103];
const axes=[[63,122],[63,5],[5,69],[188,252],[63,58],[188,134],[69,53],[185,140],[48,53],[134,58],[104,148],[104,252],[67,112],[60,57],[69,28],[223,69]];
const d=16,N=d*d*d, idx=(i,j,k)=>(i*d+j)*d+k;
const flip=(set,key)=>set.has(key)?set.delete(key):set.add(key);
const addTensor=(t,l,m,n)=>{for(const i of bits(l,d))for(const j of bits(m,d))for(const k of bits(n,d))t[idx(i,j,k)]^=1};
function make(rows,a,b){
  if(B(rows,a,b)!==1)throw Error("uncharged");
  const A=Array.from({length:8},(_,i)=>B(rows,1<<i,b)<<i).reduce((x,y)=>x^y,0);
  const D=Array.from({length:8},(_,i)=>B(rows,a,1<<i)<<(i+8)).reduce((x,y)=>x^y,0);
  const L=A^D,s=a+(b<<8), T=x=>x^(parity(x&L)?s:0);
  const forms=Array.from({length:d},(_,i)=>(1<<i)^((s>>>i&1)?L:0));
  const diff=new Uint8Array(N);
  for(let i=0;i<8;i++)for(let j=0;j<8;j++)if(rows[i]>>>j&1){
    addTensor(diff,forms[i],forms[j+8],forms[j+8]);diff[idx(i,j+8,j+8)]^=1;
  }
  const rem=diff.slice();addTensor(rem,A,A,D);addTensor(rem,A,D,D);
  // Bubble-sort the slot factors of each remaining trilinear monomial.
  // Each adjacent swap is exactly a sign-valued 2-cochain coboundary.
  const signs=new Set(),canon=new Uint8Array(N);
  for(let i=0;i<d;i++)for(let j=0;j<d;j++)for(let k=0;k<d;k++)if(rem[idx(i,j,k)]){
    let z=[i,j,k];
    for(let pass=0;pass<2;pass++)for(let n=0;n<2;n++)if(z[n]>z[n+1]){
      if(n===0)flip(signs,"L,"+z[1]+","+z[0]+","+z[2]);
      else flip(signs,"R,"+z[0]+","+z[2]+","+z[1]);
      [z[n],z[n+1]]=[z[n+1],z[n]];
    }
    canon[idx(...z)]^=1;
  }
  if(canon.some(Boolean))throw Error("nonzero normal form");
  const signlist=[...signs].map(s=>s.split(",").map((v,i)=>i?+v:v));
  const sign=(x,y)=>signlist.reduce((p,[side,i,j,k])=>p^((side==="L"?(x>>>i&1)*(x>>>j&1)*(y>>>k&1):(x>>>i&1)*(y>>>j&1)*(y>>>k&1))),0);
  const alpha=(x,y)=>parity(x&A)*parity(y&D)+2*sign(x,y);
  const t=(x,y,z)=>B(rows,x&255,(y>>>8)&(z>>>8));
  const delta=(x,y,z)=>(alpha(y,z)-alpha(x^y,z)+alpha(x,y^z)-alpha(x,y)+16)%4;
  let checks=0;
  for(let i=0;i<d;i++)for(let j=0;j<d;j++)for(let k=0;k<d;k++){
    const x=1<<i,y=1<<j,z=1<<k;
    if(delta(x,y,z)!==2*(t(T(x),T(y),T(z))^t(x,y,z)))throw Error("basis");
    checks++;
  }
  // Full polynomial equality on basis triples is sufficient because both
  // residual exponents divided by 2 are trilinear over F2.
  let seed=0x31415926;
  const prng=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed>>>16};
  for(let n=0;n<2048;n++){
    const x=prng(),y=prng(),z=prng();
    if(delta(x,y,z)!==2*(t(T(x),T(y),T(z))^t(x,y,z)))throw Error("random");
    checks++;
  }
  // Square of the chosen tensorator: compare alternating commutators of
  // its 2-cocycle on all basis pairs. Gauge-specific, not yet categorical action.
  const square=(x,y)=>(alpha(T(x),T(y))+alpha(x,y))%4;
  const squarePairs=[];
  for(let i=0;i<d;i++)for(let j=i+1;j<d;j++){
    const v=(square(1<<i,1<<j)-square(1<<j,1<<i)+4)%4;
    if(v!==0&&v!==2)throw Error("commutator");
    if(v===2)squarePairs.push([i,j]);
  }
  return {A,D,signTerms:signlist.length,checks,squarePairs,signlist};
}
const out=axes.map(([a,b])=>({a,b,E:make(E,a,b),U:make(U,a,b)}));

const totals={same:0,one:0,two:0,checks:0};
for(const r of out){
  const {E,U}=r,ac=E.A===U.A,dc=E.D===U.D;
  totals[ac&&dc?"same":ac||dc?"one":"two"]++;
  for(const c of ["E","U"]){
    const o=r[c],L=o.A^o.D,s=r.a+(r.b<<8),p=s&-s,T=x=>x^(parity(x&L)?s:0);
    const M=new Set(o.squarePairs.map(([i,j])=>i*d+j));
    const get=(i,j)=>i===j?0:+M.has(Math.min(i,j)*d+Math.max(i,j));
    const i=bits(L,d)[0];let w=0;for(let j=0;j<d;j++)w|=get(i,j)<<j;
    for(let j=0;j<d;j++)for(let k=j+1;k<d;k++)
      if(get(j,k)!==(((L>>>j&1)*(w>>>k&1))^((L>>>k&1)*(w>>>j&1))))throw Error("square wedge");
    if(parity(w&s))throw Error("square correction");
    const sm=o.signlist.map(([side,i,j,k])=>side==="L"?[(1<<i)|(1<<j),1<<k]:[1<<i,(1<<j)|(1<<k)]);
    const a=(x,y)=>{let z=0;for(const [m,n] of sm)if((x&m)===m&&(y&n)===n)z^=1;return parity(x&o.A)*parity(y&o.D)+2*(z^(parity(x&p)*parity(y&w)))};
    const beta=(x,y)=>(a(T(x),T(y))+a(x,y))%4;
    const basis=Array.from({length:d},(_,i)=>1<<i),lam0=basis.map(e=>{const h=beta(e,e);if(h%2)throw Error("odd");return h/2});
    const raw=x=>{let q=0,v=0;for(let i=0;i<d;i++)if(x>>>i&1){q=(q+lam0[i]-beta(v,1<<i)+4)%4;v^=1<<i;}return q;};
    const pivot=L&-L,z=(raw(T(pivot))-raw(pivot)+4)%4;
    if(z!==0&&z!==2)throw Error("not character");
    const lam=x=>(raw(x)+(z?2*parity(x&p):0))%4;
    let seed=822863;const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed>>>16};
    for(let j=0;j<256;j++){
      const x=j<16?1<<j:rand(),y=rand();
      if((lam(x)+lam(y)-lam(x^y)+8)%4!==beta(x,y)||lam(T(x))!==lam(x))throw Error("cyclic");
      totals.checks++;
    }
    o.squareCorrection={w,errors:0,ws:0};o.cyclic={correctionP:p,correctionW:w,invariantCharacterRepair:!!z,checked:256};
  }
}
if(totals.same!==4||totals.one!==6||totals.two!==6||totals.checks!==8192)throw Error("census");
console.log(JSON.stringify({totals,fixtures:out},null,2));
