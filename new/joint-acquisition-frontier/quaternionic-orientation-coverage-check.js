const rows=[22,41,73,134,97,146,148,104],bit=x=>{x^=x>>>16;x^=x>>>8;x^=x>>>4;return (0x6996>>>(x&15))&1};
function B(x,y){let z=0;for(let i=0;i<8;i++)if((x>>>i)&1)z^=bit(rows[i]&y);return z}
function q(x){let z=bit(x);for(let i=0;i<8;i++)if((x>>>i)&1)z^=bit(rows[i]&~((1<<(i+1))-1)&x);return z}
function pc(x){let n=0;while(x){x&=x-1;n++}return n}
const V=Array.from({length:256},(_,i)=>i), P=V.filter(q),mons=V.filter(v=>v&&pc(v)<=3),bits=mons.map((_,i)=>1n<<BigInt(i));
function evalRow(v){return mons.reduce((s,m,i)=>(v&m)===m?s|bits[i]:s,0n)}
let polys=V.map(evalRow),rules=V.filter(v=>!q(v)&&v).map(v=>[polys[v],0]);
let triples=new Set;
for(let a of P)for(let b of P)if(B(a,b)){let p=[a,b,a^b].sort((x,y)=>x-y);triples.add(p.join(","))}
for(let p of triples){let [a,b,c]=p.split(",").map(Number);rules.push([polys[a]^polys[b]^polys[c],1])}
let pivots=Array(mons.length).fill(null),rank=0;
for(let [r,b] of rules){for(let i=mons.length-1;i>=0;i--)if(r&bits[i]){if(pivots[i]){r^=pivots[i][0];b^=pivots[i][1]}else{rank++;pivots[i]=[r,b];r=0n;b=0;break}}if(r===0n&&b)throw Error("inconsistent")}
console.log(JSON.stringify({variables:mons.length,singular:135,planes:triples.size,rank,kernel:mons.length-rank}));

function cubic(g,h,k){let f=bit(g&h&k);for(let i=0;i<8;i++)if(((g&h)>>>i)&1)f^=bit(rows[i]&~((1<<(i+1))-1)&k);return f}
const cycle=[[-1,0,0,2],[-1,1,0,0],[-1,1,1,2],[1,1,2,1],[-1,1,2,2],[-1,1,3,2],[-1,1,4,2],[-1,1,5,2],[-1,1,6,2],[1,2,1,2],[1,2,3,1]];
let oriented=0,pairing={};for(let a of P)for(let b of P)if(B(a,b)){let v=g=>((g&1)?a:0)^((g&2)?b:0);let n=cycle.reduce((s,[c,g,h,k])=>s+c*cubic(v(g),v(h),v(k)),0);if(!(n&1))throw Error("cycle");pairing[n]=(pairing[n]||0)+1;oriented++}
let max=0,hist={};for(let x=1;x<256;x++){let n=V.filter(v=>v&&!q(v)&&B(x,v)).length;max=Math.max(max,n);hist[n]=(hist[n]||0)+1;}if(max!==72)throw Error("nappe");
console.log(JSON.stringify({oriented,pairingNumerators:pairing,nappeMarkedSingularAxisCounts:hist,max,markedSectors:max*56}));

let sr={};for(let r of V)if(r&&!q(r)){let cnt=0;for(let ps of triples){let p=ps.split(",").map(Number);if(p.every(x=>!B(x,r)))cnt++}if(cnt!==224)throw Error("rad frequency");sr[r]=cnt/4;}
console.log(JSON.stringify({sectorsPerSingularAxis:[...new Set(Object.values(sr))]}))

const planeList=[...triples].map(s=>s.split(",").map(Number));let h={};
for(let t=1;t<256;t++){let n=planeList.filter(p=>p.every(x=>!B(t,x))).length;let k=q(t)+":"+n;h[k]=(h[k]||0)+1;}
console.log(JSON.stringify({twistedPlaneCoverage:h}));
