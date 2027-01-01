const assert=require('node:assert/strict');
function span(a){let s=new Set([0]);for(const x of a)for(const y of [...s])s.add(x^y);return [...s].sort((a,b)=>a-b)}
function key(a){return a.join(',')}
function subspaces(n){let all=new Map([['0',[]]]),q=[[]];for(let j=0;j<q.length;j++){let cur=q[j],s=new Set(span(cur));for(let v=1;v<2**n;v++)if(!s.has(v)){let b=[...cur,v],k=key(span(b));if(!all.has(k)){all.set(k,b);q.push(b)}}}return [...all.values()]}
function pop(x){let n=0;while(x){n++;x&=x-1}return n}
function rank(a){return Math.log2(span(a).length)}
const masks=[22,41,73,134,97,146,148,104];
function B8(x,y){let z=0;for(let i=0;i<8;i++)if(x>>i&1)z^=masks[i];return pop(z&y)%2}
function check(n,bank,B,target,mobile,helpers){let x0=bank[target],m0=bank[mobile],e=helpers.map(i=>bank[i]^x0),count=0,hits=0,continuations=0,patterns=new Set;
assert.equal(rank([x0,m0,...e]),n+2);assert.equal(B(x0,m0),1);
for(let i=0;i<n;i++){assert.equal(B(x0,e[i]),0);assert.equal(B(m0,e[i]),0);for(let j=0;j<n;j++)assert.equal(B(e[i],e[j]),0)}
function grade(v){let r=0;for(let i=0;i<n;i++)if(v>>i&1)r^=e[i];return r}
for(let L of subspaces(n)){
 let a=bank.slice(),P=[x0],bill=new Map,weights=Array(n).fill(0);
 function hit(k,j,record=true){assert.notEqual(k,j);assert.equal(B(a[k],a[j]),1);a[j]^=a[k];let id=k+':'+j;bill.set(id,(bill.get(id)||0)+1);if(j===target&&record)P.push(a[j]);hits++}
 function install(v){for(let i=0;i<n;i++)if(v>>i&1){hit(target,mobile);hit(helpers[i],mobile)}}
 function remove(v){for(let i=n-1;i>=0;i--)if(v>>i&1){hit(helpers[i],mobile);hit(target,mobile)}}
 hit(mobile,target);hit(mobile,target);
 for(let v of L){install(v);assert.equal(a[mobile],m0^grade(v));hit(mobile,target);hit(mobile,target);remove(v);for(let i=0;i<n;i++)if(v>>i&1)weights[i]++;}
 for(let i=0;i<n;i++)for(let k=weights[i];k<n;k++){hit(helpers[i],mobile);hit(helpers[i],mobile);hit(target,mobile);hit(target,mobile)}
 for(let k=L.length;k<n;k++){hit(mobile,target);hit(mobile,target)}
 assert.deepEqual(a,bank);assert.equal(bill.get(mobile+':'+target),2*(n+1));assert.equal(bill.get(target+':'+mobile)||0,2*n*n);for(let i of helpers)assert.equal(bill.get(i+':'+mobile),2*n);
 assert.equal([...bill.values()].reduce((s,x)=>s+x,0),4*n*n+2*n+2);
 assert.deepEqual(span(P),span([x0,m0,...L.map(grade)]));let lk=new Set(span(L)),response=[];
 for(let v=0;v<2**n;v++){let before=a.slice();install(v);assert.equal(a[mobile],m0^grade(v));assert.equal(B(a[mobile],a[target]),1);let newTarget=a[target]^a[mobile];let delta=rank([...P,newTarget])-rank(P);assert.equal(delta,lk.has(v)?0:1);response.push(delta);a=before;continuations++}
 patterns.add(response.join(''));count++;
}
assert.equal(patterns.size,count);
return {n,subspaces:count,positiveCallsPerPrefix:4*n*n+2*n+2,positiveCallsIncludingContinuationSetup:hits,continuationChecks:continuations,distinguishableRankRows:patterns.size}}
const out=[];for(let n=1;n<=6;n++){let x=1,m=2,e=Array.from({length:n},(_,i)=>1<<(i+2)),bank=[x,m,...e.map(v=>v^x)];let B=(u,v)=>((u&1)*((v>>1)&1)+((u>>1)&1)*(v&1))%2;out.push(check(n,bank,B,0,1,e.map((_,i)=>i+2)))}
const E=check(2,[1,2,4,8,16,32,64,128],B8,0,1,[3,5]),U=check(1,[14,13,11,7,16,32,64,128],B8,0,1,[3]);
console.log(JSON.stringify({abstract:out,originalE:E,originalU:U},null,2));