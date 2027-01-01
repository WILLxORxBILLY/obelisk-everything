'use strict';
const assert=require('node:assert/strict');
const {solve}=require('./engine.js');
const rows=require('../native/evidence/counts.json');
assert.equal(rows.length,2304);
const seen=new Set();
for(const [p,a,b,c,d,e,o,t] of rows){
  seen.add([p,a,b,c,d].join(','));
  const z=solve(p,[a,b,c,d]);
  assert.deepEqual(z.ways,[e,o]);assert.equal(t,e+o);
  for(let k=0;k<2;k++){
    const root=+(!a&&!b&&!c&&!d&&!k);
    assert.equal(z.ways[k],z.branches.reduce((s,x)=>s+x.part[k],root));
    assert.equal(z.ways[k],z.bins.reduce((s,x)=>s+x.part[k^z.cross],root));
  }
}
assert.equal(seen.size,2304);
console.log('Matched all 2304 E/U triples, declared branches and reoriented bucket sums.');
