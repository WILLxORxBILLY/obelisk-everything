const {JSDOM,VirtualConsole}=require('jsdom'),fs=require('fs'),assert=require('assert'),path=require('path'),{fileURLToPath,pathToFileURL}=require('url')
let errors=[],vc=new VirtualConsole()
vc.on('jsdomError',x=>errors.push(x.message))
let home=path.resolve('index.html')
let w=new JSDOM(fs.readFileSync(home,'utf8'),{url:pathToFileURL(home).href,runScripts:'dangerously',virtualConsole:vc}).window,d=w.document,$=s=>d.querySelector(s)
let show=()=>Array.from(d.querySelectorAll('#rank tbody tr')).filter(x=>!x.hidden)
assert.equal(show().length,50)
assert.equal(d.querySelectorAll('h3[id^=p]').length,50)
for(let x of show())assert.equal(x.cells.length,12)
$('#find').value='B03a';$('#find').oninput();assert.equal(show().length,1)
$('#clear').click()
for(let [k,n] of [['W1',24],['W2',9],['W3',11],['Archive',6]]){
$('#wave').value=k;$('#wave').onchange();assert.equal(show().length,n)}
$('#clear').click()
let h=$('#rank thead tr').cells[9];h.click();assert.equal(show()[0].cells[9].textContent,'-5');h.click();assert.equal(show()[0].cells[9].textContent,'+5')
console.log('50 dossiers, all wave counts, search, reset and bidirectional sorting passed')
let links=0,urls=new Set(),bad=new Set(),anchors=new Map()
function check(doc,file){
for(let a of doc.querySelectorAll('a[href]')){
  let u=new URL(a.getAttribute('href'),pathToFileURL(file))
  if(u.protocol!=='file:'){urls.add(u.href);continue}
  links++
  let p=fileURLToPath(u)
  if(!fs.existsSync(p)){bad.add(p);continue}
  if(p.endsWith('.html')&&u.hash){
    if(!anchors.has(p))anchors.set(p,new Set([...fs.readFileSync(p,'utf8').matchAll(/\sid="([^"]+)"/g)].map(m=>m[1])))
    if(!anchors.get(p).has(u.hash.slice(1)))bad.add(p+u.hash)
  }
}
}
check(d,home)
for(let [i,n] of [167,57,18,269].entries()){
$('#scope').selectedIndex=i;$('#scope').onchange()
assert.equal(d.querySelectorAll('#hits details').length,n)
}
$('#needle').value='MS149';$('#needle').oninput();assert.equal(d.querySelectorAll('#hits details').length,1)
console.log('populations 167 / 57 / 18 / 269 and MS149 lookup passed')
for(let f of ['Evidence','Memory','Quantum','Return','Lifts','logic/QuantumReview','logic/Foundations','frontier/Frontier','tripod/Review','tripod/GraphReview','frontier/Graph']){
let p=path.resolve(f+'.html'),doc=new JSDOM(fs.readFileSync(p,'utf8')).window.document;check(doc,p)}
console.log('local references',links,'distinct external links',urls.size,'broken local paths or anchors',bad.size,'errors',errors.length)
console.log([...bad].slice(0,12),errors)
assert(!bad.size&&!errors.length)
