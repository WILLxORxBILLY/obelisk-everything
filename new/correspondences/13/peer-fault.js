const rows=[22,41,73,134,97,146,148,104];
const pop=x=>{let n=0;while(x){x&=x-1;n++}return n},par=x=>pop(x)%2;
const B=(x,y)=>rows.reduce((z,r,k)=>z^(((x>>k)&1)*par(r&y)),0);
const H=[36,67,96,99,100], banks={E:[1,96,100,8,16,99,36,128,67],U:[14,96,11,100,16,99,36,128,67]};
const assert=(x,msg)=>{if(!x)throw Error(msg)};
for(const [tag,v] of Object.entries(banks)){
 const p=[36,67,tag==='E'?8:11], full=v.concat(p.map(x=>x^128));
 assert(p.every(x=>B(128,x)===1),'partners');
 const basis=[v.reduce((a,x,i)=>a^(H.includes(x)?1<<i:0),0),...p.map((x,i)=>(1<<7)|(1<<v.indexOf(x))|(1<<(9+i)))];
 const span=new Set(Array.from({length:16},(_,k)=>basis.reduce((s,b,j)=>s^((k>>j&1)?b:0),0)));
 assert(span.size===16,'basis independent');
 for(let j=0;j<4096;j++){const z=full.reduce((s,x,i)=>s^((j>>i&1)?x:0),0);assert((z===0)===span.has(j),'kernel');}
 const col=full.map((x,i)=>basis.reduce((s,r,j)=>s|((r>>i&1)<<j),0));
 const refs=new Set([0,...col.filter((_,i)=>i!==7)]);assert(refs.size===7,'classes');
 const joint=new Set([...refs,...[...refs].map(x=>x^col[7])]);assert(joint.size===14,'joint classes');
 assert(col[7]===14&&col[v.indexOf(p[2])]===col[11],'target / alias');
 for(const theta of [0,1])for(const e of refs){const r=(e^(theta?14:0))>>1;assert((pop(r)>=2?1:0)===theta,'majority');const a=r&1,b=r>>1&1,c=r>>2&1;assert((a===b?a:c)===theta,'adaptive');}
 console.log(tag,{p,full,basis,col,refClasses:refs.size,jointClasses:joint.size});
}
for(let k=1;k<=3;k++){const n=1<<k;const overlap=Array.from({length:n},(_,x)=>x).filter(x=>pop(x)<=1&&pop(x^(n-1))<=1);assert((overlap.length===0)===(k===3),'distance');}
for(let a=0;a<8;a++)for(let b=0;b<8;b++){const m=new Map();let conflict=false;for(let r=0;r<8;r++){const y=par(a&r)+2*par(b&r),z=pop(r)>=2;if(m.has(y)&&m.get(y)!==z)conflict=true;m.set(y,z)}assert(conflict,'fixed-two');}
console.log('ALL CHECKS PASS');
