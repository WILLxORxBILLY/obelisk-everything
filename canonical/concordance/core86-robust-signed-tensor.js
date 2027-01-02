const z=(a,b)=>[BigInt(a),BigInt(b)],zero=z(0,0),one=z(1,0);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]],neg=a=>[-a[0],-a[1]];
const A=[[z(1,2),zero],[zero,z(1,-2)]],B=[[one,z(2,0)],[z(-2,0),one]],D=[[one,z(0,2)],[z(0,2),one]];
const mm=(a,b)=>a.map(row=>b[0].map((_,j)=>row.reduce((s,x,i)=>add(s,mul(x,b[i][j])),zero)));
function mat(word,phase){let F=Array.from({length:4},()=>Array(8).fill(zero));for(let x=0;x<2;x++)for(let y=0;y<2;y++)for(let zz=0;zz<2;zz++){let P=[[one,zero],[zero,one]], bits={x,y,z:zz};for(let t of word){let l=t.toLowerCase(),b=bits[l]^(t!==l);P=mm(b?(l==="y"?D:B):A,P)}for(let o=0;o<2;o++)for(let i=0;i<2;i++)F[2*x+zz][4*y+2*o+i]=phase&&x?neg(P[o][i]):P[o][i]}return F}
function det(M){if(!M.length)return one;let r=zero;for(let j=0;j<M.length;j++){let x=mul(M[0][j],det(M.slice(1).map(row=>row.filter((_,k)=>k!==j))));r=add(r,j&1?neg(x):x)}return r}
function combos(n,k,start=0){if(!k)return [[]];let a=[];for(let j=start;j<=n-k;j++)for(let b of combos(n,k-1,j+1))a.push([j,...b]);return a}
function nu(x){let [a,b]=x;if(a===0n&&b===0n)return Infinity;let k=0;while((a-b)%2n===0n){[a,b]=[(a+b)/2n,(b-a)/2n];k++}return k}
const norm=x=>x[0]*x[0]+x[1]*x[1];let w='xXyYzZyYZzyYxX',results=[];
for(let [name,word,phase] of [['replay',w,0],['reversal','xXyYzZyYZzYyxX',0],['phase',w,1]]){
let F=mat(word,phase),minors=[],count=0;for(let k=1;k<=4;k++){let mn=Infinity;for(let I of combos(4,k))for(let J of combos(8,k)){mn=Math.min(mn,nu(det(I.map(i=>J.map(j=>F[i][j])))));count++}minors.push(mn)}
let smith=minors.map((x,i)=>i?x-minors[i-1]:x);let W=F[0].map((_,j)=>add(add(F[0][j],neg(F[1][j])),add(neg(F[2][j]),F[3][j])));let N=W.reduce((s,x)=>s+norm(x),0n),d=4n*F.flat().reduce((s,x)=>s+norm(x),0n);let gcd=(a,b)=>b?gcd(b,a%b):a;let g=gcd(N,d);results.push({name,minorValuations:minors.map(String),smith:smith.map(String),nullVal:Math.min(...W.map(nu)),minors:count,forbidden:(N/g)+"/"+(d/g)})}
console.log(results);
