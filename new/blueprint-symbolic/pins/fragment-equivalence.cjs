const assert=require('node:assert/strict');
const P=[1,0,1,0],L='ABCDE',cut=4;
const sum=a=>a.reduce((x,y)=>x+y,0),par=w=>{let p=0;for(let i=0;i<w.length;i++)for(let j=i+1;j<w.length;j++)if(w[i]!='E'&&w[j]!='E'&&w[i]>w[j])p^=1;return p};
const cOf=w=>[...L].map(j=>[...w].filter(k=>k===j).length);
const trap=c=>c[0]===2&&c[2]===2&&c[1]!==1&&c[3]!==1&&(c[1]===0||c[3]===0);
const legal=(c,j)=>c[j]<2&&(P[j]^(sum(c.slice(0,4))%2)^(c[j]%2))===1;
let words=[];
function walk(h,c){const k=sum(c.slice(0,4));if(k===8){words.push(h);return}if(k===cut&&!c[4]){walk(h+'E',c.map((v,i)=>v+(i===4)));return}
 for(let j=0;j<4;j++)if(legal(c,j))walk(h+L[j],c.map((v,i)=>v+(i===j)))}
walk('',[0,0,0,0,0]);
const prefixes=[...new Set(words.flatMap(w=>Array.from({length:10},(_,i)=>w.slice(0,i))))].sort();
const factors=[...new Set(words.flatMap(w=>Array.from({length:10},(_,i)=>Array.from({length:10-i},(_,j)=>w.slice(i,i+j))).flat()))].sort();
const profiles=[...new Map(prefixes.map(h=>[cOf(h).join(),cOf(h)])).values()].sort((a,b)=>a.join().localeCompare(b.join()));
function summary(w){const f=cOf(w),first=[-1,-1,-1,-1];let k=0,t=-1,valid=f[4]<=1;
 for(const a of w){let j=L.indexOf(a);if(j===4){t=k;continue}if(first[j]<0)first[j]=k%2;else if(first[j]===k%2)valid=false;k++}
 if(f.slice(0,4).some(v=>v>2))valid=false;
 return {f,first,t,paid:k,p:par(w),valid}
}
function formula(s,c){if(!s.valid)return false;const k=sum(c.slice(0,4)),e=c[4];
 if(s.f[4]){if(e!==0||k+s.t!==cut)return false}
 else if((e===0&&k+s.paid>cut)||(e===1&&k<cut))return false;
 for(let j=0;j<4;j++){if(c[j]+s.f[j]>2)return false;if(s.f[j]&&(P[j]^((k+s.first[j])%2)^(c[j]%2))!==1)return false}
 return !trap(c.map((v,i)=>v+s.f[i]));
}
const prefixSet=new Set(prefixes),unsigned=new Set(),signed=new Set(),domainOnly=new Set(), compressed=new Map();
let tests=0,checks=0;
for(const w of [...factors,'EE','AAAA','AE','AAAAEEEE']){const s=summary(w),dom=profiles.map(c=>+formula(s,c)).join('');
 const empty=!dom.includes('1');const u=empty?'0':s.f.join(',')+':'+dom, sg=empty?'0':u+':'+s.p;
 unsigned.add(u);signed.add(sg);domainOnly.add(dom);
 let vec=[];for(const h of prefixes){let c=cOf(h),valid=formula(s,c),actual=prefixSet.has(h+w);assert.equal(valid,actual);tests++;
 if(valid){let cross=0;for(let i=0;i<4;i++)for(let j=0;j<i;j++)cross^=c[i]*s.f[j]%2;
 assert.equal(par(h+w),par(h)^s.p^cross);checks++;vec.push(c.map((v,i)=>v+s.f[i]).join(',')+':'+(par(h)^s.p^cross))}else vec.push('0')}
 const k=vec.join('|');if(compressed.has(sg))assert.equal(compressed.get(sg),k);else compressed.set(sg,k);
}
assert.equal(new Set(compressed.values()).size,compressed.size);
assert.equal(unsigned.size,328);assert.equal(signed.size,453);
console.log(JSON.stringify({prefixes:prefixes.length,profiles:profiles.length,factors:factors.length,tests,checks,legalMonoid:unsigned.size,signedMonoid:signed.size,distinctDomains:domainOnly.size},null,2))

// A certificate decision over *counts*, not a prebuilt list of histories or profiles.
// Tracks the initial/terminal forward and reverse deadlock tests as 3-bit OR masks.
function mask(c,j,reverse=false){let x=reverse?2-c:c;if(P[j])return x!==2?1:0;return (x===1?2:0)|(x===0?4:0)}
const dead=m=>m===4;
function byDP(s,t,mode){
 // Return an actual count witness for one executable domain, or unequal domain membership.
 const n=P.length;
 for(let k=0;k<=2*n;k++)for(let e of [0,1]){
  if((e===0&&k>cut)||(e===1&&k<cut))continue;
  function phase(a){return a.valid&&(a.f[4]?e===0&&k+a.t===cut:e===1||k+a.paid<=cut)}
  let state=new Map([['0,0,0,0,0,0,'+(+phase(s))+','+(+phase(t)),[]]]);
  for(let j=0;j<n;j++){
   let next=new Map();for(const [key,w] of state){let [z,b,fo,ro,ts,tt,fs,ft]=key.split(',').map(Number);
   for(let x=0;x<=2;x++){
    if(z+x>k)continue;
    const y=x+s.f[j],v=x+t.f[j];
    const a=fs&&y<=2&&(!s.f[j]||(P[j]^((k+s.first[j])%2)^(x%2))===1);
    const d=ft&&v<=2&&(!t.f[j]||(P[j]^((k+t.first[j])%2)^(x%2))===1);
    let q=[z+x,b+(x===1?(P[j]?1:-1):0),fo|mask(x,j),ro|mask(x,j,true),ts|mask(y,j),tt|mask(v,j),+a,+d].join(',');
    if(!next.has(q))next.set(q,[...w,x])
   }}
   state=next
  }
  for(const [key,w] of state){let [z,b,fo,ro,ts,tt,fs,ft]=key.split(',').map(Number);if(z!==k||b!==k%2||dead(fo)||dead(ro))continue;let a=!!fs&&!dead(ts),d=!!ft&&!dead(tt);
   if(mode==='nonempty'?a:a!==d)return [...w,e];
  }
 }
 return null
}
let dpTests=0;
for(const w of [...factors,'EE','AAAA','AE','AAAAEEEE']){
 const s=summary(w),d=byDP(s,s,'nonempty');assert.equal(!!d,profiles.some(c=>formula(s,c)));if(d)assert.equal(formula(s,d),true);dpTests++;
}
let selected=factors.filter((_,i)=>i%17===0),same=0;
for(const a of selected)for(const b of selected){
 const s=summary(a),t=summary(b);if(s.f.join()!==t.f.join())continue;
 const d=byDP(s,t,'xor');assert.equal(!!d,profiles.some(c=>formula(s,c)!==formula(t,c)));if(d){assert.equal(formula(s,d)!==formula(t,d),true)}same++;
}
console.log(JSON.stringify({dpNonemptyTests:dpTests,dpSameIncrementPairs:same},null,2));