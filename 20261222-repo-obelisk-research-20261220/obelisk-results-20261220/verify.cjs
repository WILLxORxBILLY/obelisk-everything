const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict')
class Node {
 constructor(){this.value='';this.children=[];this.classList={toggle:()=>{}}}
 add(x){this.children.push(x)}
 append(...xs){this.children.push(...xs)}
 click(){this.onclick()}
 replaceChildren(){this.children=[]}
 scrollIntoView(){}
}
const ids={},document={createElement:()=>new Node(),getElementById:id=>ids[id]??=new Node()}
const html=fs.readFileSync('index.html','utf8')
const js=html.split('<script>')[1].split('</script>')[0]
vm.runInNewContext(js,{document,location:{hash:''},Option:class {}},{timeout:20000})
const total=()=>+ids.count.textContent.match(/of (\d+)/)[1]
assert.equal(total(),151)
assert.equal(ids.out.children[0].children[1].textContent,'Binary constraints and the price of Pauli realizations')
ids.next.click();assert.ok(ids.count.textContent.startsWith('26–'));ids.prev.click()
for(const [i,c] of [[1,18],[2,162],[4,8],[5,11],[6,10225],[11,1279],[12,57],[7,4024],[8,36],[9,273],[10,872]]){ids.tabs.children[i].click();assert.equal(total(),c)}
ids.reset.click();ids.query.value='233 of 283';ids.query.oninput();assert(total()>=1)
assert(ids.out.children[0].children[1].textContent.includes('Nine-mode'))
ids.reset.click();ids.group.value='Palomar';ids.group.onchange();assert.equal(total(),19)
ids.reset.click();ids.kind.value='Candidate laws';ids.kind.onchange();assert.equal(total(),9)
ids.reset.click();ids.query.value='Clifford';ids.query.oninput();assert(total()>50)
ids.reset.click();ids.query.value='RX17';ids.query.oninput();assert(ids.out.children[0].children[1].textContent.includes('Eleven factors'))
ids.tabs.children[10].click();assert(ids.out.children[0].children[4].children[0].href.includes('#page='))
console.log('Reader logic passed. 151 selected, 18 manuscripts, 162 provisional tags, 19 Palomar entries, 9 candidate laws, 4,024 excerpts, 1,279 early records and audits, 10,225 entries total. Paging, reset, text and label filters passed.')

ids.tabs.children[12].click();ids.query.value='V3-060';ids.query.oninput();assert(total()>=1)
ids.reset.click();ids.group.value='Original conjectures';ids.group.onchange();assert.equal(total(),95)
ids.kind.value='File marked proved';ids.kind.onchange();assert.equal(total(),52)
ids.reset.click();ids.group.value='v3 theory';ids.group.onchange();assert.equal(total(),139)
ids.kind.value='v3 · proved-theorem';ids.kind.onchange();assert.equal(total(),76)
console.log('Shortlist, first conjecture ledger and v3 status filters passed.')
