const receipt=[];let tests=0;
// All coefficients expressed in denominator 16*d, alpha=a/16.
for(let k=1;k<=14;k++){
 const d=1<<k;for(let a=0;a<=16;a++){
 const top=a*d+16-a, rest=16-a;
 if(top+(d-1)*rest!==16*d)throw Error("trace");
 for(const m of new Set([1,Math.max(1,d/2),d-1,d])){
  const sum=top+(m-1)*rest;if(sum!==a*d+(16-a)*m)throw Error("KyFan");
  if(m===d-1&&sum!==16*d-(16-a))throw Error("null");
  tests++;
 }
 // Uniform character average: W(ones) = d delta_0, exact integer transform.
 const f=new Int32Array(d);f.fill(1);
 for(let b=1;b<d;b*=2)for(let i=0;i<d;i+=2*b)for(let j=0;j<b;j++){const x=f[i+j],y=f[i+j+b];f[i+j]=x+y;f[i+j+b]=x-y}
 if(f[0]!==d||f.slice(1).some(x=>x!==0))throw Error("Walsh");
 }
 receipt.push({k,d,nullNumerator:`16*${d}-(16-a)`,denominator:16*d});
}
console.log(JSON.stringify({tests,receipt},null,2));
