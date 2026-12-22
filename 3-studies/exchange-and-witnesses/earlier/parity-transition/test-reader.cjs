// Exercise every selection in a DOM stub.
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
process.chdir(__dirname);
const raw=fs.readFileSync('Switches.html','utf8');
const ref=JSON.parse(fs.readFileSync('results.json','utf8')).filter(t=>t.winners);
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
assert.equal(nodes.N.value,'60');
assert.match(nodes.weights.textContent,/Two records/);
assert.equal(nodes.N.children.length,60);
for (const t of ref){
  const n=t.side;
  nodes.N.value=String(n);nodes.N.onchange();
  assert.equal(nodes.chg.textContent,t.J+' changes from 3 labels onward');
  assert.equal(nodes.strip.children.length,n-1);
  assert.match(nodes.idx.textContent,new RegExp('Final switch at '+t.Q+' '));
  assert.match(nodes.strip.children[t.Q-3].className,/last/);
  for(let i=0;i<n-1;i++){
    nodes.strip.children[i].onclick();
    assert.equal(nodes.count.textContent.replaceAll(',',''),t.maxima[i]);
    const want=t.winners[i]==='M'?'Two records':((t.winners[i]==='O')===(n%2===1)?'All zeros':'All ones');
    assert.ok(nodes.weights.textContent.startsWith((i+3)+' labels · '+want));
    assert.equal(nodes.strip.children[i].attributes['aria-pressed'],'true');
    ct++;
  }
}
console.log(ct+' settings passed');
