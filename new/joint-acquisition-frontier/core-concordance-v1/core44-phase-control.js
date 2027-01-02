
const E=[22,41,73,134,97,146,148,104],U=[230,217,185,118,110,157,155,103],ME=[363,235,366,249,129,144,33,399],MU=[252,380,249,366,318,303,33,399];
const wt=n=>{let k=0;while(n){n&=n-1;k++}return k},p=n=>wt(n)&1;
const mp=(rows,x)=>rows.reduce((m,r,i)=>x>>>i&1?m^r:m,0);
const B=(rows,a,b)=>p(mp(rows,a)&b);
const eta=(rows,a,b)=>rows.reduce((z,row,i)=>a>>>i&1?z^((b>>>i&1)^p(row&b&((1<<i)-1))):z,0);
const C=(rows,x,y)=>B(rows,x&255,y>>>8)^B(rows,y&255,x>>>8);
const rank=xs=>{let basis=Array(16).fill(0);for(let x of xs)for(let i=15;i>=0;i--)if(x>>>i&1){if(basis[i])x^=basis[i];else{basis[i]=x;break;}}return basis.filter(Boolean).length};
const basis=xs=>{let ans=[];for(const x of xs)if(rank([...ans,x])>ans.length)ans.push(x);return ans;};
const nullBasis=rows=>{let piv=Array(16).fill(0);for(let x of rows)for(let i=15;i>=0;i--)if(x>>>i&1){if(piv[i])x^=piv[i];else{piv[i]=x;break;}}const out=[];for(let f=0;f<16;f++)if(!piv[f]){let x=1<<f;for(let i=0;i<16;i++)if(piv[i]&&p(piv[i]&x))x^=1<<i;out.push(x);}return out;};
const inv=(rows,z)=>{let l=0,r=0;for(let x=0;x<256;x++){if(mp(rows,x)===(z>>>8))l=x;if(mp(rows,x)===(z&255))r=x;}return l+(r<<8);};
const cand=[];
for(let a=1;a<256;a++)for(let b=1;b<256;b++)if(B(E,a,b)===1&&B(U,a,b)===1&&eta(E,a,b)===eta(U,a,b)){
 const wE=wt(mp(ME,a))+wt(mp(ME,b))+wt(mp(ME,a^b)),wU=wt(mp(MU,a))+wt(mp(MU,b))+wt(mp(MU,a^b));
 cand.push({x:a+(b<<8),cost:Math.max(wE,wU),common:mp(ME,a)===mp(MU,a)&&mp(ME,b)===mp(MU,b)});
}
const cheap=cand.filter(x=>x.cost===6),base=basis([...cheap].sort((a,b)=>+b.common-+a.common).map(x=>x.x));
const annih=nullBasis(base);
const classes=new Map();
for(const z of cand.filter(x=>x.cost===10)){
 const m=annih.reduce((k,y,i)=>k+(p(y&z.x)<<i),0);if(!m)continue;
 if(!classes.has(m)||(!classes.get(m).common&&z.common))classes.set(m,z);
}
const options=[];
for(const [a,x] of classes)for(const [b,y] of classes)if(a<b){
 let space=[...base,x.x,y.x],an=nullBasis(space);if(an.length!==2)throw Error("rank");
 if(p(an[0]&inv(E,an[1]))&&p(an[0]&inv(U,an[1])))options.push({a,b,x,y,an,common:+x.common+ +y.common});
}
options.sort((a,b)=>b.common-a.common);
const lookup=new Map(cand.map(z=>[z.x,z]));
const opt=options[0],panel=[...base,opt.x.x,opt.y.x].map(x=>lookup.get(x));
const result={cheap:cheap.length,cheapRank:base.length,commonCheapRank:rank(cheap.filter(x=>x.common).map(x=>x.x)),classes:[...classes],validPairs:options.length,best:opt,panel,total:panel.reduce((v,x)=>v+x.cost,0),different:panel.filter(x=>!x.common).length};

const receipt=[];
for(const [z,N] of [[15,[15,240,3840]],[63,[15,48,192,3840,61440]]]){
 const W=nullBasis(N),v=inv(E,z);
 const rep=x=>Math.min(x,x^v), X=[...new Set(Array.from({length:1<<W.length},(_,x)=>rep(mp(W,x))))];
 const G=cand.filter(o=>!p(z&o.x)&&rank([...W,o.x])===W.length), generators=[...new Set(G.map(o=>rep(o.x)))], gs=new Set(generators);
 const ell=(R,s)=>mp(R,s>>>8)+(mp(R,s&255)<<8),q=(R,s)=>B(R,s&255,s>>>8);
 const action=(R,s,u)=>u^(p(v&u)?ell(R,s):0)^((p(s&u)^(q(R,s)&p(v&u)))?z:0);
 const diff={same:0,other:0};
 for(const s of X){
  if(q(E,s)!==q(U,s)||gs.has(s)!==(q(E,s)===1)||((ell(E,s)^ell(U,s))!==0&&(ell(E,s)^ell(U,s))!==z))throw Error("chart");
  if(ell(E,s)===ell(U,s))diff.same++;else diff.other++;
  for(const R of [E,U])for(let bit=0;bit<16;bit++){const u=1<<bit; if(action(R,s,u)!==action(R,s^v,u)||action(R,s,action(R,s,u))!==u)throw Error("factor");}
 }
 const dist=new Map([[0,0]]),queue=[0];
 for(let i=0;i<queue.length;i++){const d=queue[i];for(const s of generators){const x=rep(d^s);if(!dist.has(x)){dist.set(x,dist.get(d)+1);queue.push(x)}}}
 const hist={};for(const n of dist.values())hist[n]=(hist[n]||0)+1;
 if(dist.size!==X.length||Math.max(...dist.values())!==2)throw Error("diameter");
 // Every group element against each basis generator, both charts and basis profiles.
 const generatorsBasis=basis([...W]);
 for(const s of X)for(const t of generatorsBasis)for(const R of [E,U])for(let i=0;i<16;i++){const u=1<<i;if(action(R,s,action(R,t,u))!==action(R,s^t,u))throw Error("additivity");}
 receipt.push({z,v,rank:W.length,group:X.length,generators:generators.length,diff,hist,polarRanks:[E,U].map(R=>rank(W.map(h=>W.reduce((m,k,i)=>m+(C(R,h,k)<<i),0))))});
}
console.log(JSON.stringify(receipt,null,2));
