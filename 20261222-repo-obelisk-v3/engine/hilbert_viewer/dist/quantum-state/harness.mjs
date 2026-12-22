import { phaseDamp, traceDistance, validateDensity, marginal, chart } from './quantum.mjs';
export const CONTRACT_VERSION='obelisk-quantum-mapping/1';

// Tool-free, stateless numerical worker. It receives a complete packet and no
// memory key. This is not a language model and its call counts are not LLM costs.
export function mappingWorker(packet) {
  if(packet.version!==CONTRACT_VERSION||packet.operation!=='exterior-dephasing')throw new Error('Unknown mapping contract');
  if(!Array.isArray(packet.states)||packet.states.length!==2)throw new TypeError('Two conditional states are required');
  for(const rho of packet.states){if(rho.length!==4)throw new TypeError('A joint 4×4 state is required');validateDensity(rho);chart(marginal(rho,0));chart(marginal(rho,1));}
  return packet.states.map(rho=>phaseDamp(rho,packet.erasure,0));
}
export function mappingPacket(states,erasure) {
  return {version:CONTRACT_VERSION,operation:'exterior-dephasing',erasure,states};
}
export function benchmarkPackets(packets,repetitions=3) {
  if(!Number.isInteger(repetitions)||repetitions<1)throw new RangeError('Positive integer repetitions required');
  const arms=['always-call','exact-cache','contract-router'].map(name=>({name,calls:0,cacheHits:0,identityBypasses:0,maxTraceError:0,cache:new Map()}));
  let requests=0,keyBytes=0;
  for(const packet of packets) {
    const key=JSON.stringify(packet);keyBytes+=new TextEncoder().encode(key).length;
    for(let repeat=0;repeat<repetitions;repeat++) {
      requests++;
      const expected=mappingWorker(packet);arms[0].calls++;
      for(const arm of arms.slice(1)) {
        let result;
        if(arm.name==='contract-router'&&packet.erasure===0){result=packet.states;arm.identityBypasses++;}
        else if(arm.cache.has(key)){result=arm.cache.get(key);arm.cacheHits++;}
        else{result=mappingWorker(packet);arm.calls++;arm.cache.set(key,result);}
        result.forEach((rho,j)=>arm.maxTraceError=Math.max(arm.maxTraceError,traceDistance(rho,expected[j])));
      }
    }
  }
  return {kind:'numerical-worker audit, not an LLM benchmark',requests,repetitions,serializedKeyBytes:keyBytes,
    arms:arms.map(({cache,...a})=>({...a,skipped:requests-a.calls,skipFraction:1-a.calls/requests})),
    totalWorkerCalls:arms.reduce((s,a)=>s+a.calls,0)};
}
