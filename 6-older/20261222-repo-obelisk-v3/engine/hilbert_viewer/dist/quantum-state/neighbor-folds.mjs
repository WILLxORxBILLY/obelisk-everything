import {bloch, marginal} from './quantum.mjs';
import {configureCells, fieldGrid, randomSeed, spatialFolds} from './cell-configuration.mjs';
import {fieldView, PRESETS, simulate} from './model.mjs';

// A cell assigns half a unit to its nearest opposite-field site. Ties share
// that budget, and both directions contribute to the same undirected ZZ edge.
export function nearestCellGraph(sites) {
  const size = sites.length;
  if (!size) throw new RangeError('The graph needs at least one cell per field');
  const exteriorMin = new Float64Array(size).fill(Infinity);
  const interiorMin = new Float64Array(size).fill(Infinity);
  const fromE = Array.from({length: size}, () => []);
  const fromI = Array.from({length: size}, () => []);
  function distance2(a, b) {
    return (a[0]-b[0])**2 + (a[1]-b[1])**2 + (a[2]-b[2])**2;
  }
  for (let e = 0; e < size; e++) {
    for (let i = 0; i < size; i++) {
      const d = distance2(sites[e].exterior, sites[i].interior);
      exteriorMin[e] = Math.min(exteriorMin[e], d);
      interiorMin[i] = Math.min(interiorMin[i], d);
    }
  }
  // Squared distances on the unit cone. Give exact geometric ties the
  // same treatment across equivalent floating-point rotations.
  const tolerance = 16 * Number.EPSILON;
  for (let e = 0; e < size; e++) {
    for (let i = 0; i < size; i++) {
      const d = distance2(sites[e].exterior, sites[i].interior);
      if (d <= exteriorMin[e] + tolerance) fromE[e].push(i);
      if (d <= interiorMin[i] + tolerance) fromI[i].push(e);
    }
  }
  const edges = fromE.map(nearest => new Map(nearest.map(i => [i, .5 / nearest.length])));
  fromI.forEach((nearest, i) => {
    for (const e of nearest) edges[e].set(i, (edges[e].get(i) ?? 0) + .5 / nearest.length);
  });
  return graphFromExterior(edges.map(neighbors => Array.from(neighbors, ([site, share]) => ({site, share}))));
}

function graphFromExterior(exterior) {
  const interior = Array.from({length: exterior.length}, () => []);
  exterior.forEach((links, e) => {
    for (const {site, share} of links) interior[site].push({site: e, share});
  });
  return {exterior, interior};
}

// Exchange the interior endpoints of two equal-weight edges. The strength
// multiset stays at each labeled vertex on BOTH sides of the bipartite graph.
export function shufflePartners(graph, seed) {
  if (!Number.isInteger(seed) || seed < 0 || seed > 0xffffffff) throw new RangeError('Expected a 32-bit unsigned shuffle seed');
  const random = randomSeed(seed);
  const exterior = graph.exterior.map(links => links.map(link => ({...link})));
  const partners = exterior.map(links => new Set(links.map(link => link.site)));
  const groups = new Map();
  exterior.forEach((links, e) => {
    for (const link of links) {
      if (!groups.has(link.share)) groups.set(link.share, []);
      groups.get(link.share).push({e, link});
    }
  });
  let acceptedSwaps = 0;
  for (const group of groups.values()) {
    for (let attempt = 0; attempt < 10 * group.length; attempt++) {
      const a = group[Math.floor(random() * group.length)], b = group[Math.floor(random() * group.length)];
      const i = a.link.site, j = b.link.site;
      if (partners[a.e].has(j) || partners[b.e].has(i)) continue;
      partners[a.e].delete(i); partners[b.e].delete(j);
      partners[a.e].add(j); partners[b.e].add(i);
      a.link.site = j; b.link.site = i;
      acceptedSwaps++;
    }
  }
  let edgeCount = 0, changedEdges = 0;
  graph.exterior.forEach((links, e) => {
    edgeCount += links.length;
    for (const {site} of links) if (!partners[e].has(site)) changedEdges++;
  });
  return {graph: graphFromExterior(exterior), edgeCount, changedEdges, acceptedSwaps, seed};
}

export function azimuthPreparation(sites, variation) {
  if (!Number.isFinite(variation) || variation < 0 || variation > .35)
    throw new RangeError('Z variation must be between 0 and 0.35');
  return sites.map(({e}) => {
    const z = .6 + variation * Math.cos(e.theta);
    return [Math.sqrt(1 - z*z), 0, z];
  });
}

