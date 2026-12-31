'use strict';
const seq=(n,f=i=>i)=>Array.from({length:n},(_,i)=>f(i));
const sum=a=>a.reduce((x,y)=>x+y,0), dot=(a,b)=>sum(a.map((v,i)=>v*b[i]));
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const requireOK=(p,s)=>{if(!p)throw Error(s)};
const cells=seq(6,i=>seq(6-i,j=>[i,i+j])).flat(),pairs=seq(4,i=>seq(4-i,j=>[i+1,i+j+2])).flat();
const slot=(a,b)=>6*a-a*(a-1)/2+b-a;
const schedule=[3,2,3,2].flatMap((n,t)=>seq(n,i=>[t+1,i+1]));
const delta=(v,u)=>v.map((x,i)=>x-u[i]);
function tick(T){
 const out=seq(21,()=>0);
 // Move one walker by a signed step and sort.
 const put=(i,j,v)=>out[slot(Math.min(i,j),Math.max(i,j))]+=v;
 cells.forEach(([i,j],k)=>{
   for(const s of [-1,1]){
     put(Math.min(5,Math.max(0,i+s)),j,T[k]);
     put(i,Math.min(5,Math.max(0,j+s)),T[k]);
   }
 });
 return out;
}
function margins(T){return seq(2,d=>seq(6,i=>sum(T.map((v,k)=>cells[k][d]===i?v:0))))}
function square(u){
 const t=seq(21,()=>0);
 pairs.forEach(([a,b],k)=>{for(let i=0;i<2;i++)for(let j=0;j<2;j++)t[slot(a-1+i,b-1+j)]+=(i===j?1:-1)*u[k]});
 return t;
}
function plus(a,b){return a.map((x,i)=>x+b[i])}
const unit=(k,v=1)=>seq(10,i=>i===k?v:0);
const base=seq(21,i=>i===20?4:1), second=cells.map(([i,j])=>((i===1&&j===3)||(i===2&&j===2))?12:0);
const gallery={
 I:['Pairing I',cells.map(([i,j])=>((i===1&&j===2)||(i===2&&j===3))?12:0),second],
 II:['Pairing II',second,second],
 odd:['Odd band · U12',plus(base,square(unit(0))),base],
 corner:['Last corner · U15',plus(base,square(unit(3))),base],
 far:['Odd band · U45',plus(base,square(unit(9))),base],
 base:['Dense base',base,base]
};
function tap(T,a){return sum(T.map((x,k)=>cells[k][1]<a?x:0))}
function evolve(T){
 const states=[T];for(let k=0;k<4;k++)states.push(tick(states[k]));
 return states;
}
function prefix(T,a,b){return sum(T.map((x,k)=>cells[k][0]<a&&cells[k][1]<b?x:0))}
function lifted(T){return seq(5,i=>seq(5,j=>prefix(T,i+1,j+1)+prefix(T,j+1,i+1)))}
function readings(states){return schedule.map(([t,k])=>tap(states[t],k))}
function columns(C){return seq(C[0].length,i=>C.map(c=>c[i]))}
const M=columns(pairs.map((_,k)=>readings(evolve(square(unit(k))))));
const inverse12=[
 [12,0,0,0,0,0,0,0,0,0],[0,0,0,12,0,0,0,0,0,0],[-24,-36,0,0,0,12,0,0,0,0],
 [0,0,0,-12,-48,0,0,0,12,0],[-12,12,0,0,0,0,0,0,0,0],[0,0,0,-24,12,0,0,0,0,0],
 [48,36,-36,0,0,-36,12,0,0,0],[12,-12,12,0,0,0,0,0,0,0],[0,0,0,48,0,0,0,0,-12,3],[-36,0,0,0,0,24,-12,4,0,0]
];
function recover(history){return inverse12.map(row=>row.some((a,j)=>a&&history[j]==null)?null:sum(row.map((a,j)=>a*(history[j]??0)))/12)}
function experiment(T,R){
 requireOK(sum(T)===24&&T.every(x=>x>=0&&Number.isInteger(x))&&eq(margins(T),margins(R)),'Invalid mass fixture');
 const trajectory=evolve(T), reference=evolve(R);
 const raw=readings(trajectory),zero=readings(reference),d=delta(raw,zero);
 const decoded=recover(d);
 const rebuilt=plus(R,square(decoded));
 requireOK(eq(T,rebuilt),'Decoder mismatch');
 return {T,R,trajectory,reference,raw,zero,d,decoded,rebuilt};
}
function adjacent(H){return seq(5,i=>seq(5,j=>sum([H[i-1]?.[j],H[i+1]?.[j],H[i][j-1],H[i][j+1]].map(v=>v??0))))}
const denominator=t=>24*4**t;
const digits=n=>String(n).replace(/-/g,'−');
function frac(n,d){
 if(!n)return '0';let a=Math.abs(n),b=d;
 while(b)[a,b]=[b,a%b];
 return digits(n/a)+(d===a?'':'/'+(d/a));
}
function signed(v){return v==null?'·':(v>0?'+':'')+digits(v)}
const z=[1,-2,0,0,0,0,0,2,0,0,0,0,-2,0,0,0,2,0,0,-2,1];
const collision=z.map((x,i)=>Math.max(x,0)+(i===20?18:0)),otherCollision=z.map((x,i)=>Math.max(-x,0)+(i===20?18:0));
requireOK(eq(tick(collision),tick(otherCollision)),'Full collision failed');
