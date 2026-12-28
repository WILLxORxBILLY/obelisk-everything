import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {checkCoverage} from './check_research.mjs';
const read = p => readFileSync(new URL('../../'+p,import.meta.url),'utf8');

// W-015 corrected a proof status: the circle-segment formula is proved, and its adoption stays separate and unruled.
// tracker #224: TC-046 moved the sentence that says so, word for word, from THEORY.md section 11 into
// theory/history/THEORY-history-notes-20261114.md (the formula belongs to the interior construction W-091 ended). The
// sentence is required there now, and no current page may say the formula is adopted.
const HISTORY = 'theory/history/THEORY-history-notes-20261114.md';
const CURRENT = ['theory/THEORY.md', 'theory/CURRENT-POSITION.md', 'theory/formalization/RULES.md', 'theory/README.md',
  'theory/current.md', 'theory/CONNECTED-RESEARCH.md', 'theory/RESEARCH-INTEGRATION.md'];

test('proof-status successor is accepted without permitting adoption or reversion', () => {
  const docs = Object.fromEntries(['theory/THEORY.md','theory/CONNECTED-RESEARCH.md',
    'theory/REFERENCES.md','theory/README.md','theory/RESEARCH-INTEGRATION.md', HISTORY].map(p => [p,read(p)]));
  assert.deepEqual(checkCoverage(docs), []);
  const phrase = 'Adoption remains separate and unruled (W-015)';
  assert.ok(docs[HISTORY].includes(phrase));
  assert.ok(!docs['theory/THEORY.md'].includes(phrase), 'the sentence moved to history and is not put back');
  for (const replacement of ['The result is adopted', 'The result is not proved']) {
    const changed = docs[HISTORY].replace(phrase,replacement);
    // tracker #214: the sentence is a required phrase now, not part of a pinned section digest; tracker #224: in the
    // history file it moved to.
    assert.ok(checkCoverage({...docs,[HISTORY]:changed}).includes(`Required phrase missing from ${HISTORY}: ${phrase}`));
  }
});

test('no current page says the circle-segment formula is adopted', () => {
  // Each sentence of a current page that names the circle-segment formula must not say it is adopted, unless the same
  // sentence keeps adoption separate or denies it.
  for (const path of CURRENT) {
    let text;
    try { text = read(path); } catch { continue; }
    for (const sentence of text.replace(/\s+/g, ' ').split(/(?<=[.;])\s/)) {
      if (!/circle-segment/i.test(sentence) || !/\badopt/i.test(sentence)) continue;
      assert.ok(/separate|unruled|not adopted|no adoption|is not|never/i.test(sentence), `${path}: ${sentence}`);
    }
  }
  const planted = 'The circle-segment formula is adopted into the general theory.';
  assert.ok(/circle-segment/i.test(planted) && /\badopt/i.test(planted)
            && !/separate|unruled|not adopted|no adoption|is not|never/i.test(planted), 'the guard would catch it');
});
