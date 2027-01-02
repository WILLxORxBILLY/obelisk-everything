// Run with Node and Report36 marked/packet.csv as the sole input argument.
// The replay function also accepts exact CSV text for independent use.
import { readFileSync } from 'node:fs';
function phaseReplay(csv){
 const lines=csv.trim().split(/\r?\n/).slice(1).map(s=>s.split(",")),by={};
 for(let row of lines){const [name,rank,weight,original,leaves,phase,four]=row;if(phase!==""){(by[name]??=[]).push({phase:Number(phase),original:Number(original),four:Number(four),weight:Number(weight)})}}
 const out={addresses:[],partialTV:[],winding:[]}; let N=512;
 for(let [name,rows] of Object.entries(by)){
   let sig=Array(N),rawSig=Array(N);
   for(let x of rows){if(sig[x.phase]!==undefined||x.weight!==1)throw Error("phase occurrence contract");sig[x.phase]=x.four;rawSig[x.phase]=x.original}
   if(rows.length!==512||sig.reduce((s,x)=>s+x,0)!==0||rawSig.reduce((s,x)=>s+x,0)!==0)throw Error("packet sign mass");
   let v=sig.findIndex((x,i)=>x===1&&sig[(i+1)%N]===1);
   if(v<0)throw Error("no adjacent positive");
   let x=v,raw=Array(N).fill(0),current=Array(N).fill(0),signedDeparture=Array(N).fill(0),D=0,T=0;
   function step(dir){let dest=(x+dir+N)%N,b=dir===1?x:dest;raw[x]++;signedDeparture[x]+=dir;current[b]+=dir;D+=dir;T++;x=dest;}
   for(let k=1;k<=96;k++){for(let i=0;i<k*k;i++){step(1);step(-1)}for(let i=0;i<N;i++)step(1);for(let i=0;i<N;i++)step(-1);for(let i=0;i<N;i++)step(1)}
   if(x!==v||D!==96*N||current.some(z=>z!==96))throw Error("signed current");
   let dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0),sum=raw.reduce((s,x)=>s+x,0);
   // Deliberately incorrect rule: attach reverse sign to its departure phase instead of its forward edge.
   const u=sig.findIndex((s,i)=>s!==sig[(i+1)%N]);let wrong=Array(N).fill(0),correct=Array(N).fill(0),at=u,wd=0;
   const wrongStep=dir=>{let dest=(at+dir+N)%N;wrong[at]+=dir;correct[dir===1?at:dest]+=dir;wd+=dir;at=dest};
   for(let k=1;k<=96;k++){for(let i=0;i<k*k;i++){wrongStep(1);wrongStep(-1)}for(let i=0;i<N;i++)wrongStep(1);for(let i=0;i<N;i++)wrongStep(-1);for(let i=0;i<N;i++)wrongStep(1)}
   if(dot(correct,sig)!==0||correct.some(x=>x!==96)||Math.abs(dot(wrong,sig))<=wd)throw Error("wrong bin counterexample");
   out.addresses.push({wrongBinningAcrossOppositeSigns:{edge:u,signs:[sig[u],sig[(u+1)%N]],numerator:dot(wrong,sig),denominator:wd},name,bounce:[v,(v+1)%N],events:T,netAdvance:D,rawMassOnTwo:raw[v]+raw[(v+1)%N],rawFourSlideSignedNumerator:dot(raw,sig),rawOriginalSignedNumerator:dot(raw,rawSig),signedEdgeFourSlide:dot(current,sig),signedEdgeOriginal:dot(current,rawSig),signedEdgeDenominator:D,wrongSignedDepartureFourSlide:dot(signedDeparture,sig),wrongDepartureMin:Math.min(...signedDeparture),wrongDepartureMax:Math.max(...signedDeparture)});
 }
 // arbitrary prefixes and mixed paths, check signed total variation numerator.
 for(let start of [0,31,511]){let x=start,j=Array(N).fill(0),D=0,seed=42+start;
  for(let t=1;t<=30000;t++){seed=(Math.imul(seed,1664525)+1013904223)>>>0;let dir=(seed>>>24)<139?1:-1,y=(x+dir+N)%N;j[dir===1?x:y]+=dir;D+=dir;x=y;
    if(t%17===0){let m=((D%N)+N)%N,lo=Math.floor(D/N),hi=Math.ceil(D/N);if(j.some(v=>v!==lo&&v!==hi)||j.reduce((s,v)=>s+v,0)!==D)throw Error("flow");if(D!==0){let tvNumerator=j.reduce((s,v)=>s+Math.abs(N*v-D),0);if(tvNumerator!==2*m*(N-m))throw Error("variation")}}
  }
  out.partialTV.push({start,steps:30000,net:D,checks:Math.floor(30000/17)})
 }
 return out;
}

console.log(JSON.stringify(phaseReplay(readFileSync(process.argv[2], 'utf8')), null, 2));
