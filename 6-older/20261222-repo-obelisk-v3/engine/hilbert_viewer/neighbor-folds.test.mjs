import test from 'node:test';
import assert from 'node:assert/strict';
import {nearestCellGraph, localBloch, localFoldSimulation, compareNeighborFolds, shufflePartners,
  azimuthPreparation, assignStartingStates, siteFoldSimulation, comparePartnerFolds} from './dist/quantum-state/neighbor-folds.mjs';
import {angleBin, fieldGrid, spatialFolds} from './dist/quantum-state/cell-configuration.mjs';
import {bloch, marginal} from './dist/quantum-state/quantum.mjs';
import {simulate, PRESETS, fieldView} from './dist/quantum-state/model.mjs';

const close = (a,b) => assert.ok(Math.abs(a-b)<1e-10, a+' ≠ '+b);

test('nearest distances, ties and reciprocal contacts determine the graph budget', () => {
  const sites = [{exterior:[0,0,0], interior:[-1,0,0]}, {exterior:[2,0,0], interior:[1,0,0]}];
  const graph = nearestCellGraph(sites);
  assert.deepEqual(graph.exterior, [
    [{site:0,share:.75},{site:1,share:.5}], [{site:1,share:.75}]
  ]);
  for (const field of [graph.exterior, graph.interior]) close(field.flat().reduce((s,x)=>s+x.share,0),2);
  const reversed = nearestCellGraph([...sites].reverse());
  for (const [e, edges] of graph.exterior.entries()) for (const edge of edges)
    close(reversed.exterior[1-e].find(link => link.site === 1-edge.site).share, edge.share);
});

test('partner swaps preserve labeled degrees, weights, bipartite simplicity and reciprocity', () => {
  const {graph} = compareNeighborFolds({placement:'volume', count:6, seed:1711});
  const before = structuredClone(graph);
  const result = shufflePartners(graph, 2718);
  assert.deepEqual(graph, before);
  assert.deepEqual(result, shufflePartners(graph, 2718));
  assert.notDeepEqual(result.graph.exterior, shufflePartners(graph, 2719).graph.exterior);
  assert.ok(result.changedEdges > .95 * result.edgeCount);
  for (const field of ['exterior','interior']) {
    for (const [i, links] of result.graph[field].entries()) {
      assert.equal(new Set(links.map(edge => edge.site)).size, links.length);
      const strengths = list => list.map(edge => edge.share).sort((a,b) => a-b);
      assert.deepEqual(strengths(links), strengths(graph[field][i]));
    }
  }
  result.graph.exterior.forEach((links,e) => {
    for (const {site,share} of links)
      assert.equal(result.graph.interior[site].find(link => link.site === e)?.share,share);
  });
});

test('shuffling has a fold response only after coupling and with varied neighbor Z', () => {
  const run = compareNeighborFolds({placement:'golden',count:6,seed:1711});
  const shuffle = shufflePartners(run.graph, 2718);
  const prep = azimuthPreparation(run.grid.sites, .30);
  prep.forEach((v,i) => {
    close(Math.hypot(...v),1);
    close(v[2],.6 + .3*Math.cos(run.grid.sites[i].e.theta));
  });
  const varied = comparePartnerFolds(run,shuffle,.30), uniform = comparePartnerFolds(run,shuffle,0);
  for (const t of [0,3,4,11,60]) {
    const nullPair = uniform(t), pair = varied(t);
    for (let n=1; n<16; n++) {
      close(nullPair.shuffled.nodes[n].contribution, nullPair.nearest.nodes[n].contribution);
      if (t<4) close(pair.shuffled.nodes[n].contribution, pair.nearest.nodes[n].contribution);
    }
    if (t === 4) assert.ok(Math.abs(pair.shuffled.nodes[8].contribution-pair.nearest.nodes[8].contribution)>1e-5);
  }
});

