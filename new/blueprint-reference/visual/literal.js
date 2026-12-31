// Blueprint 11 Dense order, adapted from its browser evaluator.
const literal=(()=>{
// Independent, exact-number teaching model. Small linear fibres sorted by
// the same free coordinates as Observer. This browser does no native I/O.
'use strict';
const check = (ok,msg)=>{if(!ok)throw Error(msg)};
const ports=Array.from({length:63},(_,i)=>i+1), types=[0,1];
const pair=x=>((x&21)<<1)|((x&42)>>1);
function parity(a){let b=0;for(;a;a>>=1)b^=a&1;return b}
const hit=(a,b)=>parity(pair(a)&b);
const cells=(t,u,v)=>BigInt(16-(!u&&!v)-(!u&&v===t)-(u===t&&!v));
const counts=[[0n,0n],[0n,1n]],base=[0n,63n],part=[[],[]];
const stride=n=>30n*counts[n][0]+32n*counts[n][1];
for(let n=2;n<=10;n++){
  counts.push(types.map(t=>{
    let sum=0n;const row=part[t][n]=[];
    for(let i=1;i<n;i++)for(const u of types)for(const v of types){
      const R=counts[n-i][v],step=counts[i][u]*R;
      if(step>0n){
        const lo=sum;
        sum+=cells(t,u,v)*step;
        row.push({i,u,v,lo,hi:sum,R,step})
      }
    }
    return sum;
  }))
}
for(let i=1;i<=10;i++)base.push(base[i]+63n*stride(i));
const limit=base[11];
function fibre(x,u,z=0,v=0){
  const row=pair(x),p=row&-row;
  const row2=pair(z)^((pair(z)&p)?row:0),q=row2&-row2;
  return ports.filter(y=>y!==x&&y!==z&&hit(x,y)===u&&hit(y,z)===v)
    .sort((a,b)=>(a&~(p|q))-(b&~(p|q)));
}
function pack(n,x,z,r){
  if(!n)return BigInt(x-1);
  const t=hit(x,z),d=fibre(x,t).indexOf(z);
  check(d>=0&&r>=0n&&r<counts[n][t],'No such tree in this fibre.');
  return base[n]+BigInt(x-1)*stride(n)+BigInt(t)*30n*counts[n][0]+BigInt(d)*counts[n][t]+r;
}
function openCode(c){
  check(c>=0n&&c<(1n<<68n),'Address exceeds 68 bits.');
  check(c<limit,'Padding lies outside the literal population.');
  const n=base.findIndex(k=>c<k)-1;
  if(n===0)return {c,n,x:Number(c)+1,z:Number(c)+1,t:0,r:0n,a:0};
  const x=1+Number((c-base[n])/stride(n)),rem=(c-base[n])%stride(n);
  const h=30n*counts[n][0],t=Number(rem>=h),b=rem-BigInt(t)*h;
  const z=fibre(x,t)[Number(b/counts[n][t])];
  return {c,n,x,z,t,r:b%counts[n][t],a:n===1?x^z:0};
}
function load(x,a){
  check(ports.includes(x),'The start must name an installed port from 1 to 63.');
  check(Number.isInteger(a)&&a>=0&&a<64,'Actor outside 0…63.');
  check(!a||hit(x,a),`No hit at p${x} with actor ${a}.`);
  return pack(+!!a,x,x^a,0n)
}
function join(l,r){
  const L=openCode(l),R=openCode(r);
  check(L.n&&R.n,'An empty start cannot join.');
  check(L.z===R.x,`The junction does not match. p${L.z} ≠ p${R.x}.`);
  check(L.x!==R.z,`Internal collapse p${L.x} → p${L.z} → p${R.z}. This node cannot be built.`);
  const n=L.n+R.n;
  check(n<=10,'The join would exceed ten leaves.');
  const t=hit(L.x,R.z),b=part[t][n].find(w=>w.i===L.n&&w.u===L.t&&w.v===R.t);
  const d=fibre(L.x,L.t,R.z,R.t).indexOf(L.z);
  check(d>=0,'Unreachable contact.');
  return pack(n,L.x,R.z,b.lo+BigInt(d)*b.step+L.r*b.R+R.r);
}
function split(c){
  const P=openCode(c);
  check(P.n>=2,'Only pairs can split.');
  const b=part[P.t][P.n].find(w=>P.r<w.hi);
  const d=Number((P.r-b.lo)/b.step),v=(P.r-b.lo)%b.step;
  const y=fibre(P.x,b.u,P.z,b.v)[d];
  return {l:pack(b.i,P.x,y,v/b.R),r:pack(P.n-b.i,y,P.z,v%b.R),d,y,b};
}
return {openCode,split,limit,load,join}})();
