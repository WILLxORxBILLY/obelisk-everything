import {readFileSync,writeFileSync,existsSync} from 'node:fs'
import {marked} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/marked/lib/marked.esm.js'
const read=p=>readFileSync(p,'utf8'),load=p=>JSON.parse(read(p)),data=Object.fromEntries(['public','exposure','paths','loss','selection','radius'].map(p=>[p,load(p+'.json')]))
let missing=[]
data.handoff=load("handoff85.json");data.frontier=load('frontier.json').map(a=>a.minimum);data.custody=load('custody.json')
const md=t=>marked.parse(t).replace(/href="([^"]+)"/g,(m,p)=>{
 if(['Report.md','Decisions.md','Evidence.md','index.html'].includes(p))return 'href="#'+({'Report.md':'s1','Decisions.md':'decisions','Evidence.md':'evidence','index.html':'top'}[p])+'"'
 if(p.startsWith('#')||p.startsWith('http')||p.startsWith('codex:'))return m
 let a=decodeURI(p.split('#')[0]).replace(/:\d+$/,'')
 if(!existsSync(a))missing.push(a)
 return p.startsWith('/')?'href="file://'+p.replace(/:(\d+)$/,'#L$1')+'"':m
}).replaceAll('<table>','<div class="scroll" tabindex="0"><table>').replaceAll('</table>','</table></div>')
const titles=['Disposition','Foundations','A1 · Interaction','A2 · Selection','Locality theorem','Disclosure cost','Memory and loss','Language and runtime','Research graph','Scientific claims','Ratification']
const parts=read('Report.md').split(/^## \d+  /m).slice(1)
if(parts.length!==11)throw Error()
const extra=[['decisions','Six rulings · 20 decisions','Decisions.md'],['evidence','Sources and verification','Evidence.md']]
const nav=(a,b,c)=>'<a href="#'+a+'"><span>'+b+'</span>'+c+'</a>'
const labs=read('labs.html').trim().split('<!-- next -->')
let links=nav('future','↳','Future test')+titles.map((t,i)=>nav('s'+(i+1),String(i+1).padStart(2,'0'),t)+(i===4?nav('task','↳','96 inquiries'):i===5?nav('store','↳','62 handoffs'):i===6?nav('resume','↳','Restore a device'):'')).join('')+extra.map(([a,b],i)=>nav(a,i?'B':'A',b)).join('')
const content=parts.map((t,i)=>(i===5?labs[1]:i===6?labs[2]:i===7?read('resume.html'):'')+'<section id="s'+(i+1)+'"><div class="tag">Chapter '+String(i+1).padStart(2,'0')+'</div>'+md('## '+t)+'</section>').join('')
const annex=extra.map(([a,b,f],i)=>'<section id="'+a+'"><div class="tag">Appendix '+(i?'B':'A')+'</div>'+md(read(f).replace(/^# /,'## '))+'</section>').join('')
const body=`<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obelisk · A continuing computation</title><style>${read('style.css')}</style></head>
<body id="top"><header><a class="logo" href="#top"><span>◈</span> OBELISK</a><div class="sub">.obl  /  RESEARCH EDITION</div><div class="stretch"></div><a href="#decisions">Decisions</a><a href="#evidence">Evidence</a><button id="menu" aria-expanded="false">Contents</button></header>
<div class="wrap"><nav><div class="tag">In this report</div>${links}<div class="tag gap">Source material</div><a href="Report.md">Written report ↗</a><a href="ledger.sqlite">Research graph ↗</a><a href="../obl-reconciliation-20261220/index.html">Earlier experiments ↗</a></nav>
<main><div class="hero"><div class="tag">20 December 2026 &nbsp; / &nbsp; Private working edition</div><h1>From a distinction to a continuing computation</h1>
<p>Two actions can answer the same question, cost the same and reveal the same amount. The next question can still make one of them necessary.</p>
<div class="shortcuts"><a href="#s3">A1 and A2 ↓</a><a href="#s8">Implementation ↓</a><a href="#s9">Graph and custody ↓</a></div></div>
${labs[0]}${content}${annex}<footer><a href="#top">Back to the beginning ↑</a> · <a href="SHA256SUMS">File manifest</a></footer></main></div>
<script id="facts" type="application/json">${JSON.stringify(data).replaceAll('<','\\u003c')}</script><script>${read('lab.js')}</script></body></html>`
writeFileSync('index.html',body)
console.log(body.length,'characters',new Set(missing))
