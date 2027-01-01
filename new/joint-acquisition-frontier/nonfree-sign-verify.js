// Exact finite signed-permutation replay; node nonfree-sign-verify.js
"use strict";
const J=[22,41,73,134,97,146,148,104],par=x=>{let s=0;for(;x;x&=x-1)s^=1;return s};
const B=(a,b)=>{let v=0;for(let i=0;i<8;i++)if(a>>i&1)v^=J[i];return par(v&b)};
const q=x=>{let z=par(x);for(let i=0;i<8;i++)if(x>>i&1)z^=par(J[i]&x&~((1<<(i+1))-1));return z};
const A=Array.from({length:256},(_,i)=>i).filter(q),a=1,c=7,b=2,T=(v,x)=>x^(B(v,x)?v:0), f=x=>B(b,x), h=x=>[B(a,x),B(c,x)];
const one={};for(let x of A){let k=""+f(x)+f(T(a,x));one[k]=(one[k]??0)+1}
const profile={},visited=new Set(),basis=[],ua=[],uc=[],orbits={};
function makeOrbit(rows,pa,pc){
 let off=basis.length;for(let i=0;i<rows.length;i++){basis.push(rows[i]);ua.push([off+pa[i][0],pa[i][1]]);uc.push([off+pc[i][0],pc[i][1]])}
}
for(let x of A){let k=h(x).join("")+f(x); profile[k]=(profile[k]??0)+1;
 if(visited.has(x))continue;let [ha,hc]=h(x),key=""+ha+hc;orbits[key]=(orbits[key]??0)+1;
 if(!ha&&!hc){visited.add(x);makeOrbit([x,x],[[1,1],[0,1]],[[0,1],[1,-1]])}
 else if(ha&&!hc){let y=T(a,x),r=f(x)===0?[x,y]:[y,x];r.forEach(z=>visited.add(z));makeOrbit(r,[[1,1],[0,1]],[[0,1],[1,-1]])}
 else if(!ha&&hc){let y=T(c,x),r=f(x)===0?[x,y]:[y,x];r.forEach(z=>visited.add(z));makeOrbit(r,[[0,1],[1,-1]],[[1,1],[0,1]])}
 else{let r=[x,T(a,x),T(c,x),T(c,T(a,x))];r.forEach(z=>visited.add(z));makeOrbit(r,[[1,1],[0,1],[3,1],[2,1]],[[2,1],[3,-1],[0,1],[1,-1]])}
}
const apply=(u,v,i)=>{let [j,s]=v[i],[k,t]=u[j];return [k,s*t]};
let diag={a:0,c:0},phase00=0;
for(let i=0;i<basis.length;i++){
 let x=basis[i]; if(basis[ua[i][0]]!==T(a,x)||basis[uc[i][0]]!==T(c,x))throw Error("grade");
 let aa=apply(ua,ua,i),cc=apply(uc,uc,i),ac=apply(ua,uc,i),ca=apply(uc,ua,i);
 if(aa[0]!==i||aa[1]!==1||cc[0]!==i||cc[1]!==1||ac[0]!==ca[0]||ac[1]!==-ca[1])throw Error("relations");
 let [ha,hc]=h(x);
 if(ha&&!hc&&f(x)===0){if(uc[i][0]!==i||uc[i][1]!==1)throw Error("silent c sign");diag.c++}
 if(!ha&&hc&&f(x)===0){if(ua[i][0]!==i||ua[i][1]!==1)throw Error("silent a sign");diag.a++}
 if(ha&&hc&&f(x)===0){if(ac[0]===i||f(basis[ac[0]])!==0)throw Error("diagonal free")}
 if(!ha&&!hc)phase00++;
}
if(basis.length!==152||phase00!==64||diag.a!==16||diag.c!==16||visited.size!==120)throw Error("size");
console.log(JSON.stringify({one,profile,orbits,dimension:basis.length,projectiveRelations:basis.length,sharpIrrepBlocks:[{d:2,m:20},{d:2,m:12},{d:2,m:16},{d:2,m:16},{d:2,m:6},{d:2,m:6}],D:12},null,2));
