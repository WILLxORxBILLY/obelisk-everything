// Exhaust the model shipped inside the standalone HTML. No DOM required.
const fs = require('node:fs')
const assert = require('node:assert/strict')
const html = fs.readFileSync(__dirname + '/Selection.html','utf8')
const code = html.split('<script id="model">')[1].split('</script>')[0]
const ui = html.split('<script>')[1].split('</script>')[0]
new Function(ui)
new Function('assert', code + `
assert.deepEqual(summary,[27,3,1])
assert.equal(all.length,new Set(all.map(String)).size)
for (const f of all) {
  assert.equal(f[0],1)
  assert.ok(f.every((x,i)=>i!==x && indexes.includes(x)))
  const invariantBits = Array.from({length:16},(_,i)=>i).filter(b =>
    f.every((x,i)=>((b>>i)&1)===((b>>x)&1)))
  const blocks = groups(f)
  assert.equal(2**blocks.length,invariantBits.length)
  for (const b of invariantBits) for (const g of blocks)
    assert.equal(new Set(g.map(i=>(b>>i)&1)).size,1)
  for (let k=1;k<=12;k++) assert.equal(injective(f),injective(power(f,k)))
}
assert.deepEqual(all.filter(f=>groups(f).length>1),[examples.pair])
console.log('PASS. All 27 policies, all 16 bits per policy and steps 1–12.',summary)
`)(assert)
