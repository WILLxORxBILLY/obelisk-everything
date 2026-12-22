const fs=require('fs'),vm=require('vm'),assert=require('assert')
const ctx={};vm.runInNewContext(fs.readFileSync('lab.js','utf8'),ctx)
let n=0
for(let k=2;k<=16;k++)for(let t=0;t<=4;t++)for(let s=2;s<=10;s++)for(let T=0;T<=50;T++){
 let z=ctx.compareModel(k,t,s,T),q=Math.floor(k/2**t),r=k%(2**t)
 assert(z.hidden===((2**t-r)*q*(q-1)+r*q*(q+1))/2)
 assert(z.C===z.pairs.length)
 assert(2**(z.complete*(s-1))>=k&&2**((z.complete-1)*(s-1))<k)
 let a=1n,b=1n;for(let j=0;j<T;j++) [a,b]=[a+b,a]
 assert(BigInt(z.cost[2])===a+b)
 assert(z.cost[0]===4+3*T&&z.cost[1]===(2+T)**2&&BigInt(z.cost[3])===2n<<BigInt(T))
 n++
}
console.log(n,'parameter combinations')
vm.runInNewContext(fs.readFileSync('experiment.js','utf8'),ctx)
let c=0
for(let t=1;t<=3;t++)for(let d=0;d<=t+1;d++){
 let k=2**t+1
 for(let i=0;i<k;i++)for(let w=0;w<2**d;w++){
  let a=Array.from({length:k},(_,j)=>j==i?w:j)
  let m=ctx.cliqueModel(t,d,a),f={}
  a.forEach(v=>f[v%2**d]=(f[v%2**d]||0)+1)
  assert(m.hidden.length==Object.values(f).reduce((s,v)=>s+v*(v-1)/2,0))
  if(d<=t)assert(m.hidden.length>0)
  assert(m.visible.length+m.hidden.length==m.edges)
  c++
 }
}
console.log(c,'clique model checks')