test('state permutations keep whole vectors, preserve the source, and separate field and wiring choices', () => {
  const states = Array.from({length:100},(_,i)=>[i,i+1,i+2]);
  const original = structuredClone(states);
  const paired = assignStartingStates(states,'paired',31415);
  const independent = assignStartingStates(states,'independent',31415);
  assert.deepEqual(states,original);
  assert.deepEqual(assignStartingStates(states).exterior,states);
  assert.notDeepEqual(paired.exterior,states);
  assert.deepEqual(paired.exterior,paired.interior);
  assert.deepEqual(independent.exterior,paired.exterior);
  assert.notDeepEqual(independent.interior,paired.interior);
  for (const field of Object.values(independent)) assert.deepEqual(new Set(field),new Set(states));
  assert.deepEqual(independent,assignStartingStates(states,'independent',31415));
  assert.notDeepEqual(independent.exterior,assignStartingStates(states,'paired',31416).exterior);
});

test('both graphs evolve the same pinned assignment for the whole trajectory', () => {
  const run=compareNeighborFolds({placement:'volume',count:6,seed:1711});
  const rewiring=shufflePartners(run.graph,2718), source=azimuthPreparation(run.grid.sites,.3);
  for (const assignment of ['paired','independent']) {
    const fields=assignStartingStates(source,assignment,31415);
    const expected=[run.graph,rewiring.graph].map(graph=>siteFoldSimulation(run.grid,graph,
      fields.exterior,fields.interior,PRESETS.reversible));
    const actual=comparePartnerFolds(run,rewiring,.3,{assignment,stateSeed:31415});
    for(const t of [4,0,60,4]) {
      const {nearest,shuffled}=actual(t);
      for (const [i,tree] of [nearest,shuffled].entries())
        assert.deepEqual(tree.leaves,spatialFolds(run.grid,expected[i](t),8).leaves);
      if(t===0) assert.deepEqual(nearest.leaves,shuffled.leaves);
    }
  }
});

test('rotating the instrument preserves site IDs and distinguishes the moving fold from its original cells', () => {
  const run=compareNeighborFolds({placement:'dyadic',count:6,seed:1711});
  const {grid}=run, rewiring=shufflePartners(run.graph,2718), quarter=Math.PI/2;
  const options={assignment:'paired',stateSeed:31415}, t=11;
  const rotated=fieldGrid(grid.sites,quarter);
  assert.equal(rotated.sites,grid.sites);
  for (const [i,center] of rotated.centers.entries()) {
    close(center.theta-grid.centers[i].theta,quarter);
    close(rotated.kernels[i].reduce((a,b)=>a+b),1);
  }
  const cells = (lo,angle) => grid.sites.flatMap((s,i)=>{
    const bin = angleBin(s.e.theta-angle,8);
    return bin === lo || bin === lo+1 ? [i] : [];
  });
  assert.deepEqual(cells(2,quarter),cells(4,0));
  assert.deepEqual(cells(0,quarter),cells(2,0));
  const move=comparePartnerFolds(run,rewiring,.3,{...options,kernelRotation:quarter})(t);
  const fixed=comparePartnerFolds(run,rewiring,.3,{...options,kernelRotation:quarter,binRotation:0})(t);
  const full=comparePartnerFolds(run,rewiring,.3,{...options,kernelRotation:2*Math.PI})(t);
  const zero=comparePartnerFolds(run,rewiring,.3,options)(t);
  for (const key of ['nearest','shuffled']) {
    for (let leaf=0;leaf<16;leaf++) close(full[key].leaves[leaf],zero[key].leaves[leaf]);
    for (const stat of ['a','b','contribution']) {
      close(move[key].nodes[13][stat],fixed[key].nodes[14][stat]);
      close(move[key].nodes[12][stat],fixed[key].nodes[13][stat]);
    }
    assert.ok(Math.abs(fixed[key].nodes[13].contribution-zero[key].nodes[13].contribution)>1e-4);
  }
});

