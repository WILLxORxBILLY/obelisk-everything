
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

const conf=[
 {z:15,
  grade:[784,515,13285,515,13285,1344,515,1344,515,259,1344,259,1344,13077,259,13077,259,784,4880,259,11493,259,11493,1344,259,1344,259,515,1344,515,1344,11285,515,11285,515,4880,261,784,41222,784,41222,20742,784,20742,784,261,16643,4880,57615,4880,57615,4367,4880,4367,4880,16643],
  Eedges:[[259,20496],[515,790]],Uedges:[[515,787],[259,21478]],Uconj:{a:259,edge:[515,787]},e:20486,u:21478},
 {z:63,
  grade:[4099,14609,8438,14609,8438,8198,14609,8198,14609,4099,16643,1344,32009,1344,32009,32246,1344,32246,1344,16643,259,14609,52489,14609,52489,52486,14609,52486,14609,259,261,14609,20998,14609,20998,20742,14609,20742,14609,261,259,2324,21232,2324,21232,20976,2324,20976,2324,259],
  Eedges:[[2051,22804],[2051,2321]],Uedges:[[259,10566]],Uconj:null,e:20485,u:10309}
];



const pairs=[{"type":"X","i":0,"x":256,"best":{"s":37992,"t":38248,"sign":1,"cost":16},"corrected":3584},{"type":"Z","i":0,"x":22,"best":{"s":12298,"t":12316,"sign":1,"cost":16},"corrected":230},{"type":"X","i":1,"x":512,"best":{"s":37992,"t":38504,"sign":1,"cost":16},"corrected":3328},{"type":"Z","i":1,"x":41,"best":{"s":12293,"t":12332,"sign":1,"cost":16},"corrected":217},{"type":"X","i":2,"x":1024,"best":{"s":36968,"t":37992,"sign":1,"cost":16},"corrected":2816},{"type":"Z","i":2,"x":73,"best":{"s":12297,"t":12352,"sign":1,"cost":16},"corrected":185},{"type":"X","i":3,"x":2048,"best":{"s":37992,"t":40040,"sign":1,"cost":16},"corrected":1792},{"type":"Z","i":3,"x":134,"best":{"s":12298,"t":12428,"sign":1,"cost":12},"corrected":118},{"type":"X","i":4,"x":4096,"best":{"s":9482,"t":13578,"sign":1,"cost":16},"corrected":57344},{"type":"Z","i":4,"x":97,"best":{"s":2577,"t":2672,"sign":1,"cost":20},"corrected":110},{"type":"X","i":5,"x":8192,"best":{"s":6661,"t":14853,"sign":1,"cost":16},"corrected":53248},{"type":"Z","i":5,"x":146,"best":{"s":1320,"t":1466,"sign":1,"cost":20},"corrected":157},{"type":"X","i":6,"x":16384,"best":{"s":12298,"t":28682,"sign":1,"cost":12},"corrected":45056},{"type":"Z","i":6,"x":148,"best":{"s":37992,"t":38140,"sign":1,"cost":12},"corrected":155},{"type":"X","i":7,"x":32768,"best":{"s":14597,"t":47365,"sign":1,"cost":16},"corrected":28672},{"type":"Z","i":7,"x":104,"best":{"s":26772,"t":26876,"sign":1,"cost":12},"corrected":103}],mix=[{"i":0,"b":1,"n":32,"best":{"x":259,"cost":14,"common":false}},{"i":1,"b":2,"n":32,"best":{"x":515,"cost":14,"common":false}},{"i":2,"b":4,"n":32,"best":{"x":1027,"cost":14,"common":false}},{"i":3,"b":8,"n":32,"best":{"x":2051,"cost":14,"common":false}},{"i":4,"b":16,"n":32,"best":{"x":4099,"cost":14,"common":false}},{"i":5,"b":32,"n":32,"best":{"x":8195,"cost":14,"common":false}},{"i":6,"b":64,"n":32,"best":{"x":16389,"cost":6,"common":true}},{"i":7,"b":128,"n":32,"best":{"x":32777,"cost":14,"common":true}}];
const row=conf.find(x=>x.z===63),ew=e=>Array.from({length:6},()=>e).flat(),correction=[];
for(const e of row.Eedges)correction.push(...ew(e));for(const e of row.Uedges)correction.push(...ew(e));if(row.Uconj){const {a,edge}=row.Uconj;correction.push(a,...ew(edge),a,a,a)}
const sel=[...correction,...row.grade];
const run=(R,word,j)=>{let vec=Array(256).fill(0n);vec[j]=1n;for(const s of word){const a=s&255,b=s>>>8,ph=mp(R,a);let nv=vec.slice();for(let x=0;x<256;x++)if(vec[x])nv[x^b]+=(p(ph&x)?-vec[x]:vec[x]);vec=nv;}return vec};
let checks=0;for(const p0 of pairs){
 const {s,t,sign}=p0.best;if(sign!==1||!lookup.has(s)||!lookup.has(t)||s^t^p0.x)throw Error("pair");
 const elementary=[s,s,t,t,t,t,t,t],word=p0.type==="Z"?[...sel,...elementary,...sel]:elementary,den=1n<<BigInt(word.length/2);
 for(const R of [E,U])for(let j=0;j<256;j++){const vec=run(R,word,j),target=p0.type==="X"?j^(1<<p0.i):j,phase=p0.type==="Z"&&(j>>>p0.i&1)?-1n:1n;if(vec.some((x,i)=>x!==(i===target?den*phase:0n)))throw Error("bank");checks++}
}
const mixword=mix.map(o=>o.best.x);
let flatChecks=[];for(let k=1;k<=8;k++){const ee=run(E,mixword.slice(0,k),0),uu=run(U,mixword.slice(0,k),0);if(ee.some((x,i)=>x!==uu[i]||(i<1<<k?x*x!==1n:x!==0n)))throw Error("flat");flatChecks.push({k,count:1<<k,amps:ee.slice(0,1<<k).map(x=>x.toString()).join(",")})}
console.log(JSON.stringify({checks,mixword,flatChecks:flatChecks.map(({k,count})=>({k,count})),words:pairs.map(p=>({type:p.type,i:p.i,s:p.best.s,t:p.best.t,quarters:p.type==="Z"?180:8}))},null,2));
