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
