function replay(){
const rows=[22,41,73,134,97,146,148,104],par=x=>{let t=0;while(x){x&=x-1;t^=1}return t},B=(x,y)=>rows.reduce((t,r,k)=>t^(((x>>k)&1)*par(r&y)),0),H=[36,96,67,99,100],pairs=[[6,33],[9,18],[105,106],[151,255]],bank={E:[1,2,4,8,16,32,64,128],U:[14,13,11,7,16,32,64,128]},paths={E:[[8,5],[0,1],[5,1],[1,2],[2,6]],U:[[8,5],[5,3],[3,6],[0,1],[5,1]]};
const c=Array.from({length:256},(_,a)=>Uint8Array.from({length:256},(_,b)=>pairs.reduce((z,[p,r])=>z^(B(a,p)&B(b,r)),0)));
const mul=(a,b)=>[a[0]^b[0],a[1]^b[1]^c[a[0]][b[0]]],inv=a=>[a[0],a[1]^c[a[0]][a[0]]],eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];for(let h of H)if(c[h][h])throw Error("square");
let words=[];function walk(x,w,ct,s){if(w.length===4&&B(x,H[4]))return;if(w.length===8){if(x!==128)throw Error("return");words.push({w,s});return}for(let a=0;a<4;a++)if(ct[a]<2&&B(x,H[a])){let d=ct.slice();d[a]++;walk(x^H[a],[...w,a],d,s^w.filter(i=>i>a).length%2)}}walk(128,[],[0,0,0,0],0);if(words.length!==44)throw Error("word census");
let counts={worlds:0,direct:0,hit:0,negativeFault:0,strict:words.filter(w=>new Set(w.w.slice(0,4)).size===4).length,positive:words.filter(w=>!w.s).length};
for(let tag of ["E","U"])for(let state=0;state<256;state++)for(let {w,s} of words)for(let fault=0;fault<2;fault++)for(let tariff of ["direct","hit"]){
let init=bank[tag].map((x,i)=>[x,state>>i&1]),v=init.map(x=>x.slice()),cost=0;const act=(i,j,hit,reverse=false)=>{if(B(v[i][0],v[j][0])!==hit)throw Error("invalid operation");v[j]=mul(v[j],reverse?inv(v[i]):v[i]);cost++};
if(!B(v[0][0],v[1][0]))throw Error("birth");v.push(mul(v[0],v[1]));cost++;act(6,8,0);for(let [i,j] of paths[tag])act(i,j,1);let installed=v.map(x=>x.slice()),slots=H.map(h=>v.findIndex(x=>x[0]===h));if(v[7][0]!==128||slots.includes(-1))throw Error("layout");
const A=slots[0];if(!B(v[7][0],v[A][0]))throw Error("witness birth");v.push(mul(v[7],v[A]));cost++;let stable=v[9].slice();
for(let [k,i] of w.entries()){if(k===4&&B(v[7][0],v[slots[4]][0]))throw Error("refusal");act(slots[i],7,1)}
if(v[7][0]!==128)throw Error("grade return");
if((v[7][1]^installed[7][1])!==s)throw Error("predicted sign");
v[7][1]^=fault;let relative=mul(inv(v[9]),mul(v[7],v[A]));let theta=s^fault;if(relative[0]||relative[1]!==theta||!eq(v[9],stable))throw Error("witness");
if(theta){if(tariff==="direct"){v[7][1]^=1;cost++}else{for(let i of [0,1,2,0,1,2])act(slots[i],7,1)}}if(!eq(v[9],mul(v[7],v[A])))throw Error("witness discharge");v.pop();cost++;if(v.some((a,j)=>!eq(a,installed[j])))throw Error("signed bank restoration");
for(let [i,j] of paths[tag].slice().reverse())act(i,j,1,true);act(6,8,0,true);if(!eq(v[8],mul(v[0],v[1])))throw Error("close child");v.pop();cost++;if(v.some((a,j)=>!eq(a,init[j])))throw Error("original signed return");if(cost!==24+(theta?(tariff==="direct"?1:6):0))throw Error("price");
counts.worlds++;counts[tariff]++;counts.negativeFault+=theta;
}return counts;
}
const result=replay();if(result.worlds!==90112||result.strict!==16||result.positive!==28)throw Error("census");console.log(JSON.stringify(result,null,2));