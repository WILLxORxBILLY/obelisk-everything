/* Exact finite replay; run node signed-local-replay.js. */
console.log(JSON.stringify((()=>{
const mod=x=>(x+6)%6;
const hit=(p,j)=>mod(p-j)===2;
const reverse=(p,j)=>mod(p-j)===1;
function replay(k,word){
 const rows=[];let bad=[];
 for(let c=0;c<2**k;c++)for(let b=0;b<2;b++){
  let p=3*b,h=0,rev=0;let sequence=[p],actors=[];
  for(const a of word){
   const j=a<6?a:3*((c>>(a-6))&1);
   actors.push(j);const n=hit(p,j)?mod(p-1):p;
   h+=Number(hit(p,j));rev+=Number(reverse(p,j));p=n;sequence.push(p);
  }
  if(p!==3*(b^(c===2**k-1?1:0)))throw Error("wrong gate");
  rows.push({c,b,h,rev,sequence,actors});
 }
 for(let i=0;i<word.length;i++)for(let j=0;j<6;j++){
  let sub=rows.filter(x=>x.actors[i]===j);
  if(sub.some(x=>reverse(x.sequence[i],j))&&sub.some(x=>hit(x.sequence[i],j)))bad.push([i+1,j]);
 }
 return {rows,bad};
}
function bfs(k,strict){
 const N=2**k,L=2*N;const start=Array.from({length:L},(_,i)=>i%2*3),goal=start.slice();goal[L-2]=3;goal[L-1]=0;
 const key=x=>x.reduce((n,p)=>6*n+p,0),goalKey=key(goal);
 const path=new Map([[key(start),[-1,-1,0]]]),q=[start];
 for(let at=0;at<q.length;at++){
  let x=q[at],h=key(x),d=path.get(h)[2];
  if(h===goalKey){let w=[];while(path.get(h)[0]!==-1){const [prev,a]=path.get(h);w.push(a);h=prev}return {depth:d,discovered:path.size,word:w.reverse()}}
  for(let a=0;a<6+k;a++){
   let bits=0,okay=true;let y=x.slice();
   for(let i=0;i<L;i++){
    let j=a<6?a:3*(Math.floor(i/2)>>(a-6)&1);
    const f=hit(x[i],j),r=reverse(x[i],j);
    if(strict&&r){okay=false;break}
    if(f){bits|=1<<(2*j);y[i]=mod(x[i]-1)}
    if(r)bits|=2<<(2*j);
   }
   if(!okay)continue;
   for(let j=0;j<6;j++)if((bits>>(2*j)&3)===3){okay=false;break}
   if(!okay)continue;
   let g=key(y);if(!path.has(g)){path.set(g,[h,a,d+1]);q.push(y)}
  }
 }
 throw Error("unreachable");
}
const parse=s=>s.split(" ").map(x=>x==="X"?6:x==="Y"?7:+x);
const old=replay(2,parse("1 0 4 3 2 1 5 4 3 2 X Y 5 0 1 4 3 2 X Y 1 5 0 4 3 2 5"));
const signed=replay(2,parse("1 4 3 2 X 5 0 1 4 X 5 Y 2 3 4 5 0 1 X 2 1 Y 2 3 4 5 0 1 X 2 1 4 3 2 Y 5"));
const search=[];
for(let k=0;k<=2;k++)for(let strict of [false,true])search.push({k,strict,...bfs(k,strict)});
if(signed.rows.some(x=>x.rev))throw Error("reverse leg occupied");
if(search.some(x=>x.depth!==[6,20,36][x.k]))throw Error("minimum discrepancy");
return {old,signed,search};
})(),null,2));
