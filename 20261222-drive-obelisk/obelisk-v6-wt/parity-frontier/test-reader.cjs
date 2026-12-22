// Run the embedded exhibit in a local DOM stub and compare with results.json.
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
process.chdir(__dirname);
const raw=fs.readFileSync('Parity.html','utf8');
const ref=JSON.parse(fs.readFileSync('results.json','utf8')).squares;
class Element {
  constructor(){this.children=[];this.attributes={}}
  appendChild(c){this.children.push(c)}
  replaceChildren(){this.children=[]}
  setAttribute(k,v){this.attributes[k]=String(v)}
  focus(){}
}
const nodes={};
const document={getElementById:i=>nodes[i]??=new Element(),createElement:()=>new Element()};
vm.runInNewContext(raw.split('<script>')[1].split('</script>')[0],{document});
let ct=0;
assert.equal(nodes.N.value,'24');
assert.equal(nodes.count.textContent,'1,061,082,309,322,942,606,279,385,261,548,187,768');
for (const [n,records] of Object.entries(ref)){
  nodes.N.value=n;nodes.N.onchange();
  const changes=records.filter((v,i)=>i&&JSON.stringify(v[2])!==JSON.stringify(records[i-1][2])).length;
  assert.equal(nodes.chg.textContent,changes+' changes from 3 labels onward');
  assert.equal(nodes.strip.children.length,records.length);
  for(const [i,count,pairs] of records){
    nodes.strip.children[i-3].onclick();
    assert.equal(nodes.count.textContent.replaceAll(',',''),count);
    assert.equal(nodes.weights.textContent,i+' labels · '+pairs.map(([r,s])=>r+' odd rows, '+s+' odd columns').join(' or '));
    assert.equal(nodes.strip.children[i-3].attributes['aria-pressed'],'true');
    ct++;
  }
}
console.log(ct+' interactive settings passed');
