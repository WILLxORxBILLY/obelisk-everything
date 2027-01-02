"use strict";
const J=[22,41,73,134,97,146,148,104],par=x=>{let s=0;for(;x;x&=x-1)s^=1;return s},B=(a,b)=>{let v=0;for(let i=0;i<8;i++)if(a>>i&1)v^=J[i];return par(v&b)},q=x=>{let z=par(x);for(let i=0;i<8;i++)if(x>>i&1)z^=par(J[i]&x&~((1<<(i+1))-1));return z};const A=Array.from({length:256},(_,i)=>i).filter(q);let checks=0;const hist={};
for(let x of A){if(A.filter(y=>B(x,y)).length!==56)throw Error("degree");for(let y of A){let c=A.filter(z=>B(x,z)&&B(y,z)).length,expected=x===y?56:B(x,y)?28:24;if(c!==expected)throw Error("common");let k=(x===y?"diag":B(x,y)?"edge":"nonedge")+":"+c;hist[k]=(hist[k]??0)+1;checks++}}
if(checks!==14400)throw Error("size");
console.log(JSON.stringify({W:A.length,checks,hist},null,2));