test('bins alone permute leaves and regroup adjacent children across the azimuth origin', () => {
  const run=compareNeighborFolds({placement:'golden',count:6,seed:1711});
  const swap=shufflePartners(run.graph,2718), options={assignment:'paired',stateSeed:31415};
  const baseline=comparePartnerFolds(run,swap,.30,options)(11);
  for (const shift of [1,2,4,7]) {
    const rotated=comparePartnerFolds(run,swap,.30,{...options,binRotation:shift*Math.PI/4})(11);
    for (const arm of ['nearest','shuffled']) for (let field=0;field<2;field++) {
      for (let q=0;q<4;q++) {
        const original=baseline[arm], node=rotated[arm].nodes[8+4*field+q];
        const start=(2*q+shift)%8;
        close(node.a,original.leaves[8*field+start]);
        close(node.b,original.leaves[8*field+(start+1)%8]);
        if (start%2===0) close(node.contribution,original.nodes[8+4*field+start/2].contribution);
      }
    }
  }
});

test('site coherences match explicit evolution and partial trace on a four-qubit graph', () => {
  const angle = .73, pulse = .42;
  const graph = nearestCellGraph([{exterior:[0,0,0],interior:[-1,0,0]},
    {exterior:[2,0,0],interior:[1,0,0]}]);
  const z = [.6,.3,-.2,.8], initial = z.map(x => [Math.sqrt(1-x*x),0,x]);
  const amplitudes = Array.from({length:16}, (_,k) => {
    const signs = z.map((_,j) => ((k >> j) & 1) ? -1 : 1);
    const magnitude = signs.reduce((v,sign,j) => v*Math.sqrt((1+sign*z[j])/2),1);
    let phase = pulse*(signs[0]+signs[1])/2;
    graph.exterior.forEach((links,e) => links.forEach(({site,share}) => {
      phase += angle * share * signs[e] * signs[site+2];
    }));
    return [magnitude*Math.cos(phase),-magnitude*Math.sin(phase)];
  });
  for (let j=0;j<4;j++) {
    let x=0,y=0;
    amplitudes.forEach(([a,b], k) => {
      if (k & (1<<j)) return;
      const [c,d]=amplitudes[k+(1<<j)];
      x+=2*(a*c+b*d); y+=2*(a*d-b*c);
    });
    const v = j<2 ? localBloch(initial[j],graph.exterior[j],initial.slice(2),angle,pulse) :
      localBloch(initial[j],graph.interior[j-2],initial.slice(0,2),angle,0);
    close(v[0],x); close(v[1],y); close(v[2],z[j]);
  }
});

test('matched local graphs preserve field mass, reproduce the mirrored control and change spatial folds', () => {
  const fixed = simulate(PRESETS.reversible), initial = fixed.rows[0].states[0];
  for (const placement of ['golden','dyadic','volume']) {
    const layout = compareNeighborFolds({placement,count:6,seed:1711},fixed);
    close(layout.meanExterior,.385); close(layout.meanInterior,.385);
    const edges = layout.grid.sites.map((_,i)=>[{site:i,share:1}]);
    const mirror = localFoldSimulation(layout.grid,{exterior:edges,interior:edges},
      bloch(marginal(initial,0)),bloch(marginal(initial,1)),PRESETS.reversible);
    for (const t of [0,3,4,24,60]) {
      const {local,fixed:reference} = layout.foldsAt(t);
      const projected = fieldView(layout.grid,fixed.rows[t].probes[0]);
      const control = mirror(t);
      for (const key of ['weightsE','weightsI']) control[key].forEach((x,j)=>close(x,projected[key][j]));
      close(local.nodes[1].a,.5); close(local.nodes[1].b,.5);
      close(local.total,-local.leaves.reduce((s,p)=>s+(p ? p*Math.log2(p) : 0),0));
      const delta = Math.max(...local.leaves.map((x,j)=>Math.abs(x-reference.leaves[j])));
      if (t<4) close(delta,0);
      if (t===4) assert.ok(delta>1e-5);
    }
  }
});
