// Self-contained Boolean arithmetic control; Node.js, no imported dependencies.
// Controller TSV is optional comparison input, never used during generation.
const assert=require("node:assert/strict"),fs=require("node:fs");
const A=[36,96,67,99],G=[22,41,73,134,97,146,148,104],letters="ABCDE";
const parity=x=>{let p=0;for(;x;x&=x-1)p^=1;return p};
const B=(x,y)=>{let z=0;for(let i=0;i<8;i++)if(x>>i&1)z^=G[i];return parity(z&y)};
const g=c=>c.reduce((s,n,j)=>s^(n&1?A[j]:0),128),sum=c=>c.reduce((a,b)=>a+b,0);
const K=s=>s.c.join("")+Number(s.e)+s.p;
const valid=s=>s.c.every(n=>n>=0&&n<=2)&&(!s.e?sum(s.c)<=4:sum(s.c)>=4);
const root={c:[0,0,0,0],e:false,p:0},done=s=>s.e&&s.c.every(n=>n===2)&&g(s.c)===128;
function next(s,j){const {c,e,p}=s,t=sum(c);
 if(!valid(s))return null;
 if(j===4)return t===4&&!e&&!B(g(c),100)?{c,e:true,p}:null;
 if(t===4&&!e||c[j]>=2||!B(g(c),A[j]))return null;
 let d=c.slice();d[j]++;return{c:d,e,p:p^(sum(c.slice(j+1))&1)}}
function prev(s,j){const{c,e,p}=s,t=sum(c);if(!valid(s))return null;let b;
 if(j===4){if(!e||t!==4||B(g(c),100))return null;b={c,e:false,p}}
 else{if(!c[j]||!B(g(c),A[j])||e&&t===4)return null;
 let d=c.slice();d[j]--;b={c:d,e,p:p^(sum(d.slice(j+1))&1)}}
 let f=next(b,j);return f&&K(f)===K(s)?b:null}
const nmem=new Map(),lmem=new Map();
function N(s){let k=K(s);if(nmem.has(k))return nmem.get(k);if(!valid(s))return 0;let z=K(s)===K(root)?1:0;for(let j=0;j<5;j++){let b=prev(s,j);if(b)z+=N(b)}nmem.set(k,z);return z}
function L(s){let k=K(s);if(lmem.has(k))return lmem.get(k);if(!valid(s))return false;let b=done(s);for(let j=0;j<5&&!b;j++){let t=next(s,j);if(t&&L(t))b=true}lmem.set(k,b);return b}
const words=[];function walk(s,h){if(done(s)){words.push({h,p:s.p});return}for(let j=0;j<5;j++){let t=next(s,j);if(t)walk(t,h+letters[j])}}walk(root,"");
assert.equal(words.length,44);assert.equal(words.filter(x=>!x.p).length,28);
const suffix=new Map();for(const w of words)for(let i=0;i<=w.h.length;i++){let h=w.h.slice(0,i);if(!suffix.has(h))suffix.set(h,[]);suffix.get(h).push([w.h.slice(i),w.p])}
const pmap=x=>[16,10,36,7].reduce((z,m,i)=>z|(parity(x&m)<<i),0);
function xval(s){return s.c.reduce((z,n,j)=>z|((n===2?1:0)<<j),0)|(Number(s.e)<<4)|(s.p<<5)}
const rows=[...suffix].map(([h,f])=>{let s=root;for(let a of h)s=next(s,letters.indexOf(a));let x=xval(s);
 return{h,s,grade:g(s.c),x,y:pmap(x),f:JSON.stringify(f.sort((a,b)=>a[0].localeCompare(b[0]))),suffix:f}});
assert.equal(rows.length,231);
const forbidden=new Set();for(let a of rows)for(let b of rows)if(a.grade===b.grade&&a.f!==b.f)forbidden.add(a.x^b.x);
assert.equal(forbidden.size,52);const kernels=new Set();
for(let a=1;a<64;a++)for(let b=a+1;b<64;b++)if(![a,b,a^b].some(x=>forbidden.has(x)))kernels.add([a,b,a^b].sort((a,b)=>a-b).join(","));
assert.deepEqual([...kernels].sort(),["11,37,46","14,37,43"]);
const classes=new Map(),reverse=new Map();
for(let r of rows){let k=r.grade+":"+r.y,k2=r.grade+":"+r.f;
 if(classes.has(k))assert.equal(classes.get(k).f,r.f);if(reverse.has(k2))assert.equal(reverse.get(k2),r.y);classes.set(k,r);reverse.set(k2,r.y)}
