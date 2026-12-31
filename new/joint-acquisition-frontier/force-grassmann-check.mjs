// Force-entropy law for composition-affine families, exact combinatorial checks.
const fact=n=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a};
const choose=(n,k)=>fact(n)/fact(k)/fact(n-k);
function M(r){if(r===0)return 1n;let a=1n<<BigInt(r*(r-1)/2);for(let j=1;j<=Math.floor((r-1)/2);j++){let d=1n<<BigInt(2*j);a=a*(d-1n)/d;}return a/fact(r)}
function D(n){let x=0n;for(let k=0;k<=n;k++)x+=(k%2?-1n:1n)*choose(n,k)*M(n-k);return x}
function count(r,a){if(a===0)return 1n;let total=0n;const sizes=[];function rec(s,left,rem){if(!left){let den=fact(rem),num=fact(r);const counts={};for(const b of sizes){den*=fact(b);num*=D(b);counts[b]=(counts[b]||0)+1}for(const k of Object.values(counts))den*=fact(k);if(num%den)throw Error("noninteger");total+=num/den;return}for(let v=s;v<=rem-4*(left-1);v++){sizes.push(v);rec(v,left-1,rem-v);sizes.pop()}}rec(4,a,r);return total}
const rows=[];for(let r=1;r<=20;r++){let a=Math.floor(r/4);let countMax=count(r,a);if(r%4===0&&countMax!==fact(r)/(fact(4)**BigInt(a)*fact(a)))throw Error("partition count");rows.push({r,maxAffineDimension:a,frames:M(r).toString(),disjointFrames:D(r).toString(),maxFamiliesThroughReference:countMax.toString()})}
for(let r=4;r<=7;r++)if(BigInt(rows[r-1].maxFamiliesThroughReference)!==M(r)-1n)throw Error("all lines");
if(rows[7].maxFamiliesThroughReference!=="35")throw Error("rank8");
const entropy=[];for(let a=1;a<=5;a++){let n=64n**BigInt(a)-43n**BigInt(a),d=64n**BigInt(a);const r=4*a,q=r-1,Q=1n<<BigInt(q),N=(Q-1n)*(Q-2n)*(Q-4n);const num=n*Q**3n,den=d*N;entropy.push({a,r,unconditioned:[n.toString(),d.toString()],conditional:[num.toString(),den.toString()],conditionalDecimal:Number(num)/Number(den)})}

// Exhaust all unordered two-label deterministic partitions (including constant).
const pnum=21,pden=64;
let metrics=[];
for(let mask=1;mask<16;mask+=2){ // canonical orientation includes word 00
 const cells=[[],[]];for(let x=0;x<4;x++)cells[(mask>>x&1)?0:1].push(x);
 let errorNum=0,H=0,U=0;
 for(let b=0;b<4;b++){let wt=(b&1)+((b>>1)&1),mass=pnum**wt*(pden-pnum)**(2-wt);
 for(const cell of cells){if(!cell.length)continue;let ones=0;for(let x of cell){let u=x&b;ones+=((u&1)^((u>>1)&1))}
 let zeros=cell.length-ones;errorNum+=mass*Math.min(ones,zeros);let m=(zeros-ones)/cell.length,u=ones/cell.length;
 let h=u===0||u===1?0:-u*Math.log2(u)-(1-u)*Math.log2(1-u);
 H+=mass*cell.length*h/(4*pden*pden);U+=mass*cell.length*(1-m*m)/(4*pden*pden)
 }}
 metrics.push({mask,cells,errorNumerator:errorNum,errorDenominator:4*pden*pden,error:errorNum/(4*pden*pden),entropy:H,defect:U});
}
metrics.sort((a,b)=>a.error-b.error);
if(metrics[0].errorNumerator!==2*pnum*pden-pnum*pnum)throw Error("prediction optimum");
const lin=metrics.filter(x=>x.cells[0].length===2).sort((a,b)=>a.error-b.error)[0];
if(lin.errorNumerator!==2*pnum*pden||!(metrics[0].entropy>lin.entropy&&metrics[0].defect>lin.defect))throw Error("objective reversal");
console.log(JSON.stringify({rows,entropy,metrics},null,2));