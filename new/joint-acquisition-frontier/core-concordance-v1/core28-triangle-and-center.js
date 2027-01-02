// Run from the core-concordance-v1 directory:
// node core26-replay.js | node core28-triangle-and-center.js
const fixtures=JSON.parse(require("node:fs").readFileSync(0,"utf8")).fixtures;
const prior=require("./core27-receipt.json");
const oldSolutions={E:prior.checks.E.solution,U:prior.checks.U.solution};

const parity=n=>{let p=0;while(n){n&=n-1;p^=1}return p};
const d=16,dim=120,axes=fixtures.map(x=>x.a+(x.b<<8));
const pairidx=Array.from({length:d},()=>Array(d).fill(-1));let c=0;for(let i=0;i<d;i++)for(let j=i+1;j<d;j++){pairidx[i][j]=pairidx[j][i]=c++}
const bits=n=>{const z=[];while(n){let i=31-Math.clz32(n&-n);z.push(i);n&=n-1;}return z;};
const wedge=(x,y)=>{let z=0n;for(const i of bits(x))for(const j of bits(y))if(i!==j)z^=1n<<BigInt(pairidx[i][j]);return z};
function solve(chart){
 const ops=fixtures.map((r,i)=>{
  const o=r[chart],L=o.A^o.D,s=axes[i],p=s&-s,w=o.squareCorrection.w;
  const sm=o.signlist.map(([side,i,j,k])=>side==="L"?[(1<<i)|(1<<j),1<<k]:[1<<i,(1<<j)|(1<<k)]);
  const a=(x,y)=>{let z=0;for(const [m,n] of sm)if((x&m)===m&&(y&n)===n)z^=1;return parity(x&o.A)*parity(y&o.D)+2*(z^(parity(x&p)*parity(y&w)))};
  const memo=new Map();
  const comm=(x,y)=>{const k=x*65536+y;if(!memo.has(k))memo.set(k,(a(x,y)-a(y,x)+4)%4);return memo.get(k)};
  return {L,T:x=>x^(parity(x&L)?s:0),comm};
 });
 function path(word,x,y){
   let m=0n,v=0;
   for(const i of word){const o=ops[i];m^=wedge(x,y)<<BigInt(i*dim);v+=o.comm(x,y);x=o.T(x);y=o.T(y)}
   return {m,v:v%4,x,y};
 }
 const system=[];const piv=new Map(),meta=[],stats={square:0,commute:0,braid:0,nonzero:0,nonzeroPairs:0,triangle:0};let unsat=null;
 const relations=[];
 for(let i=0;i<16;i++)relations.push({l:[i,i],r:[],type:"square",pair:[i,i]});
 for(let i=0;i<16;i++)for(let j=i+1;j<16;j++){const hot=parity(ops[i].L&axes[j]); relations.push({l:hot?[i,j,i]:[i,j],r:hot?[j,i,j]:[j,i],type:hot?"braid":"commute",pair:[i,j]});}
 for(let i=0;i<16;i++)for(let j=i+1;j<16;j++)for(let k=j+1;k<16;k++)if(parity(ops[i].L&axes[j])&&parity(ops[i].L&axes[k])&&parity(ops[j].L&axes[k]))relations.push({l:[i,j,k,j,i,j,k,j],r:[],type:'triangle',pair:[i,j,k]});
 for(const rel of relations){
  stats[rel.type]++;let nz=0;
  for(let i=0;i<d;i++)for(let j=i+1;j<d;j++){
   const a=path(rel.l,1<<i,1<<j),b=path(rel.r,1<<i,1<<j);
   if(a.x!==b.x||a.y!==b.y)throw Error("grade relation");
   const v=(a.v-b.v+4)%4;if(v%2)throw Error("noncocycle");
   if(v) {stats.nonzero++;nz++;}
   let m=a.m^b.m, rhs=v/2, witness=1n<<BigInt(meta.length);
   meta.push({pair:rel.pair,rel:rel.type,i,j,rhs});system.push({m,rhs});
   while(m){const p=m&-m,old=piv.get(p);if(!old){piv.set(p,{m,rhs,witness});break}m^=old.m;rhs^=old.rhs;witness^=old.witness;}
   if(!m&&rhs&&!unsat){unsat=meta.filter((_,i)=>(witness>>BigInt(i))&1n);}
  }
  if(nz)stats.nonzeroPairs++;
  rel.nonzero=nz;
 }
 let solution=null;
 if(!unsat){let x=0n;const sorted=[...piv.entries()].sort(([a],[b])=>a>b?-1:1);for(const [p,o] of sorted){let v=o.m&x,t=0;while(v){v&=v-1n;t^=1;}if(t!==o.rhs)x|=p;}solution=x.toString(16);}
 return {system,meta,stats,rank:piv.size,equations:meta.length,unsat,solution,relations:relations.map(({type,pair,nonzero})=>({type,pair,nonzero}))};
}
const checks={E:solve("E"),U:solve("U")};


