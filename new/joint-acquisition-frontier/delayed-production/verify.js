function wedge(x,y,d){let z=0n,k=0n;for(let i=0;i<d;i++)for(let j=i+1;j<d;j++,k++){let b=((x>>BigInt(i)&1n)*(y>>BigInt(j)&1n))^((x>>BigInt(j)&1n)*(y>>BigInt(i)&1n));if(b)z|=1n<<k}return z}
function parity(x){let y=0;while(x){x&=x-1n;y^=1}return y}
function top(x){return x.toString(2).length-1}
function rnk(rows){let M=new Map;for(let r of rows){while(r){let p=top(r);if(!M.has(p)){M.set(p,r);break}r^=M.get(p)}}return M.size}
function model(D){let m=D*(D+1)/2,q=Array.from({length:D+1},(_,i)=>1n<<BigInt(i)),basis=new Map,ws=[];for(let n=D;n<=D+m;n++){let w=wedge(q[n],q[n-D],D+1);ws.push(w);q.push(q[n]^q[n-D]);if(n===D+m)break;let rhs=1;while(w){let p=top(w),old=basis.get(p);if(!old){basis.set(p,[w,rhs]);break}w^=old[0];rhs^=old[1]}}
if(basis.size!==m)throw Error("not cyclic");
let z=0n;for(let k=0;k<m;k++){let [w,r]=basis.get(k);let b=r^parity(w&z);if(b)z|=1n<<BigInt(k)}
let rows=Array(D+1).fill(0n),k=0;for(let i=0;i<=D;i++)for(let j=i+1;j<=D;j++,k++){if(z>>BigInt(k)&1n){rows[i]|=1n<<BigInt(j);rows[j]|=1n<<BigInt(i)}}
let next=parity(ws.at(-1)&z);if(next!==Number(D%3===1))throw Error("next");
if(ws.slice(0,-1).some(w=>!parity(w&z)))throw Error("prefix");
if(D%3===1)for(let i=0;i<=D;i++)for(let j=0;j<=D;j++)if(Number(rows[i]>>BigInt(j)&1n)!==Number(i%3!==j%3))throw Error("triangle");
return {D,rank:rnk(rows),max:D%3===1?"infinity":m,rows:D<=12?rows.map(String):undefined}}
let results=[];for(let D=1;D<=36;D++)results.push(model(D));
const masks=[22,41,73,134,97,146,148,104];
function pop(a){let n=0;while(a){a&=a-1;n++}return n}
function B(a,b){let z=0;for(let i=0;i<8;i++)if(a>>i&1)z^=masks[i];return pop(z&b)%2}
let fixture=[];for(const [bank,x,y] of [["E",1,2],["U",14,13]]){for(let D=1;D<=36;D+=3){let q=Array.from({length:D+1},(_,i)=>[x,y,x^y][i%3]);for(let n=D;n<D+1000;n++){if(B(q[n],q[n-D])!==1)throw Error("invalid");q.push(q[n]^q[n-D]);if(q[n+1]!==[x,y,x^y][(n+1)%3])throw Error("bad")}fixture.push({bank,D,hits:1000})}
let q=[x,y,x^y];for(let n=2;n<12002;n++){let d=[1,1,2][(n-2)%3];if(B(q[n],q[n-d])!==1)throw Error("pattern");q.push(q[n]^q[n-d])}fixture.push({bank,pattern:[1,1,2],hits:12000})}
// Rational certificates: z=(sqrt(3)-1)/2 in [366025,366026]/1e6.
// lambda= (2+sqrt(3))^(1/3)<1.5512, lambda^2<2.4063.
let den=1000000n,lo=366025n,hi=366026n;
if((2n*lo+den)**2n>=3n*den**2n||(2n*hi+den)**2n<=3n*den**2n)throw Error("sqrt bound");
if(15512n**3n*den<=(3n*den+2n*hi)*10000n**3n)throw Error("lambda bound");
if(24063n**3n*den<=(11n*den+8n*hi)*10000n**3n)throw Error("lambda square bound");
// lF/l at r=2 and lA/l at r=178/125; lower numerator, upper denominator.
function rationalGreater(n,d,a,b){if(n*b<=a*d)throw Error("ratio bound")}
rationalGreater(2n*(den+lo)+den,2n*den+hi,15512n,10000n);
rationalGreater((den+lo)*178n+(2n*den+lo)*125n,178n*den+125n*hi,24063n,10000n);
console.log(JSON.stringify({results,fixture,exactRationalChecks:"passed"},null,2))
