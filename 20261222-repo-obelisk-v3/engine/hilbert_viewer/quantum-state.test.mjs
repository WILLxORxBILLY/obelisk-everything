import test from 'node:test';
import assert from 'node:assert/strict';
import {c,I,X,Y,Z,identity,add,scale,kron,outer,unitary,cellState,bloch,chart,marginal,trace,expectation,
  eigenvalues,validateDensity,negativity,correlation,zzUnitary,rz,phaseDamp,holevo,entropy,traceDistance,EFFECTS,probabilities,jointProbabilities} from './dist/quantum-state/quantum.mjs';
import {prepare,simulate,PRESETS,makeFieldSites,fieldView,reflection} from './dist/quantum-state/model.mjs';
import {mappingWorker,mappingPacket,benchmarkPackets} from './dist/quantum-state/harness.mjs';
const near=(a,b,tol=1e-9)=>assert.ok(Math.abs(a-b)<tol,`${a} ≠ ${b}`);
const matrixNear=(a,b)=>a.forEach((row,i)=>row.forEach((z,j)=>{near(z[0],b[i][j][0]);near(z[1],b[i][j][1]);}));

test('cell chart agrees with §13 Pauli and Born reconstruction, including boundary degeneracy',()=>{
  for(const [r,D] of [[.2,.1],[.7,.3],[1,.6],[.4,.4],[1,1]])for(const theta of [0,.7,2.4]){
    const rho=cellState(r,D,theta);validateDensity(rho);const b=bloch(rho);
    near(Math.hypot(...b),r);near(b[2],D);near(chart(rho).r,r);
    near(entropy(rho),-[(1+r)/2,(1-r)/2].filter(x=>x>0).reduce((s,x)=>s+x*Math.log2(x),0));
    matrixNear(phaseDamp(kron(rho,cellState(.6,.6)),1,0),kron(cellState(D,D),cellState(.6,.6)));
  }
  matrixNear(cellState(.4,.4,0),cellState(.4,.4,2));
  assert.throws(()=>cellState(.4,.6));assert.throws(()=>cellState(.4,0));
});

test('complex eigensolver resolves known pure, mixed and indefinite spectra',()=>{
  for(const angle of [0,.3,1.4]){
    const rho=unitary(kron(rz(angle),I),prepare('entangled')[0]);
    const values=eigenvalues(rho);[0,0,0,1].forEach((x,i)=>near(values[i],x));near(negativity(rho),.4);
  }
  eigenvalues(scale(.25,identity(4))).forEach(x=>near(x,.25));
  eigenvalues(Y).forEach((x,i)=>near(x,[-1,1][i]));
  assert.throws(()=>validateDensity(scale(2,I)));
});

test('same marginal states do not determine joint organization or entanglement',()=>{
  const states=['independent','classical','entangled'].map(k=>prepare(k)[0]);
  for(const rho of states){validateDensity(rho);for(const keep of [0,1])matrixNear(marginal(rho,keep),cellState(.6,.6));}
  [0,.64,Math.sqrt(.8**2+.8**2+.64**2)].forEach((x,i)=>near(correlation(states[i]).norm,x));
  [0,0,.4].forEach((x,i)=>near(negativity(states[i]),x));
});

test('CZ matches the existing exact rational entangling example',()=>{
  const cz=[[c(1),c(0),c(0),c(0)],[c(0),c(1),c(0),c(0)],[c(0),c(0),c(1),c(0)],[c(0),c(0),c(0),c(-1)]];
  const initial=outer([c(.8),c(.4),c(.4),c(.2)]),rho=unitary(cz,initial);
  matrixNear(rho,outer([c(.8),c(.4),c(.4),c(-.2)]));
  for(const k of [0,1])matrixNear(marginal(rho,k),[[c(.8),c(.24)],[c(.24),c(.2)]]);
  near(negativity(rho),.32);near(entropy(rho),0);
});

test('domain-preserving channels stay positive, trace one, and within both marginal charts',()=>{
  for(const kind of ['encoded','independent','classical','entangled'])for(const initial of prepare(kind))
    for(const angle of [0,.17,.55,1.5])for(const p of [0,.1,.5,1]){
      const rho=phaseDamp(unitary(zzUnitary(angle),initial),p,0);
      validateDensity(rho);for(const k of [0,1]){chart(marginal(rho,k));near(bloch(marginal(rho,k))[2],.6);}
    }
});

test('six-outcome POVM is complete and joint probabilities marginalize correctly',()=>{
  matrixNear(EFFECTS.reduce((a,b)=>add(a,b)),I);
  for(const rho of prepare('entangled')){
    const joint=jointProbabilities(rho),e=probabilities(marginal(rho,0)),i=probabilities(marginal(rho,1));
    near(joint.flat().reduce((a,b)=>a+b),1);
    for(let k=0;k<6;k++){near(joint[k].reduce((a,b)=>a+b),e[k]);near(joint.reduce((s,row)=>s+row[k],0),i[k]);}
  }
});

