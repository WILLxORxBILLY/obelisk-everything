const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};const rank=xs=>{let p=Array(8).fill(0),r=0;for(let x of xs)while(x){let j=31-Math.clz32(x);if(p[j])x^=p[j];else{p[j]=x;r++;break}}return r};
for(const[name,R]of [["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]]){
 const B=(a,b)=>wt(R.reduce((s,r,i)=>a>>i&1?s^r:s,0)&b)&1;
 const q=x=>{let v=wt(x)&1;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)v^=((x>>i&1)*(x>>j&1)*(R[i]>>j&1));return v};
 const charged=Array.from({length:255},(_,x)=>x+1).filter(q);
 let axes=[1];for(let a of charged)if(B(1,a)&&rank([...axes,a])>axes.length)axes.push(a);
 if(axes.length!==8)throw Error("hot basis");
 const F=(a,b,x)=>B(a,x)*B(b,x);const outcomes=new Map,depths={};
 for(let x=0;x<256;x++){let k=0,read=(a,b)=>{if(!q(a)||!q(b)||!B(a,b))throw Error("not valid");k++;return F(a,b,x)};
 let h=read(1,axes[1]),s;if(h){s=1;}else{h=read(1,axes[1]^1);s=0;}
 let bits=[h];if(h){bits.push(s);for(let a of axes.slice(2))bits.push(read(1,a));}else for(let a of axes.slice(1))bits.push(read(a,a^1));
 if(bits.some((b,i)=>b!==B(axes[i],x)))throw Error("decoder");let key=bits.join('');if(outcomes.has(key))throw Error("collision");outcomes.set(key,x);depths[k]=(depths[k]??0)+1;}
 function decomp(space){if(!space.length)return [];for(let a of space)for(let b of space)if(B(a,b)){let rest=space.filter(x=>!B(x,a)&&!B(x,b));let sub=decomp(rest);if(sub!==null)return [[a,b],...sub];}return null}
 const planes=decomp(charged);
 if(!planes||planes.length!==4||rank(planes.flat())!==8)throw Error("planes");
 const fixed=planes.flatMap(([a,b])=>[[a,b],[a,a^b],[b,a^b]]);
 const sig=new Set;let ones=0;for(let x=0;x<256;x++){let vals=fixed.map(([a,b])=>F(a,b,x));sig.add(vals.join(''));ones+=vals.reduce((a,b)=>a+b,0);}if(sig.size!==256||ones!==12*64)throw Error("fixed");
 console.log(JSON.stringify({name,hotBasis:axes,adaptiveDepthDistribution:depths,fixedPlanes:planes,fixedClasses:sig.size,ones}));
}
function binom(n,r){let x=1;for(let i=1;i<=r;i++)x=x*(n+1-i)/i;return Math.round(x)}
for(let m of [9,10,11,12]){let n=256,min=0;for(let w=0;w<=m&&n;w++){let k=Math.min(n,binom(m,w));n-=k;min+=w*k;}console.log(JSON.stringify({m,leastWeight:n?null:min,available:m*64}))}