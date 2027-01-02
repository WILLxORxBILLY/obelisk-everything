function replayMixed(){
 const edges=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)edges.push([i,j]);let cases=0, lifts=0, classes=0, failures=0, noCentral=0, central=0, hist={};
 function solve(es){let seen=new Map(),queue=[];const init={a:[1,...Array(15).fill(0)],d:0};
 const key=q=>q.d+":"+q.a.join(","),proj=q=>q.d+":"+(q.a.find(x=>x!==0)<0?q.a.map(x=>-x):q.a).join(",");
 function mul(q,e){let a=Array(16).fill(0),d=q.d+1;for(let i=0;i<16;i++)if(q.a[i])for(let k=0;k<2;k++){let g=e.v[k],s=e.s[k];for(let j=g+1;j<4;j++)if(i>>j&1)s=-s;a[i^(1<<g)]+=s*q.a[i];}while(d>=2&&a.every(x=>x%2===0)){d-=2;a=a.map(x=>x/2);}return {a,d};}
 queue.push(init);seen.set(key(init),1);const projected=new Map();for(let i=0;i<queue.length;i++){let q=queue[i],p=proj(q);projected.set(p,(projected.get(p)||0)+1);for(let e of es){let z=mul(q,e),k=key(z);if(!seen.has(k)){seen.set(k,1);queue.push(z);}}}
 let hasWitness=es.some((e,i)=>es.slice(i+1).some(f=>{let k=e.v.findIndex(x=>f.v.includes(x));return k<0||e.s[k]===f.s[f.v.indexOf(e.v[k])];}));let phase=hasWitness?2:1;
 let ad=Array.from({length:4},()=>[]);for(let e of es){let [u,v]=e.v,s=-e.s[0]*e.s[1];ad[u].push([v,s]);ad[v].push([u,s]);}let label=Array(4).fill(0),expected=1;for(let u=0;u<4;u++)if(!label[u]){let q=[u],tw=false;label[u]=1;for(let i=0;i<q.length;i++)for(let [v,s] of ad[q[i]])if(!label[v]){label[v]=label[q[i]]*s;q.push(v);}else if(label[v]!==label[q[i]]*s)tw=true;for(let k=2;k<=q.length;k++)expected*=k;if(tw)expected*=2**(q.length-1);}
 if(projected.size!==expected||queue.length!==expected*phase||Array.from(projected.values()).some(n=>n!==phase))throw Error(JSON.stringify({es,expected,phase,projected:projected.size,actual:queue.length}));
 cases++;lifts+=queue.length;classes+=projected.size;if(hasWitness)central++;else noCentral++;let k=es.length+":"+phase;hist[k]=(hist[k]||0)+1;
 } 
 // Every edge can be absent or carry any of the four endpoint coefficient pairs.
 for(let i=0;i<5**6;i++){let n=i,es=[];for(let k=0;k<6;k++){let a=n%5;n=Math.floor(n/5);if(a)es.push({v:edges[k],s:[a-1&1?-1:1,a-1&2?-1:1]});}solve(es);}
 return {cases,lifts,classes,central,noCentral,hist,failures};
}
if(typeof module!=="undefined")module.exports=replayMixed;
if(typeof require!=="undefined"&&require.main===module)console.log(JSON.stringify(replayMixed(),null,2));