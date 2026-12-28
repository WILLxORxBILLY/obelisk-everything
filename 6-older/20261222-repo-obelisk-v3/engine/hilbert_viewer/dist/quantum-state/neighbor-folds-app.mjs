import {foldBins, foldRegion} from './cell-configuration.mjs';
import {compareNeighborFolds, comparePartnerFolds, shufflePartners} from './neighbor-folds.mjs';
import {PRESETS, simulate} from './model.mjs';

const baseline = simulate(PRESETS.reversible);
const layouts = [
  ['Golden reaches', 'golden'], ['Dyadic reaches', 'dyadic'], ['Seeded fill', 'volume']
].map(([label, placement]) => ({label, run: compareNeighborFolds({placement, count: 6, seed: 1711}, baseline)}));
const region = document.getElementById('neighbor-region');
const slider = document.getElementById('neighbor-step');
const results = document.getElementById('neighbor-results');
const experiment = document.getElementById('neighbor-experiment');
const variation = document.getElementById('state-variation');
const shuffleSeed = document.getElementById('rewire-seed');
const assignment = document.getElementById('state-assignment');
const stateSeed = document.getElementById('state-seed');
const rewireSummary = document.getElementById('rewire-summary');
const rotation = document.getElementById('measurement-rotation');
const rotationTarget = document.getElementById('rotation-target');
const physicalFold = document.getElementById('physical-fold');
const query = new URLSearchParams(location.search);
if (query.get('experiment') === 'partners') experiment.value = 'partners';
if (['paired', 'independent'].includes(query.get('assignment'))) assignment.value = query.get('assignment');
for (let index = 1; index < 16; index++) region.add(new Option(foldRegion(index, 8), index));
const split = Number(query.get('split'));
region.value = Number.isInteger(split) && split >= 1 && split <= 15 ? String(split) : '8';
if (Array.from(rotation.options).some(option => option.value === query.get('rotation')))
  rotation.value = query.get('rotation');
if (['both', 'kernels', 'bins'].includes(query.get('rotate'))) rotationTarget.value = query.get('rotate');

function readoutAngles() {
  const angle = Number(rotation.value);
  return {kernels: rotationTarget.value === 'bins' ? 0 : angle, bins: rotationTarget.value === 'kernels' ? 0 : angle};
}

let trees;
function render() {
  if (!trees) return;
  const index = Number(region.value);
  const partners = experiment.value === 'partners';
  physicalFold.hidden = !partners;
  if (partners) {
    const {start,width} = foldBins(index,8);
    const {kernels,bins} = readoutAngles();
    const lo = ((start % 8)*45 + bins) % 360, hi = lo + width*45;
    const interval = width >= 8 ? 'all azimuths' : lo+'° to '+(hi>360 ? hi%360+'° across 0°' : hi+'°');
    physicalFold.textContent = 'Selected cells in the original coordinates · '+interval+'. Spatial kernel rotation '+kernels+'°. Angular bin rotation '+bins+'°.';
  }
  results.replaceChildren();
  layouts.forEach(({label}, layout) => {
    const pair = trees[layout];
    const entries = experiment.value === 'partners'
      ? [['Nearest', pair.nearest], ['Shuffled', pair.shuffled]]
      : [['Fixed', pair.fixed], ['Local', pair.local]];
    const baselineContribution = entries[0][1].nodes[index]?.contribution ?? 0;
    for (const [rowIndex, [name, tree]] of entries.entries()) {
      const fold = tree.nodes[index], contribution = fold?.contribution ?? 0;
      const delta = contribution - baselineContribution;
      const row = results.insertRow();
      for (const value of [label, name, (fold?.a ?? 0).toFixed(5), (fold?.b ?? 0).toFixed(5),
        fold ? fold.conditional.toFixed(5) : '—', contribution.toFixed(5),
        rowIndex === 0 ? '—' : delta.toFixed(5), tree.total.toFixed(5)]) row.insertCell().textContent = value;
    }
  });
}
function selectStep() {
  const step = Number(slider.value);
  document.getElementById('neighbor-step-value').textContent = step + ' / 60';
  if (experiment.value === 'partners' && (!shuffleSeed.validity.valid ||
      (assignment.value !== 'azimuth' && !stateSeed.validity.valid))) return;
  trees = layouts.map(({run, partnerFrame}) => experiment.value === 'partners' ? partnerFrame(step) : run.foldsAt(step));
  render();
}
function configureExperiment() {
  const partners = experiment.value === 'partners';
  document.getElementById('partner-controls').hidden = !partners;
  rewireSummary.hidden = !partners;
  const pinned = assignment.value !== 'azimuth';
  document.getElementById('state-seed-control').hidden = !pinned;
  const preparation = pinned
    ? 'The vectors from the azimuth preparation are permuted once and pinned to their assigned cells in both runs.'
    : 'Each cell starts with Z = 0.60 + variation × cos(azimuth) and phase zero.';
  document.getElementById('experiment-description').textContent = partners
    ? preparation + ' Equal-weight links exchange partners. Each cell keeps its state, link count and individual link strengths. Set variation to zero for the uniform control.'
    : 'All cells start in the encoded product preparation (y = 0). The fixed reference couples each cell to its reflection. In the local graph each cell assigns half its budget to its nearest opposite-field site, splitting ties. Reciprocal choices add.';
  if (partners) {
    const seed = shuffleSeed.valueAsNumber;
    if (!shuffleSeed.validity.valid || (pinned && !stateSeed.validity.valid)) {
      trees = null;
      results.replaceChildren();
      rewireSummary.textContent = 'Enter a whole-number seed between 0 and 4294967295.';
      return;
    }
    document.getElementById('variation-value').textContent = Number(variation.value).toFixed(2);
    const {kernels,bins} = readoutAngles();
    const shares = layouts.map(layout => {
      if (layout.rewiring?.seed !== seed) layout.rewiring = shufflePartners(layout.run.graph, seed);
      const rewiring = layout.rewiring;
      layout.partnerFrame = comparePartnerFolds(layout.run, rewiring, Number(variation.value),
        {assignment: assignment.value, stateSeed: stateSeed.valueAsNumber,
          kernelRotation:kernels*Math.PI/180, binRotation:bins*Math.PI/180});
      return layout.label + ' ' + (100 * rewiring.changedEdges / rewiring.edgeCount).toFixed(1) + '%';
    });
    rewireSummary.textContent = 'Edges with different endpoints · ' + shares.join(' · ');
  }
  selectStep();
}
slider.addEventListener('input', selectStep);
region.addEventListener('change', render);
experiment.addEventListener('change', configureExperiment);
variation.addEventListener('input', configureExperiment);
shuffleSeed.addEventListener('input', configureExperiment);
assignment.addEventListener('change', configureExperiment);
stateSeed.addEventListener('input', configureExperiment);
rotation.addEventListener('change', configureExperiment);
rotationTarget.addEventListener('change', configureExperiment);
configureExperiment();
