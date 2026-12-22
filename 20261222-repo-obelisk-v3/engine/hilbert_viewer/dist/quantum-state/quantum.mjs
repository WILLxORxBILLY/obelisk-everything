// Finite quantum completion of 2031/geometric-dynamics-investigation.md §13.
// Complex entries are [real, imaginary]. No renderer, network or mutable state.
export const c = (re, im = 0) => [re, im];
const plus = (a, b) => c(a[0] + b[0], a[1] + b[1]);
const times = (a, b) => c(a[0]*b[0] - a[1]*b[1], a[0]*b[1] + a[1]*b[0]);
export const zeros = n => Array.from({length:n}, () => Array.from({length:n}, () => c(0)));
export const identity = n => Array.from({length:n}, (_, i) => Array.from({length:n}, (_, j) => c(Number(i === j))));
export const I = identity(2);
export const X = [[c(0), c(1)], [c(1), c(0)]];
export const Y = [[c(0), c(0,-1)], [c(0,1), c(0)]];
export const Z = [[c(1), c(0)], [c(0), c(-1)]];
export const PAULIS = [X, Y, Z];
export const scale = (s, a) => a.map(row => row.map(z => c(s*z[0], s*z[1])));
export const add = (a, b) => a.map((row,i) => row.map((z,j) => plus(z,b[i][j])));
export const dagger = a => a[0].map((_,j) => a.map(row => c(row[j][0],-row[j][1])));
export function multiply(a,b) {
  return a.map(row => b[0].map((_,j) => row.reduce((sum,z,k) => plus(sum,times(z,b[k][j])),c(0))));
}
export const trace = a => a.reduce((sum,row,i) => plus(sum,row[i]),c(0));
export const expectation = (rho, observable) => trace(multiply(rho,observable))[0];
export function kron(a,b) {
  return a.flatMap(rowA => b.map(rowB => rowA.flatMap(x => rowB.map(y => times(x,y)))));
}
export const outer = v => v.map(x => v.map(y => times(x,c(y[0],-y[1]))));
export const unitary = (u,rho) => multiply(multiply(u,rho),dagger(u));
export const mix = (a,b,p=.5) => add(scale(p,a),scale(1-p,b));
export function requireRange(x,lo,hi,name) {
  if (!Number.isFinite(x) || x<lo || x>hi) throw new RangeError(`${name} must be in [${lo}, ${hi}]`);
}
export function cellState(r,D,theta=0) {
  if (![r,D,theta].every(Number.isFinite) || !(D>0 && D<=r && r<=1)) throw new RangeError('Cell chart requires 0 < D ≤ r ≤ 1');
  const a=Math.sqrt(Math.max(0,r*r-D*D))/2;
  return [[c((1+D)/2),c(a*Math.cos(theta),-a*Math.sin(theta))],[c(a*Math.cos(theta),a*Math.sin(theta)),c((1-D)/2)]];
}
export const bloch = rho => PAULIS.map(p => expectation(rho,p));
export function chart(rho) {
  const [x,y,D]=bloch(rho),r=Math.hypot(x,y,D);
  if (!(D>0) || r>1+1e-9) throw new RangeError('State is outside the open upper-half-ball chart');
  return {r:Math.min(1,r),D,h:1-D,theta:Math.atan2(y,x),phaseDefined:Math.hypot(x,y)>1e-10};
}
export function marginal(rho,keep) {
  if (keep!==0 && keep!==1) throw new RangeError('Subsystem must be 0 or 1');
  return Array.from({length:2},(_,i) => Array.from({length:2},(_,j) =>
    [0,1].reduce((sum,k) => plus(sum,keep===0?rho[2*i+k][2*j+k]:rho[2*k+i][2*k+j]),c(0))));
}
export function partialTranspose(rho) {
  return rho.map((row,a) => row.map((_,b) => rho[2*Math.floor(a/2)+b%2][2*Math.floor(b/2)+a%2]));
}
// Hermitian eigenvalues via a real symmetric 2n×2n representation. Each
// eigenvalue occurs twice. Jacobi is sufficient for the 2×2 and 4×4 states here.
export function eigenvalues(a) {
  const n=a.length,N=2*n;
  const m=Array.from({length:N},(_,i) => Array.from({length:N},(_,j) => {
    const z=a[i%n][j%n];
    return (i<n)===(j<n)?z[0]:(i<n?-z[1]:z[1]);
  }));
  let converged=false;
  for(let iteration=0;iteration<100*N*N;iteration++) {
    let p=0,q=1,max=0;
    for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)if(Math.abs(m[i][j])>max){max=Math.abs(m[i][j]);p=i;q=j;}
    if(max<1e-13){converged=true;break;}
    const angle=.5*Math.atan2(2*m[p][q],m[q][q]-m[p][p]),cs=Math.cos(angle),sn=Math.sin(angle);
    const pp=m[p][p],qq=m[q][q],pq=m[p][q];
    for(let k=0;k<N;k++)if(k!==p&&k!==q){const kp=m[k][p],kq=m[k][q];m[k][p]=m[p][k]=cs*kp-sn*kq;m[k][q]=m[q][k]=sn*kp+cs*kq;}
    m[p][p]=cs*cs*pp-2*cs*sn*pq+sn*sn*qq;
    m[q][q]=sn*sn*pp+2*cs*sn*pq+cs*cs*qq;m[p][q]=m[q][p]=0;
  }
  if(!converged)throw new Error('Hermitian eigensolver did not converge');
  const values=m.map((row,i)=>row[i]).sort((x,y)=>x-y);
  return Array.from({length:n},(_,i)=>(values[2*i]+values[2*i+1])/2);
}
export function validateDensity(rho) {
  const n=rho?.length;
  if(![2,4].includes(n)||rho.some(row=>row.length!==n||row.some(z=>!Array.isArray(z)||z.length!==2||!z.every(Number.isFinite))))throw new TypeError('Expected a finite 2×2 or 4×4 complex matrix');
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(Math.abs(rho[i][j][0]-rho[j][i][0])>1e-9||Math.abs(rho[i][j][1]+rho[j][i][1])>1e-9)throw new RangeError('Density matrix is not Hermitian');
  const tr=trace(rho),spectrum=eigenvalues(rho);
  if(Math.abs(tr[0]-1)>1e-9||Math.abs(tr[1])>1e-9||spectrum[0]<-1e-9)throw new RangeError('Density matrix is not positive and trace one');
  return {trace:tr[0],minimumEigenvalue:spectrum[0]};
}
export function entropy(rho) {
  const value=eigenvalues(rho).reduce((s,x)=>{if(x < -1e-9)throw new RangeError('Negative density eigenvalue');return x>1e-14?s-x*Math.log2(x):s;},0);
  return Math.max(0,value);
}
export const traceDistance = (a,b) => eigenvalues(add(a,scale(-1,b))).reduce((s,x)=>s+Math.abs(x),0)/2;
export const negativity = rho => eigenvalues(partialTranspose(rho)).reduce((s,x)=>s+Math.max(0,-x),0);
export const holevo = states => entropy(mix(states[0],states[1]))-(entropy(states[0])+entropy(states[1]))/2;
export function diagonalUnitary(angles) {
  return angles.map((a,i)=>angles.map((_,j)=>i===j?c(Math.cos(a),Math.sin(a)):c(0)));
}
export const zzUnitary = angle => diagonalUnitary([-angle,angle,angle,-angle]);
export const rz = angle => diagonalUnitary([-angle/2,angle/2]);
export function phaseDamp(rho,p,subsystem) {
  requireRange(p,0,1,'Dephasing');
  const z=subsystem===0?kron(Z,I):subsystem===1?kron(I,Z):null;
  if(!z)throw new RangeError('Subsystem must be 0 or 1');
  return mix(rho,unitary(z,rho),1-p/2);
}
export function correlation(rho) {
  const a=bloch(marginal(rho,0)),b=bloch(marginal(rho,1));
  const tensor=PAULIS.map((p,i)=>PAULIS.map((q,j)=>expectation(rho,kron(p,q))-a[i]*b[j]));
  return {tensor,norm:Math.hypot(...tensor.flat())};
}
export const EFFECTS=PAULIS.flatMap(p=>[1,-1].map(sign=>scale(1/6,add(I,scale(sign,p)))));
export const OUTCOMES=['+X','−X','+Y','−Y','+Z','−Z'];
export const probabilities = rho => EFFECTS.map(e=>Math.max(0,expectation(rho,e)));
export const jointProbabilities = rho => EFFECTS.map(a=>EFFECTS.map(b=>Math.max(0,expectation(rho,kron(a,b)))));
export function shannonInformation(states) {
  const distributions=states.map(s=>jointProbabilities(s).flat());let result=0;
  for(let y=0;y<2;y++)for(let j=0;j<36;j++){
    const p=distributions[y][j],mean=(distributions[0][j]+distributions[1][j])/2;
    if(p>0)result+=.5*p*Math.log2(p/mean);
  }
  return result;
}
export function metrics(rho) {
  const e=marginal(rho,0),i=marginal(rho,1),s=entropy(rho);
  return {l3:correlation(rho).norm,negativity:negativity(rho),jointEntropy:s,
    quantumMutualInformation:Math.max(0,entropy(e)+entropy(i)-s),exterior:chart(e),interiorRegister:chart(i),
    exteriorProbabilities:probabilities(e),interiorProbabilities:probabilities(i),jointProbabilities:jointProbabilities(rho)};
}
