const V=[];for(let x=-1;x<=1;x++)for(let y=-1;y<=1;y++)for(let z=-1;z<=1;z++){const v=[x,y,z];if(v.find(t=>t)===1)V.push(v)}
const n=V.length,types=V.map(v=>v.filter(x=>x).length-1),adj=V.map((v,i)=>V.reduce((m,w,j)=>i!==j&&v.reduce((s,x,k)=>s+x*w[k],0)===0?m|(1<<j):m,0)),wt=types.map(t=>[3,3,2][t]);
const coloring=[0,0,1,1,1,1,0,2,2,0,2,2,3];let edges=[];
const parity=x=>x.toString(2).replace(/0/g,"").length%2;
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(adj[i]>>j&1){
 if(coloring[i]===coloring[j])throw Error("colour violation");
 const d=i^j,sep=d&-d,guards=[];for(let b=1;b<16;b++)if(!parity(b&d))guards.push([b,parity(b&i)]);
 const domain=Array.from({length:16},(_,x)=>x).filter(x=>guards.every(([b,z])=>parity(b&x)===z));
 if(domain.length!==2||domain[0]!==i||domain[1]!==j||parity(sep&i)===parity(sep&j))throw Error("domain");
 // An explicit independent set of 3 affine guard rows suffices.
 let span=new Set([0]),basis=[];for(const [b,z] of guards)if(!span.has(b)){basis.push([b,z]);for(const u of [...span])span.add(u^b)}
 if(basis.length!==3)throw Error("guard rank");
 edges.push({i,j,basis,sep,offset:parity(sep&i)})
}
let hi=new Map(),maxWeight=0,independent=0;
for(let mask=0;mask<1<<n;mask++){let ok=true,c=[0,0,0],w=0;for(let i=0;i<n;i++)if(mask>>i&1){if(adj[i]&mask){ok=false;break}c[types[i]]++;w+=wt[i]}
 if(ok){if(w>11)throw Error("dual weight");maxWeight=Math.max(w,maxWeight);hi.set(c.join(","),c);independent++}}
const maxTypes=[...hi.values()].filter(a=>![...hi.values()].some(b=>b.every((x,i)=>x>=a[i])&&b.some((x,i)=>x>a[i])));
const clique=V.map((v,i)=>v.filter(x=>x).length===1?i:-1).filter(i=>i>=0);if(clique.length!==3||clique.some(i=>clique.some(j=>i!==j&&!(adj[i]>>j&1))))throw Error("clique");
if(n!==13||edges.length!==24||wt.reduce((s,x)=>s+x,0)!==35)throw Error("graph");
const scale=Array.from({length:12},(_,j)=>{let t=j+1;let Q=3n**BigInt(t),numer=35n**BigInt(t),den=11n**BigInt(t);return{t,rank:16*t,quantum:Q.toString(),classicalLower:((numer+den-1n)/den).toString(),classicalUpper:(4n**BigInt(t)).toString(),ratioLower:(35/33)**t}});
console.log(JSON.stringify({V,edges,colors:coloring,weightsNumerators:wt,weightDenominator:11,maxWeight,independent,maxTypes,clique,scale},null,2));