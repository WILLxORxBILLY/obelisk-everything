// tracker #41: resolve the checker's three bare imports (markdown-it, katex, github-slugger) from an
// already-installed node_modules folder outside this repository, without copying anything into it.
// ESM ignores NODE_PATH (outputs/A0-node-path-attempt.txt), so this registers a synchronous resolve hook.
// Usage: OBELISK_NODE_MODULES=<abs path to node_modules> NODE_OPTIONS="--import <abs path to this file>" node ...
// NODE_OPTIONS is inherited by the child process test_research.mjs spawns for the CLI test.
import {registerHooks} from 'node:module';
import {existsSync} from 'node:fs';
import {join, dirname} from 'node:path';
import {pathToFileURL} from 'node:url';

const modules = process.env.OBELISK_NODE_MODULES;
if (!modules || !existsSync(modules)) throw new Error(`OBELISK_NODE_MODULES missing or absent: ${modules}`);
const parentURL = pathToFileURL(join(dirname(modules), '__tracker41_resolver__.mjs')).href;
const names = new Set(['markdown-it', 'katex', 'github-slugger']);
registerHooks({
  resolve(specifier, context, nextResolve) {
    if (names.has(specifier)) {
      const result = nextResolve(specifier, {...context, parentURL});
      if (process.env.OBELISK_RESOLVE_TRACE) process.stderr.write(`resolved ${specifier} -> ${result.url}\n`);
      return result;
    }
    return nextResolve(specifier, context);
  },
});
