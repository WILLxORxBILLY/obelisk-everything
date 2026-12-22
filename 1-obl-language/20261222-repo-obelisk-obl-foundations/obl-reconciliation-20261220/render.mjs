import {readFileSync,writeFileSync,existsSync} from 'node:fs';
import {dirname,resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import {marked} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/marked/lib/marked.esm.js';
const read=p=>readFileSync(p,'utf8'),load=p=>JSON.parse(read(p)),old='../obl-settlement-20261220/';
const html=t=>t.replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
const labels=['Decision','Evolving meanings','Language core','Implementation','Contact and selection','Memory and release','Continuing work','Physics and discovery','Release gates'];
const files=[['Decisions.md','decisions','20 decisions'],['Release.md','releaseproof','Handoff theorem'],['Graph.md','graph','Dependency graph'],['Repairs.md','repair','Eight repairs'],['Coverage.md','coverage','Search coverage'],['Checks.md','checks','Verification'],
[old+'contacts/Theorem.md','memory','Memory theorem'],[old+'foundations/phase/README.md','phase','Phase proof'],[old+'bridge/README.md','bridge','Original proof bridge'],[old+'authority/Authority.md','authority','Prior authority record'],['claude/CLAUDE.md','claude','Claude findings'],['cursor/Cursor.md','cursor','Cursor findings'],['grok/Grok.md','grok','Grok findings']];
const refs=new Map(files.map(([f,id])=>[resolve(f),id]));refs.set(resolve('Blueprint.md'),'s1');
let missing=0;
function md(t,p='Blueprint.md'){
 return marked.parse(t).replace(/href="([^"]+)"/g,(m,r)=>{
 if(/^(https?:|codex:|mailto:|#)/.test(r))return m;
 const [a,f]=decodeURIComponent(r.replaceAll('&amp;','&')).split('#'),ln=a.match(/:(\d+)(?:[–-]\d+)?$/)?.[1];
 const path=resolve(dirname(p),a.replace(/:\d+(?:[–-]\d+)?$/,''));
 if(!f&&!ln&&refs.has(path))return 'href="#'+refs.get(path)+'"';
 if(path===resolve('index.html'))return 'href="#'+(f||'s1')+'"';
 if(!existsSync(path)){console.log('missing',path);missing++}
 return 'href="'+pathToFileURL(path).href+(f?'#'+html(f):ln?'#L'+ln:'')+'"';
 }).replaceAll('<table>','<div class="scroll"><table>').replaceAll('</table>','</table></div>');
}
const chapters=read('Blueprint.md').split(/^## \d+  /m).slice(1);
if(chapters.length!==labels.length)throw Error('chapters');
const nav=(id,number,name)=>'<a href="#'+id+'"><small>'+number+'</small>'+name+'</a>';
let links=labels.map((l,i)=>nav('s'+(i+1),String(i+1).padStart(2,'0'),l)).join('');
links+='<h4>Explore</h4>'+nav('release','A','62 handoffs')+nav('auction','B','Choice lab')+nav('lab','C','Contact lab')+nav('bank','D','Proof explorer')+nav('reference','E','Quantum reference')+nav('grounds','F','Decision evidence')+nav('lineage','G','Owner history')+'<h4>Technical notes</h4>';
let main=chapters.map((c,i)=>'<section id="s'+(i+1)+'"><div class="label">Third review · '+labels[i]+'</div>'+md('## '+c)+'</section>').join('');
let extra='';
for(const [p,id,n] of files){
 links+=nav(id,'↳',n);
 extra+='<section id="'+id+'"><div class="label">'+(p.startsWith('../')?'Prior edition · ':'Technical note · ')+n+'</div>'+md(read(p),p)+'</section>';
}
const reg=load('../house-29203/network/meaning/registry.json'),ls=load(old+'bridge/links.json'),byPath=new Map(ls.programs.map((p,i)=>[p.path,i]));
const residuals=read('Residuals.tsv').trim().split('\n').slice(1).map(x=>x.split('\t'));
if(residuals.some(x=>x.length!==24))throw Error('tsv');
const work=Object.fromEntries(residuals.map(x=>[x[0],[x[20]+' · '+x[21],x[22]]]));
const xs=load('proof/cards.json'), ps=load('proof/privacy.json').studies,roster=load('../Pass62/lineage.json').records;
const data={
 events:load('live/history.json').events,
 deck:load('grounds.json').map(x=>({...x,grounds:x.grounds.map(g=>({...g,file:g.file?pathToFileURL(resolve(g.file)).href:''}))})),
 storage:load('proof/storage.json').map((s,i)=>{
  const program=read('proof/stores/'+s.file),get=n=>JSON.parse(program.match(new RegExp('read '+n+' = (.*)'))[1]);
  return {...s,program,name:roster[i].name,claims:xs[i].judgments,privacy:ps[i],observations:ps[i].demands.map((a,j)=>[get('view'+j),get('ans'+j)])}
 }),
 programs:ls.programs.map(p=>[p.path,p.digest,p.module,p.judgments.map(j=>[j.line,j.source,j.goal,j.leanLine,j.witness])]),
 cases:reg.cases.map((c,i)=>[c.lane,c.claim,c.interpretation,c.status,c.uid,c.start,c.end,c.path?byPath.get(c.path):null,work[i]]),
 tasks:load(old+'inquiry/tasks.json'),policies:load(old+'inquiry/policies.json').map(x=>x.tree),
 scores:load(old+'inquiry/receiver.json').rows,depth:load(old+'inquiry/depth.json').tasks.map(x=>x.depth||null),
 matrix:load(old+'inquiry/full.json').map(x=>x.depth||null)
};
const css=read(old+'reader.css')+`
header h1{font-size:clamp(42px,5.3vw,80px);max-width:770px;margin:24px 0}
.numbers{display:grid;grid-template-columns:repeat(auto-fit,minmax(95px,1fr));gap:8px}
.numbers div{background:#eef3eb;padding:12px;border-radius:4px}
.numbers b{display:block;font:34px Georgia;color:#085944}.numbers small{font-size:13px}
#pairs td:nth-child(4){background:#faf0d9}#pairs td:nth-child(5){background:#e7f4ec}
#pairs table{min-width:0} #pairs td,#pairs th{padding:9px}
details{margin-top:20px}summary{cursor:pointer;color:#09685d}details select{width:100%;margin-top:15px}
#study,#demand{width:100%}.panel .row label{min-width:0}
@media(max-width:600px){#pairs td,#pairs th{padding:5px;font-size:12px}#release .panel{padding:13px}.row label{width:100%}#release .row label{flex:1 0 100%!important}}
`;
const lab=read(old+'labs.html').replace('authority/residuals.tsv','Residuals.tsv').replace('Inspection A','Inspection C').replace('Inspection B','Inspection D').replace('Inspection C · quantum','Inspection E · quantum');
const scripts=read(old+'labs.js').replace('href="bridge/','href="'+old+'bridge/').replace("href='inquiry/","href='"+old+"inquiry/")+'\n'+read('explorer.js');
const out='<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Obelisk · The continuing expression</title><style>'+css+'</style><body><nav><div class="brand">OBELISK <em>.obl</em></div><h4>Blueprint &nbsp; / &nbsp; 20 DEC 2026</h4>'+links+'</nav><main><header><div class="label">Private design review &nbsp; / &nbsp; third pass</div><h1>The continuing expression</h1><p>What an agent can compute, what it must remember and what another agent may learn.</p><div class="buttons"><a href="#decisions">20 decisions</a><a href="#grounds">Decision evidence</a><a href="#release">Explore 62 studies</a><a href="#auction">Test a choice</a><a href="#lineage">Trace the relay</a><a href="#bank">Trace a proof</a><a href="#coverage">Coverage</a><a href="Blueprint.md">Markdown ↗</a></div></header>'+main+read('explorer.html')+lab+extra+'<footer>OBELISK / PRIVATE RESEARCH &nbsp; · &nbsp; <a href="#s1">Back to start</a></footer></main><script>const data='+JSON.stringify(data).replaceAll('<','\\u003c')+';\n'+scripts+'</script></body></html>';
writeFileSync('index.html',out);
console.log('bytes',Buffer.byteLength(out),'missing',missing,'chapters',chapters.length);
