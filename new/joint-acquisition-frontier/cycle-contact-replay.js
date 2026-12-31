// Exact breadth-first replay: one signed return witness differentiates a twisted cycle.
// Rightmost coordinates are the edges; actor i swaps incoming i-1 and outgoing i.
function shortest(m,start,flip){
 const dst=(e,i)=>e===i?(i+m-1)%m:e===(i+m-1)%m?i:e;
 let dist=new Map([[start+',0',0]]),todo=[[start,0]];
 for(let j=0;j<todo.length;j++){let [e,v]=todo[j],d=dist.get(e+','+v);
  if(e===start&&v===1)return d;
  for(let i=0;i<m;i++){let f=dst(e,i),w=v^((f!==e&&i===flip)?1:0),key=f+','+w;
   if(!dist.has(key)){dist.set(key,d+1);todo.push([f,w])}
  }
 }return null;
}
let total=0;for(let m=3;m<=80;m++)for(let flip=0;flip<m;flip++){let d=shortest(m,0,flip);if(d!==m)throw Error([m,flip,d]);total++}
console.log(JSON.stringify({cycleLengths:[3,80],relativeTwistsChecked:total,allShortestReturningWitnessLengthsEqualCycleLength:true}));
