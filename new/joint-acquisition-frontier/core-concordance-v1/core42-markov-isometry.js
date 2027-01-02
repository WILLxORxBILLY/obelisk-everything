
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

const H0=[9,10,12,144,160,192,2304,2560,3072,36864,40960,49152],N0=nullBasis(H0);
const q=(i,x)=>{let a=x&255,b=x>>>8;return i===0?B(E,a,b)^B(U,a,b):eta(E,a,b)^eta(U,a,b)};
const eps=(rows,A)=>+A.some((x,i)=>A.slice(i+1).some(y=>p(x&inv(rows,y))));
const stats=[];
for(const [z,chosen] of [[0,[513,769,4099]],[15,[259,784]],[63,[259,4099,2321,1344]]]){
 const D=z?nullBasis([z]):Array.from({length:16},(_,i)=>1<<i),K=z?nullBasis([...N0,z]):H0, menu=cand.filter(v=>!p(z&v.x));
 const rows=[0,1].flatMap(i=>D.map(d=>Array.from({length:16},(_,k)=>(q(i,d)^q(i,1<<k)^q(i,d^(1<<k)))<<k).reduce((a,b)=>a|b,0)));
 const H=nullBasis(z?[...rows,z]:rows),N=nullBasis(H);
 const nonzeroHit=menu.every(v=>[E,U].every(R=>K.some(k=>C(R,v.x,k))));
 const polarRank=[E,U].map(R=>rank(K.map(h=>K.reduce((m,k,i)=>m+(C(R,h,k)<<i),0))));
 if(!nonzeroHit||polarRank.some(r=>r<6))throw Error("hit proof");
 const good=menu.filter(v=>rank([...H,v.x])===H.length),G=basis(good.map(v=>v.x));
 if(G.length!==H.length||eps(E,N)||eps(U,N))throw Error("isometry span");
 if(chosen.some(x=>!menu.some(v=>v.x===x)||good.some(v=>v.x===x)))throw Error("repair");
 let series=[];for(let k=0;k<=chosen.length;k++){const A=nullBasis([...G,...chosen.slice(0,k)]);series.push({k,rank:16-A.length,bothBlind:A.length*(A.length-1)-eps(E,A)-eps(U,A),A});}
 if(series.at(-1).bothBlind!==0||series.at(-1).rank!==15)throw Error("repair incomplete");
 const S=new Uint8Array(65536);for(const v of menu)S[v.x]=1;
 const goodSet=new Set(good.map(v=>v.x));let counts=[0,0];
 for(const [j,R] of [E,U].entries())for(const v of menu){
  const s=v.x,l=mp(R,s>>>8)+(mp(R,s&255)<<8);let iso=true;
  for(const w of menu)if(p(l&w.x)&&!S[w.x^s]){iso=false;break}
  if(iso!==goodSet.has(s))throw Error("isometry census");
  counts[j]+=+iso;
 }
 stats.push({z,menu:menu.length,H,N,polarRank,count:good.length,counts,chosen,series});
}
console.log(JSON.stringify(stats,null,2));
