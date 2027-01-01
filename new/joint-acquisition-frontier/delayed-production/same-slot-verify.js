{
function step(p,j){return (p-j+6)%6===2?(p+5)%6:p}
const pairs=[];let ix=Array.from({length:6},()=>Array(6).fill(-1));for(let p=0;p<6;p++)for(let q=0;q<6;q++)if(p!==q){ix[p][q]=pairs.length;pairs.push([p,q])}
function bfs(k){let m=1<<k,N=30**m,ops=6+k;let move=Array.from({length:m},(_,c)=>Array.from({length:ops},(_,a)=>{let j=a<6?a:3*(c>>(a-6)&1);return Int8Array.from(pairs.map(([p,q])=>ix[step(p,j)][step(q,j)]))}));let powers=Array.from({length:m},(_,i)=>30**i);let S=ix[0][3]*powers.reduce((a,b)=>a+b,0),T=S+(ix[3][0]-ix[0][3])*powers[m-1];let parent=new Int32Array(N);parent.fill(-2);let action=new Int8Array(N),dist=new Uint8Array(N),queue=new Int32Array(N);let h=0,t=0;parent[S]=-1;queue[t++]=S;while(h<t&&parent[T]===-2){let s=queue[h++];let p=powers.map(p=>Math.floor(s/p)%30);for(let a=0;a<ops;a++){let v=0;for(let c=0;c<m;c++){let d=move[c][a][p[c]];if(d<0){v=-1;break}v+=d*powers[c]}if(v>=0&&parent[v]===-2){parent[v]=s;action[v]=a;dist[v]=dist[s]+1;queue[t++]=v}}}
if(parent[T]===-2)throw Error("no gate");let word=[],cur=T;while(cur!==S){word.unshift(action[cur]);cur=parent[cur]}
return {k,states:N,discovered:t,length:word.length,word:word.map(a=>a<6?String(a):(a===6?"X":"Y")).join(" "),table:verify(word,k)}}
function verify(word,k){let table=[];for(let c=0;c<1<<k;c++)for(let b=0;b<2;b++){let p=3*b,h=0,seq=[p],bits=[];for(let a of word){let j=a<6?a:3*(c>>(a-6)&1),q=step(p,j);h+=q!==p;bits.push(q!==p?1:0);p=q;seq.push(p)}if(p!==3*(b^(c===(1<<k)-1)))throw Error("wrong gate");table.push({control:c,b,out:p/3,hits:h,trace:bits.join(""),phases:seq})}
return table}
const output=[0,1,2].map(bfs);
let dw="1 0 4 3 2 1 5 4 3 2 X Y 5 0 1 4 3 2 X Y 1 5 0 4 3 2 5".split(" ").map(x=>x==="X"?6:x==="Y"?7:Number(x));
console.log(JSON.stringify({optimal:output,dreamer:verify(dw,2)},null,2))
}
{
function hit(p,j){return (p-j+6)%6===2?(p+5)%6:p}
const NOT="1 0 4 3 2 5".split(" "), CNOT="1 0 4 5 X 2 1 0 3 4 5 X 2 1 0 4 3 2 5".split(" "), TOF="1 0 4 3 2 1 5 4 3 2 X Y 5 0 1 4 3 2 X Y 1 5 0 4 3 2 5".split(" ");
function run(kind,x,y,b){let p={X:3*x,Y:3*y,A:3*b,B:3*(1-b)},hits={X:0,Y:0,A:0,B:0},attempts=0,trace=[];
function word(target,W,bindings={}){for(let a of W){let actor=a==="X"||a==="Y"?p[bindings[a]??a]:Number(a);let q=hit(p[target],actor);let h=+(q!==p[target]);hits[target]+=h;attempts++;trace.push([target,a,h]);p[target]=q}}
if(kind==="NOT"){word("A",NOT);word("B",NOT)}
if(kind==="CNOT"){word("A",CNOT);word("B",TOF,{X:"X",Y:"X"})}
if(kind==="TOF"){word("A",TOF);word("Y",NOT);word("B",TOF);word("X",NOT);word("B",TOF);word("Y",NOT);word("B",TOF);word("X",NOT);word("B",NOT)}
let f=kind==="NOT"?1:kind==="CNOT"?x:x&y;
if(p.X!==3*x||p.Y!==3*y||p.A!==3*(b^f)||p.B!==3*(1-(b^f)))throw Error("logic or restore");
return {kind,x,y,b,attempts,hits,total:Object.values(hits).reduce((a,v)=>a+v,0),trace:trace.map(t=>t[2]).join("")}
}
let out=[];for(let k of ["NOT","CNOT","TOF"]){let rows=[];for(let x=0;x<2;x++)for(let y=0;y<2;y++)for(let b=0;b<2;b++)rows.push(run(k,x,y,b));if(new Set(rows.map(r=>r.total)).size!==1)throw Error("not balanced");out.push({gate:k,total:rows[0].total,attempts:rows[0].attempts,rows:rows.map(({trace,...r})=>r),distinctAttemptTraces:new Set(rows.map(r=>r.trace)).size})}
console.log(JSON.stringify(out,null,2))
}