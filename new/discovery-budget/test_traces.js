// Exercise all controls and all ticks against a small DOM stand-in.
const fs = require('node:fs')
const assert = require('node:assert/strict')
class Element{
  constructor(){this.children=[];this.selectedIndex=0}
  get length(){return this.children.length}
  get value(){return this.children[this.selectedIndex]?.value??''}
  replaceChildren(){this.children=[];this.selectedIndex=0}
  add(v){this.children.push(v)}
  appendChild(v){this.add(v)}
  click(){this.onclick()}
  setAttribute(k,v){this[k]=v}
}
class Option{constructor(t,v){this.value=String(v)}}
const ids={}
const document={getElementById:k=>ids[k]??=new Element(),createElement:()=>new Element()}
const script=fs.readFileSync(process.argv[2],'utf8').split('<script>')[1].split('</script>')[0]
const vm=require('node:vm')
vm.runInNewContext(script,{document,Option})
assert.equal(ids.list.length,389)
let steps=0
for(let i=0;i<389;i++){
  assert.equal(ids.list.selectedIndex,i)
  assert.match(ids.detail.textContent,/Actor/)
  assert.ok(ids.rail.length<=24)
  assert.equal(ids.rail.children.filter(x=>x.className.includes('turn')).length,6)
  for(const x of ids.rail.children){x.click();++steps;assert.ok(!ids.detail.textContent.includes('undefined'))}
  ids.next.click()
}
ids.prev.click()
assert.equal(ids.list.selectedIndex,388)
for(const [tag,n] of [['Required transfer',134],['Chosen exit',4],['Sign dispute',251]]){
  ids.reason.replaceChildren();ids.reason.add(new Option(tag,tag));ids.reason.onchange()
  assert.equal(ids.list.length,n)
}
console.log('389 traces',steps,'tick controls and all filters passed')
