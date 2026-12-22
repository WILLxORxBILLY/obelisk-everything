const PHI=(1+Math.sqrt(5))/2,Q=1/PHI,ALPHA=2*Math.PI/(PHI*PHI),THETA0=0;
const COUNT=13;
export const GOLDEN = Object.freeze({contraction: Q, turn: ALPHA});
function checkRule({contraction, turn}) {
  if (!(contraction > 0 && contraction < 1) || !Number.isFinite(turn))
    throw new RangeError('A nested reach requires 0 < contraction < 1 and a finite turn in radians');
}
function xyz(r,theta,h){return [r*Math.cos(theta),r*Math.sin(theta),h];}
function address(n, rule=GOLDEN){
  if(!Number.isInteger(n)||n<0||n>=COUNT)throw new RangeError("Index must be an integer from 0 through 12");
  checkRule(rule);
  const scale=rule.contraction**n,theta=THETA0+n*rule.turn;
  return {n,scale,theta,meridian:((theta%(2*Math.PI))+2*Math.PI)%(2*Math.PI),reach:scale,
    rMax:scale,DMax:scale,hMin:1-scale,
    exteriorLabel:xyz(2*scale/3,theta,1-scale/3),interiorLabel:xyz(scale/3,theta,1-2*scale/3)};
}
function step(p, rule=GOLDEN){
  if(!p||![p.r,p.D,p.theta].every(Number.isFinite)||p.r<0||p.D<=0)throw new RangeError("Step requires finite r >= 0, D > 0 and theta");
  checkRule(rule);
  return {r:p.r*rule.contraction,D:p.D*rule.contraction,theta:p.theta+rule.turn};}
function sectionVertices(s){
  const A=[0,0,1],B=xyz(0,s.theta,1-s.scale),C=xyz(s.scale,s.theta,1-s.scale),E=xyz(s.scale,s.theta,1);
  return {interior:[A,B,C],exterior:[A,C,E],boundary:[A,B,C,E,A],seam:[A,C]};
}
function maxEntropyPopulation(n, rule=GOLDEN){
  if(!Number.isInteger(n)||n<1||n>COUNT)throw new RangeError('Population must be 1–13');
  const agents=Array.from({length:n},(_,index)=>({id:`agent-${index}`,index,address:address(index,rule),probability:1/n,branchProbability:1/(2*n)}));
  const entropy=-agents.reduce((sum,a)=>sum+a.probability*Math.log2(a.probability),0);
  return {agents,entropy,maximum:Math.log2(n),gap:Math.max(0,Math.log2(n)-entropy)};
}

export { PHI, Q, ALPHA, THETA0, COUNT, xyz, address, step, sectionVertices, maxEntropyPopulation };
