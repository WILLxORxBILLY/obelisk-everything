const fs=require('fs'),assert=require('assert'),vm=require('vm'),{marked}=require('../Foundations/lib/marked.umd.js')
const html=fs.readFileSync('Book.html','utf8'),text=html.split('<script>const D=')[1].split('</script>')[0]
const src='const D='+text,app=src.slice(src.indexOf('const $=')),D=JSON.parse(text.split(';\nconst $=')[0])
new vm.Script(src)
for(let [k,d] of Object.entries(D.docs)){
 let n=D.outline.filter(x=>x.k===k)
 let r=marked.parse(d.body.replace(/\$\$[\s\S]*?\$\$|\\\[[\s\S]*?\\\]|\$[^$\n]+?\$|\\\(.+?\\\)/g,'EQ').replace(/<(?!https?:\/\/)/g,'&lt;'))
 let hs=[...r.matchAll(/<h[23]>(.+?)<\/h[23]>/gs)]
 if(n.length!==hs.length)console.log('section mismatch',k,n.length,hs.length)
 assert(fs.existsSync(d.path))
}
for(let k of Object.keys(D.models))assert(fs.existsSync(k))
for(let k of Object.keys(D.files))assert(fs.existsSync(D.files[k].stored))
for(let x of D.ledger.rows){
 assert(D.outline.some(a=>a.refs.includes(x.id)))
 assert(fs.existsSync('receipts/'+x.receipt+'.json'))
}
const el={},ctx={D,location:{hash:'#lab'},innerWidth:1250,scrollTo(){},document:{querySelector(){return null},getElementById(id){if(!el[id])el[id]={value:'',innerHTML:'',querySelector(){return null},insertAdjacentHTML(p,s){this.innerHTML+=s;for(let m of s.matchAll(/id="([a-z]+)" min="[^"]+" max="[^"]+" value="(\d+)"/g))ctx.document.getElementById(m[1]).value=m[2]}}; return el[id]}}}
vm.runInNewContext(app,ctx)
assert(el.chart.innerHTML.includes('10 hidden bits'))
assert(el.costs.innerHTML.includes('55'))
for(let k of ['derive','models','turns','library','sections','decls']){
 ctx.location.hash='#'+k;ctx.go()
 assert(el.items.innerHTML.length>25)
 console.log(k,el.count.textContent)
 if(k==='derive'){
 for(let t of ['J066','P041','X039','O064','B016','C039']){el.find.value=t;el.find.oninput();assert(el.items.innerHTML.includes(t))}
 el.find.value='';el.find.oninput()
 }
}
console.log('script parsed, paths checked, every turn referenced, six search tests and experiment startup passed in simulated DOM')
for(const n of Object.keys(el))el[n].querySelectorAll=()=>[]
const getter=ctx.document.getElementById
ctx.document.getElementById=id=>{const h=getter(id);h.querySelectorAll=()=>[];if(id==='size'&&!h.value)h.value='2';if(id==='depth'&&!h.value)h.value='2';return h}
ctx.location.hash='#collision';ctx.go()
assert(el.diagram.innerHTML.includes('1 hidden'))
el.depth.value='3';el.depth.onchange();assert(el.diagram.innerHTML.includes('0 hidden'))
ctx.location.hash='#passages/X039';ctx.go()
assert(el.items.innerHTML.includes('X039'))
assert(!el.items.innerHTML.includes('turn/P041'))
let check=vm.runInNewContext("D.excerpts.every(u=>passage(u).trim().split(/\\s+/).length===u.count)",ctx)
assert(check)
console.log('X039 original passage search and 5-role parity controls passed. All passage lengths verified.')
