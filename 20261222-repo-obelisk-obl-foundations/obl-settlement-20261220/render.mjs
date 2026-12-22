import {readFileSync,writeFileSync,existsSync} from 'node:fs';
import {dirname,resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import {marked} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/marked/lib/marked.esm.js';
const read=p=>readFileSync(p,'utf8'),load=p=>JSON.parse(read(p));
const html=t=>t.replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
const labels=['Settlement','Origin and identity','Logic and machines','Rust and Lean','Interaction and selection','Minimal memory','Learning by contact','Phase and geometry','The research graph','20 decisions','Six remaining choices','Coverage'];
const files=[
 ['contacts/Theorem.md','theorem','Memory theorem'],['foundations/EndpointSpan.md','proof','Endpoint proof'],['foundations/AdjacentQuotient.md','quotient','Exact quotient'],['inquiry/tree.md','tree','Second derivation'],
 ['bridge/README.md','bridge','Proof correspondence'],['runtime/README.md','runtime','Live exchange'],['foundations/phase/README.md','phase','Phase witness'],['inquiry/receiver-notes.md','scores','Trial results'],
 ['foundations/FOUNDATIONS.md','origin','Selection proofs'],['authority/Authority.md','auth','Original turns'],['authority/Residuals.md','remaining','Translation gaps'],['authority/Coverage.md','scope','Source survey'],['Checks.md','checks','Reproduction']
];
const refs=new Map(files.map(([f,id])=>[resolve(f),id]));
refs.set(resolve('Settlement.md'),'s1');
let count=0;
function md(t,p='Settlement.md'){
 return marked.parse(t).replace(/href="([^"]+)"/g,(m,r)=>{
 if(/^(https?:|codex:|mailto:|#)/.test(r))return m;
 const [a,f]=decodeURIComponent(r.replaceAll('&amp;','&')).split('#'),ln=a.match(/:(\d+)(?:[–-]\d+)?$/)?.[1];
 const path=resolve(dirname(p),a.replace(/:\d+(?:[–-]\d+)?$/,''));
 if(!f&&!ln&&refs.has(path))return 'href="#'+refs.get(path)+'"';
 if(path===resolve('index.html'))return 'href="#'+(f||'lab')+'"';
 if(!existsSync(path)){console.log('missing',path);count++}
 return 'href="'+pathToFileURL(path).href+(f?'#'+html(f):ln?'#L'+ln:'')+'"';
 }).replaceAll('<table>','<div class="scroll"><table>').replaceAll('</table>','</table></div>');
}
const chapters=read('Settlement.md').split(/^## \d+  /m).slice(1);
if(chapters.length!==labels.length)throw Error('chapters');
const nav=(id,number,name)=>'<a href="#'+id+'"><small>'+number+'</small>'+name+'</a>';
let links=labels.map((l,i)=>nav('s'+(i+1),String(i+1).padStart(2,'0'),l)).join('');
links+='<h4>Inspection</h4>'+nav('lab','A','Contact lab')+nav('bank','B','Proof explorer')+nav('reference','C','Quantum reference')+'<h4>Technical notes</h4>';
let main=chapters.map((c,i)=>'<section id="s'+(i+1)+'"><div class="label">Edition 01 · '+labels[i]+'</div>'+md('## '+c)+'</section>').join('');
let extra='';
for(const [p,id,n] of files){
 links+=nav(id,'↳',n);
 extra+='<section id="'+id+'"><div class="label">Technical note · '+n+'</div>'+md(read(p),p)+'</section>';
}
const reg=load('../house-29203/network/meaning/registry.json'),ls=load('bridge/links.json'),byPath=new Map(ls.programs.map((p,i)=>[p.path,i]));
const residuals=read('authority/residuals.tsv').trim().split('\n').slice(1).map(x=>x.split('\t'));
const work=Object.fromEntries(residuals.map(x=>[x[0],[x[16],x[17]]]));
const data={
 programs:ls.programs.map(p=>[p.path,p.digest,p.module,p.judgments.map(j=>[j.line,j.source,j.goal,j.leanLine,j.witness])]),
 cases:reg.cases.map((c,i)=>[c.lane,c.claim,c.interpretation,c.status,c.uid,c.start,c.end,c.path?byPath.get(c.path):null,work[i]]),
 tasks:load('inquiry/tasks.json'),policies:load('inquiry/policies.json').map(x=>x.tree),
 scores:load('inquiry/receiver.json').rows,depth:load('inquiry/depth.json').tasks.map(x=>x.depth||null),
 matrix:load('inquiry/full.json').map(x=>x.depth||null)
};
const out='<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Obelisk · The .obl settlement</title><style>'+read('reader.css')+'</style><body><nav><div class="brand">OBELISK <em>.obl</em></div><h4>Settlement &nbsp; / &nbsp; 20 DEC 2026</h4>'+links+'</nav><main><header><div class="label">Design review &nbsp; / &nbsp; second pass &nbsp; · &nbsp; private</div><h1>The .obl settlement</h1><p>What an expression is, what it can compute, and what must survive the next encounter.</p><div class="buttons"><a href="#s10">20 decisions</a><a href="#theorem">Memory theorem</a><a href="#lab">Try a policy</a><a href="#bank">Trace a proof</a><a href="Settlement.md">Markdown ↗</a></div></header>'+main+read('labs.html')+extra+'<footer>OBELISK / PRIVATE RESEARCH &nbsp; · &nbsp; <a href="#s1">Back to start</a></footer></main><script>const data='+JSON.stringify(data).replaceAll('<','\\u003c')+';\n'+read('labs.js')+'</script></body></html>';
writeFileSync('index.html',out);
console.log('bytes',Buffer.byteLength(out),'missing',count,'chapters',chapters.length);

