// Explicit Hall matching without materializing edges, including long rank-64 run.
function parity(x){let p=0;while(x){p^=1;x&=x-1}return p}
function rank(vals){const b=[];for(let x of vals){while(x){let p=31-Math.clz32(x);if(b[p])x^=b[p];else {b[p]=x;break}}}return b.filter(Boolean).length}
function sigs(n,d){let a=n/4;const off=[];for(let j=0;j<d-2;j++)off.push(1<<j);for(let x=1;off.length<a;x++)if(!off.includes(x))off.push(x);let s=off.flatMap(x=>[0,1,2,3].map(y=>(x<<2)|y));if(s.length!==n||new Set(s).size!==n||rank(s)!==d)throw Error("signature");for(let j=0;j<n;j+=4)if(s[j]^s[j+1]^s[j+2]^s[j+3])throw Error("four sum");return s}
function match(n,d){let s=sigs(n,d),L=Math.floor(((1<<d)-1)/n),site=Array.from({length:n},()=>[]),seen=0,augments=0,skips=0;
function hit(c,i){return parity(c&s[i])===1}
function insert(c){
 let best=-1,B=L;for(let i=0;i<n;i++)if(site[i].length<B&&hit(c,i)){best=i;B=site[i].length}
 if(best>=0){site[best].push(c);return true}
 // Alternating search on sites. The entry word associated with each site may displace one already assigned word.
 const prev=Array(n).fill(-2),via=Array(n).fill(-1),queue=[];
 for(let i=0;i<n;i++)if(hit(c,i)){prev[i]=-1;via[i]=c;queue.push(i)}
 for(let k=0;k<queue.length;k++){let i=queue[k];
  for(let j=0;j<n;j++)if(prev[j]===-2){let v=site[i].find(w=>hit(w,j));if(v!==undefined){prev[j]=i;via[j]=v;
    if(site[j].length<L){let at=j;while(prev[at]>=0){let from=prev[at],w=via[at];site[from].splice(site[from].indexOf(w),1);site[at].push(w);at=from}site[at].push(c);augments++;return true}queue.push(j)
  }}
 }
 return false
}
for(let c=1;c<(1<<d)&&seen<n*L;c++){if(insert(c))seen++;else skips++}
if(seen!==n*L)throw Error("matching incomplete");
const U=new Set();for(let i=0;i<n;i++){if(site[i].length!==L)throw Error("length");for(let j=0;j<L;j++){let w=site[i][j];if(!hit(w,i)||!w||U.has(w))throw Error("bad assignment");U.add(w)}}
return{n,d,L,assigned:U.size,skips,augments,signatures:s}
}
const cases=[[4,3],[8,4],[12,5],[16,6],[24,8],[32,10],[64,17]],result=cases.map(([n,d])=>match(n,d));console.log(JSON.stringify(result,null,2));