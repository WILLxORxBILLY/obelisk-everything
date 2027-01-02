'use strict';
const assert=require('node:assert/strict');
const fs=require('node:fs');
const {group,parityWord}=require('./grid.js');
const report=require('./results.json').K33;
const article=fs.readFileSync(__dirname+'/Otherness.html','utf8');
const script=article.match(/<script>([\s\S]+)<\/script>/)[1];
assert.equal(script,fs.readFileSync(__dirname+'/grid.js','utf8'));
const elements={};
for(const m of article.matchAll(/<[^>]+ id="([^"]+)"[^>]*>/g)){
  assert(!elements[m[1]]);
  elements[m[1]]={setAttribute(k,v){this[k]=v;}};
}
require('node:vm').runInNewContext(script,{document:{getElementById(k){assert(elements[k]);return elements[k];}}});
assert.equal(elements.nmatch.textContent,10);
let testCount=0;
for(const q of [2,3,4,0]){
  const expected=report[q===0?'independent entries':q];
  const counts={}, rows=group(q);
  assert.equal(rows.size,32);
  elements['opt'+q].onclick();
  assert.equal(elements.nwords.textContent,expected.words);
  for(const [p,values] of rows){
    elements.parities.value=String(p);
    elements.parities.onchange();
    assert.equal(elements.nmatch.textContent,values.length);
    assert.equal(elements.album.innerHTML.match(/class="mini"/g).length,values.length);
    for(const v of values)assert.equal(parityWord(v),p);
    counts[values.length]=(counts[values.length]||0)+1;
    testCount++;
  }
  assert.deepEqual(counts,expected.size_histogram);
}
console.log(testCount,'combinations passed');
