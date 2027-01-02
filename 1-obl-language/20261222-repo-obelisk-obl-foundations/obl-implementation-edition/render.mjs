import {readFileSync as read,writeFileSync as write,existsSync} from 'node:fs'
import {marked} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/marked/lib/marked.esm.js'
const str=p=>read(p,'utf8'),load=n=>JSON.parse(str(n+'.json')),escape=t=>String(t).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
let data=Object.fromEntries(['decisions','readings','taps','successors','snapshot'].map(n=>[n,load(n)]))
let links={'index.html':'top','Decisions.md':'decisions','Implementation.md':'audit','Coverage.md':'coverage','Blueprint.md':'top'}
let missing=new Set(),n=0
function md(t){
return marked.parse(t).replace(/href="([^"]+)"/g,(m,p)=>{
 if(links[p])return 'href="#'+links[p]+'"'
 if(/^(https?:|codex:|#)/.test(p))return m
 p=p.replace(/:(\d+)$/,'#L$1')
 let dst=decodeURI(p.split('#')[0].replaceAll('&amp;','&'))
 if(!existsSync(dst)&&!['SHA256SUMS'].includes(dst))missing.add(dst)
 n++;return 'href="'+p+'"'})
}
let [first,...chapters]=str('Blueprint.md').split(/^## /m)
let nav=chapters.map((s,i)=>['s'+(i+1),s.split('\n')[0].slice(4),String(i+1).padStart(2,'0')])
let appendices=[['decisions','Decisions and tests','A'],['audit','Implementation audit','B'],['coverage','Evidence and limits','C'],['reviews','99 historical reviews','D']]
let items=[...nav,...appendices]
const jump=items.map(([id,name,num])=>' <a href="#'+id+'"><b>'+num+'</b><span>'+escape(name)+'</span></a>').join('')
const esc=escape
const app=`<section class="interactive" id="sim">
<div class="flag">01 &nbsp; / &nbsp; HANDOFF SIMULATOR</div><h2>What must the next owner be able to do?</h2><p>Two public requests. Exact resumption after device loss. The private budget is a worst-case guarantee across eight possible preparations. Change the promise before revealing a row.</p>
<div class="controls"><label>Ready after the public step<select id="promise"><option value="either">Either contact</option><option value="left">Left required</option><option value="right">Right required</option><option value="both">Both required</option></select></label>
<label>Private request limit<select id="limit"><option>6</option><option selected>7</option><option>8</option></select></label></div>
<div class="pair" id="choices"></div><p role="status" id="verdict"></p>
<details open><summary>Inspect private test rows</summary>
<p>For review only. Selecting a row never changes the policy. The live decoder sees three bits under a pinned edition and a new request.</p>
<div class="controls"><label>Inspect a schedule<select id="which"><option value="tap">21 · raw replies 5 and 7</option><option value="21">21 · menu labels</option><option value="12">12 · menu labels</option></select></label>
<label>Preparation<select id="world">`+data.taps.map((x,i)=>'<option value="'+i+'">'+x.world+'</option>').join('')+`</select></label>
<label>New request<select id="ask"><option>0</option><option>1</option><option>2</option><option>3</option></select></label></div>
<div id="walk"></div></details>
<p><a href="#s10">Read the acquisition proof</a> · <a href="#s9">Storage versus disclosure</a></p></section>
<section id="decision" class="interactive"><div class="flag">02 &nbsp; / &nbsp; DECISION INSPECTOR</div><h2>What will make it pass?</h2><label>Choose a decision<select id="rule">`+data.decisions.map(r=>'<option '+(r.id=='04'?'selected':'')+' value="'+r.id+'">'+esc(r.id+' · '+r.topic)+'</option>').join('')+`</select></label><div id="ruling"></div><a href="#decisions">All decisions, adoption questions and tests</a></section>
<section id="graph" class="interactive"><div class="flag">03 &nbsp; / &nbsp; RESEARCH GRAPH</div><h2>From a source span to a proof</h2><p>Explore 407 historical interpretations, their programs and 3,936 command bindings. Shared programs can support several readings. Each link to the broader prose needs its own review.</p>
<div class="controls"><label>Filter by status<select id="scope"><option value="">All 407 readings</option><option value="review">91 pending reviews</option><option value="scoped advance">8 scoped advances</option><option value="outside backlog">308 outside backlog</option></select></label>
<label>Find ID, wording or program<input id="find" type="search" placeholder="Try c34 or Derivation"></label></div>
<label id="showcount" for="case"></label><select id="case" aria-label="Interpretation"></select><div id="chain"></div>
<p><a href="#s13">How to trace a change</a> · <a href="queries.sql">SQLite queries</a> · <a href="evidence.sqlite">Private database</a></p></section>`
const home=`<header id="top"><div class="flag">OBELISK &nbsp; / &nbsp; 20 DECEMBER 2026</div><h1>The <em>.obl</em> implementation blueprint</h1><p class="lead">What an expression can know, what it may reveal and what must survive its next action.</p><div class="tags"><span>Private pilot</span><span>16 chapters</span><span>20 decisions</span></div>
<div class="actions"><a href="#s1">Read the blueprint ↓</a><a href="#sim">Test a handoff</a><a href="#graph">Explore evidence</a></div></header>`
let docs=chapters.map((s,i)=>'<article id="s'+(i+1)+'"><a class="back" href="#contents">CONTENTS ↑</a>'+md('## '+s)+'</article>').join('')
for(let [id,name,num] of appendices.slice(0,3)){
 let file={decisions:'Decisions',audit:'Implementation',coverage:'Coverage'}[id]
 docs+='<article id="'+id+'"><a class="back" href="#contents">CONTENTS ↑</a><div class="flag">APPENDIX '+num+'</div>'+md(str(file+'.md').replace(/^# /,'## '))+'</article>'
}
let reviews=data.readings.record.filter(r=>r.scope!='outside backlog')
docs+='<article id="reviews"><a class="back" href="#contents">CONTENTS ↑</a><div class="flag">APPENDIX D</div><h2>99 historical reviews</h2><p>The numbers are zero-based registry IDs. Each entry carries the technical reading, its demonstrated extent and the remaining obligation. The interactive reader includes the original wording, source locator and program bindings.</p>'+reviews.map(r=>'<div class="review"><h3>'+esc(r.id+' · '+r.lane+' · '+r.scope)+'</h3><p>'+esc(r.meaning)+'</p><p><b>Evidence. </b>'+esc(r.work.new_evidence)+'</p><p><b>Remaining. </b>'+esc(r.remaining)+'</p></div>').join('')+'</article>'
let content=home+'<div class="intro">'+md(first.slice(first.indexOf('**Start')))+`</div><nav id="contents"><h2>Contents</h2>`+jump+`</nav>`+app+docs
let page=`<!doctype html><html lang="en"><meta charset="utf-8"><title>Obelisk · The .obl implementation blueprint</title><meta name="viewport" content="width=device-width, initial-scale=1"><style>`+str('design.css')+`</style><body>
<div class="bar"><a href="#top" class="brand">◈ &nbsp; OBL</a><a href="#contents">Contents</a><a href="#sim">Handoff</a><a href="#decision">Decisions</a><a href="#graph">Graph</a></div>
<div id="layout"><aside>`+jump+`</aside><main>`+content+`</main></div><script>const DATA=`+JSON.stringify(data).replaceAll('<','\\u003c')+';\n'+str('view.js')+'</script></body></html>'
write('index.html',page)
console.log(chapters.length,'chapters',reviews.length,'review entries',n,'local reference occurrences',missing.size,'missing',Array.from(missing).slice(0,25))

