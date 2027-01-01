// Exact Clifford arithmetic, no floating point. Coefficients represent n/(sqrt(2)^d).
function replay(){
function solve(m,edges){
 const N=1<<m, ones=Array(N).fill(0);ones[0]=1;
 const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n};
 const signs=Array.from({length:m},(_,i)=>Array.from({length:N},(_,a)=>pop(a>>> (i+1))%2?-1:1));
 function mul(v,e){let a=Array(N).fill(0),d=v.d+1;for(const i of e){for(let k=0;k<N;k++)if(v.a[k])a[k^(1<<i)]+=v.a[k]*signs[i][k];}while(d>=2&&a.every(x=>x%2===0)){a=a.map(x=>x/2);d-=2;}return {a,d};}
 const key=v=>v.d+":"+v.a.join(",");
 const proj=v=>v.d+":"+ (v.a.find(x=>x!==0)<0?v.a.map(x=>-x):v.a).join(",");
 const init={a:ones,d:0}, seen=new Map([[key(init),init]]), queue=[init], classes=new Map();
 for(let i=0;i<queue.length;i++){let v=queue[i],p=proj(v);classes.set(p,(classes.get(p)||0)+1);for(let e of edges){const w=mul(v,e),k=key(w);if(!seen.has(k)){seen.set(k,w);queue.push(w);}}}
 const counts=Array.from(new Set(classes.values())).sort();
 const adj=Array.from({length:m},()=>[]);for(let [i,j] of edges){adj[i].push(j);adj[j].push(i);}
 let color=Array(m).fill(-1),expected=1,twistedBits=0,parts=[];
 for(let v=0;v<m;v++)if(color[v]<0){let q=[v],bad=false;color[v]=0;for(let i=0;i<q.length;i++)for(let j of adj[q[i]]){if(color[j]<0){color[j]=1-color[q[i]];q.push(j);}else if(color[j]===color[q[i]])bad=true;}
 let k=q.length;for(let j=2;j<=k;j++)expected*=j;if(bad){expected*=2**(k-1);twistedBits+=k-1;}parts.push({size:k,twisted:bad});}
 let phase=edges.length>=2?2:1;if(classes.size!==expected||queue.length!==phase*expected||counts.length!==1||counts[0]!==phase)throw Error("count error "+JSON.stringify({m,edges,expected,got:queue.length,classes:classes.size,counts}));
 let shortest=null; const levels=[[init]], words=[[[]]];
 for(let len=1;len<=3&&shortest===null;len++){let next=[],nw=[], pmap=new Map();for(let i=0;i<levels[len-1].length;i++)for(let e=0;e<edges.length;e++){
 let v=mul(levels[len-1][i],edges[e]),w=[...words[len-1][i],e],p=proj(v),k=key(v),old=pmap.get(p);if(old&&old.key!==k){shortest=len;break;}pmap.set(p,{key:k});next.push(v);nw.push(w);}
 levels.push(next);words.push(nw);}
 let hasDisjoint=edges.some((e,i)=>edges.slice(i+1).some(f=>!f.some(x=>e.includes(x))));let expectedShortest=edges.length<2?null:hasDisjoint?2:3;
 if(shortest!==expectedShortest)throw Error("shortest "+JSON.stringify({m,edges,shortest,expectedShortest}));
 return {m,edges,parts,twistedBits,projective:classes.size,lifted:queue.length,phaseFibre:phase,shortestEqualLengthCollision:shortest};
}
let e4=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)e4.push([i,j]);
let four=Array.from({length:64},(_,mask)=>solve(4,e4.filter((_,i)=>mask>>i&1)));
let e6=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)e6.push([i,j]);
let cases=[[[0,1],[2,3],[4,5]],[[0,1],[1,2],[2,3],[3,4],[4,5]],[[0,1],[0,2],[0,3],[0,4],[0,5]],[[0,1],[1,2],[2,0],[2,3],[3,4],[4,5]],e6];
return {fourGraphs:four.length,fourLiftedTotal:four.reduce((s,x)=>s+x.lifted,0),fourProjectiveTotal:four.reduce((s,x)=>s+x.projective,0),K4:four[63],disjointPair:four.find(x=>x.edges.length===2&&x.shortestEqualLengthCollision===2),six:cases.map(e=>solve(6,e))};
}
if(typeof module!=="undefined")module.exports=replay;
if(typeof require!=="undefined"&&require.main===module) console.log(JSON.stringify(replay(),null,2));