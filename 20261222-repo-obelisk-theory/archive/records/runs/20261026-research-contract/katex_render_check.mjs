// tracker #37: render each THEORY.md math token with KaTeX using check_research.mjs's options
// ({displayMode, strict: 'error', throwOnError: true, trust: false}). The pinned KaTeX 0.19.0 is not installed;
// this takes the path of an already-present KaTeX build as an argument (nothing is installed or downloaded).
// Usage: node katex_render_check.mjs <path to katex.mjs> <theory-math-tokens.json>
import {readFileSync} from 'node:fs';
import {pathToFileURL} from 'node:url';
const [katexPath, tokensPath] = process.argv.slice(2);
const katex = (await import(pathToFileURL(katexPath).href)).default;
const data = JSON.parse(readFileSync(tokensPath, 'utf8'));
const theory = readFileSync(new URL('./theory-display-flags.json', import.meta.url), 'utf8');
const flags = JSON.parse(theory);
for (const rev of ['21b654b^', 'HEAD']) {
  let ok = 0; const failures = [];
  data[rev].forEach((tex, i) => {
    try { katex.renderToString(tex, {displayMode: flags[rev][i], strict: 'error', throwOnError: true, trust: false}); ok++; }
    catch (error) { failures.push({index: i, tex, error: error.message}); }
  });
  console.log(JSON.stringify({katexVersion: katex.version, rev, tokens: data[rev].length, rendered: ok, failures}));
}
