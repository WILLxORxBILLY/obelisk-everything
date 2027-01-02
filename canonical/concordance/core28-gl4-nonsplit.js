
function gl4(n){
const I=Array.from({length:n*n},(_,k)=>+(Math.floor(k/n)===k%n));
const mul=(a,b,mod)=>Array.from({length:n*n},(_,k)=>{let i=Math.floor(k/n),j=k%n,v=0;for(let p=0;p<n;p++)v+=a[i*n+p]*b[p*n+j];return v%mod;});
const vars=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j)vars.push([i,j]);
const vindex=(i,j)=>vars.findIndex(([a,b])=>i===a&&j===b);
const gen=vars.map(([i,j])=>{let a=I.slice();a[i*n+j]=1;return a;});
const rel=[];
for(let i=0;i<vars.length;i++)rel.push({word:[i,i],type:"square"});
for(let i=0;i<vars.length;i++)for(let j=i+1;j<vars.length;j++){const [a,b]=vars[i],[c,d]=vars[j];if(b!==c&&a!==d)rel.push({word:[i,j,i,j],type:"commute"});}
for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++)if(i!==j&&j!==k&&i!==k){const a=vindex(i,j),b=vindex(j,k),c=vindex(i,k);rel.push({word:[a,b,a,b,c],type:"steinberg"});}
const piv=new Map(),rows=[];let witness=null;
for(const r of rel){
 let base=r.word.reduce((m,g)=>mul(m,gen[g],4),I),rhs=base.map((x,k)=>{let a=(x-I[k]+4)%4;if(a%2)throw Error("not relation");return a/2});
 const eq=Array(n*n).fill(0n);
 for(let pos=0;pos<r.word.length;pos++){
   let pre=r.word.slice(0,pos).reduce((m,g)=>mul(m,gen[g],2),I),post=r.word.slice(pos+1).reduce((m,g)=>mul(m,gen[g],2),I);
   for(let i=0;i<n;i++)for(let j=0;j<n;j++){let bit=1n<<BigInt(r.word[pos]*n*n+i*n+j);for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(pre[a*n+i]*post[j*n+b])eq[a*n+b]^=bit;}
 }
 for(let rc=0;rc<n*n;rc++){let m=eq[rc],v=rhs[rc],w=1n<<BigInt(rows.length);rows.push({m,v,type:r.type,word:r.word.map(g=>vars[g]),entry:[Math.floor(rc/n),rc%n]});
 while(m){let p=m&-m,old=piv.get(p);if(!old){piv.set(p,{m,v,w});break}m^=old.m;v^=old.v;w^=old.w;}
 if(!m&&v&&!witness)witness=rows.filter((_,i)=>(w>>BigInt(i))&1n);}
}
let cert=null;if(witness){let m=0n,v=0;for(const r of witness){m^=r.m;v^=r.v}cert={m:m.toString(),v,rows:witness.map(({m,...o})=>({...o,coeff:m.toString(16)}))};}
return {n,variables:vars.length*n*n,relations:rel.length,rank:piv.size,equations:rows.length,cert};
}

const result=[gl4(2),gl4(3),gl4(4)];
if(!result[2].cert||result[2].cert.m!=="0"||result[2].cert.v!==1)throw Error("no certificate");
console.log(JSON.stringify(result,null,2));