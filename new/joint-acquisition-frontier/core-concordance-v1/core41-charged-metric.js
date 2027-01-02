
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

const H=[9,10,12,144,160,192,2304,2560,3072,36864,40960,49152],N=[15,240,3840,61440],co=x=>N.reduce((m,z,i)=>m+(p(z&x)<<i),0);
function dists(menu){const a=new Int32Array(65536);for(const v of menu)a[v.x]=1;for(let k=1;k<65536;k*=2)for(let i=0;i<65536;i+=2*k)for(let j=0;j<k;j++){const u=a[i+j],v=a[i+j+k];a[i+j]=u+v;a[i+j+k]=u-v}return Array.from(a,x=>(menu.length-x)/2);}
const stats={};
for(const [z,menu] of [[0,cand],[15,cand.filter(v=>!p(15&v.x))],[63,cand.filter(v=>!p(63&v.x))]]){
 const D=dists(menu),hist={},cos={};for(const d of D)hist[d]=(hist[d]||0)+1;for(const v of menu)cos[co(v.x)]=(cos[co(v.x)]||0)+1;
 const tab=Array.from({length:16},(_,m)=>mp(N,m)),NS=new Set([...tab,...tab.map(x=>x^z)]),A=Object.keys(cos).map(Number),bad=[];let nBest=Infinity;
 for(let d=1;d<16;d++)for(let e=1;e<16;e++){if(!D[tab[d]]||!D[tab[e]]||!D[tab[d^e]])continue;const possible=A.some(x=>!p(d&x)&&p(e&x));const gap=D[tab[e]]+D[tab[d^e]]-D[tab[d]];
  if(possible!==(gap>0))throw Error("interval mismatch");if(!possible)bad.push([d,e]);else nBest=Math.min(nBest,gap);
 }
 const outside=D.filter((x,i)=>!NS.has(i)),lo=Math.min(...outside),hi=Math.max(...outside),nDist=tab.map(x=>D[x]).filter(Boolean),nLo=Math.min(...nDist),nHi=Math.max(...nDist);
 const bounds=[2*lo-nHi,nLo+lo-hi,2*lo-hi],lower=Math.min(nBest,...bounds);
 let witness=null;
 for(const d of tab){if(!D[d])continue;for(let e=1;e<65536;e++)if(D[e]&&D[d^e]&&D[e]+D[d^e]-D[d]===lower){witness=[d,e,D[d],D[e],D[d^e]];break}if(witness)break}
 if(!witness)throw Error("gap not attained");
 stats[z]={size:menu.length,hist,cos,bad,nBest,lo,hi,nLo,nHi,bounds,lower,witness};
}
console.log(JSON.stringify(stats,null,2));
