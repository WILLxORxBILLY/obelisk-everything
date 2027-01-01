function rank(rows){let M=new Map;for(let x of rows){while(x){let p=31-Math.clz32(x);if(!M.has(p)){M.set(p,x);break}x^=M.get(p)}}return M.size}
function dot(x,y){let z=x&y,p=0;while(z){z&=z-1;p^=1}return p}
function matvec(A,x){let y=0;A.forEach((r,i)=>y|=dot(r,x)<<i);return y}
let cases=0,rankCases=0,gateCases=0,controls=0;
for(let n=1;n<=3;n++)for(let m=1;m<=3;m++)for(let h=0;h<1<<(m*n);h++){let H=Array.from({length:m},(_,i)=>(h>>(i*n))&((1<<n)-1));let b=[];for(let row of H){if(rank([...b,row])>b.length)b.push(row)}
let coeff=[];for(let row of H){let c=0;for(let j=0;j<1<<b.length;j++){let t=0;b.forEach((x,i)=>{if(j>>i&1)t^=x});if(t===row){c=j;break}}coeff.push(c)}
if(rank(H)!==b.length)throw Error("rank");
for(let q=0;q<6;q++)for(let x=0;x<1<<n;x++){let sheet=+(q>=3),probes=[0,1,2].map(i=>((q-(i+4)+12)%6===2)?1:0); // grade i picks representative probe j=i-2
let sig=probes[q%3];if(sig!==1-sheet)throw Error("guard");let read=1^sig;if(read!==sheet)throw Error("sheet");let v=0;b.forEach((a,i)=>v|=(read&dot(a,x))<<i);if(matvec(coeff,v)!==(sheet?matvec(H,x):0))throw Error("factor");cases++}rankCases++}
for(let q0=0;q0<6;q0++)for(let a=0;a<2;a++)for(let b=0;b<2;b++)for(let c=0;c<2;c++){let x=c,q=q0;for(let k=0;k<6;k++){let phase=+(q>=3);x^=(phase&a)&b;q=(q+5)%6;}if(q!==q0||x!==(c^(a&b)))throw Error("6-phase controlled Toffoli");for(let k=0;k<6;k++){q=(q+1)%6;x^=(+(q>=3)&a)&b;}if(q!==q0||x!==c)throw Error("inverse");gateCases++}
console.log(JSON.stringify({rankCases,cases,gateCases},null,2))