function test(system,solution){let x=BigInt("0x"+solution),bad=0;for(const {m,rhs} of system){let v=m&x,p=0;while(v){v&=v-1n;p^=1}if(p!==rhs)bad++;}return bad;}
const old=oldSolutions;
const v={};
for(const c of ["E","U"]){const r=checks[c];v[c]={stats:r.stats,rank:r.rank,equations:r.equations,unsat:r.unsat,solution:r.solution,oldFailures:test(r.system,old[c]),newFailures:r.solution?test(r.system,r.solution):null,relations:r.relations.filter(q=>q.type==="triangle")};}

function center(b){
 const n=1<<b,mask=n-1,bits=x=>{let z=0;while(x){z++;x&=x-1}return z};
 const t=(x,y,z)=>bits(x[0]&y[1]&z[1])%2;
 const h=(z,y)=> (bits(z[0]&y[1])+2*(bits(z[2]&y[0])+bits(z[3]&y[1])))%4;
 const grades=Array.from({length:n*n},(_,i)=>[i&mask,i>>>b]);
 const labels=Array.from({length:n**4},(_,i)=>[i&mask,(i>>>b)&mask,(i>>>(2*b))&mask,i>>>(3*b)]);
 const fuse=(x,y)=>[x[0]^y[0],x[1]^y[1],x[2]^y[2]^(x[1]&y[1]),x[3]^y[3]^(x[0]&y[0])];
 const z4=x=>Array.from({length:2*b},(_,i)=>i<b?((x[0]>>>i)&1)+2*((x[3]>>>i)&1):((x[1]>>>(i-b))&1)+2*((x[2]>>>(i-b))&1));
 const q=x=>{const z=z4(x);let v=0;for(let i=0;i<b;i++)v+=z[i]*z[i+b];return v%4;}
 let hex=0,fusion=0,twist=0;
 for(const x of labels){if(q(x)!==h(x,x))throw Error("twist");twist++;
 for(const y of grades)for(const z of grades){if((h(x,y)+h(x,z)-h(x,[y[0]^z[0],y[1]^z[1]])+8)%4!==2*t(x,y,z))throw Error("hex");hex++;}
 for(const y of labels){const w=fuse(x,y),a=z4(x),b=z4(y),c=z4(w);if(c.some((v,i)=>v!==(a[i]+b[i])%4))throw Error("carry");for(const z of grades){if(h(w,z)!==(h(x,z)+h(y,z)+2*t(z,x,y))%4)throw Error("fusion");fusion++;}}}
 return {b,labels:labels.length,hex,fusion,twist};
}

if(v.E.newFailures!==0||v.U.newFailures!==0||v.E.rank!==1797||v.U.rank!==1799)throw Error("triangle");
console.log(JSON.stringify({triangles:v,center:[center(1),center(2)]},null,2));