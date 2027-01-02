const budgets=[2,4,8,16,32,64,128,256,512,1024,4096,16384,65536,100000];
let best=null,records=[],out=[];
function cand(L,b){let a=L-b,A=BigInt(a)*BigInt(a),B=BigInt(b)*BigInt(b),N=A+B;return {a,b,p:(N+B)*N,q:N*N+B*B,res:A*A-2n*B*B};}
function better(a,b){return !b||a.p*b.q>b.p*a.q;}
for(let L=2;L<=budgets[budgets.length-1];L++){
 let lo=0,hi=L;while(lo+1<hi){let b=(lo+hi)>>1,a=L-b;let A=BigInt(a)**4n,B=BigInt(b)**4n;if(2n*B<=A)lo=b;else hi=b;}
 for(let b of [lo,hi])if(b>0&&b<L){let C=cand(L,b);if(better(C,best)){best=C;records.push({budget:L,a:C.a,b:C.b,res:C.res.toString()});}}
 if(budgets.includes(L)){let x=best.b**2/(best.a**2+best.b**2),t=Math.SQRT2-1,M=(1+Math.SQRT2)/2;out.push({budget:L,a:best.a,b:best.b,res:best.res.toString(),gap:Math.log1p(M*(x-t)**2/(1+x))});}
}
console.log(JSON.stringify({records:records.length,results:out,lastRecords:records.slice(-12)},null,2));