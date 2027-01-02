// Build a self-contained three.js 3D replay ([R-028]).
//
//   node build-replay3d.mjs <experiment replay.html or data .json> <out.html>
//
// The data is read from the experiment's existing replay (its <script id="model-data"> JSON) or from
// a plain JSON file, so the 2D replay stays the reference and both views show the same numbers.
// three.js and the app are bundled by esbuild and inlined: the output opens offline, from file://.
import { readFileSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { build } from 'esbuild';

const here = dirname(fileURLToPath(import.meta.url));
const [src, out] = process.argv.slice(2);
if (!src || !out) {
  console.error('usage: node build-replay3d.mjs <replay.html | data.json> <out.html>');
  process.exit(2);
}

const raw = readFileSync(resolve(src), 'utf8');
let data;
if (src.endsWith('.json')) data = JSON.parse(raw);
else {
  const m = raw.match(/<script type="application\/json" id="model-data">([\s\S]*?)<\/script>/);
  if (!m) throw new Error(`${src}: no <script id="model-data"> block`);
  data = JSON.parse(m[1]);
}
for (const key of ['cells', 'selected', 'hosts', 'clouds', 'truth', 'paths', 'summary', 'summary_placed', 'checks', 'fits', 'pc_share']) {
  if (!(key in data)) throw new Error(`data is missing "${key}"`);
}

const bundle = await build({
  entryPoints: [resolve(here, 'replay3d.mjs')],
  bundle: true, minify: true, format: 'iife', write: false, target: 'es2020', legalComments: 'none',
});
const app = bundle.outputFiles[0].text.replace(/<\/script/gi, '<\\/script');
const threeVersion = JSON.parse(readFileSync(resolve(here, 'node_modules/three/package.json'), 'utf8')).version;
const json = JSON.stringify(data).replace(/</g, '\\u003c');

const html = readFileSync(resolve(here, 'replay3d.template.html'), 'utf8')
  .replace('/*THREE_VERSION*/', () => threeVersion)
  .replace('/*DATA*/', () => json)
  .replace('/*APP*/', () => `if(!window.__NOGL){${app}}`);
writeFileSync(resolve(out), html);
console.log(`wrote ${out}: ${(html.length / 1024).toFixed(0)} KB (app + three.js ${threeVersion}: ${(app.length / 1024).toFixed(0)} KB, data: ${(json.length / 1024).toFixed(0)} KB)`);
