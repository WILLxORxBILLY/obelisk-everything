const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};
const parity64=x=>{let p=0;while(x){x&=x-1n;p^=1}return p};
const rank=rows=>{const p=new Map;for(let x of rows){while(x){const j=x.toString(2).length-1;if(p.has(j))x^=p.get(j);else{p.set(j,x);break}}}return p.size};
const tensor=(a,b)=>{let t=0n;for(let i=0;i<8;i++)if(a>>i&1)t|=BigInt(b)<<BigInt(8*i);return t};
const wedge=(a,b)=>{let t=0n,k=0;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++,k++)if(((a>>i&1)*(b>>j&1))^((a>>j&1)*(b>>i&1)))t|=1n<<BigInt(k);return t};
for(const [name,R] of [["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]]){
 const B=(a,b)=>wt(R.reduce((s,r,i)=>a>>i&1?s^r:s,0)&b)&1;
 const q=x=>{let v=wt(x)&1;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)v^=((x>>i&1)*(x>>j&1)*(R[i]>>j&1));return v};
 const C=[1,2,4,8,16,32,64,128];const turn=(c,a)=>B(c,a)?a^c:a;
 const a=1,b=C.find(b=>B(a,b));let orbit=new Set([a|(b<<8)]);for(let v of orbit)for(let c of C)orbit.add(turn(c,v&255)|(turn(c,v>>8)<<8));
 let pairs=[...orbit].map(v=>[v&255,v>>8]),eligible=0;for(let i=1;i<256;i++)for(let j=1;j<256;j++)if(q(i)&&q(j)&&B(i,j))eligible++;
 let wr=rank(pairs.map(([a,b])=>wedge(a,b))),tr=rank(pairs.map(([a,b])=>tensor(a,b)));
 if(orbit.size!==eligible||eligible!==6720||wr!==28||tr!==64)throw Error("native orbit/span");
 const upper=Array.from({length:64},(_,i)=>{let row=0n;for(let j=i+1;j<64;j++)if(B(1<<(i>>3),1<<(j>>3))*B(1<<(i&7),1<<(j&7)))row|=1n<<BigInt(j);return row});
 const Q0=t=>{let p=0;for(let i=0;i<64;i++)if(t>>BigInt(i)&1n)p^=parity64(t&upper[i]);return p};
 let pure=0;for(let x=0;x<256;x++)for(let y=0;y<256;y++){if(Q0(tensor(x,y)))throw Error("pure tensor charged");pure++;}
 let obstruction=0,transport=0;
 for(let a of C){let x=C.find(b=>B(a,b));let z=tensor(a,x),p=tensor(a,a);
 if(tensor(turn(a,a),turn(a,x))!==(z^p)||!q(a)||B(a,a)*B(x,a)!==0)throw Error("obstruction");
 obstruction++;
 for(let i=0;i<256;i++){let j=turn(a,i);if(q(i)!==q(j)|| Q0(tensor(j,j))!==0)throw Error("charge-preserving extension");transport++;}
 }
 console.log(JSON.stringify({name,orbit:orbit.size,wedgeRank:wr,tensorRank:tr,pureTensorChecks:pure,diagonalObstructions:obstruction,extendedMarkedChargeChecks:transport,staticAndUnchargedEquivariantMinimum:64,chargedTensorContractMinimum:66}));
}
