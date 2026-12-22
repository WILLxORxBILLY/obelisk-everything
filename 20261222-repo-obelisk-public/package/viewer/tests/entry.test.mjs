import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';

test('packaged entry uses local modules and does not bundle the source archive', () => {
  assert.ok(fs.existsSync('index.html'), 'packaged browser entry must exist');
  const html = fs.readFileSync('index.html', 'utf8');
  assert.match(html, /src\/app.js/);
  assert.doesNotMatch(html, /unpkg.com/);
  assert.ok(fs.existsSync('src/app.js'));
});
