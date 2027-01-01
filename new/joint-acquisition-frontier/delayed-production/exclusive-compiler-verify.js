function G(i,j){return i!==6&&j!==6&&(i-j+6)%6===2?(i+5)%6:6}
function merge(vals){let f=0,t=0,active=0;for(let phase of vals){if(phase===6)continue;active++;if(phase===0)f^=1;else if(phase===3)t^=1;else throw Error("not canonical")}if(active!==1||f+t!==1)throw Error("not exclusive");return {phase:3*t,completion:f^t,bit:t}}
function AND(x,y){let A=G(2,x),F0=G(A,5),H=G(x,1),B=G(H,y),F1=G(B,5),J=G(5,y),T=G(J,H);return merge([F0,F1,T]).phase}
function NOT(x){let t=G(x,4);t=G(t,3);t=G(t,2);let f=G(x,1);f=G(f,0);f=G(f,5);return merge([f,t]).phase}
for(let x=0;x<2;x++){if(NOT(3*x)!==3*(1-x))throw Error("not");for(let y=0;y<2;y++)if(AND(3*x,3*y)!==3*(x&y))throw Error("and")}
let seed=123456789;function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed}
let circuits=0,inputs=0,gateChecks=0;
for(let z=0;z<256;z++){let n=4,GATES=Array.from({length:64},(_,i)=>({kind:rng()%3===0?"NOT":"AND",i:rng()%(n+i),j:rng()%(n+i)}));for(let caseId=0;caseId<1<<n;caseId++){let xs=Array.from({length:n},(_,i)=>caseId>>i&1),p=xs.map(v=>3*v);for(let g of GATES){let a=g.kind==="AND"?xs[g.i]&xs[g.j]:1-xs[g.i];let b=g.kind==="AND"?AND(p[g.i],p[g.j]):NOT(p[g.i]);if(b!==3*a)throw Error("mismatch");xs.push(a);p.push(b);gateChecks++}inputs++}circuits++}
console.log(JSON.stringify({circuits,inputs,gateChecks,canonicalAndProductGateNodes:7,canonicalNotProductGateNodes:6,mergeIsAnExplicitLogicalAddressingContract:true},null,2))