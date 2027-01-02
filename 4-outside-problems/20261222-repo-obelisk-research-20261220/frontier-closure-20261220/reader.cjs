const fs=require('fs'),{marked}=require('marked'),katex=require('katex'),{JSDOM}=require('jsdom')
let order={Decisions:'Release order',Freeze:'Distance upgrade',B03a:'Product proof',FreezeReview:'Independent review',HLL:'One-qubit factor',S1:'Resolvability',Parity:'Noisy parity',Quantum:'S10 and S2',B03bc:'Lengths and uniqueness',Integrity:'Proofs and archives'}
let raw='', equations=[],errors=[]
for(let name in order)raw+='<div id="'+name+'"></div>\n\n'+fs.readFileSync(name+'.md','utf8')+'\n\n'
fs.writeFileSync('Audit.md',raw)
function protect(eq,tex,displayMode=false){
 if(tex.length>2100||(!displayMode&&tex.includes('\n')))return eq
 let item;
 try{item=katex.renderToString(tex,{output:'mathml',displayMode,throwOnError:true,strict:false})}
 catch(e){errors.push(tex.slice(0,180)); item=katex.renderToString(tex,{output:'mathml',displayMode,throwOnError:false,strict:false})}
 return 'OBEQ'+(equations.push(item)-1)+'ZZ'
}
raw=raw.replace(/\$\$([\s\S]*?)\$\$/g,(a,b)=>protect(a,b,true)).replace(/\\\[([\s\S]*?)\\\]/g,(a,b)=>protect(a,b,true)).replace(/\\\((.+?)\\\)/g,(a,b)=>protect(a,b)).replace(/\$([^$\n]+?)\$/g,(a,b)=>protect(a,b))
let html=marked.parse(raw).replace(/OBEQ([0-9]+)ZZ/g,(z,n)=>equations[+n])
const keys=Object.keys(order)
let doc=new JSDOM(html).window.document
let links=0,external=new Set(),bad=[]
for(let a of doc.querySelectorAll('a[href]')){
 let v=a.getAttribute('href')
 let id=v.replace(/\.md$/,'')
 if(keys.includes(id))a.href='#'+id
 else if(/^https?:/.test(v)){external.add(v);a.target='_blank';a.rel='noreferrer'}
 else if(!v.startsWith('#')){
  let f=decodeURI(v.replace('file://','').split('#')[0])
  if(!fs.existsSync(f))bad.push(v)
  if(v.startsWith('/'))a.href='file://'+v
 }
 links++
}
let nav=Object.entries(order).map(([k,v],i)=>'<a href="#'+k+'"><b>'+String(i+1).padStart(2,'0')+'</b> '+v+'</a>').join('')
let output='<!doctype html><html lang=en><meta charset=utf-8><meta name="viewport" content="width=device-width, initial-scale=1"><title>Obelisk · Verification III</title><style>'+fs.readFileSync('reader.css','utf8')+'</style><body><nav><strong>OBELISK / III</strong>'+nav+'<a href="Audit.md">Full Markdown ↗</a><a href="Proofs.csv">Lean results ↗</a></nav><main>'+doc.body.innerHTML+'</main></body></html>'
fs.writeFileSync('index.html',output)
let final=new JSDOM(output).window.document
for(let a of final.querySelectorAll('a[href^="#"]'))if(!final.getElementById(a.hash.slice(1)))bad.push(a.hash)
console.log('sections',keys.length,'math',equations.length,'errors',errors,'links',links,'external unique',external.size,'bad local',bad)
if(errors.length||bad.length)process.exit(1)
