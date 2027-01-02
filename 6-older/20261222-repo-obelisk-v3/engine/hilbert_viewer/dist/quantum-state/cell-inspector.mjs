import {cellArms, configureCells, foldBins, foldRegion, PLACEMENTS, spatialFolds} from './cell-configuration.mjs';

const byId = id => document.getElementById(id);
const fmt = value => value.toFixed(4);
const degrees = radians => radians * 180 / Math.PI;

export function cellInspector(onLayout, onSelection, onHighlight) {
  let grid, settings, cell = 0, tree;
  let sectors = Number(byId('sectors').value);
  let node = 2;

  function rebuild() {
    const placement = byId('placement').value;
    const rule = PLACEMENTS[placement] ?? {contraction: Number(byId('contraction').value),
      turn: Number(byId('turn').value) * Math.PI / 180};
    const count = Number(byId('reach-count').value);
    settings = {placement, count, ...rule, seed: Number(byId('sample-seed').value)};
    grid = configureCells(settings);
    const nested = grid.reaches.length > 0;
    byId('nested-controls').hidden = !nested;
    byId('custom-controls').hidden = placement !== 'custom';
    byId('seed-control').hidden = nested;
    byId('reach-key').hidden = !nested;
    byId('layout-note').textContent = nested
      ? 'Scale ×' + fmt(rule.contraction) + ' and turn ' + degrees(rule.turn).toFixed(2) + '° per reach. Equal index prior 1/' + count + '.'
      : grid.sites.length + ' reproducible exterior samples with reflected interior sites.';
    byId('count-value').textContent = count;
    byId('contraction-value').textContent = fmt(rule.contraction);
    byId('turn-value').textContent = degrees(rule.turn).toFixed(1) + '°';
    byId('cell-index').max = grid.sites.length - 1;
    byId('reach-index').max = count - 1;
    selectCell(Math.min(cell, grid.sites.length - 1), false);
  }
  function selectCell(index, notify = true) {
    cell = index;
    const site = grid.sites[cell], reach = grid.reaches[site.reachIndex];
    const arms = cellArms(site);
    byId('cell-index').value = cell;
    byId('cell-number').textContent = cell + 1 + ' / ' + grid.sites.length;
    const dist = endpoint => Math.hypot(...endpoint.map((x, k) => x - arms.cell[k]));
    byId('arm-values').textContent = 'r ' + fmt(site.e.r) + ' · h ' + fmt(site.e.h) +
      ' · radial arm ' + fmt(dist(arms.radial)) + ' · vertical arm ' + fmt(dist(arms.vertical));
    if (reach) {
      byId('reach-index').value = reach.n;
      byId('reach-value').textContent = reach.n + ' · scale ' + fmt(reach.scale);
    }
    if (notify) onSelection();
  }
  function readSplit() {
    if (!tree) return;
    const fold = tree.nodes[node];
    byId('fold-masses').textContent = fold
      ? 'Left mass ' + fmt(fold.a) + ' · right mass ' + fmt(fold.b) + ' · total ' + fmt(fold.mass)
      : 'This region contains zero mass.';
    byId('fold-entropy').textContent = fold
      ? 'Conditional entropy ' + fmt(fold.conditional) + ' bits · weighted contribution ' + fmt(fold.contribution) + ' bits'
      : 'Weighted contribution 0 bits.';
    byId('fold-total').textContent = 'Across all splits: ' + fmt(tree.total) + ' bits of field-and-sector Shannon entropy.';
    byId('fold-qubit').textContent = fold
      ? 'r = ' + fmt(fold.mass) + ', D = ' + fmt(fold.D) + ', phase = 0. Majority-first matrix ' +
        fold.matrix.map(row => '[' + row.map(fmt).join(', ') + ']').join(' ') +
        '. ' + (fold.a === fold.b ? 'Equal branches use the closed equator.' : 'Larger branch: ' + (fold.orientation > 0 ? 'left.' : 'right.'))
      : 'Zero-mass nodes have no local encoding.';
    const level = 2 ** Math.floor(Math.log2(node));
    const span = 2 * sectors / level, start = (node - level) * span;
    for (const [i, bar] of Array.from(byId('fold-bars').children).entries())
      bar.classList.toggle('selected', i >= start && i < start + span);
  }
  function buildFoldControls() {
    const select = byId('fold-node'), bars = byId('fold-bars');
    select.replaceChildren(); bars.replaceChildren();
    for (let i = 1; i < 2 * sectors; i++) select.add(new Option(foldRegion(i, sectors), i));
    select.value = node;
    for (let i = 0; i < 2 * sectors; i++) {
      const bar = document.createElement('button');
      bar.type = 'button';
      bar.classList.toggle('interior', i >= sectors);
      bar.addEventListener('click', () => {
        node = sectors + Math.floor(i / 2); select.value = node; readSplit(); onHighlight();
      });
      bars.append(bar);
    }
  }
  function showFrame(view) {
    tree = spatialFolds(grid, view, sectors);
    const peak = Math.max(...tree.leaves);
    for (const [i, bar] of Array.from(byId('fold-bars').children).entries()) {
      bar.style.setProperty('--mass', 100 * tree.leaves[i] / peak + '%');
      bar.title = foldRegion(2 * sectors + i, sectors) + ' · mass ' + fmt(tree.leaves[i]);
      bar.setAttribute('aria-label', 'Inspect pair containing ' + bar.title);
    }
    readSplit();
  }
  for (const id of ['placement', 'reach-count', 'contraction', 'turn', 'sample-seed']) {
    byId(id).addEventListener(id === 'placement' || id === 'sample-seed' ? 'change' : 'input', () => {
      if (!byId('sample-seed').checkValidity() || !byId('sample-seed').value) byId('sample-seed').value = 1711;
      rebuild(); onLayout();
    });
  }
  byId('reach-index').addEventListener('input', () => {
    const index = Number(byId('reach-index').value);
    selectCell(grid.sites.findIndex(site => site.reachIndex === index));
  });
  byId('cell-index').addEventListener('input', () => selectCell(Number(byId('cell-index').value)));
  byId('fold-node').addEventListener('change', () => { node = Number(byId('fold-node').value); readSplit(); onHighlight(); });
  let currentView;
  byId('sectors').addEventListener('change', () => {
    sectors = Number(byId('sectors').value); node = 2;
    buildFoldControls(); if (currentView) showFrame(currentView); onHighlight();
  });
  byId('highlight-fold').addEventListener('change', onHighlight);
  rebuild(); buildFoldControls();
  return {get grid() {return grid;}, get settings() {return {...settings};}, get cell() {return cell;}, selectCell,
    get highlight() {
      return byId('highlight-fold').checked ? {...foldBins(node, sectors), sectors} : null;
    },
    snapshot() {return {configuration: {...settings}, cell, sectors, node, split: tree.nodes[node], leafMasses: tree.leaves, totalBits: tree.total};},
    setFrame(view) {currentView = view; showFrame(view);}
  };
}
