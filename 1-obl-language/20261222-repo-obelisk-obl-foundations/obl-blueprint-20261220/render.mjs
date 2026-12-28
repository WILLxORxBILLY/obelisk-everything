import {readFileSync,writeFileSync,existsSync} from 'node:fs';
import {dirname,resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import {marked} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/marked/lib/marked.esm.js';
const read=f=>readFileSync(f,'utf8');
const reg=JSON.parse(read('../house-29203/network/meaning/registry.json'));
const hermes=JSON.parse(read(JSON.parse(read('crosscut.json'))['Hermes source']));
const data=reg.cases.map((x,i)=>({id:i,claim:x.claim,description:x.interpretation,lane:x.lane,path:x.path,
 status:x.status,ref:x.uid+' · ['+x.start+', '+x.end+')',digest:x.digest,
 thread:x.thread,program:x.path?reg.programs[x.path]:null,
 overlap:!!(x.path && hermes[reg.programs[x.path].sha256]?.[2]===reg.programs[x.path].receipt)}))
const docs={'Blueprint.md':'main','Coverage.md':'coverage','implementation/Source-Audit.md':'impl','outside/FINDINGS.md':'outside','outside/COVERAGE.md':'stores','pinned/EVIDENCE.md':'pinned'};
const tags=['Decision','Development arc','Minimal semantics','Completeness','Toolchain & 32 words','Living expressions','Determinism','Research ontology','Evidence audit','Research bridges','Proof & trust','Open decisions','Acceptance','Scope'];
const esc=t=>t.replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
const main=read('Blueprint.md').split(/^## \d+  /m);
if(main.length!==15)throw Error('headings');
writeFileSync('Decisions.md','# .obl · '+main[12].split('\n')[0]+'\n\n[Read the full blueprint](Blueprint.md) · [Open the evidence explorer](index.html#explore) · 20 December 2026\n'+main[12].slice(main[12].indexOf('\n')));
function md(body,file='Blueprint.md'){
 return marked.parse(body,{gfm:true}).replace(/href="([^"]+)"/g,(m,ref)=>{
  if(/^(https?:|codex:|#|mailto:)/.test(ref))return m;
  const [orig,frag]=decodeURIComponent(ref.replaceAll('&amp;','&')).split('#');
  const path=orig.replace(/:\d+$/,'');
  if(path==='index.html'&&frag)return 'href="#'+frag+'"';
  if(docs[path])return 'href="#'+docs[path]+'"';
  const dest=resolve(dirname(file),path);
  if(!existsSync(dest))throw Error('broken: '+dest);
  const line=orig.match(/:(\d+)$/)?.[1];
  const locator=frag||(line?'L'+line:'');
  return 'href="'+pathToFileURL(dest).href+(locator?'#'+esc(locator):'')+'"'+(locator?' title="'+esc(locator)+'"':'');
 }).replaceAll('<table>','<div class="scroll"><table>').replaceAll('</table>','</table></div>');
}
function link(id,label,prefix=''){return '<a href="#'+id+'"><b>'+prefix+'</b>'+label+'</a>'}
let nav=tags.map((t,i)=>link('s'+(i+1),t,String(i+1).padStart(2,'0'))).join('');
const app=[['implementation/Source-Audit.md','Implementation'],['pinned/EVIDENCE.md','Codex evidence'],['outside/FINDINGS.md','External history'],['outside/COVERAGE.md','Store coverage'],['Coverage.md','Survey methods']];
let append='';
for(const [p,name] of app){
 nav+=link(docs[p],name,'↳');
 append+='<section class="append" id="'+docs[p]+'"><div class="eyebrow">Evidence appendix / '+name+'</div>'+md(read(p),p)+'</section>';
}
const explorer=read('explorer.html')+read('incidence.html');
const art=main.slice(1).map((s,i)=>{
 let [name,...rest]=s.split('\n');
 return '<section id="s'+(i+1)+'"><div class="eyebrow">Obelisk / '+String(i+1).padStart(2,'0')+'</div><h2>'+esc(name)+'</h2>'+md(rest.join('\n'))+'</section>'+(i===8?explorer:i===6?read('meet.html'):'')
}).join('');
const html='<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obelisk • .obl language blueprint</title><style>'+read('reader.css')+'</style><body><aside><a href="#main" class="brand">OBELISK <span>.obl</span></a><div class="stamp">20 DEC 2026  /  LOCAL EDITION</div><nav>'+link('encounter','Decision simulator','↗')+link('explore','Translation explorer','⌕')+link('proofs','Proof connections','↗')+nav+'</nav></aside><main id="main"><header><div class="eyebrow">Language architecture / decision report</div><h1>The <em>.obl</em> language</h1><div class="deck">From the first formulation to a proof another expression can use.</div><div class="quick"><a href="#s12">20 decisions</a><a href="#encounter">Test a decision</a><a href="#explore">407 translations</a><a href="#proofs">684 proof links</a><a href="#impl">32 words</a><a href="Blueprint.md">Markdown</a></div><p class="by">Proposed baseline for ratification &nbsp; / &nbsp; 20 December 2026</p></header>'+art+append+'<footer>End of the local edition &nbsp; · &nbsp; <a href="#main">Back to the beginning</a></footer></main><script type="text/plain" id="trialData">'+read('encounters.txt')+'</script><script type="application/json" id="entries">'+JSON.stringify(data).replaceAll('<','\\u003c')+'</script><script type="application/json" id="units">'+read('proof-links.json').replaceAll('<','\\u003c')+'</script><script>'+read('reader.js')+'\n' +read('incidence.js')+'\n'+read('meet.js')+'</script></body></html>';
writeFileSync('index.html',html);
console.log('rendered',html.length,'characters',data.length,'entries');
