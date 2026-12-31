// Exact finite-group check of nonabelian paired transport kernel.
const assert=(c,m)=>{if(!c)throw Error(m||'assertion failed')};
function closure(tab,gens){const n=tab.length,seen=new Uint8Array(n),q=[0];seen[0]=1;for(let j=0;j<q.length;j++)for(let g of gens){let z=tab[q[j]][g];if(!seen[z]){seen[z]=1;q.push(z)}}return q}
function perms(a){return a.length?a.flatMap((v,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[v,...p])):[[]]}
function permGroup(n,even,gensStr){let E=perms(Array.from({length:n},(_,i)=>i)).filter(p=>!even||p.reduce((s,x,i)=>s+p.slice(i+1).filter(y=>y<x).length,0)%2===0),idx=new Map(E.map((a,i)=>[a.join(''),i]));return {tab:E.map(a=>E.map(b=>idx.get(b.map(i=>a[i]).join('')))),gens:gensStr.map(x=>idx.get(x))}}
const cyc=n=>({tab:Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>(i+j)%n)),gens:[1]});
const S3=permGroup(3,false,['102','120']),A4=permGroup(4,true,['1203','1032']),A5=permGroup(5,true,['12034','12340']);
const Q8={tab:Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>{let a=i%4,b=j%4,s=(i>=4)^(j>=4),c;if(!a)c=b;else if(!b)c=a;else if(a===b){c=0;s^=1}else{c=6-a-b;if(!((a===1&&b===2)||(a===2&&b===3)||(a===3&&b===1)))s^=1}return c+4*s})),gens:[1,2]};
const D8={tab:Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>((i%4+(i>=4?-1:1)*(j%4)+4)%4)+4*((i>=4)^(j>=4)))),gens:[1,4]};
function verifyGroup(G){let n=G.tab.length;for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++)assert(G.tab[G.tab[i][j]][k]===G.tab[i][G.tab[j][k]]);assert(closure(G.tab,G.gens).length===n)}
function kernel(G,m){let {tab,gens}=G,n=tab.length,inv=tab.map((r,i)=>r.findIndex(x=>x===0));let comm=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)comm.push(tab[tab[tab[i][j]][inv[i]]][inv[j]]);
 let der=closure(tab,comm),ab=n/der.length,expected=n**m/ab;let pow=Array.from({length:m},(_,i)=>n**i),N=n**m,visited=new Uint8Array(N),q=new Uint32Array(N);visited[0]=1;let tail=1;
 let moves=[];for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)for(let g0 of gens)for(let g of [g0,inv[g0]])moves.push([i,j,g,inv[g]]);
 for(let k=0;k<tail;k++){let x=q[k],d=pow.map(p=>Math.floor(x/p)%n);for(let [i,j,g,h] of moves){let y=x+(tab[g][d[i]]-d[i])*pow[i]+(tab[h][d[j]]-d[j])*pow[j];if(!visited[y]){visited[y]=1;q[tail++]=y}}}
 assert(tail===expected,'kernel order');return {labelGroupOrder:n,commutatorSubgroupOrder:der.length,abelianizationOrder:ab,sites:m,pairedKernelOrder:tail,fullActionOrder:tail*Array.from({length:m},(_,i)=>i+1).reduce((a,b)=>a*b,1)}
}
let rows=[];for(let [name,G] of Object.entries({C2:cyc(2),C3:cyc(3),S3,Q8,D8,A4,A5})){verifyGroup(G);for(let m of name==='A5'?[3]:[3,4])rows.push({group:name,...kernel(G,m)})}console.log(JSON.stringify(rows,null,2));
