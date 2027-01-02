// Measure the standing context and missing reads of the existing formation code.
import {readFileSync} from 'node:fs';
import {Harness} from '../harness/harness.mjs';
import {form} from '../harness/form.mjs';

const budget = 20_000;
const {places, tasks, seeds} = JSON.parse(readFileSync(0, 'utf8'));
const jobs = tasks.map(({place, documents}) => ({
  team: places.indexOf(place),
  needs: documents.map(doc => doc.key),
  tokens: Object.fromEntries(documents.map(doc => [doc.key, doc.tokens]))
}));
if (jobs.some(job => job.team < 0)) throw new Error('Unknown task place');

const originalContext = Harness.prototype.context;
const results = [];
try {
  for (const seed of seeds) {
    const rows = [];
    Harness.prototype.context = function (name) {
      const context = originalContext.call(this, name);
      const job = jobs[rows.length];
      if (!job || name !== `team${job.team}`) throw new Error('Unexpected harness context read');
      const loaded = new Set(context.items.map(item => item.key));
      rows.push({
        standing: context.tokens,
        allowance: Math.round(context.allowance),
        missing: job.needs.filter(key => !loaded.has(key))
      });
      return context;
    };
    const {blocks} = form({seed, budget, block: 1, work: {jobs}});
    if (rows.length !== jobs.length || blocks.some((block, n) => (
      block.tokensPerTask !== rows[n].standing || block.missesPerTask !== rows[n].missing.length
    ))) throw new Error('Harness observations do not match formation scores');
    results.push(rows);
  }
} finally {
  Harness.prototype.context = originalContext;
}
console.log(JSON.stringify(results));
