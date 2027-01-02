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

const masks=settings.filter(s=>s.covered.length).map(s=>({a:s.a,m:s.covered.reduce((m,x)=>m|(1n<<BigInt(Hidx.get(x))),0n)})), all=(1n<<100n)-1n;
const bits=Array.from({length:100},(_,i)=>1n<<BigInt(i)), rowMasks=Array.from({length:10},(_,i)=>1023n<<BigInt(10*i)),colMasks=Array.from({length:10},(_,i)=>Array.from({length:10},(_,j)=>bits[10*j+i]).reduce((a,b)=>a|b,0n));
const cover=bits.map(b=>masks.map((m,i)=>m.m&b?i:-1).filter(i=>i>=0));
function pc(x){let n=0;while(x){x&=x-1n;n++}return n}
let nodes=0,limit=3000000,ans=null,cache=new Map;
function search(R,F,S,d){nodes++;if(nodes>limit)return -1;if(!R){ans=S;return 1;}if(d===0||pc(R)>16*d)return 0;
let row=0,col=0;for(let i=0;i<10;i++){row+=Math.ceil(pc(R&rowMasks[i])/4);col+=Math.ceil(pc(R&colMasks[i])/4)}if(row>4*d||col>4*d)return 0;
let choices=null;for(let i=0;i<100;i++)if(R&bits[i]){let opts=cover[i].filter(j=>!(F&bits[j]));if(!opts.length)return 0;if(!choices||opts.length<choices.length)choices=opts;if(choices.length===1)break}
let ranked=choices.map(i=>({i,n:pc(R&masks[i].m)})).sort((a,b)=>b.n-a.n);
if(d===1){if(ranked[0].n===pc(R)){ans=S.concat(ranked[0].i);return 1}return 0;}
for(let {i,n} of ranked){if(pc(R)-n<=16*(d-1)){let r=search(R&~masks[i].m,F|bits[i],S.concat(i),d-1);if(r!==0)return r;}F|=bits[i];}
return 0;}
for(let k=8;k<=9;k++){nodes=0;let r=search(all&~masks[0].m,bits[0],[0],k-1);console.log(JSON.stringify({k,r,nodes,ans:ans?.map(i=>masks[i].a)}));if(r===1)break;if(r===-1)break;}

const witness=[167,136,13,184,53,138,128,42,113,229];
let W=witness.reduce((r,a)=>r|masks.find(s=>s.a===a).m,0n);if(W!==all)throw Error("witness");
let planes=new Set;for(let a of charged)for(let b of charged)if(B(a,b)){let k=[a,b,a^b].sort((x,y)=>x-y).join(",");if(!q(a^b))throw Error("plane");planes.add(k)}if(planes.size!==1120)throw Error("count");
for(const [sing,odd] of [[ae.filter(Boolean),ac],[ce.filter(Boolean),cc]]){if(sing.length!==5||sing.reduce((s,x)=>s^x,0)!==0)throw Error("sing relation");let ss=new Set;for(let i=0;i<5;i++){let basis=sing.filter((_,j)=>j!==i);if(new Set(span(basis)).size!==16)throw Error("not basis");for(let j=i+1;j<5;j++){if(!B(sing[i],sing[j]))throw Error("not pair");ss.add(sing[i]^sing[j]);}}if(ss.size!==10||odd.some(x=>!ss.has(x)))throw Error("odd orbit");}
let Cbasis=[];for(let v of C)if(v&&!span(Cbasis).includes(v))Cbasis.push(v);
console.log(JSON.stringify({planes:planes.size,CBasis:Cbasis,witness,covered:pc(W),symmetry:"Each block: 5 nonzero singular, relation sum0, any four independent, each pair B1, ten distinct pair sums."}));
