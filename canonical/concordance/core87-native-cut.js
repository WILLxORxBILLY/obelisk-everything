const J=[22,41,73,134,97,146,148,104];const parity=x=>{let p=0;while(x){x&=x-1;p^=1}return p};
const B=(x,y)=>parity(J.reduce((m,v,i)=>m^(x>>i&1?v:0),0)&y);
const q=(x,c=255)=>{let t=parity(c&x);for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)t^=(x>>i&1)*(x>>j&1)*B(1<<i,1<<j);return t};
const basis=xs=>{let h=[];for(let x of xs){while(x){let i=31-Math.clz32(x);if(h[i])x^=h[i];else{h[i]=x;break}}}return h.filter(Boolean)};
const span=xs=>{let s=[0];for(let x of basis(xs))s=s.concat(s.map(y=>x^y));return s};
const cross=(A,C)=>basis(A.map(a=>C.reduce((z,b,i)=>z|B(a,b)<<i,0))).length;
const kperp=xs=>basis(Array.from({length:256},(_,x)=>x).filter(x=>xs.every(a=>B(a,x)===0)));
const obs=(xs,x)=>xs.reduce((z,a,i)=>z|B(a,x)<<i,0);
const matRank=F=>{F=F.map(r=>r.map(BigInt));let r=0;const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};for(let j=0;j<F[0].length&&r<F.length;j++){let i=F.findIndex((x,k)=>k>=r&&x[j]);if(i<0)continue;[F[i],F[r]]=[F[r],F[i]];for(let k=r+1;k<F.length;k++)if(F[k][j]){let a=F[r][j],b=F[k][j];for(let l=j;l<F[k].length;l++)F[k][l]=a*F[k][l]-b*F[r][l];let d=F[k].reduce(gcd,0n);if(d>1n)F[k]=F[k].map(x=>x/d)}r++}return r};
let cases=0,hist={},examples={};function check(A,C,phase=255,full=true){A=basis(A);C=basis(C);if(basis([...A,...C]).length!==8)return null;let lam=A.length+C.length-8,u=kperp(C),w=kperp(A),s=cross(u,w),rho=cross(A,C);if(lam+s!==rho)throw Error("bridge mismatch");if(full){let F=Array.from({length:1<<A.length},()=>Array(1<<C.length).fill(0));for(let x=0;x<256;x++)F[obs(A,x)][obs(C,x)]=q(x,phase)?-1:1;if(matRank(F)!==1<<rho)throw Error("rank mismatch")}cases++;return {lam,s,rho}}
for(let mask=1;mask<255;mask++)if(parity(mask)>=0){let A=[],C=[];for(let j=0;j<8;j++)(mask>>j&1?A:C).push(1<<j);if(A.length!==4)continue;let r=check(A,C);hist[r.rho]=(hist[r.rho]||0)+1;examples[r.rho]??={A,C,...r}}
let p=check([1,2,6,33],[9,18,97,134]);let signs=span([1,2,6,33]).reduce((s,x)=>s+(q(x)?-1:1),0),signsC=span([9,18,97,134]).reduce((s,x)=>s+(q(x)?-1:1),0);
let shared=check([1,2,4,8,16],[8,16,32,64,128]);let seed=91;function rnd(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed>>>8)&255}let random=0;
while(random<80){let A=Array.from({length:3+ rnd()%3},rnd),C=Array.from({length:4+rnd()%3},rnd);let r=check(A,C,rnd());if(r)random++}
console.log({cases,hist,examples,quaternionicSplit:p,signs,signsC,shared});
