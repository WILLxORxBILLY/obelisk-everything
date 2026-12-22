import test from 'node:test';
import assert from 'node:assert/strict';
import {address, step} from './dist/golden-reaches/model.mjs';
import {angleBin, cellArms, configureCells, PLACEMENTS, smallFold, spatialFolds} from './dist/quantum-state/cell-configuration.mjs';
import {fieldView, PRESETS, simulate} from './dist/quantum-state/model.mjs';
import {cellState, traceDistance} from './dist/quantum-state/quantum.mjs';

const close = (a,b) => assert.ok(Math.abs(a-b) < 1e-11, a + ' ≠ ' + b);
const settings = {count: 6, seed: 19, contraction: .78, turn: 1.2};

test('configurations change actual cells and preserve the unit domain, reflection and both arms', () => {
  const layouts = new Set();
  for (const placement of ['golden', 'dyadic', 'custom', 'volume']) {
    const grid = configureCells({...settings, placement});
    layouts.add(JSON.stringify(grid.sites[0].e));
    for (const site of grid.sites) {
      const {e,i} = site, D = 1-e.h;
      assert.ok(e.r <= 1 && e.r > D && D > 0 && i.r < 1-i.h);
      const arms = cellArms(site);
      for (const end of [arms.radial,arms.vertical]) {
        close(Math.hypot(end[0],end[1])+end[2],1);
        close(Math.hypot(...end.map((v,j)=>v-arms.cell[j])),e.r-D);
      }
      if (grid.reaches.length) {
        const n = site.reachIndex;
        assert.ok(e.r < grid.reaches[n].scale && e.r > (grid.reaches[n+1]?.scale ?? 0));
      }
    }
    if (grid.reaches.length) close(grid.sites.reduce((sum,s)=>sum+s.volumeWeight,0),1);
  }
  assert.equal(layouts.size,4);
  const rule = PLACEMENTS.dyadic;
  const p = step({r:1,D:.3,theta:0},rule);
  close(p.r,address(1,rule).scale); close(p.theta,address(1,rule).theta);
  assert.throws(()=>address(0,{contraction:1,turn:0}));
  assert.equal(angleBin(2*Math.PI,8),0);
});

test('nested controls vary the meridian and radius independently, and the seed reproduces sites', () => {
  const grid = (overrides={})=>configureCells({...settings,placement:'custom',...overrides});
  const first = g => g.sites.find(s=>s.reachIndex===1).e;
  const a=first(grid()), b=first(grid({turn:0})), c=first(grid({contraction:.55}));
  close(a.r,b.r); assert.notEqual(a.theta,b.theta);
  close(a.theta,c.theta); assert.notEqual(a.r,c.r);
  assert.equal(grid({count:1}).reaches.length,1);
  const seeded = seed => grid({placement:'volume',seed}).sites[0];
  assert.deepEqual(seeded(9),seeded(9)); assert.notDeepEqual(seeded(9),seeded(10));
});

test('small folds retain ordered masses, match the Codex chart, and handle zero and equatorial nodes', () => {
  assert.equal(smallFold(0,0),null);
  for (const [a,b] of [[.1,.7],[.7,.1],[0,.6],[.4,.4]]) {
    const f=smallFold(a,b);
    close((f.mass+f.orientation*f.D)/2,a);
    close((f.mass-f.orientation*f.D)/2,b);
    close(f.matrix[0][0]+f.matrix[1][1],1);
    close(f.matrix[0][0]*f.matrix[1][1]-f.matrix[0][1]**2,(1-f.mass**2)/4);
    if (f.D) assert.ok(cellState(f.mass,f.D,0).flat().every(([v],j)=>Math.abs(v-f.matrix.flat()[j])<1e-12));
  }
  close(smallFold(.4,.4).contribution,.8); close(smallFold(0,.6).contribution,0);
});

test('spatial splits follow the coupled frame and sum to the Shannon entropy of the displayed masses', () => {
  const rows=simulate(PRESETS.reversible).rows;
  for (const placement of ['golden','dyadic','custom','volume']) {
    const grid=configureCells({...settings,placement});
    const totals=[];
    for (const t of [0,4]) {
      const view=fieldView(grid,rows[t].probes[0]);
      for (const k of [4,8,16]) {
        const f=spatialFolds(grid,view,k);
        close(f.nodes[1].a,.5); close(f.nodes[1].b,.5);
        close(f.total,f.leaves.reduce((sum,p)=>p>0?sum-p*Math.log2(p):sum,0));
        if(k===8)totals.push(f.total);
      }
    }
    assert.ok(Math.abs(totals[1]-totals[0])>1e-4);
  }
});

test('optional pair proximity rescales the joint gate and preserves the baseline when omitted', () => {
  const preset = PRESETS.reversible;
  const baseline = simulate(preset);
  close(baseline.interaction.anglePerUpdate, .385);
  close(baseline.rows[4].probes[0].negativity, .2227632763607543);
  const angles = new Set();
  for (const placement of ['golden', 'dyadic', 'volume', 'custom']) {
    const layout = {...settings, placement};
    const grid = configureCells(layout);
    const scale = grid.sites.reduce((sum, {exterior, interior}) => {
      const distance = Math.hypot(...exterior.map((x, k) => x - interior[k]));
      return sum + (1 - distance / Math.SQRT2);
    }, 0) / grid.sites.length;
    const run = simulate({...preset, placementCoupling: layout});
    close(run.interaction.scale, scale);
    angles.add(run.interaction.anglePerUpdate);
    assert.deepEqual(run.rows.slice(0, 4), baseline.rows.slice(0, 4));
    assert.ok(traceDistance(run.rows[4].states[0], baseline.rows[4].states[0]) > .001);
    const fixed = simulate({...preset, coupling: preset.coupling * scale});
    for (const [t, row] of run.rows.entries()) {
      row.states.forEach((rho, y) => close(traceDistance(rho, fixed.rows[t].states[y]), 0));
    }
    const split = row => spatialFolds(grid, fieldView(grid, row.probes[0]), 8).nodes[8];
    assert.ok(Math.abs(split(run.rows[4]).contribution - split(baseline.rows[4]).contribution) > .001);
  }
  assert.equal(angles.size, 4);
  const disabled = {...preset, l2: 0};
  assert.deepEqual(simulate({...disabled, placementCoupling: {...settings, placement: 'golden'}}).rows,
    simulate(disabled).rows);
});
