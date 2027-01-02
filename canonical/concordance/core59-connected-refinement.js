let out=[];for(const [m,M] of [[4,2],[4,3],[4,4],[6,2]]){
 const n=new Array(m*m).fill(0),deg=new Array(m).fill(0);let count=0,min=Infinity;
 function test(){let seen=new Set([0]);while(true){const before=seen.size;for(const i of [...seen])for(let j=0;j<m;j++)if(i!==j&&n[i*m+j])seen.add(j);if(seen.size===before)break}if(seen.size!==m)return;
 for(let i=0;i<m;i++)n[i*m+i]=M-deg[i];
 const v=m*M*M-n.reduce((s,x)=>s+x*x,0);count++;min=Math.min(min,v);
 }
 const e=[];for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)e.push([i,j]);
 function go(k){if(k===e.length){test();return}const [i,j]=e[k];for(let x=0;x<=Math.min(M-deg[i],M-deg[j]);x++){n[i*m+j]=n[j*m+i]=x;deg[i]+=x;deg[j]+=x;go(k+1);deg[i]-=x;deg[j]-=x;}}go(0);
 if(min!==m*2*(M-1))throw Error("connected trace");out.push({m,M,count,scaledMin:min});
}
let res=0;for(let m=2;m<=32;m++){const c=Array.from({length:m},(_,i)=>Math.cos(Math.PI*(i+.5)/m)),lam=2*(1-Math.cos(Math.PI/m));for(let i=0;i<m;i++){const z=(i?c[i]-c[i-1]:0)+(i<m-1?c[i]-c[i+1]:0);res=Math.max(res,Math.abs(z-lam*c[i]));}}
console.log(JSON.stringify({out,maxCosineResidual:res},null,2));