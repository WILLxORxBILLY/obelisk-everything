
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

const ell=(R,s)=>mp(R,s>>>8)+(mp(R,s&255)<<8),Cmap=x=>x^inv(E,ell(E,x)^ell(U,x));
const signed=(R,word,x)=>{let sign=0;for(const s of word)if(C(R,s,x)){sign^=B(R,s&255,x>>>8);x^=s}return [x,sign]};
const conf=[
 {z:15,
  grade:[784,515,13285,515,13285,1344,515,1344,515,259,1344,259,1344,13077,259,13077,259,784,4880,259,11493,259,11493,1344,259,1344,259,515,1344,515,1344,11285,515,11285,515,4880,261,784,41222,784,41222,20742,784,20742,784,261,16643,4880,57615,4880,57615,4367,4880,4367,4880,16643],
  Eedges:[[259,20496],[515,790]],Uedges:[[515,787],[259,21478]],Uconj:{a:259,edge:[515,787]},e:20486,u:21478},
 {z:63,
  grade:[4099,14609,8438,14609,8438,8198,14609,8198,14609,4099,16643,1344,32009,1344,32009,32246,1344,32246,1344,16643,259,14609,52489,14609,52489,52486,14609,52486,14609,259,261,14609,20998,14609,20998,20742,14609,20742,14609,261,259,2324,21232,2324,21232,20976,2324,20976,2324,259],
  Eedges:[[2051,22804],[2051,2321]],Uedges:[[259,10566]],Uconj:null,e:20485,u:10309}
];
const receipts=[];
for(const row of conf){const {z,grade,Eedges,Uedges,Uconj,e,u}=row,v=inv(E,z),D=nullBasis([z]),correction=[];
 function edgeWord(edge,silent){const [a,b]=edge;if(C(silent,a,b)||!C(silent===E?U:E,a,b))throw Error("edge phase");const word=Array.from({length:6},()=>[a,b]).flat();for(const R of [E,U])for(const x of D){const [y,p0]=signed(R,word,x);if(y!==x||p0!==(R===silent?C(R,a^b,x):0))throw Error("edge signed");}return word;}
 for(const e of Eedges)correction.push(...edgeWord(e,E));for(const e of Uedges)correction.push(...edgeWord(e,U));
 if(Uconj){const {a,edge}=Uconj;correction.push(a,...edgeWord(edge,U),a,a,a)}
 const word=[...correction,...grade];if(word.some(s=>!lookup.has(s)||p(s&z)))throw Error("invalid label");
 let checks=0;
 for(const R of [E,U])for(let x=0;x<65536;x++)if(!p(z&x)){
  const [y,sg]=signed(R,grade,x),[c,sp]=signed(R,correction,x),[f,fp]=signed(R,word,x);
  const target=R===E?x:Cmap(x),t=R===E?e:u;
  if(y!==target||sg!==C(R,t,x)||c!==x||sp!==sg||f!==target||fp)throw Error("signed calibration");
  checks++;
 }
 receipts.push({z,gradeCalls:grade.length,signCorrection:correction.length,total:word.length,checks,word,tariff:word.reduce((n,s)=>n+lookup.get(s).cost,0)})
}
console.log(JSON.stringify(receipts,null,2));
