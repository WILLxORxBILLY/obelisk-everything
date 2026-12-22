export const EPS = 1e-9;
export const clamp = (x,a,b) => Math.max(a,Math.min(b,x));
export function entropy(p) { return p<=0||p>=1 ? 0 : -p*Math.log2(p)-(1-p)*Math.log2(1-p); }
export function evaluate({r,h,theta=35,law='volume',contrast=0}) {
  const D=1-h, d=r-D, valid=Number.isFinite(r+h+theta+contrast)&&h>=0&&h<1&&r>=D&&r<=1;
  if(!valid) return {valid,D,d};
  const rad=theta*Math.PI/180, rho=Math.sqrt(Math.max(0,r*r-D*D));
  const p=d<EPS ? 1 : law==='symmetric' ? .5 : 1/(1+Math.exp(-Math.log(r/D)-(law==='contrast'?contrast:0)));
  return {valid,D,d,a:h,b:1-r,J:D/r,p,H:entropy(p),ell:Math.log(r/D),
    swap:{r:D,h:1-r,theta},ball:{x:rho*Math.cos(rad),y:rho*Math.sin(rad),z:D,rho},
    matrix:[[D+r*Math.cos(rad),r*Math.sin(rad)],[r*Math.sin(rad),D-r*Math.cos(rad)]],eigen:[D+r,D-r],fold:{u:r,v:D,theta},boundary:d<EPS};
}
export function projectCell(s) {
  // Euclidean projection onto 0 <= h <= 1-epsilon, 1-h <= r <= 1.
  // Closest point on each edge of this closed numerical approximation.
  const vertices=[[1,0],[1,1-EPS],[EPS,1-EPS]], candidates=[];
  for(let i=0;i<3;i++){const a=vertices[i], b=vertices[(i+1)%3],dx=b[0]-a[0],dy=b[1]-a[1];const t=clamp(((s.r-a[0])*dx+(s.h-a[1])*dy)/(dx*dx+dy*dy),0,1);candidates.push({r:a[0]+t*dx,h:a[1]+t*dy});}
  if(evaluate(s).valid)return {...s};
  candidates.sort((a,b)=>(a.r-s.r)**2+(a.h-s.h)**2-(b.r-s.r)**2-(b.h-s.h)**2);
  const c=candidates[0];c.r=Math.max(c.r,1-c.h);return {...s,...c};
}
export function solveEntropy(s,target,hold='radius') {
  if(!Number.isFinite(target)||target<0||target>1)throw Error('Enter an entropy between 0 and 1 bit.');
  if(s.law!=='volume')throw Error('Entropy inversion uses the uniform cylindrical-volume law. Select that law first.');
  if(!evaluate(s).valid)throw Error('Project the address into the cell domain first.');
  if(target===1)throw Error('One bit is a limit as D approaches r. At the interface the branches coincide and branch entropy is zero.');
  if(target===0)throw Error('Zero bits occurs on the interface, where the fold has one branch. Use the Interface preset.');
  let lo=.5,hi=1,iterations=0;
  for(;iterations<60;iterations++){const p=(lo+hi)/2;if(entropy(p)>target)lo=p;else hi=p;}
  const p=(lo+hi)/2,q=(1-p)/p,d=s.r+s.h-1;
  if(hold==='departure'&&d<EPS)throw Error('A zero departure cannot realize positive branch entropy.');
  const r=hold==='departure'?d/(1-q):s.r,D=q*r,h=1-D;
  const next={...s,r,h}, v=evaluate(next);
  if(!v.valid||v.boundary)throw Error('No cell satisfies this target and the held constraint. Try holding radius or lower the target.');
  return {state:next,iterations,residual:Math.abs(v.H-target)};
}
export const initial={r:.8,h:.65,theta:35,law:'volume',contrast:0};
