import assert from 'node:assert/strict';
const pop=x=>{let n=0;while(x){n++;x&=x-1}return n};
function rank(xs){let piv=new Map;for(let x of xs){while(x){let k=31-Math.clz32(x);if(piv.has(k))x^=piv.get(k);else{piv.set(k,x);break}}}return piv.size}
const result=[];
for(let r=4;r<=6;r++){
 const triples=[];for(let i=0;i<r-1;i++)for(let j=i+1;j<r-1;j++)for(let k=j+1;k<r-1;k++)triples.push([i,j,k]);
 const a=Array.from({length:r},(_,i)=>i===r-1?(1<<(r-1))-1:1<<i),perm=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],coeff=[];
 for(let i=0;i<r;i++)for(let j=0;j<r;j++)for(let k=0;k<r;k++){let l=[a[i],a[j],a[k]],v=0;for(let t=0;t<triples.length;t++){let d=0;for(let s of perm)d^=(l[0]>>triples[t][s[0]]&1)*(l[1]>>triples[t][s[1]]&1)*(l[2]>>triples[t][s[2]]&1);v|=d<<t}coeff.push(v)}
 let hist={},min=1,ex=null,invalid=0,max=0;
 for(let w=0;w<1<<triples.length;w++){
  const m=Array.from({length:r},(_,i)=>Array.from({length:r},(_,j)=>{let code=0;for(let k=0;k<r;k++)code|=(Number(i===j&&j===k)^(pop(w&coeff[(i*r+j)*r+k])&1))<<k;return code}));
  let reject=0;
  for(let x=0;x<1<<r;x++){
   let cols=Array(r).fill(0);for(let i=0;i<r;i++)if(x>>i&1)for(let j=0;j<r;j++)cols[j]^=m[i][j];
   let defects=cols.map(c=>{let z=c;for(let k=0;k<r;k++)if(c>>k&1)z^=cols[k];return z});
   for(let i=0;i<r;i++){assert.equal(defects[i]>>i&1,0);for(let j=0;j<r;j++)assert.equal(defects[i]>>j&1,defects[j]>>i&1)}
   let rk=rank(defects);assert.equal(rk%2,0);reject+=(1<<r)-(1<<(r-rk));
  }
  if(reject){invalid++;hist[reject]=(hist[reject]??0)+1;assert(reject*16>=3*(1<<(2*r)));if(reject/(1<<(2*r))<min){min=reject/(1<<(2*r));ex=w}max=Math.max(max,reject/(1<<(2*r)))}
 }
 result.push({r,total:1<<triples.length,invalid,min:invalid?min:null,example:ex,max,hist})
}
assert.deepEqual(result.map(x=>x.invalid),[0,10,992]);assert.equal(result[1].min,27/64);assert.equal(result[2].min,27/64);
console.log(JSON.stringify(result,null,2));
