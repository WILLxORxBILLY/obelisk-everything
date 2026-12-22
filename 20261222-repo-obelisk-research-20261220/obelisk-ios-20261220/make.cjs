const fs=require('fs'),path=require('path'),os=require('os'),{marked}=require('marked'),{JSDOM}=require('jsdom'),katex=require('katex'),{chromium}=require('playwright');
const root='../obelisk-final-20261220/', closure='../frontier-closure-20261220/', b03='../b03a-frontier-20261220/';
const load=f=>fs.readFileSync(f,'utf8'),mat=require('./tmp/Matrix.json'),sel=require('./tmp/Selections.json'),lib=require('./tmp/Library.json');
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;');
const sty=load('mobile.css'),url=require('url').pathToFileURL(path.join(path.dirname(require.resolve('katex')),'katex.min.css')).href
const txt=load(root+'Report.md'),fw=load(root+'framework.md').split('\n')
const chunk=(a,b)=>fw.slice(a-1,b).join('\n')
const nav=(id,l)=>'<a href="#'+id+'">'+l+'</a>'
const top=(caption)=>'<div class="top"><span>'+caption+'</span>'+nav('start','Contents')+'</div>'
const page=(id,title,body,cl='')=>'<section id="'+id+'" class="'+cl+'">'+top(title)+body+'</section>'
const cover=(n,t,sub,items,foot)=>'<section id="start"><div class="hero"><div class="tag">Obelisk &nbsp; / &nbsp; '+n+' &nbsp; • &nbsp; 20 Dec 2026</div><h1>'+t+'</h1><p>'+sub+'</p></div><div class="menu">'+items.map(([id,label],i)=>nav(id,'<em>'+String(i+1).padStart(2,'0')+'</em><b>'+label+'</b>')).join('')+'</div><p class="muted">'+foot+'</p></section>'
let err=[]
function md(s){
 let eq=[]
 function protect(m,t,displayMode=false){
  try{let h=katex.renderToString(t.trim(),{displayMode,output:'html',macros:{'\\F':'\\mathbb{F}','\\HC':'\\mathrm{HC}','\\AND':'\\mathrm{AND}'},throwOnError:true,strict:false});return 'XXFORM'+(eq.push(h)-1)+'ENDXX'}
  catch(e){err.push(t.slice(0,110));return esc(t)}
 }
 s=s.replace(/^<a id=.*$/gm,'').replace(/\$\$([\s\S]*?)\$\$/g,(x,t)=>protect(x,t,true)).replace(/\\\[([\s\S]*?)\\\]/g,(x,t)=>protect(x,t,true)).replace(/\\\((.+?)\\\)/g,(x,t)=>protect(x,t)).replace(/\$([^$\n]+?)\$/g,(x,t)=>protect(x,t))
 return marked.parse(s).replace(/XXFORM(\d+)ENDXX/g,(_,i)=>eq[i])
}
const wave=x=>x==='A'?'Archive':'Wave '+x
const keys=['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']
const scores=r=>'<div class="scores">'+keys.map((x,i)=>'<span>'+['New','Depth','Field','Obelisk','Scoop','Risk','Wait'][i]+'<strong>'+((i===6&&+r[x]>0)?'+':'')+r[x]+'</strong></span>').join('')+'</div>'
const byid=(id)=>mat.find(r=>r.code===id)
const badge=r=>wave(r.wave)+' &nbsp; / &nbsp; '+esc(r.readiness)
function guide(){
let out=cover('01','What survives','The publication decisions, mathematical findings and verification limits in the final portfolio audit.',[
 ['brief','The three lead papers'],['plots','Distance and memory in two figures'],['ranks','All 50 rankings and scorecards'],['front','The exact scope of Problem 6.2'],['survive','Sleepers and failed claims'],['origin','Obelisk from first principles'],['plan','Publication sequence'],['evidence','What was verified']
],'Tap a section or ranked title to jump to it. Numbers at right give page references. Proofs and register are in the companion volumes.')
out+=page('brief','01  /  Decisions','<h1>Release priorities</h1>'+md(chunk(11,15))+'<div class="accent">'+nav('pB03a','B03a · Permutation CNOTs')+'<br>'+nav('pS1','S1 · Resolvability')+'<br>'+nav('p01','01 · Noisy parity')+'<br>'+nav('p11','11 · Reversible memory')+'</div>')
out+=page('plots','Comparisons',require(root+'plots.cjs'))
out+=page('ranks','Portfolio  /  50 programs','<h1>Ranked findings</h1><p>Tap any title for its claim, recommendation and seven score explanations.</p><div class="accent"><p><b>New, Depth, Field and Obelisk</b> measure novelty, difficulty and importance to the field and project. <b>Scoop</b> is the risk before release. <b>Risk</b> is supersession within 3–18 months after release. <b>Wait</b> runs from −5 for publish now to +5 for hold.</p></div>'+mat.map(r=>'<a class="row" href="#p'+r.code+'"><b>'+r.rank+' &nbsp; '+r.code+' · '+esc(r.title)+'</b><small>'+badge(r)+'</small>'+scores(r)+'</a>').join('')+md(chunk(25,25)))
out+=page('front','02  /  Coding frontier','<h1>What Problem 6.2 allows</h1>'+md(chunk(33,40)))
out+=page('survive','03  /  Survivors','<h1>Sleepers and casualties</h1>'+md(chunk(52,66)))
out+=page('origin','Foundations','<h1>From comparison to memory</h1>'+md(chunk(70,92)))
out+=page('plan','04  /  Publication','<h1>Publication sequence</h1>'+md(txt.split('## 4. Master publication and unification roadmap')[1].split('<a id="receipt">')[0]))
out+=page('evidence','Verification','<h1>Evidence and limits</h1>'+md(txt.split('### Verification receipt')[1].split('\n').filter(l=>l.startsWith('- **')&&!l.includes('Reproduction.')).join('\n'))+md(chunk(94,96)))
for(let r of mat){
 const prev=mat[r.rank-2],next=mat[+r.rank]
 let trail='<div class="top">'+(prev?nav('p'+prev.code,'‹ Previous'):'')+nav('ranks','Rankings')+(next?nav('p'+next.code,'Next ›'):'')+'</div>'
 const summary='<h2>'+esc(r.title)+'</h2><p class="tag">'+esc(r.verdict)+' &nbsp; / &nbsp; '+badge(r)+'</p>'+scores(r)+'<div class="accent">'+esc(r.action)+'</div>'
 let content=(r.formulation?'<p>'+esc(r.formulation)+'</p><p>'+esc(r['referee finding'])+'</p>':'')
 if(r.comparisons)content+='<div class="refs">'+md(r.comparisons)+'</div>'
 const reasons=keys.map((x,i)=>'<div class="reason"><b>'+['Novelty','Depth','Field','Obelisk','Scoop','Risk','Wait'][i]+' &nbsp; '+r[x]+'</b><span>'+esc(r[x+' reason'])+'</span></div>').join('')
 out+=page('p'+r.code,'Rank '+r.rank+' &nbsp; / &nbsp; '+r.code,summary+content+(content?'<h3>Why these scores</h3>':'')+reasons+trail,'card')
}
return out
}
function proofs(){
const ch=[
['b03','B03a · Construction and tradeoff',b03+'Report'],
['reduce','Weight-five construction',root+'tripod/Review'],
['edge','Distance four and the counterexample',root+'frontier/Frontier'],
['fund','Future records and exact acquisition',root+'logic/Foundations'],
['memory','The price of a small answer',root+'Memory'],
['more','Restricted selector menus',root+'tripod/GraphReview'],
['graph','Scope of the graph formalization',root+'frontier/Graph'],
['quant','Quantum memory and Majorana graphs',root+'Quantum'],
['qt','Quantum proof and growth classification',root+'logic/QuantumReview'],
['return','First return and composition',root+'Return'],
['phase','Phases, forgetting and the Ising lift',root+'Lifts'],
['s1','S1 · Quantum resolvability',closure+'S1'],
['wyner','01 · Noisy parity',closure+'Parity'],
['s10','S10 and S2 · Quantum review',closure+'Quantum'],
['coding','B03b and B03c · Coding review',closure+'B03bc'],
['archive','Archive and historical Lean findings',closure+'Integrity'],
['receipt','Claim-by-claim verification',root+'Evidence']]
let out=cover('02','Proof companion','The arguments, counterexamples and boundaries behind the main findings.',[['proofmenu','Full chapter list'],...ch.filter((x,i)=>[0,2,4,7,9,11,16].includes(i))],'This volume presents the mathematics in reading form. Formal sources and machine logs remain in the original workspace.')
out+=page('proofmenu','Proof companion','<h1>All chapters</h1><div class="menu">'+ch.map(([id,label],i)=>nav(id,'<em>'+String(i+1).padStart(2,'0')+'</em><b>'+label+'</b>')).join('')+'</div>')
for(const [i,[id,label,file]] of ch.entries()){
let body=load(file+'.md').split('Recheck the no-engine controls')[0].split('**Reproduction.**')[0].split('### Revision record')[0].split('\n## Verification\n')[0]
body=body.replace(/^Run .*$/gm,'').replace(/^The isolated build .*$/gm,'').replace(/^The renewed loose-file search .*$/gm,'').replace(/^.*\/Users\/will\/.*as root.*$/gm,'').replace(/^(?:~~~|[\x60]{3})(?:bash|shell|sh|python|lean)\n[\s\S]*?^(?:~~~|[\x60]{3})$/gm,'')
if(id==='b03')body=body.replace(/^# .+$/m,'# Permutation CNOTs and distance\n\n**Reading order.** This chapter presents the initial theorem. Chapter 2 removes one dependency from a written proof. Chapter 3 extends the ordinary weight-five converse from distance six to distance four.')
 out+=page(id,'Chapter '+(i+1)+' &nbsp; / &nbsp; '+nav('proofmenu','All chapters'),md(body),'proof')
}
return out
}
function registry(){
const sections=[['Selected entries',sel],...[...new Set(lib.map(x=>x.collection))].map(name=>[name,lib.filter(x=>x.collection===name)])]
let out=cover('03','Research register','167 selected entries and 269 expanded library records. The two collections overlap.',sections.map(([name,rs],i)=>['g'+i,name+' · '+rs.length]),'Use Find in the PDF reader to look up a title, keyword or identifier. Each section opens with a list of record ranges.')
for(const [i,[name,rs]] of sections.entries()){
 const groups=Array.from({length:Math.ceil(rs.length/12)},(_,k)=>rs.slice(12*k,12*k+12))
 out+=page('g'+i,'Register  /  '+rs.length+' entries','<h1>'+name+'</h1><p class="muted">Choose a range. Wave 1 covers priority releases, Wave 2 research upgrades and Wave 3 the architectural papers.</p><div class="ranges">'+groups.map((g,k)=>nav('g'+i+'r'+k,g[0].id+' — '+g.at(-1).id)).join('')+'</div>')
 for(const [k,rs2] of groups.entries()){
 out+=page('g'+i+'r'+k,nav('g'+i,name),rs2.map(r=>{
 const detail=i===0?[['Decision',r['current action']],['Scope',r['original caveat']],['Evidence',r['register evidence']]]:[['Claim',r.statement],['Scope',r.scope],['Status',r.status],['Review',r['current action']]]
 return '<div class="rec"><div class="tag">'+esc(r.id)+' &nbsp; / &nbsp; '+wave(r['final bucket'])+(r.shortlist==='True'?' &nbsp; / &nbsp; Shortlist':'')+(r.manuscript==='True'?' &nbsp; / &nbsp; Manuscript':'')+'</div><h3>'+md(r.title).trim().replace(/^<p>|<\/p>$/g,"")+'</h3>'+detail.filter(([k,v])=>v).map(([k,v])=>'<p><strong>'+k+' &nbsp;</strong>'+md(v.replace(/Original \/Users\/\S+\.md\.? ?/gi,'').replace(/\/Users\/\S+/g,'archived source')).replace(/^<p>/,'').replace(/<\/p>\n?$/,'')+'</p>').join('')+'</div>'
 }).join('') )
 }}
return out
}
function prepare(str,name){
 const pages=JSON.parse(load("tmp/"+name+".json"))
 const d=new JSDOM('<body>'+str+'</body>').window.document
 for(let a of d.querySelectorAll('a')){
  const h=a.getAttribute('href')||''
  if(h.startsWith('https://')||h.startsWith('http://')||(h.startsWith('#')&&d.getElementById(h.slice(1))))continue
  if(/\.(lean|md|csv|log|json|py|txt|sh|zip|tex|html)$|^SHA256SUMS$/.test(a.textContent)) a.remove()
  else a.replaceWith(...a.childNodes)
 }
 for(let link of d.querySelectorAll('.menu a,.ranges a,.row')){
    let tag=link.querySelector('small')||link;
    tag.setAttribute('data-pg',pages[link.getAttribute('href').slice(1)]||'–')
 }
 for(let t of d.querySelectorAll('table')){
  const tr=[...t.rows]
  if(!t.querySelector('thead')||tr.length<2)continue
  const hdr=[...tr.shift().cells].map(c=>c.textContent)
  if(hdr.length===2&&tr.every(r=>r.textContent.length<85)) continue
  let dest=d.createElement('div')
  dest.innerHTML=tr.map(r=>'<div class="tile"><h4>'+r.cells[0].innerHTML+'</h4>'+[...r.cells].slice(1).map((c,i)=>'<p><strong>'+esc(hdr[i+1])+' &nbsp;</strong>'+c.innerHTML+'</p>').join('')+'</div>').join('')
  t.replaceWith(dest)
 }
 for(let el of d.querySelectorAll('p,li')){
 if(!el.textContent.replace(/[·\s|]+/g,''))el.remove()
 }
 return d.body.innerHTML.replace(/(\s*·\s*){2,}/g,' · ').replace(/\s*·\s*<\/p>/g,'</p>').replace(/<p>\s*·\s*/g,'<p>').replace(/(href="https?:\/\/[^"]+)"/g,'$1"')
}
const all=[['Obelisk-Audit',guide,'Portfolio audit'],['Obelisk-Proofs',proofs,'Proof companion'],['Obelisk-Register',registry,'Research register']]
async function run(){
 if(process.env.HOME!='/Users/will')throw Error('home changed')
 let profile=fs.mkdtempSync('/tmp/obelisk-reader-')
 let context=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run']})
 try{
 await context.route(/^https?:/,r=>r.abort())
 for(let [name,build,title] of all){
 if(process.argv[2]&&!name.includes(process.argv[2]))continue
 const p=await context.newPage()
 let body=prepare(build(),name)
 let f='tmp/pdfs/'+name+'.html'
 fs.writeFileSync(f,'<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Obelisk | '+title+'</title><link rel="stylesheet" href="'+url+'"><style>'+sty+'</style></head><body>'+body+'</body></html>')
 await p.goto(require('url').pathToFileURL(path.resolve(f)).href)
 await p.emulateMedia({media:'print'})
 let checks=await p.evaluate(async()=>{
 await document.fonts.ready
 for(let c of document.querySelectorAll('.card')){
   if(c.offsetHeight>701)c.classList.add('small')
   if(c.offsetHeight>701&&!c.querySelector('h3'))c.classList.add('tight')
   if(c.offsetHeight>701&&c.querySelector('h3')){
    c.classList.remove('small')
    let h=c.querySelector('h3')
    h.innerText=c.id.slice(1)+' · Score rationale'
    if(h.offsetTop-c.offsetTop<690)c.classList.add('long')
   }
 }
 for(let l of document.querySelectorAll('.rec'))if(l.offsetHeight>705)l.style.breakInside='auto'
 let bad=[]
 for(let x of document.querySelectorAll('.katex-display,pre')){
  if(x.scrollWidth>x.clientWidth+1){
   let ratio=x.clientWidth/x.scrollWidth
   x.style.fontSize=(parseFloat(getComputedStyle(x).fontSize)*ratio*0.96)+'px'
  }
 }
 for(let el of document.querySelectorAll('.katex,.tile,.rec,.menu a,pre,.reason')){
 let rect=el.getBoundingClientRect()
 if(rect.right>405||rect.left< -1||el.scrollWidth>el.clientWidth+5&&el.clientWidth>0)bad.push([el.textContent.slice(0,60),rect.right,el.scrollWidth,el.clientWidth])
 }
 return [document.body.scrollWidth,document.querySelectorAll('a').length,bad.length,bad.slice(0,5)]})
 console.log(name,checks)
 let head='<div style="font:11px Helvetica;color:#496571;letter-spacing:1.3px;width:100%;margin:0 26px;display:flex;justify-content:space-between"><b>OBELISK</b><span>'+title.toUpperCase()+'</span></div>'
 let foot='<div style="font:11px Helvetica;color:#496571;width:100%;margin:0 26px;display:flex;justify-content:space-between"><span>20 DEC 2026 &nbsp; / &nbsp; PRIVATE RESEARCH</span><span><span class="pageNumber"></span> &nbsp; / &nbsp; <span class="totalPages"></span></span></div>'
 await p.pdf({path:'output/pdf/'+name+'.pdf',preferCSSPageSize:true,printBackground:true,displayHeaderFooter:true,headerTemplate:head,footerTemplate:foot,tagged:true,outline:true,margin:{top:'41px',bottom:'44px',left:'26px',right:'26px'}})
 await p.close()
 }
 }finally{await context.close();fs.rmSync(profile,{recursive:true,force:true})}
 console.log('math errors',err.length,err.slice(0,30))
}
run().catch(e=>{console.error(e);process.exitCode=1})
