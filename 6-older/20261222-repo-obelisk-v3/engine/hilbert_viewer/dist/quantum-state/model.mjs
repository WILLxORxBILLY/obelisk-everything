import {c,cellState,kron,outer,mix,unitary,zzUnitary,rz,I,X,expectation,marginal,phaseDamp,holevo,metrics,shannonInformation,traceDistance,validateDensity,requireRange} from './quantum.mjs';
import {mappingWorker,mappingPacket,benchmarkPackets} from './harness.mjs';
import {meanPairProximity} from './cell-configuration.mjs';
export {fieldGrid, makeFieldSites, reflection, xyz} from './cell-configuration.mjs';

export const PRESETS={
  recovery:{label:'Dissipative recovery',l2:.7,coupling:.55,damping:.16,mappingLoss:0,pulse:1,continuous:false,preparation:'encoded'},
  damped:{label:'Damped routing',l2:.7,coupling:.55,damping:.06,mappingLoss:.04,pulse:1,continuous:true,preparation:'encoded'},
  reversible:{label:'Reversible oscillation',l2:.7,coupling:.55,damping:0,mappingLoss:0,pulse:1,continuous:true,preparation:'encoded'},
  lossy:{label:'Lossy routing',l2:.7,coupling:.55,damping:0,mappingLoss:.12,pulse:1,continuous:true,preparation:'encoded'}
};
export const STEPS=60;
export function prepare(kind='encoded') {
  const tau=cellState(.6,.6),pure=cellState(1,.6),minus=cellState(1,.6,Math.PI);
  const independent=kron(tau,tau);
  const plusEnt=outer([c(Math.sqrt(.8)),c(0),c(0),c(Math.sqrt(.2))]);
  const minusEnt=outer([c(Math.sqrt(.8)),c(0),c(0),c(-Math.sqrt(.2))]);
  const classical=mix(plusEnt,minusEnt);
  if(kind==='encoded')return [kron(pure,pure),kron(minus,pure)];
  if(kind==='independent')return [independent,independent];
  if(kind==='classical')return [classical,classical];
  if(kind==='entangled')return [plusEnt,minusEnt];
  throw new RangeError('Unknown preparation');
}
function nonnegativeLoss(before,after) {
  const loss=before-after;if(loss < -2e-9)throw new Error(`CPTP information accounting failed: ${loss}`);
  return Math.max(0,loss);
}
export function simulate(input=PRESETS.recovery) {
  const config={...input};
  requireRange(config.l2,0,1,'L2 activation');requireRange(config.coupling,0,1.5,'Coupling');
  requireRange(config.damping,0,.4,'Damping');requireRange(config.mappingLoss,0,.5,'Mapping dephasing');requireRange(config.pulse,0,Math.PI,'Phase pulse');
  if(typeof config.continuous!=='boolean')throw new TypeError('continuous must be boolean');
  if (config.placementCoupling != null) config.placementCoupling = {...config.placementCoupling};
  const weighted = config.placementCoupling != null;
  const scale = weighted ? meanPairProximity(config.placementCoupling) : 1;
  const interaction = {mode: weighted ? 'pair-proximity' : 'fixed', scale,
    anglePerUpdate: config.l2 * config.coupling * scale};
  const gate = zzUnitary(interaction.anglePerUpdate);
  let states=prepare(config.preparation),route='A',switches=0,totalMappingLoss=0,totalDynamicsLoss=0;
  const initialInformation=holevo(states),rows=[],packets=[];
  function record(t,extra={}) {
    states.forEach(rho=>{validateDensity(rho);metrics(rho);});
    rows.push({t,states,l2:config.l2,l1:Number(config.l2>0),route,switches,initialInformation,
      information:holevo(states),shannonInformation:shannonInformation(states),mappingLoss:totalMappingLoss,
      dynamicsLoss:totalDynamicsLoss,probes:states.map(metrics),...extra});
  }
  record(0,{stepMappingLoss:0,stepDynamicsLoss:0,stateChange:0,routeScore:expectation(marginal(mix(...states),1),X)});
  for(let t=1;t<=STEPS;t++) {
    const previous=states,infoBefore=holevo(states);
    if(t===4)states=states.map(rho=>unitary(kron(rz(config.pulse),I),rho));
    const active=t>=4&&(config.continuous||t===4);
    if(active)states=states.map(rho=>unitary(gate,rho));
    if(t>=4&&config.damping>0)states=states.map(rho=>phaseDamp(phaseDamp(rho,config.damping,0),config.damping,1));
    const afterDynamics=holevo(states),stepDynamicsLoss=nonnegativeLoss(infoBefore,afterDynamics);
    totalDynamicsLoss+=stepDynamicsLoss;
    // A fixed observable of the average preparation drives routing. Neither
    // target label y nor a correctness oracle is supplied to the router.
    const score=expectation(marginal(mix(...states),1),X);
    const next=score>.12?'A':score<-.12?'B':route;
    if(next!==route)switches++;route=next;
    const packet=mappingPacket(states,route==='B'?config.mappingLoss:0);
    packets.push(packet);states=mappingWorker(packet);
    const stepMappingLoss=nonnegativeLoss(afterDynamics,holevo(states));totalMappingLoss+=stepMappingLoss;
    record(t,{stepMappingLoss,stepDynamicsLoss,routeScore:score,stateChange:Math.max(...states.map((rho,j)=>traceDistance(rho,previous[j])))});
  }
  const last=rows.at(-1),tail=rows.slice(-10);
  const outcome=Math.max(...tail.map(row=>row.stateChange))<.002?'Settled within tolerance':
    tail.at(-1).switches-tail[0].switches>1?'Routing oscillates':'State evolving; routing holds';
  const benchmark=benchmarkPackets(packets);
  return {version:2,config,interaction,rows,outcome,initialInformation,accountingError:Math.abs(initialInformation-last.information-last.mappingLoss-last.dynamicsLoss),
    benchmark,executionAccounting:{trajectoryWorkerCalls:packets.length,auditWorkerCalls:benchmark.totalWorkerCalls,totalWorkerCalls:packets.length+benchmark.totalWorkerCalls}};
}

export function fieldView(grid,probe) {
  const {sites,kernels}=grid;
  const weightsE=sites.map((_,j)=>.5*kernels.reduce((s,k,i)=>s+k[j]*probe.exteriorProbabilities[i],0));
  const weightsI=sites.map((_,j)=>.5*kernels.reduce((s,k,i)=>s+k[j]*probe.interiorProbabilities[i],0));
  const centroid=(weights,key)=>[0,1,2].map(k=>weights.reduce((s,w,j)=>s+2*w*sites[j][key][k],0));
  // Paired samples have reflected quadrature volumes. Jacobian r/(1-h)
  // converts mass/sample to interior density for brightness only.
  const rawE=weightsE.map((v,j)=>v/(sites[j].volumeWeight??1));
  const rawI=weightsI.map((v,j)=>v/(sites[j].volumeWeight??1)*sites[j].e.r/(1-sites[j].e.h));
  const brighten=a=>{const cap=[...a].sort((x,y)=>x-y)[Math.floor(.99*a.length)]||1;return a.map(v=>Math.min(1,v/cap));};
  return {weightsE,weightsI,densityE:brighten(rawE),densityI:brighten(rawI),ce:centroid(weightsE,'exterior'),ci:centroid(weightsI,'interior')};
}
