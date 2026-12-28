// Bounded signed_tanh compatibility adapter for ../src/obelisk/window.py.
// Only explicitly declared illustrative inputs are handled here; no A inference.
export function assessReading({fixed,l1,l2,start,end,scale}) {
  if(typeof fixed!=='boolean'||![null,0,1].includes(l1))throw new Error('Invalid axiom/L1');
  if(l2!==null&&(typeof l2!=='number'||!Number.isFinite(l2)||l2<0||l2>1))throw new Error('L2 must be null or finite in [0,1]');
  for(const gap of [start,end])if(gap!==null&&(typeof gap!=='number'||!Number.isFinite(gap)||gap<0))throw new Error('Gap must be null or nonnegative finite');
  if(typeof scale!=='number'||!Number.isFinite(scale)||scale<=0)throw new Error('Positive declared scale required');
  if(fixed&&l1===null)throw new Error('Fixed invocation needs L1');
  if(!fixed&&(l1!==null||l2!==null))throw new Error('Absent invocation cannot have L1/L2');
  const status=(l1===1&&l2===0)||(l1===0&&l2!==null&&l2>0)?'contradictory':!fixed?'absent':l1===0?'inoperative':l2===null||start===null||end===null?'unsigned':'reading';
  const l3=status==='reading'?Math.tanh((start-end)/scale):null;
  return {status,l3,v:l3===null?null:l2*l3};
}
