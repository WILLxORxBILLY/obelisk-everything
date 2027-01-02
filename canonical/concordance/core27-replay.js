// Usage: node core26-replay.js | node core27-replay.js
const fixtures=JSON.parse(require("node:fs").readFileSync(0,"utf8")).fixtures;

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
 const system=[];const piv=new Map(),meta=[],stats={square:0,commute:0,braid:0,nonzero:0,nonzeroPairs:0};let unsat=null;
 const relations=[];
 for(let i=0;i<16;i++)relations.push({l:[i,i],r:[],type:"square",pair:[i,i]});
 for(let i=0;i<16;i++)for(let j=i+1;j<16;j++){const hot=parity(ops[i].L&axes[j]); relations.push({l:hot?[i,j,i]:[i,j],r:hot?[j,i,j]:[j,i],type:hot?"braid":"commute",pair:[i,j]});}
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
const verify={E:test(checks.E.system,checks.E.solution),U:test(checks.U.system,checks.U.solution)};
function joint(commonOnly){
 const piv=new Map(),meta=[];let first=null,rank=0,processed=0;
 const typeMap=new Map(checks.E.relations.map(r=>[r.pair.join(","),r.type]));
 const typeMapU=new Map(checks.U.relations.map(r=>[r.pair.join(","),r.type]));
 for(const c of ["E","U"])for(let n=0;n<checks[c].system.length;n++){
   const info=checks[c].meta[n];if(commonOnly&&typeMap.get(info.pair.join(","))!==typeMapU.get(info.pair.join(",")))continue;
   let {m,rhs}=checks[c].system[n],wit=1n<<BigInt(meta.length);meta.push({...info,chart:c});processed++;
   while(m){const p=m&-m,old=piv.get(p);if(!old){piv.set(p,{m,rhs,wit});break}m^=old.m;rhs^=old.rhs;wit^=old.wit;}
   if(!m&&rhs&&!first)first=meta.filter((_,i)=>(wit>>BigInt(i))&1n);
 }
 let sol=null;if(!first){let x=0n;for(const [p,o] of [...piv.entries()].sort(([a],[b])=>a>b?-1:1)){let v=o.m&x,t=0;while(v){v&=v-1n;t^=1}if(t!==o.rhs)x|=p;}sol=x.toString(16);}
 return {equations:processed,rank:piv.size,unsat:first,solution:sol};
}
const j=joint(false),k=joint(true);
if(verify.E!==0||verify.U!==0||!j.unsat||!k.unsat)throw Error("relation proof");
if(checks.E.rank!==1760||checks.U.rank!==1756||j.unsat.length!==31)throw Error("census");
let ms=0n,rs=0;
for(const row of j.unsat){const key=checks[row.chart].meta.findIndex(z=>z.i===row.i&&z.j===row.j&&z.rel===row.rel&&z.pair[0]===row.pair[0]&&z.pair[1]===row.pair[1]);if(key<0)throw Error("witness row");const eq=checks[row.chart].system[key];ms^=eq.m;rs^=eq.rhs;}
if(ms!==0n||rs!==1)throw Error("witness");
console.log(JSON.stringify({verify,j,k,checks:Object.fromEntries(Object.entries(checks).map(([n,r])=>[n,{...r,system:undefined,meta:undefined}]))},null,2));