// Permute whole vectors once. A shared permutation preserves the original
// match between reflected sites. The separate-fields control releases it.
export function assignStartingStates(states, assignment = 'azimuth', stateSeed = 31415) {
  if (assignment === 'azimuth') return {exterior: states, interior: states};
  if (assignment !== 'paired' && assignment !== 'independent') throw new RangeError('Unknown state assignment');
  if (!Number.isInteger(stateSeed) || stateSeed < 0 || stateSeed > 0xffffffff)
    throw new RangeError('Expected a 32-bit unsigned state seed');
  const random = randomSeed(stateSeed);
  function permutation() {
    const assigned = [...states];
    for (let i = assigned.length - 1; i > 0; i--) {
      const j = Math.floor(random() * (i + 1));
      [assigned[i], assigned[j]] = [assigned[j], assigned[i]];
    }
    return assigned;
  }
  const exterior = permutation();
  return {exterior, interior: assignment === 'paired' ? exterior : permutation()};
}

// Exact one-site Bloch vector for a product input under commuting ZZ gates.
// Every independent neighbor contributes <exp(+2i J Z)> to x + i y.
export function localBloch(initial, neighbors, opposite, integratedAngle, pulse) {
  const [x, y, z] = initial;
  let re = x * Math.cos(pulse) - y * Math.sin(pulse);
  let im = x * Math.sin(pulse) + y * Math.cos(pulse);
  for (const {site, share} of neighbors) {
    const phase = 2 * integratedAngle * share;
    const cos = Math.cos(phase), sin = opposite[site][2] * Math.sin(phase);
    [re, im] = [re * cos - im * sin, re * sin + im * cos];
  }
  return [re, im, z];
}

export function localFoldSimulation(grid, graph, initialE, initialI, config) {
  const size = grid.sites.length;
  return siteFoldSimulation(grid, graph, Array(size).fill(initialE), Array(size).fill(initialI), config);
}

// Evaluate six Born outcomes using the site's own state, then normalize each
// field to half the display mass. Initial states stay at their labeled sites.
export function siteFoldSimulation(grid, graph, exterior, interior, config) {
  const statesAt = siteStateSimulation(graph, exterior, interior, config);
  function masses(vectors) {
    const weights = vectors.map((vector, site) => {
      let weight = 0;
      for (let axis = 0; axis < 3; axis++) {
        weight += grid.kernels[2 * axis][site] * (1 + vector[axis]) / 6;
        weight += grid.kernels[2 * axis + 1][site] * (1 - vector[axis]) / 6;
      }
      return weight;
    });
    const sum = weights.reduce((a, b) => a + b, 0);
    return weights.map(weight => .5 * weight / sum);
  }
  return step => {
    const states = statesAt(step);
    return {weightsE: masses(states.exterior), weightsI: masses(states.interior)};
  };
}

// Spatial measurement settings never enter the evolution of a cell.
export function siteStateSimulation(graph, exterior, interior, {l2, coupling, pulse, continuous}) {
  const meanAngle = l2 * coupling;
  return step => {
    const updates = step < 4 ? 0 : continuous ? step - 3 : 1;
    const angle = meanAngle * updates;
    return {
      exterior: graph.exterior.map((links,i) => localBloch(exterior[i],links,interior,angle,step < 4 ? 0 : pulse)),
      interior: graph.interior.map((links,i) => localBloch(interior[i],links,exterior,angle,0))
    };
  };
}

export function comparePartnerFolds({grid, graph}, rewiring, variation,
  {assignment, stateSeed, kernelRotation = 0, binRotation = kernelRotation} = {}) {
  const {exterior, interior} = assignStartingStates(azimuthPreparation(grid.sites, variation), assignment, stateSeed);
  const readout = kernelRotation === 0 ? grid : fieldGrid(grid.sites, kernelRotation);
  const nearest = siteFoldSimulation(readout, graph, exterior, interior, PRESETS.reversible);
  const shuffled = siteFoldSimulation(readout, rewiring.graph, exterior, interior, PRESETS.reversible);
  return step => ({
    nearest: spatialFolds(readout, nearest(step), 8, binRotation),
    shuffled: spatialFolds(readout, shuffled(step), 8, binRotation)
  });
}

// This comparison fixes the preparation, zero noise and continuous coupling
// to the reversible run. Every displayed quantity uses conditional label y=0.
export function compareNeighborFolds(settings, baseline = simulate(PRESETS.reversible)) {
  const grid = configureCells(settings);
  const graph = nearestCellGraph(grid.sites);
  const initialPair = baseline.rows[0].states[0];
  const frame = localFoldSimulation(grid, graph, bloch(marginal(initialPair, 0)),
    bloch(marginal(initialPair, 1)), PRESETS.reversible);
  const meanIncident = adjacency => baseline.interaction.anglePerUpdate *
    adjacency.reduce((sum, links) => sum + links.reduce((s, edge) => s + edge.share, 0), 0) / adjacency.length;
  return {grid, graph, meanExterior: meanIncident(graph.exterior), meanInterior: meanIncident(graph.interior),
    foldsAt(step) {
      const fixed = fieldView(grid, baseline.rows[step].probes[0]);
      return {fixed: spatialFolds(grid, fixed, 8), local: spatialFolds(grid, frame(step), 8)};
    }};
}
