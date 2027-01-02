const E=[22,41,73,134,97,146,148,104],U=[230,217,185,118,110,157,155,103],N=256,roots=[1,2,4,8,16,32,64,128],p=x=>{let v=0;while(x){x&=x-1;v^=1}return v},mp=(R,x)=>R.reduce((m,r,i)=>x>>>i&1?m^r:m,0),B=(R,a,b)=>p(mp(R,a)&b),q=(R,x)=>{let z=0;for(let i=0;i<8;i++)if(x>>i&1)z^=1^p(R[i]&x&((1<<i)-1));return z};
const perm=(R,a)=>{const raw=Array.from({length:N},(_,x)=>x),ren=raw.map(x=>((x*73+29)&255)^0x95);let P=Array(N);for(let x=0;x<N;x++)P[ren[x]]=ren[B(R,a,x)?x^a:x];return{P,ren};};
const compose=(P,Q)=>Q.map(x=>P[x]),same=(P,Q)=>P.every((x,i)=>x===Q[i]),key=P=>P.join(",");
const receipts=[];
for(const [name,R] of [["E",E],["U",U]]){
 const supplied=roots.map(a=>perm(R,a)),ren=supplied[0].ren,gen=supplied.map(x=>x.P),T=[...gen],seen=new Set(T.map(key));
 for(let i=0;i<T.length;i++)for(const g of gen){const h=compose(g,compose(T[i],g)),k=key(h);if(!seen.has(k)){seen.add(k);T.push(h)}}
 if(T.length!==120)throw Error("root orbit");
 const all=Array.from({length:N},(_,i)=>i),zeros=all.filter(x=>T.every(g=>g[x]===x));if(zeros.length!==1||zeros[0]!==ren[0])throw Error("zero");
 const axes=[];for(const t of T){const central=T.filter(a=>same(compose(a,t),compose(t,a))),fixed=all.filter(x=>central.every(a=>a[x]===x));if(fixed.length!==2||!fixed.includes(zeros[0]))throw Error("central fixed");axes.push(fixed.find(x=>x!==zeros[0]));}
 if(new Set(axes).size!==120||axes.some(x=>!q(R,ren.indexOf(x))))throw Error("charge");
 const codes=all.map(x=>T.reduce((m,g,i)=>m|(g[x]!==x?1n<<BigInt(i):0n),0n)),index=new Map(codes.map((x,i)=>[x,i]));if(index.size!==256)throw Error("separation");
 // Addition is reconstructed from unlabeled permutation incidence alone.
 const add=(x,y)=>{let z=index.get(codes[x]^codes[y]);if(z===undefined)throw Error("closure");return z};
 for(let x=0;x<N;x++)for(let y=0;y<N;y++)if(add(ren[x],ren[y])!==ren[x^y])throw Error("add");
 // Choose a basis of recovered charged columns, using their reconstructed addition.
 const combos=new Map([[zeros[0],0]]),basis=[];for(let i=0;i<axes.length;i++){let a=axes[i];if(combos.has(a))continue;let bit=1<<basis.length;basis.push(i);for(const [x,m] of [...combos])combos.set(add(x,a),m|bit);if(combos.size===N)break}
 const comp=(x,y)=>{const mask=combos.get(x);return basis.reduce((v,i,j)=>v^((mask>>>j&1)&&T[i][y]!==y?1:0),0)};
 for(let x=0;x<N;x++)for(let y=0;y<N;y++)if(comp(ren[x],ren[y])!==B(R,x,y))throw Error("comparison");
 receipts.push({name,rootActions:T.length,reconstructedAxes:axes.length,additionChecks:N*N,comparisonChecks:N*N,basisSize:basis.length,zero:zeros[0]});
}
console.log(JSON.stringify(receipts,null,2));