test('quantum loss is invariant to reversible basis changes and telescopes across channels',()=>{
  const original=prepare(),initial=holevo(original);let states=original,total=0;
  near(initial,.7219280948873623);
  for(let k=0;k<20;k++){
    const before=holevo(states);states=states.map(r=>unitary(zzUnitary(.37),r));near(holevo(states),before);
    states=states.map(r=>phaseDamp(r,.08,k%2));const loss=before-holevo(states);assert.ok(loss>-1e-10);total+=loss;
  }
  near(total,initial-holevo(states));
});

test('all presets run actual density matrices; recovery and reversible/lossy oscillation separate',()=>{
  const runs=Object.fromEntries(Object.entries(PRESETS).map(([k,p])=>[k,simulate(p)]));
  assert.equal(runs.recovery.outcome,'Settled within tolerance');
  assert.ok(runs.recovery.rows.at(-1).dynamicsLoss>.7);
  assert.equal(runs.reversible.outcome,'Routing oscillates');
  near(runs.reversible.rows.at(-1).information,runs.reversible.initialInformation);
  assert.equal(runs.lossy.outcome,'Routing oscillates');assert.ok(runs.lossy.rows.at(-1).mappingLoss>.7);
  for(const run of Object.values(runs)){
    assert.equal(run.rows.length,61);assert.ok(run.accountingError<1e-9);
    for(const row of run.rows){near(row.initialInformation,row.information+row.mappingLoss+row.dynamicsLoss);assert.ok(row.shannonInformation<=row.information+1e-9);}
    for(const arm of run.benchmark.arms)near(arm.maxTraceError,0);
  }
});

test('L2 changes coupling, L3 can change while L2 and local marginals stay fixed',()=>{
  const off=simulate({...PRESETS.reversible,l2:0,pulse:0}),on=simulate(PRESETS.reversible);
  for(const row of off.rows){near(row.probes[0].l3,0);near(row.stateChange,0);assert.equal(row.l1,0);}
  assert.ok(on.rows.some(r=>r.probes[0].l3>.5));
  const same=simulate({...PRESETS.reversible,preparation:'classical'});
  near(same.rows[0].l2,on.rows[0].l2);assert.ok(same.rows[0].probes[0].l3>on.rows[0].probes[0].l3);
});

test('L2 and scalar L3 do not determine the next state: opposite phase histories',()=>{
  const [initial]=prepare(),a=unitary(kron(rz(.9),I),initial),b=unitary(kron(rz(-.9),I),initial);
  near(correlation(a).norm,correlation(b).norm);
  near(correlation(unitary(zzUnitary(.3),a)).norm,correlation(unitary(zzUnitary(.3),b)).norm);
  assert.ok(traceDistance(a,b)>.5);
  const next=r=>unitary(zzUnitary(.3),r);assert.ok(traceDistance(next(a),next(b))>.5);
});

test('workers are stateless, versioned, preserve inputs, and optimized outputs match ordinary harness',()=>{
  const packet=mappingPacket(prepare(),.2),before=JSON.stringify(packet);
  const output=mappingWorker(packet);assert.equal(JSON.stringify(packet),before);output.forEach(validateDensity);
  assert.throws(()=>mappingWorker({...packet,version:'unknown'}));
  const audit=benchmarkPackets([packet,packet,mappingPacket(prepare(),0)],3);
  assert.equal(audit.requests,9);assert.equal(audit.arms[0].calls,9);assert.equal(audit.arms[1].calls,2);assert.equal(audit.arms[2].calls,1);
  const changed=mappingPacket(prepare('entangled'),.2);assert.equal(benchmarkPackets([packet,changed],1).arms[1].calls,2);
});

test('fixed sites obey canonical geometry and display mass normalizes without a volume envelope',()=>{
  const grid=makeFieldSites(600),points=JSON.stringify(grid.sites);
  for(const s of grid.sites){assert.ok(s.e.r+s.e.h>1&&s.e.r<=1);assert.ok(s.i.r+s.i.h<1);near(s.e.r,reflection(s.i).r);}
  for(const row of simulate(PRESETS.reversible).rows.filter((_,i)=>i%10===0)){
    const f=fieldView(grid,row.probes[0]);near(f.weightsE.reduce((a,b)=>a+b),.5);near(f.weightsI.reduce((a,b)=>a+b),.5);
    f.densityE.concat(f.densityI).forEach(x=>assert.ok(Number.isFinite(x)&&x>=0&&x<=1));
  }
  assert.equal(JSON.stringify(grid.sites),points);
});
