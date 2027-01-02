const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};for(const [name,R] of [["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]]){
 const B=(a,b)=>wt(R.reduce((s,r,i)=>a>>i&1?s^r:s,0)&b)&1;
 const q=x=>{let v=wt(x)&1;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)v^=((x>>i&1)*(x>>j&1)*(R[i]>>j&1));return v};
 const C=(a,b)=>B(a&255,b&255)^((a>>8&1)*(b>>9&1))^((a>>9&1)*(b>>8&1));
 const Q=x=>q(x&255)^(x>>8&1)^((x>>8&1)*(x>>9&1));
 const T=(a,x)=>C(a,x)?a^x:x;
 let count=0,full=0;
 for(let a=1;a<256;a++){
 let h=a|((1^q(a))<<8);if(!Q(h))throw Error("not charged");
 for(let x=0;x<256;x++)for(let b=0;b<2;b++){let y=B(a,x)?x^a:x,z=T(h,x|(b<<8));if(z!==(y|((b^q(x)^q(y))<<8)))throw Error("lift"); count++;}
 for(let x=0;x<1024;x++){if(Q(T(h,x))!==Q(x)||T(h,T(h,x))!==x)throw Error("not quadratic involution");full++}
 }
 // For each original neutral-axis collision witness, added charged turn maps both sectors into each other with exactly one return bit.
 const a=Array.from({length:255},(_,i)=>i+1).find(x=>!q(x)),v=Array.from({length:255},(_,i)=>i+1).find(x=>B(a,x));let pairs=0;for(let x=0;x<256;x++)if(B(a,x)&&!q(x)){let z=T(a|256,x);if(!q(z&255)||!(z>>8&1))throw Error("no charge carry");pairs++}
 console.log(JSON.stringify({name,markedLiftChecks:count,completeChargeAndInvolutionChecks:full,neutralWitnessAxis:a,hotPartner:v,crossSectorPairs:pairs}));
}