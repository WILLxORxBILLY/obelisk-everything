// Exact rational Bernstein certificate for 2D sharp bound; no floating-point proof.
const C=x=>new Map([["0,0",BigInt(x)]]), X=new Map([["1,0",1n]]),Y=new Map([["0,1",1n]]);
function add(...ms){let r=new Map;for(const m of ms)for(const [k,v]of m)r.set(k,(r.get(k)||0n)+v);return r}
function sc(m,c){return new Map([...m].map(([k,v])=>[k,v*BigInt(c)]))}
function mul(a,b){let r=new Map;for(const [k,v]of a)for(const [l,w]of b){let [i,j]=k.split(",").map(Number),[h,t]=l.split(",").map(Number),z=`${i+h},${j+t}`;r.set(z,(r.get(z)||0n)+v*w)}return r}
const s=add(X,Y),t=mul(X,Y),delta=add(s,sc(mul(s,s),-1),sc(t,2));
function F(a){let diff=add(mul(a,add(s,sc(t,-1))),sc(t,4),sc(mul(s,s),-1),sc(mul(t,t),-1));return add(sc(diff,2),sc(mul(mul(delta,a),add(a,s,t)),-1))}
function transform(m){let r=new Map;for(const[k,v]of m){let [i,j]=k.split(",").map(Number);r.set(`${i+j},${j}`,v)}return r}
function bin(n,k){if(k<0||k>n)return 0n;let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r}
function bern(m,nx,ny,D){return Array.from({length:nx+1},(_,i)=>Array.from({length:ny+1},(_,j)=>[...m].reduce((z,[k,v])=>{if(v===0n)return z;let [h,t]=k.split(",").map(Number),den=bin(nx,h)*bin(ny,t);if(D%den!==0n)throw Error("scale");return z+v*bin(i,h)*bin(j,t)*(D/den)},0n)))}
for(const [a,nx,ny,D] of [[C(1),4,3,36n],[add(C(2),sc(X,-1)),5,3,30n]]){let poly=transform(F(a)),b=bern(poly,nx,ny,D);if(b.flat().some(x=>x<0n))throw Error("negative coefficient");console.log(JSON.stringify({nx,ny,scale:String(D),table:b.map(r=>r.map(String))}))}
