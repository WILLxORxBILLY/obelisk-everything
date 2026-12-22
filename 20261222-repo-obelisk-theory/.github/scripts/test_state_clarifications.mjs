import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {checkCoverage} from './check_research.mjs';
const read = p => readFileSync(new URL('../../'+p,import.meta.url),'utf8');
test('approved state clarification is accepted but its removal is rejected',()=>{
 const docs=Object.fromEntries(['theory/THEORY.md','theory/CONNECTED-RESEARCH.md','theory/REFERENCES.md','theory/README.md','theory/RESEARCH-INTEGRATION.md'].map(p=>[p,read(p)]));
 assert.deepEqual(checkCoverage(docs),[]);
 for(const phrase of ['Sufficiency does not require minimality.','History-dependent response does not itself establish target change.','No trace-sensitive geometry is adopted.']) {
  assert.ok(docs['theory/THEORY.md'].includes(phrase));
  assert.ok(checkCoverage({...docs,'theory/THEORY.md':docs['theory/THEORY.md'].replace(phrase,'')}).length>0);
 }
});
