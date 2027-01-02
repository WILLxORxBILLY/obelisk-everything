const wt=x=>{let k=0;while(x){x&=x-1;k++}return k};
for(const [name,R] of [["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]]){
 const B=(a,b)=>wt(R.reduce((s,r,i)=>a>>i&1?s^r:s,0)&b)&1;
 const q=x=>{let v=wt(x)&1;for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)v^=((x>>i&1)*(x>>j&1)*(R[i]>>j&1));return v};
 const w=(z,x)=>(z>>8)^B(z&255,x);
 let rows=[];for(let z=1;z<512;z++){let cnt=[0,0];for(let x=1;x<256;x++)if(w(z,x))cnt[q(x)]++;rows.push({z,cnt,cap:Math.max(...cnt)});}
 const dist={};for(let a of rows)dist[a.cap]=(dist[a.cap]??0)+1;
 if(JSON.stringify(dist)!==JSON.stringify({64:255,71:135,72:120,135:1}))throw Error("distribution");
 const results=[];
 for(let M of [63,64,70,71,72,134,135]){
 let bad=new Set(rows.filter(x=>x.cap<=M).map(x=>x.z)),safe=rows.filter(x=>!bad.has(x.z)).map(x=>x.z),S=new Set(safe);
 let K=[0]; if(!bad.size)K=Array.from({length:512},(_,x)=>x);else if(safe.length){K=[0,safe[0]];outer:for(let a of safe)for(let b of safe)if(a!==b&&S.has(a^b)){K=[0,a,b,a^b];break outer;}}
 // Search any possible three-dimensional admissible kernel if there is an obstruction.
 if(bad.size&&K.length===4){outer:for(let a of safe)for(let b of safe){if(a===b||!S.has(a^b))continue;for(let c of safe)if(c!==a&&c!==b&&c!==(a^b)&&S.has(c^a)&&S.has(c^b)&&S.has(c^a^b))throw Error("unexpected rank3 safe kernel");}}
 if(K.some(x=>bad.has(x)))throw Error("unsafe kernel");let k=9-Math.log2(K.length);
 // Degree-7 readouts are insensitive to constant word (mask 256).
 const degree7Fixed=bad.has(256)?null:bad.size===0?0:8;
 let queryCheck=0;for(let z of bad){if(z===256)continue;let found=false;for(let i=0;i<8;i++){let p=0,m=255^(1<<i);for(let x=1;x<256;x++)if((x&m)===m)p^=w(z,x);if(p)found=true;}if(!found)throw Error("no degree7 separator");queryCheck++;}
 results.push({M,ambiguousPairs:bad.size,kernel:K.length===512?"all":K,fixedExtra:k,degree7Fixed,adaptiveExtra:bad.size?1:0,degree7Adaptive:!bad.has(256),degree7Witnesses:queryCheck});
 }
 console.log(JSON.stringify({name,distribution:dist,results},null,2));
}
