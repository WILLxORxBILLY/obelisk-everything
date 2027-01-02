// All-size hidden-copy certificate: exact finite rank, distances and native witnesses
const assert=(v,m)=>{if(!v)throw Error(m)};
const par=x=>{let p=0;while(x){p^=1;x&=x-1}return p};
function audit(n,minus){
 const N=1<<n, B=(x,y)=>{let s=0;for(let i=0;i<n;i+=2)s^=(x>>i&1)&(y>>(i+1)&1)^(y>>i&1)&(x>>(i+1)&1);return s},
 q=x=>{let s=minus*par(x&3);for(let i=0;i<n;i+=2)s^=(x>>i&1)&(x>>(i+1)&1);return s};
 const planeCount=(N-1)*(N/2-2)*(N/4)/6,piv=new Map(),rows=[];let visited=0;
 outer: for(let h=1;h<N;h++)for(let k=h+1;k<N;k++)if(k<(h^k)&&!B(h,k))for(let t=0;t<N;t++)if(t<(t^h)&&t<(t^k)&&t<(t^h^k)){
   visited++;
   let mask=(1n<<BigInt(t))^(1n<<BigInt(t^h))^(1n<<BigInt(t^k))^(1n<<BigInt(t^h^k)),x=mask;
   while(x){let p=x&-x;if(piv.has(p))x^=piv.get(p);else{piv.set(p,x);rows.push({mask,t,h,k});break}}
   if(n>=6&&rows.length===N-n-2)break outer;
 }
 assert(rows.length===N-n-2,"rank"); if(n<=4)assert(visited===planeCount,"plane count");
 // Each basis row annihilates all affine tables and Q. This independently certifies the upper bound on rank.
 for(let {t,h,k} of rows){assert((q(t)^q(t^h)^q(t^k)^q(t^h^k))===0,"quadratic parity");assert((t^(t^h)^(t^k)^(t^h^k))===0,"affine parity")}
 const words=new Set();let min=N;
 for(let l=0;l<N;l++)for(let c of [0,1])for(let alpha of [0,1]){
   let w=0,word=0n;for(let t=0;t<N;t++){const bit=c^par(l&t)^(alpha*q(t));if(bit){w++;word|=1n<<BigInt(t)}}
   words.add(word);if(w)min=Math.min(min,w);
 }
 assert(words.size===4*N&&min===N/2-Math.sqrt(N)/2,"code distance");
 let checks=0,bad=0;
 if(n===4){
   const A=1<<n,D=1<<(n+1),W=1<<(n+2);
   const fullB=(x,y)=>B(x&(N-1),y&(N-1))^((x&A)?+!!(y&D):0)^((x&D)?+!!(y&A):0)^((x&A)?+!!(y&W):0)^((x&W)?+!!(y&A):0);
   const X=(t,b)=>A^t^(q(t)?D:0)^(b?W:0);
   for(let raw=0;raw<(1<<N);raw++){
     const f=t=>raw>>t&1, fail=rows.find(p=>par(raw&Number(p.mask)));
     assert((!fail)===words.has(BigInt(raw)),"membership");checks++;
     if(fail){
       let {t,h,k}=fail,u=t^k;if((f(t)^f(t^h))!==(1^q(h)))[t,u]=[u,t];
       const first=X(t,f(t)),second=X(t^h,f(t^h)),third=X(u,f(u));
       assert(fullB(first,second)===1,"first hit");
       const y=first^second;assert(fullB(y,third)===1,"second hit");
       const newborn=y^third,old=X(u^h,f(u^h));
       assert(newborn===X(u^h,1^f(u^h))&&fullB(newborn,old)===1&&(newborn^old)===W,"copy collision");
       bad++;
     }
   }
 }
 return {n,type:minus?"minus":"plus",points:N,planeCount,planesVisited:visited,basisRank:rows.length,codeDimension:n+2,minDistance:min,checks,bad};
}
const result=[];for(let n of [2,4,6,8])for(let minus of [0,1])result.push(audit(n,minus));
console.log(JSON.stringify(result,null,2));
