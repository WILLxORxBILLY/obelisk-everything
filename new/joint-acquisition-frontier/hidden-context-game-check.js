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

let triA=[1,2,3];let triC;
for(let u of cc){let v=cc.find(v=>B(u,v));if(v!==undefined){triC=[u,v,u^v];break}}
let grid=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>triA[(i+j)%3]^triC[(i+2*j)%3]));
let contexts=grid.concat(grid[0].map((_,j)=>grid.map(row=>row[j])));
let findings=[];
for(const ctx of contexts){if(ctx.reduce((s,x)=>s^x,0)||ctx.some((x,i)=>ctx.some((y,j)=>i!==j&&B(x,y))))throw Error("context");
let one=charged.filter(a=>ctx.every(x=>locset.has(transform(a,x))));let two=[];
for(let a of charged)for(let b of charged)if(ctx.every(x=>locset.has(transform(b,transform(a,x)))))two.push([a,b]);if(one.length||!two.length)throw Error("unexpected");
findings.push({ctx,one:one.length,two:two.length,example:two[0],out:ctx.map(x=>transform(two[0][1],transform(two[0][0],x)))})}
console.log(JSON.stringify({triA,triC,grid,findings}))

function eta(v,w){let z=bit(v&w);for(let i=0;i<8;i++)if((v>>>i)&1)z^=bit(rows[i]&((1<<i)-1)&w);return z}
let signs=contexts.map(ctx=>{let v=0,z=0;for(let x of ctx){z^=eta(v,x);v^=x;}if(v)throw Error("product");return z?-1:1});
if(signs.reduce((p,s)=>p*s,1)!==-1)throw Error("not contextual");
console.log(JSON.stringify({signs,game:"row then col signs",classical:8/9,perfect:1}));
