const rows=[];for(const [m,M] of [[2,2],[2,3],[2,4],[3,2],[3,3],[3,4]]){
 const a=new Array(m*m).fill(0),rs=new Array(m).fill(M),cs=rs.slice();let count=0,best=Infinity;
 function go(i){if(i===m*m){if(rs.some(Boolean)||cs.some(Boolean))return;count++;const v=m*M*M-a.reduce((s,x)=>s+x*x,0);if(v>0)best=Math.min(best,v);return}
 const r=Math.floor(i/m),c=i%m;
 for(let x=0;x<=Math.min(rs[r],cs[c]);x++){if(c===m-1&&x!==rs[r]||r===m-1&&x!==cs[c])continue;a[i]=x;rs[r]-=x;cs[c]-=x;go(i+1);rs[r]+=x;cs[c]+=x;}
 }
 go(0);if(best!==4*(M-1))throw Error("sharp overlap");rows.push({m,M,tables:count,scaledMin:best,den:M*M});
}console.log(JSON.stringify(rows,null,2));