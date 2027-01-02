import assert from 'node:assert/strict';
const p=x=>{let v=0;while(x){v^=1;x&=x-1}return v};
const pop=x=>{let n=0;while(x){n++;x&=x-1}return n};
const perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]];
const results=[];
for(let r=3;r<=6;r++){
 const triples=[];for(let i=0;i<r-1;i++)for(let j=i+1;j<r-1;j++)for(let k=j+1;k<r-1;k++)triples.push([i,j,k]);
 const quot=Array.from({length:r},(_,i)=>i===r-1?(1<<(r-1))-1:1<<i),coeff=[];
 for(let i=0;i<r;i++)for(let j=0;j<r;j++)for(let k=0;k<r;k++){
  let a=[quot[i],quot[j],quot[k]],v=0;
  for(let l=0;l<triples.length;l++){let d=0;for(let s of perms)d^=(a[0]>>triples[l][s[0]]&1)*(a[1]>>triples[l][s[1]]&1)*(a[2]>>triples[l][s[2]]&1);v|=d<<l}
  coeff.push(v);
 }
 const pairs=[];for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)pairs.push([i,j]);
 let basis=0,full=0,bad=[];
 for(let d=0;d<1<<triples.length;d++){
  let m=Array.from({length:r},(_,i)=>Array.from({length:r},(_,j)=>{let b=0;for(let k=0;k<r;k++)b|=(Number(i===j&&j===k)^p(d&coeff[(i*r+j)*r+k]))<<k;return b}));
  function test(v){let cols=Array.from({length:r},(_,j)=>{let w=0;for(let i=0;i<r;i++)if(v>>i&1)w^=m[i][j];return w});return cols.every(c=>{let z=0;for(let x=0;x<r;x++)if(c>>x&1)z^=cols[x];return z===c})}
  if(Array.from({length:r},(_,i)=>test(1<<i)).every(Boolean)){
   basis++;
   const fail=pairs.reduce((v,[i,j],k)=>v|(!test((1<<i)|(1<<j))<<k),0);
   if(!fail)full++;else bad.push([d,fail]);
  }
 }
 let min=pairs.length+1,panels=[];
 for(let s=0;s<1<<pairs.length;s++){let c=pop(s);if(c>min)continue;if(bad.every(([,m])=>s&m)){if(c<min){panels=[];min=c}panels.push(s)}}
 results.push({r,forms:1<<triples.length,basis,full,falseForms:bad.length,minPairTests:min,minPanels:panels.length,example:pairs.filter((_,i)=>panels[0]>>i&1)});
}
assert.deepEqual(results.map(q=>[q.r,q.forms,q.basis,q.full]),[[3,1,1,1],[4,2,2,2],[5,16,6,6],[6,1024,52,32]]);
assert.equal(results[3].minPairTests,3);assert.equal(results[3].minPanels,255);
console.log(JSON.stringify(results,null,2));
