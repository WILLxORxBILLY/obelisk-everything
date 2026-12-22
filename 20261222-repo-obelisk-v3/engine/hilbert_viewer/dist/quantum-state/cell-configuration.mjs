import {address, COUNT, GOLDEN} from '../golden-reaches/model.mjs';
import {entropy} from '../model.mjs';

export const PLACEMENTS = Object.freeze({
  golden: GOLDEN,
  dyadic: Object.freeze({contraction: 0.5, turn: Math.PI / 2})
});

const TAU = 2 * Math.PI;
const SPOKES = 24, RADII = 3, DEPTHS = 4;

export function xyz(r,theta,h){return [r*Math.cos(theta),r*Math.sin(theta),h];}
export function reflection(p){return {r:1-p.h,h:1-p.r,theta:p.theta};}
export function randomSeed(seed){let a=seed>>>0;return()=>{a+=0x6D2B79F5;let t=a;t=Math.imul(t^(t>>>15),t|1);t^=t+Math.imul(t^(t>>>7),t|61);return ((t^(t>>>14))>>>0)/4294967296;};}
function volumeSites(n, seed) {
  const random = randomSeed(seed), sites = [];
  while (sites.length < n) {
    const e = {r: Math.sqrt(random()), h: random(), theta: TAU * random()};
    if (e.r + e.h <= 1) continue;
    const i = reflection(e);
    sites.push({e, i, exterior: xyz(e.r, e.theta, e.h), interior: xyz(i.r, i.theta, i.h)});
  }
  return sites;
}
export function makeFieldSites(n=1800,seed=17112026) {
  return fieldGrid(volumeSites(n,seed));
}
// Six smooth display kernels encode the six-outcome POVM on the same sites at every frame.
export function fieldGrid(sites, kernelRotation = 0) {
  const centers=Array.from({length:6},(_,k)=>({r:.78,h:.65,theta:-.7+k*Math.PI/3+kernelRotation}));
  const kernels=centers.map(center=>{
    const mu=xyz(center.r,center.theta,center.h),raw=sites.map(s=>(s.volumeWeight??1)*Math.exp(-s.exterior.reduce((v,x,k)=>v+(x-mu[k])**2,0)/(.17**2*2)));
    const sum=raw.reduce((a,b)=>a+b,0);return raw.map(v=>v/sum);
  });
  return {sites,kernels,centers};
}
function placementSites({placement, count, contraction, turn, seed}) {
  if (!Number.isInteger(count) || count < 1 || count > COUNT) throw new RangeError('Choose 1–13 reaches');
  if (placement === 'volume') {
    if (!Number.isInteger(seed)) throw new RangeError('A volume sample needs an integer seed');
    return {sites: volumeSites(1800, seed), reaches: []};
  }
  if (!['golden', 'dyadic', 'custom'].includes(placement)) throw new RangeError('Unknown cell placement');
  const rule = placement === 'custom' ? {contraction, turn} : PLACEMENTS[placement];
  const reaches = Array.from({length: count}, (_, n) => address(n, rule));
  const sites = [];
  for (const reach of reaches) {
    const inner = reaches[reach.n + 1]?.scale ?? 0;
    const shellVolume = reach.scale ** 3 - inner ** 3;
    // r² dr d(D/r) dθ is exterior volume. Midpoints avoid the excluded apex
    // level. Shell weights integrate the full cone exterior for every rule.
    for (let k = 0; k < RADII; k++) {
      const r = Math.cbrt(inner ** 3 + shellVolume * (k + 0.5) / RADII);
      for (let j = 0; j < DEPTHS; j++) {
        const h = 1 - r * (j + 0.5) / DEPTHS;
        for (let spoke = 0; spoke < SPOKES; spoke++) {
          const theta = reach.theta + TAU * spoke / SPOKES;
          const e = {r, theta, h}, i = reflection(e);
          sites.push({e, i, exterior: xyz(r, theta, h), interior: xyz(i.r, theta, i.h),
            reachIndex: reach.n, volumeWeight: shellVolume / (RADII * DEPTHS * SPOKES)});
        }
      }
    }
  }
  return {sites, reaches};
}

export function configureCells(settings) {
  const {sites, reaches} = placementSites(settings);
  return {...fieldGrid(sites), reaches};
}

// The normalized reflected-pair separation is the common arm length, r + h − 1.
// Each occupied pair has one vote, including in nested shells with unequal volumes.
export function meanPairProximity(settings) {
  const {sites} = placementSites(settings);
  let sum = 0;
  for (const {e} of sites) {
    const armLength = e.r + e.h - 1;
    sum += 1 - armLength;
  }
  return sum / sites.length;
}

export function cellArms({e, exterior}) {
  const D = 1 - e.h;
  return {cell: exterior, radial: xyz(D, e.theta, e.h),
    vertical: xyz(e.r, e.theta, 1 - e.r), length: e.r - D};
}

// §14 encodes two source masses in a majority-first basis. Phase zero is
// the preparation convention here. Equal masses give the chart's equator.
export function smallFold(a, b) {
  const mass = a + b;
  if (!mass) return null;
  const D = Math.abs(a - b), conditional = entropy(a / mass);
  const coherence = Math.sqrt(a * b);
  return {a, b, mass, D, orientation: a >= b ? 1 : -1, conditional,
    contribution: mass * conditional,
    matrix: [[(1 + D) / 2, coherence], [coherence, (1 - D) / 2]]};
}

// Leaves identify a field and a fixed azimuth sector. Fold actual masses,
// before any density/brightness conversion. Heap indices keep addresses stable
// across simulation frames, including empty regions.
export function angleBin(theta, sectors) {
  const angle = ((theta % TAU) + TAU) % TAU;
  // Treat roundoff at an exact sector boundary consistently across turns.
  return Math.floor(angle / TAU * sectors + 1e-12) % sectors;
}

export function spatialFolds(grid, view, sectors, binRotation = 0) {
  if (![4, 8, 16].includes(sectors)) throw new RangeError('Choose 4, 8 or 16 sectors per field');
  const leafCount = 2 * sectors;
  const masses = Array(2 * leafCount).fill(0);
  for (const [j, site] of grid.sites.entries()) {
    const bin = angleBin(site.e.theta - binRotation, sectors);
    masses[leafCount + bin] += view.weightsE[j];
    masses[leafCount + sectors + bin] += view.weightsI[j];
  }
  const leaves = masses.slice(leafCount);
  const nodes = Array(leafCount).fill(null);
  let total = 0;
  for (let n = leafCount - 1; n >= 1; n--) {
    const a = masses[2 * n], b = masses[2 * n + 1];
    masses[n] = a + b;
    nodes[n] = smallFold(a, b);
    total += nodes[n]?.contribution ?? 0;
  }
  return {leaves, nodes, total};
}

export function foldBins(node, sectors) {
  const levelSize = 2 ** Math.floor(Math.log2(node));
  const width = 2 * sectors / levelSize;
  const start = (node - levelSize) * width;
  return {start, width};
}

export function foldRegion(node, sectors) {
  if (node === 1) return 'Both fields';
  const {start, width} = foldBins(node, sectors);
  const field = start < sectors ? 'Exterior' : 'Interior';
  const lo = (start % sectors) * 360 / sectors;
  return field + ' · ' + lo + '–' + (lo + width * 360 / sectors) + '°';
}
