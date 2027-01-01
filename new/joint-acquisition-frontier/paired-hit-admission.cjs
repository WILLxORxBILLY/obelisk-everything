
const assert=require('node:assert/strict');
const rows=[22,41,73,134,97,146,148,104],grades=[36,96,67,99,100];
function bit(x){let p=0;while(x){p^=1;x&=x-1}return p}
function pair(x,y){return rows.reduce((p,r,i)=>p^(((x>>i)&1)*bit(r&y)),0)}
const initials=grades.map(a=>pair(128,a));
assert.deepEqual(initials,[1,0,1,0,0]);
for(let i=0;i<5;i++) for(let j=0;j<5;j++)assert.equal(pair(grades[i],grades[j]),+(i!==j));
function trap(c,P){return P.every((p,i)=>!p||c[i]===2)&&c.every((v,i)=>P[i]||v!==1)&&c.some((v,i)=>!P[i]&&v===0)}
function parity(c){return c.reduce((a,b)=>a+b,0)%2}
function legal(c,P,i){return c[i]<2&&((+P[i])^parity(c)^(c[i]%2))===1}
function children(c,P){return c.flatMap((v,i)=>legal(c,P,i)?[c.map((x,j)=>x+(i===j))]:[])}
let tested=0;
for(let n=0;n<=9;n++)for(let a=0;a<=n;a++){
 const P=Array.from({length:n},(_,i)=>i<a),memo=new Map();
 function finish(c){let k=c.join('');if(memo.has(k))return memo.get(k);let l=c.every(x=>x===2)||children(c,P).some(d=>finish(d));memo.set(k,l);return l}
 for(let j=0;j<3**n;j++){
  let v=j,c=P.map(()=>{let x=v%3;v=Math.floor(v/3);return x});
  let bal=c.reduce((s,x,i)=>s+(x===1?(P[i]?1:-1):0),0);
  if(bal!==parity(c))continue;
  assert.equal(finish(c),!trap(c,P));
  const rev=c.map(v=>2-v);assert.equal(finish(rev),!trap(rev,P));tested++;
 }
}
const P=[true,false,true,false];const prefixes=new Map();
function enumerate(h,c,e,p,g){prefixes.set(h,{c,e,p,g});if(c.every(x=>x===2))return;let k=c.reduce((a,b)=>a+b,0);if(k===4&&!e){assert.equal(pair(g,grades[4]),0);enumerate(h+'E',c,1,p,g);return}
 for(let i=0;i<4;i++)if(legal(c,P,i)){assert.equal(pair(g,grades[i]),1);enumerate(h+'ABCD'[i],c.map((v,j)=>v+(i===j)),e,p^(c.slice(i+1).reduce((a,b)=>a+b,0)%2),g^grades[i])}
}
enumerate('',[0,0,0,0],0,0,128);
const good=[...prefixes].filter(([h,s])=>!trap(s.c,P)),dead=[...prefixes].filter(([h,s])=>trap(s.c,P));
const completed=[...prefixes].filter(([h,s])=>h.length===9);
const actual=new Set(completed.flatMap(([h])=>Array.from({length:10},(_,i)=>h.slice(0,i))));
assert.deepEqual(new Set(good.map(([h])=>h)),actual);
function panel({c,e,p}){const [a,b,d,f]=c.map(v=>+(v===2));return [e,b^f,d^p,a^b^d].join('')}
let local=0,denials=0;
for(const [h,s] of good)for(const j of 'ABCDE'){const dest=prefixes.get(h+j);if(dest)local++; if(dest&&!actual.has(h+j))denials++;assert.equal(!!dest&&!trap(dest.c,P),actual.has(h+j))}
const control=['AACBEBC','CDDCE'].map(h=>({h,...prefixes.get(h),panel:panel(prefixes.get(h)),live:actual.has(h)}));
assert.equal(control[0].panel,control[1].panel);assert.equal(control[0].g,control[1].g);assert.equal(good.length,231);assert.equal(dead.length,20);
console.log(JSON.stringify({tested,locallyLegal:prefixes.size,extendable:good.length,dead:dead.length,completed:completed.length,localOffers:local,deniedAfterLocal:denials,decisions:good.length*5,control},null,2));
