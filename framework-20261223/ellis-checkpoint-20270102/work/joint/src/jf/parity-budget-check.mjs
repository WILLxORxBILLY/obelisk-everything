// Exact affine partition budget, plus explicit quantitative gap controls.
const out=[];
function parity(x){let p=0;while(x){p^=1;x&=x-1}return p}
for(let a=1;a<=6;a++){const N=1<<a;for(let D=1;D<=N;D++){
const cells=[Array.from({length:N},(_,i)=>i)];
while(cells.length<D){let j=cells.findIndex(c=>c.length>1),c=cells.splice(j,1)[0];let b=1;while(c.every(x=>(x&b)===(c[0]&b)))b<<=1;cells.push(c.filter(x=>!(x&b)),c.filter(x=>x&b))}
let sum=0;for(let b=0;b<N;b++)for(const c of cells){let t=c.reduce((s,p)=>s+(parity(p&b)?-1:1),0);if(t!==0&&Math.abs(t)!==c.length)throw Error("nonaffine cell");sum+=t*t/(N*c.length)}
if(Math.abs(sum-D)>1e-12)throw Error("Parseval");out.push({a,D,squaredBudget:sum-1});
}}
const p=21/64,q=(1-p)**2+Math.sqrt(2*p*p*(1-p)**2+p**4),c=(1+(1-p)**2)/2,l=1-p;
if(!(q>c&&c>l))throw Error("bias comparison");
const scales=Array.from({length:12},(_,i)=>{let k=i+1;return{k,rank:8*k,qubit:q**k,classicalProduct:c**k,linear:l**k}})
const phi=t=>{let x=(1+Math.sqrt(t))/2;return x===1?1:1+x*Math.log2(x)+(1-x)*Math.log2(1-x)};
function inv(t){let a=0,b=1;for(let i=0;i<60;i++){let m=(a+b)/2;if(phi(m)<t)a=m;else b=m;}return(a+b)/2}
const gaps=[];for(let k=1;k<=5;k++)for(let m=k+1;m<=k+4;m++)gaps.push({k,m,entropyPerGamma:m-k,variancePerGamma:m*(1-inv(k/m))});
console.log(JSON.stringify({affinePartitionChecks:out,scales,gaps},null,2));