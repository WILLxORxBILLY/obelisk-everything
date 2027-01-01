// Exact finite replay of the selected-square/complement duality, no probabilistic model.
const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
const pc=x=>{let n=0;while(x){n+=x&1;x>>>=1}return n};
const B=(x,y)=>((pc(x)*pc(y)-pc(x&y))&1); // four independent all-hit axes
const S=Array.from({length:15},(_,i)=>i+1).filter(x=>pc(x)<=2);
const H=Array.from({length:15},(_,i)=>i+1).filter(x=>pc(x)>=3);
const pairs=H.flatMap((x,i)=>H.slice(i+1).map(y=>x^y)).sort((a,b)=>a-b);
assert(new Set(pairs).size===10&&pairs.every((x,i)=>x===S[i]),'edge bijection');
assert(H.every(x=>H.every(y=>B(x,y)===(x===y?0:1))),'all-hit complement');
assert(S.every(x=>S.filter(y=>B(x,y)).length===6),'internal degree');
assert(H.every(x=>S.filter(y=>B(x,y)).length===4),'external degree');
assert(S.every(x=>S.filter(y=>B(x,y)).every(y=>S.includes(x^y))),'positive closure');
assert(H.every(x=>S.filter(y=>B(x,y)).every(y=>H.includes(x^y))),'outsider transfer');
let bases=0,cliques=new Set();
for(let a=1;a<16;a++)for(let b=1;b<16;b++)for(let c=1;c<16;c++)for(let d=1;d<16;d++){
  let v=[a,b,c,d];if(!v.every((x,i)=>v.every((y,j)=>i===j||B(x,y))))continue;
  bases++;cliques.add([...v,a^b^c^d].sort((x,y)=>x-y).join(','));
}
assert(bases===720&&cliques.size===6,'six charts');
let closed=[];
for(let mask=1;mask<1<<15;mask++){
  const P=Array.from({length:15},(_,i)=>i+1).filter(x=>mask>>(x-1)&1);
  if(P.length!==10)continue;
  if(P.every(x=>P.filter(y=>B(x,y)).length===6&&P.filter(y=>B(x,y)).every(y=>P.includes(x^y)))&&
     Array.from({length:15},(_,i)=>i+1).filter(x=>!P.includes(x)).every(x=>P.filter(y=>B(x,y)).length===4))closed.push(mask);
}
assert(closed.length===6,'six threshold supports');
const G=[3,35,4,68], actual=x=>G.reduce((a,g,i)=>a^((x>>i&1)?g:0),0);
let extensions=[];
for(const r of [4,6,8,10]){
 const counts={0:0,4:0,6:0}, zcount=1<<(r-4);
 for(let z=0;z<zcount;z++)for(let w=0;w<16;w++){
   if(!z&&(w===0||S.includes(w)))continue;
   let p=S.filter(s=>B(w,s)).length;
   counts[p]++;
 }
 assert(counts[0]===zcount-1&&counts[4]===5*zcount&&counts[6]===10*(zcount-1),'ambient shell');
 extensions.push({rank:r,counts});
}
const result={S,H,actualS:S.map(actual).sort((a,b)=>a-b),actualH:H.map(actual).sort((a,b)=>a-b),bases,cliques:cliques.size,closed,extensions,linearized:{internalMass:'3/5',outerPerron:'4/3',contrast:'-1/3',ambientEdgeFibre:'2',ambientAxisFibre:'4/3'}};
console.log(JSON.stringify(result,null,2));
