// Exact count in the finite Pauli kernel, with three physically different notions of effect.
const assert=(v,m)=>{if(!v)throw Error(m||'assertion failed')};
function test(n,m){
 const q=1<<n,EL=4*q*q,enc=(x,z,p)=>(x*q+z)*4+p,decode=a=>[Math.floor(a/4/q),Math.floor(a/4)%q,a%4];
 const Op=new Set(),Mobile=new Set(),Tensor=new Set(),Ab=new Set(),ProjectiveAb=new Set();
 let sum=0;const allowed=m%2?[0,2]:[0,1,2,3];
 function rec(a,X,Z,P){if(a.length===m-1){for(let ph of [P,P+2]){
 let v=[...a,enc(X,Z,ph)],txt=v.join(',');Op.add(txt);let mobile=allowed.map(t=>v.map(x=>x-x%4+(x%4+t)%4).join(',')).sort()[0];Mobile.add(mobile);
 let labels=v.map(x=>Math.floor(x/4)).join(',');Tensor.add(labels);let ab=v.map(x=>Math.floor(x/4)*2+(x%2));Ab.add(ab.join(','));ProjectiveAb.add(allowed.map(t=>ab.map(x=>x^(t%2)).join(',')).sort()[0]);sum++;
 }return}for(let i=0;i<EL;i++){let [x,z,p]=decode(i);rec([...a,i],X^x,Z^z,P^(p%2))}}
 rec([],0,0,0);
 let k=2**((2*n+2)*(m-1)+1),mobile=k/allowed.length,tensor=2**(2*n*(m-1));assert(sum===k&&Op.size===k&&Mobile.size===mobile&&Tensor.size===tensor&&Ab.size===2**((2*n+1)*(m-1))&&Mobile.size/ProjectiveAb.size===2**(m-1));
 return{n,m,operatorEffects:k,mobileChannelEffects:Mobile.size,tensorChannelEffects:Tensor.size,abelianizedEffects:Ab.size,operatorBits:Math.log2(k),mobileBits:Math.log2(Mobile.size),tensorBits:Math.log2(Tensor.size),relativeCoherentBits:Math.log2(Mobile.size/Tensor.size),projectiveAbelianizedEffects:ProjectiveAb.size,mobileHiddenBeyondProjectiveAbelianization:Math.log2(Mobile.size/ProjectiveAb.size)};
}
let rows=[];for(let n of [1,2])for(let m of [3,4])rows.push(test(n,m));console.log(JSON.stringify(rows,null,2));
