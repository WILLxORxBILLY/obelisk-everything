const assert=require('node:assert/strict');
function rank(xs){const basis=[]; let r=0;for(let x of xs){while(x){const j=31-Math.clz32(x);if(basis[j])x^=basis[j];else{basis[j]=x;r++;break;}}}return r;}
function values(a){const m=a.length;let N=0,C=0;for(let s=0;s<2**m;s++){let b=[];for(let j=0;j<m;j++)if(s>>j&1)b.push(a[j]);let k=b.length,r=rank(b);N+=2**(m-k+r);C=Math.max(C,6**(m-k)*8**k/2**r);}return [N,C];}
function contracted(a){const e=a[0],j=31-Math.clz32(e);return a.slice(1).map(v=>v>>j&1?v^e:v);}
function recursive(a){if(!a.length)return [1,1];const [n,c]=recursive(a.slice(1));if(!a[0])return [3*n,8*c];const [p,q]=recursive(contracted(a));return [2*n+2*p,Math.max(6*c,4*q)];}
let count=0,subsets=0,eqN=0,eqC=0,rec=0,rows={};
for(let dm=1;dm<=4;dm++)for(let m=1;m<=(dm===4?6:8);m++){
 function visit(a,first){if(a.length<m){for(let i=first;i<2**dm;i++)visit([...a,i],i);return;}
  count++;subsets+=2**m;const r=rank(a),d=m-r,[N,C]=values(a),k=d+1;
  const low=4**(r-1)*(2*3**k-2**k), high=Math.max(6**m,6**(m-k)*8**k/2);
  assert(N>=low);assert(C<=high);
  const mult=Math.max(...a.map(x=>a.filter(y=>x===y).length));
  const special=mult===k && new Set(a).size===r;
  assert.equal(N===low,special);
  if(d>=2)assert.equal(C===high,special);
  if(N===low)eqN++;if(C===high)eqC++;
  if(count%29===0){assert.deepEqual(recursive(a),[N,C]);rec++;}
  const key=m+","+r;const v=rows[key]??{m,r,Nmin:N,Nmax:N,Cmin:C,Cmax:C,examples:0};v.Nmin=Math.min(v.Nmin,N);v.Nmax=Math.max(v.Nmax,N);v.Cmin=Math.min(v.Cmin,C);v.Cmax=Math.max(v.Cmax,C);v.examples++;rows[key]=v;
 }
 visit([],1);
}
console.log(JSON.stringify({matrices:count,subset_evaluations:subsets,minimum_alphabet: eqN,maximum_history:eqC,recurrence_checks:rec,rows:Object.values(rows)},null,2));