assert.equal(classes.size,85);
const probes=[73,130,79,89];for(let i=0;i<4;i++)for(let j=0;j<4;j++)assert.equal(B(probes[i],A[j]),Number(i===j));
let positive=0,decisions=0;
for(let r of classes.values()){
 let o=probes.map(a=>B(a,r.grade)^B(a,128)),fits=[];
 assert.deepEqual(o,r.s.c.map(n=>n&1));
 for(let x=0;x<64;x++)if(pmap(x)===r.y&&!((x&15)&o.reduce((a,b,i)=>a|(b<<i),0))){
  const s={c:o.map((v,i)=>v+2*(x>>i&1)),e:!!(x&16),p:x>>5};if(N(s)&&L(s))fits.push(s)}
 assert.equal(fits.length,1);assert.equal(K(fits[0]),K(r.s));
 for(let j=0;j<5;j++){let t=next(fits[0],j),ok=!!(t&&L(t));assert.equal(ok,r.suffix.some(s=>s[0].startsWith(letters[j])));decisions++;
 if(ok){positive++;let o=r.s.c[j]&1,d=sum(r.s.c.slice(j+1))&1;
 let delta=j===4?1:((j===1||j===3?o:0)<<1)|((d^(j===2?o:0))<<2)|((j<3?o:0)<<3);
 assert.equal(r.y^delta,pmap(xval(t)))}}
}
assert.equal(decisions,425);assert.equal(positive,116);
const all=[],groups=new Map(),signed=new Map();for(let i=0;i<81;i++){const c=[0,1,2,3].map(j=>Math.floor(i/3**j)%3);for(let e of [false,true])for(let p of [0,1]){let s={c,e,p};if(valid(s)&&N(s)&&L(s))all.push(s)}}
all.sort((a,b)=>K(a).localeCompare(K(b)));assert.equal(all.length,85);
for(let s of all)for(let[m,k]of[[groups,g(s.c)],[signed,g(s.c)+":"+s.p]]){if(!m.has(k))m.set(k,[]);m.get(k).push(s)}
const counts=m=>[...m].map(([k,v])=>[k,v.reduce((a,s)=>a+N(s),0)]);
assert.equal(Math.max(...counts(groups).map(x=>x[1])),59);assert.equal(Math.max(...counts(signed).map(x=>x[1])),43);
function decode(z,r){for(let s of groups.get(z)||[]){if(r<N(s))return{s,r};r-=N(s)}throw Error("invalid rank")}
function encode(s,r){let z=g(s.c),off=0;for(let t of groups.get(z)){if(K(s)===K(t))return[z,off+r];off+=N(t)}throw Error("not viable")}
function push(z,i,j){let{s,r}=decode(z,i),t=next(s,j);if(!t||!L(t))return null;for(let a=0;a<j;a++){let b=prev(t,a);if(b)r+=N(b)}assert.equal(K(prev(t,j)),K(s));return encode(t,r)}
function pop(z,i){let{s,r}=decode(z,i);if(K(s)===K(root))return null;for(let j=0;j<5;j++){let b=prev(s,j);if(!b)continue;if(r<N(b))return{j,code:encode(b,r)};r-=N(b)}throw Error("bad predecessor rank")}
const codes=new Map(),paths=new Set(rows.map(x=>x.h));let cases=0,denials=0;
for(let r of rows){let c=encode(root,0);for(let a of r.h)c=push(...c,letters.indexOf(a));assert.equal(c[0],r.grade);assert(!codes.has(c.join(":")));codes.set(c.join(":"),r.h);
 let inv="",t=c;for(let z;(z=pop(...t));){inv=letters[z.j]+inv;t=z.code}assert.equal(inv,r.h);
 for(let j=0;j<5;j++){let z=push(...c,j);assert.equal(!!z,paths.has(r.h+letters[j]));cases++;if(!z)denials++}}
assert.equal(cases,1155);assert.equal(denials,925);
let controllerMatched=null;if(process.argv[2]){let tab=fs.readFileSync(process.argv[2],"utf8").trim().split(/\r?\n/).slice(1).map(x=>x.trim().split(/\s+/).map(Number));
 let hs=[],map=new Map();for(let n of tab){let h=n[7]<0?"":hs[n[7]]+letters[n[8]];hs.push(h);let r=rows.find(x=>x.h===h);assert.equal(r.grade,n[1]);let k=r.grade+":"+r.y;if(map.has(k))assert.equal(map.get(k),n[3]);map.set(k,n[3])}assert.equal(hs.length,231);assert.equal(new Set(hs).size,231);assert.equal(map.size,85);assert.equal(new Set(map.values()).size,85);controllerMatched=true}
console.log(JSON.stringify({completed:44,prefixes:rows.length,classes:classes.size,forbidden:[...forbidden].sort((a,b)=>a-b),kernels:[...kernels].sort(),decisions,positive,grade:counts(groups),signed:counts(signed),cases,denials,controllerMatched,rankExamples:[...codes].filter(x=>["AACB","CBAA","ABCDEBCDA","ADCBEDCBA"].includes(x[1]))},null,2));
