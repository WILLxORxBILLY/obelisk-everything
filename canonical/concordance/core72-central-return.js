const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};
for(const [name,R] of [["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]]){
 const B=(a,b)=>wt(R.reduce((s,r,i)=>a>>i&1?s^r:s,0)&b)&1;
 const q=x=>{let v=wt(x)&1;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)v^=((x>>i&1)*(x>>j&1)*(R[i]>>j&1));return v};
 const C=(a,b)=>B(a&255,b&255)^((a>>8&1)*(b>>9&1))^((a>>9&1)*(b>>8&1));
 const Q=x=>q(x&255)^(x>>8&1)^((x>>8&1)*(x>>9&1));const turn=(a,x)=>C(a,x)?a^x:x;
 const apply=(cols,x)=>cols.reduce((s,c,i)=>x>>i&1?s^c:s,0);
 const rank=xs=>{let p=new Map;for(let x of xs)while(x){let j=31-Math.clz32(x);if(p.has(j))x^=p.get(j);else{p.set(j,x);break}}return p.size};
 const e=256,I=Array.from({length:10},(_,i)=>1<<i);
 let U=[0];while(U.length<8){let a=Array.from({length:255},(_,i)=>i+1).find(a=>!U.includes(a)&&U.every(x=>!B(a,x)));U=U.concat(U.map(x=>x^a));}
 let g=I;for(let a of U.slice(1))g=g.map(x=>turn(a|((1^q(a))<<8),x));
 if(g.some((x,i)=>x!==turn(e,I[i])))throw Error("seven-turn central relation");
 let checks=0;let seed=24601;const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed};
 for(let trial=0;trial<4096;trial++){let G=I,len=1+(rand()%32);for(let j=0;j<len;j++){let a=1+(rand()%255),h=a|((1^q(a))<<8);let before=rank(G.map((x,i)=>x^I[i]));G=G.map(x=>turn(h,x));let after=rank(G.map((x,i)=>x^I[i]));if(Math.abs(after-before)!==1)throw Error("rank flip");checks++;}
 if(len&1)G=G.map(x=>turn(e,x));if(rank(G.map((x,i)=>x^I[i]))&1)throw Error("not canonical even");
 for(let x of I)if(Q(apply(G,x))!==Q(x))throw Error("charge");
 }
 console.log(JSON.stringify({name,sevenRelation:U.slice(1),rankStepChecks:checks,canonicalWords:4096,centralMap:g}));
}