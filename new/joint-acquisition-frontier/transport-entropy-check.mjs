// Exact finite record census for the already-published rank-six transport defect.
const R=6,N=1<<R,F=[1,1,2,4,8,8],D=[32,16,8,52,10,9],Delta=[4,4,3,48,8,8];
const range=n=>Array.from({length:n},(_,i)=>i),p=n=>{let s=0;while(n){n&=n-1;s^=1}return s};
const app=(M,x)=>M.reduce((v,w,i)=>v^((x>>i&1)?w:0),0);
const span=vs=>{let s=[0];for(let x of vs)if(!s.includes(x))s=s.concat(s.map(y=>y^x));return s.sort((a,b)=>a-b)};
const subs=()=>{let q=[[0]],seen=new Set(['0']);for(let j=0;j<q.length;j++)for(let x=1;x<N;x++)if(!q[j].includes(x)){let s=span([...q[j],x]),key=s.join(',');if(!seen.has(key)){seen.add(key);q.push(s)}}return q};
const rad=range(N).filter(x=>app(Delta,x)===0),records=[],hist={};
if(new Set(range(N).map(x=>app(D,x))).size!==N)throw Error("D not invertible");
for(const K of subs()){let d=Math.log2(K.length),im=[...new Set(K.map(x=>app(F,x)))],h=Math.log2(im.length),int=K.filter(x=>rad.includes(x)).length;if(2**h!==K.length/int)throw Error('rank');let count=0;for(let l=1;l<16;l++){let bits=new Set(im.map(u=>p(u&l)));if(bits.size===2)count++}if(count!==16-2**(4-h))throw Error('parity');let dK=K.filter(x=>K.every(y=>p(app(Delta,x)&y)===0)).length,restriction=d-Math.log2(dK);let key=[R-d,h,restriction].join(':');hist[key]=(hist[key]??0)+1;records.push({recordRank:R-d,auxiliaryConditionalEntropy:h,restrictedDefectRank:restriction,remainingJointInputEntropy:Math.log2(int),unforcedNonzeroParities:count})}
let summary=range(7).map(m=>{let a=records.filter(x=>x.recordRank===m);return {recordRank:m,subspaces:a.length,minH:Math.min(...a.map(x=>x.auxiliaryConditionalEntropy)),maxH:Math.max(...a.map(x=>x.auxiliaryConditionalEntropy)),minRemaining:Math.min(...a.map(x=>x.remainingJointInputEntropy)),maxRemaining:Math.max(...a.map(x=>x.remainingJointInputEntropy)),zeroRestrictionWithHidden:a.filter(x=>x.restrictedDefectRank===0&&x.auxiliaryConditionalEntropy>0).length}});
const G=(n,k)=>{if(k<0||k>n)return 0n;let z=1n,w=1n;for(let i=0;i<k;i++){z*=((1n<<BigInt(n))- (1n<<BigInt(i)));w*=((1n<<BigInt(k))-(1n<<BigInt(i)))}return z/w};
const sp=n=>{let z=1n;for(let j=1;j<=n/2;j++)z*=((1n<<BigInt(2*j))-1n)*(1n<<BigInt(2*j-1));return z};
const iso=(q,t)=>{if(t<0||t>q/2)return 0n;let a=1n,b=1n;for(let i=0;i<t;i++){a*=((1n<<BigInt(q-i))-(1n<<BigInt(i)));b*=((1n<<BigInt(t))-(1n<<BigInt(i)))}return a/b};
const countH=(q,h,s)=>{let t=h-2*s,c=q-2*t;if(t<0||c<0||2*s>c)return 0n;return iso(q,t)*sp(c)/(sp(2*s)*sp(c-2*s))};
let predicted={};for(let m=0;m<=6;m++){let k=6-m;for(let h=0;h<=Math.min(k,4);h++){let d=k-h;if(d<0||d>2)continue;for(let s=0;s<=2;s++){let n=G(2,d)*countH(4,h,s)*(1n<<BigInt((2-d)*h));if(n)predicted[[m,h,2*s].join(':')]=Number(n)}}}if(Object.keys(predicted).some(k=>predicted[k]!==hist[k])||Object.keys(hist).some(k=>hist[k]!==predicted[k]))throw Error('census formula');

console.log(JSON.stringify({F,D,Delta,rad,subspaces:records.length,summary,hist,predicted},null,2));