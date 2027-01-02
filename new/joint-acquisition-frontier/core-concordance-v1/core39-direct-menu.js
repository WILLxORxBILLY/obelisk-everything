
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

const H=[9,10,12,144,160,192,2304,2560,3072,36864,40960,49152], N=[15,240,3840,61440], R=N, z=15;
const q=(i,x)=>{let a=x&255,b=x>>>8;return i===0?B(E,a,b)^B(U,a,b):eta(E,a,b)^eta(U,a,b)};
for(let i=0;i<2;i++)for(const h of H){if(q(i,h))throw Error("nonzero");for(let j=0;j<16;j++)if(q(i,h)^q(i,1<<j)^q(i,h^(1<<j)))throw Error("radical");}
if(rank(H)!==12||JSON.stringify(nullBasis(H))!==JSON.stringify(N))throw Error("H");
if(rank(H.map(h=>H.reduce((m,k,i)=>m+(C(E,h,k)<<i),0)))!==8||R.some(r=>H.some(h=>C(E,r,h))))throw Error("restriction");
const direct=cand.filter(v=>!p(z&v.x)), co=x=>N.reduce((m,t,i)=>m+(p(t&x)<<i),0), cos={};
for(const v of direct)cos[co(v.x)]=(cos[co(v.x)]||0)+1;
if(direct.length!==12160||rank(Object.keys(cos).map(Number))!==3)throw Error("direct");
const Cb=basis(cand.filter(v=>v.common).map(v=>v.x)), CW=[...Cb], ad=[];
for(const v of [...direct].sort((x,y)=>x.cost-y.cost))if(rank([...CW,v.x])>CW.length){CW.push(v.x);ad.push(v.x);}
if(ad.length!==3||JSON.stringify(nullBasis(CW))!=="[15]")throw Error("minimal placement");
let seed=0x138c0de;const rnd=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0};
const matrix=()=>{const m=Array(16).fill(0);for(let i=0;i<16;i++)for(let j=i+1;j<16;j++)if(rnd()&1){m[i]^=1<<j;m[j]^=1<<i}return m;};
const min={rank:16,eligible:65536};
for(let test=0;test<1024;test++){
 const a=test===0?Array(16).fill(0):matrix(),b=test===1?Array(16).fill(0):matrix(),L=[z], eq=[mp(a,z),mp(b,z)];
 const w=nullBasis(eq).find(x=>R.some(r=>p(r&x)));if(!w)throw Error("first vector");
 L.push(w);eq.push(mp(a,w),mp(b,w));
 while(L.length<4){
  const v=nullBasis(eq).find(x=>rank([...N,...L,x])>rank([...N,...L]));if(!v)throw Error("extension");
  L.push(v);eq.push(mp(a,v),mp(b,v));
 }
 if(rank(L)!==4||rank([...N,...L])!==7||L.some(x=>L.some(y=>p(mp(a,x)&y)||p(mp(b,x)&y))))throw Error("L");
 const W0=nullBasis([...N,...L]);
 const r=rank(W0.map(h=>W0.reduce((m,k,i)=>m+(C(E,h,k)<<i),0)));
 if(W0.length!==9||r<4)throw Error("W0");
 const X=direct.filter(v=>L.every(l=>!p(l&v.x))).map(v=>v.x), XX=basis(X);
 if(XX.length!==12)throw Error("candidate basis");
 min.rank=Math.min(min.rank,r);min.eligible=Math.min(min.eligible,X.length);
}
console.log(JSON.stringify({direct:direct.length,cosets:cos,rankH:H.length,radical:R,additions:ad,trials:1024,min},null,2));
