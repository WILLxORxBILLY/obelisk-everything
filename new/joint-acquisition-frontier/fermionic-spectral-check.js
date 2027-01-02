// Supporting numerical controls; proof is analytic, not established by floating point.
let seed=20270102; const rng=()=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)/4294967296);
const zeros=n=>Array.from({length:n},()=>Array(n).fill(0)), I=n=>zeros(n).map((r,i)=>r.map((_,j)=>+(i===j)));
const tr=A=>A.reduce((s,r,i)=>s+r[i],0), T=A=>A[0].map((_,j)=>A.map(r=>r[j]));
const mul=(A,B)=>A.map(r=>B[0].map((_,j)=>r.reduce((s,a,k)=>s+a*B[k][j],0)));
const add=(A,B,t=1)=>A.map((r,i)=>r.map((a,j)=>a+t*B[i][j]));
function logdet(A){const M=A.map(r=>r.slice());let l=0,sign=1;for(let i=0;i<M.length;i++){let j=i;for(let k=i+1;k<M.length;k++)if(Math.abs(M[k][i])>Math.abs(M[j][i]))j=k;if(j!==i){[M[i],M[j]]=[M[j],M[i]];sign=-sign;}let p=M[i][i];if(!p)throw Error("singular");sign*=Math.sign(p);l+=Math.log(Math.abs(p));for(let k=i+1;k<M.length;k++){let x=M[k][i]/p;for(let h=i+1;h<M.length;h++)M[k][h]-=x*M[i][h];}}if(sign<0)throw Error("negative determinant");return l}
function orth(n){let Q=I(n);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){let a=2*Math.PI*rng(),c=Math.cos(a),s=Math.sin(a);for(let h=0;h<n;h++){let x=Q[h][i],y=Q[h][j];Q[h][i]=c*x-s*y;Q[h][j]=s*x+c*y;}}return Q}
function diag(d){return d.map((x,i)=>d.map((_,j)=>i===j?x:0))}
const calc=(P,W)=>{let n=P.length,U=add(W,P,-1),Q=I(n);let gm=(.5*logdet(add(Q,mul(W,T(W))))+logdet(add(Q,U,-1))-logdet(add(Q,mul(U,T(U)))))/2;return [gm,tr(add(P,mul(P,P),-1))]};

// Eigenvalues of symmetric P by Jacobi rotations, only numerical controls.
function eig(P){let A=P.map(r=>r.slice()),n=P.length;for(let step=0;step<80*n*n;step++){let i=0,j=1,max=0;for(let h=0;h<n;h++)for(let k=h+1;k<n;k++)if(Math.abs(A[h][k])>max){i=h;j=k;max=Math.abs(A[h][k])}if(max<1e-13)break;let phi=.5*Math.atan2(2*A[i][j],A[j][j]-A[i][i]),s=Math.sin(phi),c=Math.cos(phi),a=A[i][i],b=A[j][j],z=A[i][j];for(let k=0;k<n;k++)if(k!==i&&k!==j){let u=A[k][i],v=A[k][j];A[k][i]=A[i][k]=c*u-s*v;A[k][j]=A[j][k]=s*u+c*v}A[i][i]=c*c*a-2*c*s*z+s*s*b;A[j][j]=s*s*a+2*c*s*z+c*c*b;A[i][j]=A[j][i]=0}return A.map((r,i)=>Math.min(1,Math.max(0,r[i])))}
function spectral(P){return eig(P).reduce((s,p)=>s+Math.log((1+p+2*p*p)/((1+p*p)*(1+p*p))),0)/4}
let records={general:{n:0,min:Infinity},commuting:{n:0,min:Infinity},rank1:{n:0,min:Infinity}};
for(let n=2;n<=12;n++)for(let k=0;k<500;k++){let W=zeros(n),d=Array(n).fill(1),p=Array(n).fill(0);for(let j=0;j+1<n;j+=2){let a=.999999*rng();W[j][j+1]=a;W[j+1][j]=-a;d[j]=d[j+1]=1-a*a;p[j]=p[j+1]=d[j]*rng()}if(n%2)p[n-1]=rng();let C=diag(d.map(Math.sqrt)),Q=orth(n),qt=T(Q);
let mkP=vals=>mul(mul(C,mul(mul(Q,diag(vals)),qt)),C);
let pgen=mkP(Array.from({length:n},()=>rng()));
let P1=mkP(Array.from({length:n},(_,j)=>j===0?rng():0));
for(const [label,P] of [["general",pgen],["commuting",diag(p)],["rank1",P1]]){let [g,b]=calc(P,W);let bound=label==="general"&&n!==2?3/16:1/4;if(g+1e-9<spectral(P))throw Error('spectral');if(g+1e-10<bound*b)throw Error(JSON.stringify({label,n,k,g,b}));records[label].n++;if(b>1e-10)records[label].min=Math.min(records[label].min,g/b)}}
for(let e of [1e-2,1e-4,1e-6]){let p=1-e,[g,b]=calc([[p,0],[0,0]],zeros(2));if(Math.abs(g/b-.25)>.01)throw Error("sharpness");}
console.log(JSON.stringify(records,null,2));