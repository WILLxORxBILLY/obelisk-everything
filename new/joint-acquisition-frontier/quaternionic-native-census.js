const rows=[22,41,73,134,97,146,148,104],bit=x=>{x^=x>>>16;x^=x>>>8;x^=x>>>4;return (0x6996>>>(x&15))&1};
function B(x,y){let z=0;for(let i=0;i<8;i++)if((x>>>i)&1)z^=bit(rows[i]&y);return z}
function q(x){let z=bit(x);for(let i=0;i<8;i++)if((x>>>i)&1)z^=bit(rows[i]&~((1<<(i+1))-1)&x);return z}
function span(bs){let a=[0];for(let v of bs)a=a.concat(a.map(x=>x^v));return a}
let V=Array.from({length:256},(_,i)=>i), a=1,b=2,rem=V.filter(x=>!B(x,a)&&!B(x,b));
const e=rem.find(x=>x&&!q(x)),f=rem.find(x=>x&&!q(x)&&B(e,x)),A=span([a,b,e,f]),C=V.filter(x=>[a,b,e,f].every(y=>!B(x,y)));
let ac=A.filter(q),cc=C.filter(q),ae=A.filter(v=>!q(v)),ce=C.filter(v=>!q(v));
let by=Array(256);for(let u of A)for(let v of C)by[u^v]=[u,v];
const H=ac.flatMap(u=>cc.map(v=>u^v)), local=ae.flatMap(u=>ce.map(v=>u^v)), charged=V.filter(q);
function transform(a,x){return x^(B(a,x)?a:0)}
const Hidx=new Map(H.map((v,i)=>[v,i])),locset=new Set(local);
let settings=charged.map(a=>({a,covered:H.filter(x=>locset.has(transform(a,x)))}));
let histogram={};for(const s of settings)histogram[s.covered.length]=(histogram[s.covered.length]||0)+1;
let singles=H.map(g=>settings.filter(s=>s.covered.includes(g)&&by[transform(s.a,g)].filter(x=>x).length===1).length);
let out={A_basis:[a,b,e,f],A_charged:ac,C_charged:cc,A_even:ae,C_even:ce,hidden:H.length,local:local.length,settingsHistogram:histogram,singleCellMin:Math.min(...singles),singleCellMax:Math.max(...singles),originalPorts:V.slice(0,8).map((_,i)=>by[1<<i])}; console.log(JSON.stringify(out));

let planes=new Map;for(let a of charged)for(let b of charged)if(B(a,b)){let p=[a,b,a^b].sort((x,y)=>x-y);planes.set(p.join(","),p)}
let rad0=new Map,rad1=new Map,counts0=[],counts1=[];
for(const p of planes.values()){let c0=0,c1=0;for(let r=1;r<256;r++)if(p.every(x=>!B(x,r))){let w=span([p[0],p[1],r]).sort((x,y)=>x-y).join(",");let M=q(r)?rad1:rad0;M.set(w,(M.get(w)||0)+1);q(r)?c1++:c0++;}counts0.push(c0);counts1.push(c1)}
let hist=M=>[...M.values()].reduce((h,n)=>(h[n]=(h[n]||0)+1,h),{});if(rad0.size!==7560||rad1.size!==40320||Object.keys(hist(rad0)).join()!=="4"||Object.keys(hist(rad1)).join()!=="1")throw Error("expected");
console.log(JSON.stringify({planes:planes.size,singularComplement:[Math.min(...counts0),Math.max(...counts0)],chargedComplement:[Math.min(...counts1),Math.max(...counts1)],radicalZeroSubspaces:rad0.size,radicalOneSubspaces:rad1.size,rad0WitnessMultiplicity:hist(rad0),rad1WitnessMultiplicity:hist(rad1)}));
