const fs=require('fs'), {marked}=require(process.env.HOME+'/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/marked')
let read=f=>fs.readFileSync(f,'utf8'),json=f=>JSON.parse(read(f))
const names=Object.fromEntries(Object.entries(json('manifest.json').sessions).map(([k,s])=>[k,s.name]))
let msg={}, books={}, rows=json('ledger.json')
for(let k of Object.keys(names)){
 let ts=json('source/'+k+'.json')
 if(fs.existsSync('source/'+k+'-close.json'))ts[ts.length-1].push(...json('source/'+k+'-close.json').map(x=>({...x,supp:true})))
 ts.forEach((t,i)=>msg[k+String(i+1).padStart(3,'0')]=t)
}
let sources={Copy:'COPY law',Reversible:'Reversible dimension',Square:'Panel access',Coherence:'Exchange phases',Coverage:'Coverage',Structure:'Structure',Dynamics:'Dynamics',Resources:'Resources',X:'COPY',J:'Joint record',O:'Otherness',C:'CLOCK',B:'ONE BIT',P:'Prior art'}
function render(key){
 let dir=key.length===1?'readings/':['Structure','Dynamics','Resources'].includes(key)?'weaves/':''
 let md=read(dir+key+'.md')
 let html=marked(md.replaceAll('\\(','(').replaceAll('\\)',')'))
 html=html.replace(/href="([^"]+)"/g,(_,dest)=>{
  let path=dest.split('/').pop().replace('.md','')
  if(dest.endsWith('.md')&&sources[path])return 'href="#library" data-doc="'+path+'"'
  if(dest.startsWith('/')||dest.includes(':')||dest.startsWith('#'))return _
  return 'href="'+dir+dest+'"'
 })
 if(key==='Synthesis')html=html.replace(/\b[JOCBPX]\d{3}\b/g,k=>msg[k]?'<a href="#'+k+'">'+k+'</a>':k)
 return html
}
for(let [k,name] of Object.entries(sources))books[k]={name,body:render(k)}
let data=JSON.stringify({names,rows,books,msg,prices:json('costs.json'),copy:json('copy-result.json').dimensions}).replaceAll('<','\\u003c')
fs.writeFileSync('Reader.html',read('reader.in').replace('__MAIN__',()=>render('Synthesis'))+'<script>const DATA='+data+';\n'+read('site.js')+'</script></body></html>')
