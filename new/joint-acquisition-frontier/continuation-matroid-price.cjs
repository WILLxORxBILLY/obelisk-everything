const assert=require('node:assert/strict');
function piv(x){return x.toString(2).length-1}
function basis(arr){const b=[];for(let x of arr){while(x){let j=piv(x);if(b[j]!==undefined)x^=b[j];else{b[j]=x;for(let k=j+1;k<b.length;k++)if(b[k]!==undefined&&(b[k]>>BigInt(j)&1n))b[k]^=x;break;}}}for(let i=0;i<b.length;i++)if(b[i]!==undefined)for(let j=i+1;j<b.length;j++)if(b[j]!==undefined&&(b[j]>>BigInt(i)&1n))b[j]^=b[i];return b.filter(x=>x!==undefined);}
function red(x,b){for(let i=b.length-1;i>=0;i--)if(x>>BigInt(piv(b[i]))&1n)x^=b[i];return x}
function inter(a,b){const P=[],Y=[],out=[];for(const v of a){let x=red(v,b),y=v;while(x){const j=piv(x);if(P[j]!==undefined){x^=P[j];y^=Y[j];}else{P[j]=x;Y[j]=y;break;}}if(!x)out.push(y);}return basis(out);}
function key(b){return b.join(',')}
function dp(a){let F=[[[],1n,1n]],peak=1,b=0,p=[];const suffix=Array(a.length+1);suffix[a.length]=[];for(let i=a.length-1;i>=0;i--)suffix[i]=basis([a[i],...suffix[i+1]]);
 for(let i=0;i<a.length;i++){const M=new Map;for(const [s,n,c] of F){let d=red(a[i],s)?1:0;for(let e=0;e<2;e++){const t=inter(e?basis([...s,a[i]]):s,suffix[i+1]),k=key(t);const old=M.get(k)??[t,0n,0n];old[1]+=n*(e?(d?2n:1n):2n);let z=c*(e?(d?4n:8n):6n);if(z>old[2])old[2]=z;M.set(k,old);}}F=[...M.values()];peak=Math.max(peak,F.length);p=basis([...p,a[i]]);b=Math.max(b,inter(p,suffix[i+1]).length);}
 assert.equal(F.length,1);return [F[0][1],F[0][2],peak,b];}
function subsets(a){const v=[[]];for(const x of a){let n=v.length;for(let i=0;i<n;i++)v.push([...v[i],x]);}return v;}
function brute(a){let n=0n,c=0n;for(const s of subsets(a)){const k=s.length,r=basis(s).length;n+=2n**BigInt(a.length-k+r);let z=6n**BigInt(a.length-k)*8n**BigInt(k)/2n**BigInt(r);if(z>c)c=z;}return [n,c];}
let rng=20270101;function rand(n){rng=(Math.imul(1664525,rng)+1013904223)>>>0;return rng%n;}
let count=0,rankQueries=0,cutPairs=0,states=0;
for(let i=0;i<2400;i++){const m=1+rand(11),r=1+rand(7);const a=Array.from({length:m},()=>BigInt(rand(2**r)));const p=dp(a),q=brute(a);assert.deepEqual(p.slice(0,2),q);count++;rankQueries+=2**m;
 if(i<300)for(let cut=0;cut<=m;cut++){const tail=subsets(a.slice(cut)),V=basis(a.slice(cut)),byState=new Map,byRow=new Map;for(const S of subsets(a.slice(0,cut))){const B=basis(S),L=key(inter(B,V)),row=tail.map(T=>basis([...B,...T]).length-B.length).join(',');cutPairs+=tail.length; if(byState.has(L))assert.equal(byState.get(L),row);if(byRow.has(row))assert.equal(byRow.get(row),L);byState.set(L,row);byRow.set(row,L);}states+=byState.size;}}
const small=[];for(let b=1;b<=5;b++){const all=Array.from({length:2**b-1},(_,i)=>BigInt(i+1));const a=[...all,...all];const result=dp(a);small.push({b,m:a.length,peak:result[2],N:String(result[0]),C:String(result[1])});}
const pairs=[];for(let j=0;j<128;j++)pairs.push(1n<<BigInt(j),1n<<BigInt(j));const pair=dp(pairs);assert.equal(pair[0],14n**128n);assert.equal(pair[1],36n**128n);assert.equal(pair[2],2);assert.equal(pair[3],1);
console.log(JSON.stringify({matrices:count,brute_subsets:rankQueries,relative_rank_replay:cutPairs,attained_cut_states:states,complete_interface_examples:small,paired_256:{peak:pair[2],width:pair[3],semantic_bits:pair[0].toString(2).length,history_bits:pair[1].toString(2).length}},null,2));