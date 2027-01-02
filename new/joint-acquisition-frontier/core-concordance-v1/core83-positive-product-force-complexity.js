const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};
function make(n,clauses){
 let m=1+n+clauses.length,N=2*m+4, t=1,bit=j=>1<<j;
 const A=1<<(2*m),B0=A<<1,C=A<<2,D=A<<3;
 const polar=(a,b)=>{let s=0;for(let j=0;j<m;j++)s^=((a>>j&1)*(b>>(m+j)&1))^((a>>(m+j)&1)*(b>>j&1));for(let j=2*m;j<N;j+=2)s^=((a>>j&1)*(b>>(j+1)&1))^((a>>(j+1)&1)*(b>>j&1));return s};
 const q=x=>{let s=0;for(let j=0;j<m;j++)s^=(x>>j&1)*(x>>(j+m)&1);for(let j=2*m;j<N;j+=2)s^=(x>>j&1)^(x>>(j+1)&1)^((x>>j&1)*(x>>(j+1)&1));return s};
 let pairs=[[A,B0],[A,A^B0],[B0,A^B0],[C,D],[C,C^D],[D,C^D]];
 for(let j=0;j<m;j++)pairs.push([bit(j)^A,bit(j)^B0]);
 const add=(l,r)=>pairs.push([(l<<m)^A,(r<<m)^B0]);
 for(let j=1;j<m;j++)add(bit(j),bit(j)^t);
 for(let i=0;i<clauses.length;i++){let [a,b,c]=clauses[i].map(l=>l>0?t^bit(l):bit(-l));let z=bit(1+n+i);add(z,t^a);add(z,t^b);add(a^z,b^z);add(z,c);}
 if(!pairs.every(([a,b])=>q(a)&&q(b)&&polar(a,b)))throw Error("not charged/positive");
 return {m,N,pairs,polar,q};
}
const cases=[{n:2,c:[[1,2,-1]]},{n:2,c:[[1,1,1],[-1,-1,-1]]},{n:2,c:[[1,1,1],[2,2,2]]},{n:2,c:[[-1,-2,-2],[1,2,2]]},{n:1,c:[[1,1,1]]},{n:1,c:[[-1,-1,-1]]}];
for(let s=0;s<8;s++)cases.push({n:3,c:[[s&1?1:-1,s&2?2:-2,s&4?3:-3]]});
let full=0;for(let {n,c} of cases){let {m,N,pairs,polar,q}=make(n,c);let sat=0;for(let x=0;x<(1<<n);x++)if(c.every(cl=>cl.some(z=>z>0?x>>(z-1)&1:!(x>>(-z-1)&1))))sat++;
 let good=0;for(let x=1;x<(1<<N);x++)if(pairs.every(([a,b])=>!(polar(a,x)&&polar(b,x)))){if(!(x&1)||q(x)||x>>m)throw Error("spurious");good++;}
 if(good!==sat)throw Error("count mismatch");full+=1<<N;console.log(JSON.stringify({n,clauses:c,dimension:N,queries:pairs.length,sat,nonzeroZeroFibre:good}));
}
console.log(JSON.stringify({cases:cases.length,gradesChecked:full}));
