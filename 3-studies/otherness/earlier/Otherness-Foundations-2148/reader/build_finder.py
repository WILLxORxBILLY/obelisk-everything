"""Build a standalone source index. Run in reader/, or pass EDITION [OUTPUT]."""
import csv, json, sys
from datetime import datetime
from pathlib import Path
from zoneinfo import ZoneInfo

root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
out = Path(sys.argv[2]) if len(sys.argv) > 2 else root / 'Index.html'
chicago = ZoneInfo('America/Chicago')

def local(t):
    return datetime.fromisoformat(t.replace('Z','+00:00')).astimezone(chicago).strftime('%Y-%m-%d %H:%M:%S') if t else ''

def rows(file):
    with (root / file).open(encoding='utf-8-sig', newline='') as f:
        yield from csv.DictReader(f, delimiter='\t')

def key(r):
    return r['thread'], r['line'], r['utc'], r['sha256']

# Each message points at its particular file segment, including split rollouts.
segments, by_id, messages, lean = [], {}, [], []
for s in rows('history/segments.tsv'):
    k = (s['thread'], s['first'])
    assert k not in by_id
    by_id[k] = len(segments)
    segments.append([s['thread'], s['group'], s['lane'], local(s['first']), local(s['last']),
                     int(s['events']), s['header']=='1', s['archived']=='1', []])
finals = {key(r): 1 + int(r['prior_hash']) for r in rows('sessions/finals.tsv')}
locators, formulas = {}, []
for m in rows('history/public.tsv'):
    i = by_id[m['thread'], m['segment_first']]
    segments[i][-1].append(len(messages))
    locators[i,m['line'],m['utc'],m['role'],m['sha256']] = len(messages)
    messages.append([i, int(m['line']), local(m['utc']), m['role'], m['tags'], finals.get(key(m),0)])
assert sum(bool(m[-1]) for m in messages) == len(finals), 'Window final join failed'
for r in rows('formulas/formulas.tsv'):
    i = by_id[r['thread'], r['segment_first']]
    assert segments[i][1] == r['group']
    j = locators[i,r['line'],r['utc'],r['role'],r['message_sha256']]
    formulas.append([j,int(r['local_line']),int(r['start']),int(r['end']),r['notation'],int(r['atom']),r['expression']])
formulas.sort(key=lambda f: messages[f[0]][2], reverse=True)
for d in rows('declarations.tsv'):
    g, f = d['group'], d['file']
    assert (root/'input'/g/f).is_file(), (g,f)
    flags = ' '.join(w for w in ('private','internal','unsafe') if d[w]=='true')
    lean.append([d['name'],g,f,d['kind'],flags,d['closure']])

page = r'''<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Otherness · Source index</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#e9eee9;color:#112e38;font:16px/1.5 system-ui,sans-serif}
main,nav{max-width:990px;margin:auto}nav,.bar,.line{display:flex;flex-wrap:wrap;align-items:center;gap:.65em;justify-content:space-between}
nav{padding:15px 4%;font-size:.9rem}main{background:#fffef9;padding:4% 6% 5%;box-shadow:0 4px 10px #0b263307}
a{color:#05645f;text-underline-offset:.2em;overflow-wrap:anywhere}h1{font:normal clamp(2.6rem,6vw,4rem)/1.08 Georgia,serif;letter-spacing:-.04em;margin:.32em 0}
p{margin:.55rem 0}.mast{letter-spacing:.14em;color:#a63d23;text-transform:uppercase;font-size:.79rem;font-weight:680}
small,footer,#hint,summary{font-size:.84rem;color:#52666e}.bar{justify-content:flex-start;margin-top:1.25em}
button,input,select{min-height:38px;padding:7px 10px;border:1px solid #9bb5ae;border-radius:5px;font:inherit;font-size:.88rem;color:#112e38;background:white;max-width:100%;min-width:0}
button,select,summary{cursor:pointer}button:hover,button[aria-pressed=true]{background:#0e2b38;color:white}button:disabled{opacity:.45;cursor:default}
form{margin:.75rem 0;padding:1rem;display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:.7rem;background:#e8f1eb;border-radius:6px;align-items:end}
label{display:grid;gap:4px;min-width:0;color:#175952;font-size:.8rem;font-weight:600}input,select{width:100%;font-weight:400}
#search,#expressionBox{grid-column:1/-1}article code{display:block;padding:.65rem .8rem;margin:.35rem 0;background:#e8f1eb;white-space:pre-wrap;overflow-wrap:anywhere;color:#143542}article,footer{border-top:1px solid #cbd7d2;margin-top:.7rem;padding-top:.7rem;overflow-wrap:anywhere}
article p{margin:0}code{font:.88rem ui-monospace,Menlo,monospace}.ref{color:#a63d23;font-weight:600}#count{font-variant-numeric:tabular-nums;color:#05645f}#items{margin:1rem 0}
@media(max-width:530px){body{font-size:.94rem}form{grid-template-columns:1fr 1fr;padding:.7rem}.bar{gap:.3rem}button{padding:7px}main{padding:6% 4%}}
</style></head><body>
<nav><b>OBELISK &nbsp; / &nbsp; VI</b><a href="Read.html">Read the book</a></nav>
<main><div class="mast">Otherness &nbsp; / &nbsp; Research record</div>
<h1>Source index</h1><p id="summary"></p>
<div class="bar" id="tabs"><button>Threads</button><button>Messages</button><button>Lean</button><button>Formulas</button></div>
<form id="filters"></form>
<p id="hint"></p><div class="line"><strong id="count" role="status"></strong><button id="reset">Clear filters</button></div>
<section id="items" aria-label="Results"></section>
<div class="line"><button id="prev">Previous</button><span id="where"></span><button id="next">Next</button></div>
<footer>Sources &nbsp; <a href="history/segments.tsv">Segments</a> · <a href="history/public.tsv">Message metadata</a> · <a href="sessions/finals.tsv">Window finals</a> · <a href="declarations.tsv">Declarations</a> · <a href="formulas/formulas.tsv">Formulas</a> · <a href="formulas/Coverage.md">Extraction notes</a>
<p>Dates use Chicago time. Thread links open Codex with your existing access. Lines refer to the original segment. Tags are search aids. Flagged references include matching messages from outside these workspace groups. This index contains metadata and selected mathematical expressions. It omits message bodies.</p></footer>
<noscript>Turn on JavaScript to filter these local records, or use the source files above.</noscript>
</main>
<script>
'use strict';
const [S,M,L,F]=__DATA__, $=id=>document.getElementById(id), fmt=n=>n.toLocaleString('en-US');
const tabs=[...$('tabs').children], form=$('filters'), size=30;
const uniq=xs=>[...new Set(xs.filter(Boolean))].sort(), human=s=>s.replaceAll('_',' ');
const label=s=>s==='reference'?'Flagged reference':human(s);
const days=uniq(M.map(m=>m[2].slice(0,10))), tags=uniq(M.flatMap(m=>m[4].split(',')));
let mode=0,page=0,results=[],segment=null;
$('summary').textContent=fmt(uniq(S.map(s=>s[0])).length)+' thread IDs · '+fmt(S.length)+' segments · '+fmt(M.length)+' message records · '+fmt(L.filter(d=>d[3]==='theorem').length)+' Lean theorems · '+fmt(F.length)+' formula occurrences';
function add(parent,tag,text,attr={}){
 const e=document.createElement(tag);Object.assign(e,{textContent:text},attr);parent.append(e);return e
}
function control(id,title,opts,initial=''){
 const box=add(form,'label',title);box.id=id+'Box';
 if(!opts)return add(box,'input','',{id,type:'search',placeholder:initial,autocomplete:'off'});
 const select=add(box,'select','',{id});select.add(new Option('All',''));
 for(const item of opts)select.add(new Option(label(item),item));select.value=initial;return select
}
function choose(i){
 mode=i;segment=null;tabs.forEach((b,j)=>b.setAttribute('aria-pressed',i===j));form.replaceChildren();
 if(i===3)control('expression','Expression',null,'Paste a formula or part of it, e.g. \\sqrt');
 control('query',i===2?'Lean name, group or file':'Thread ID',null,i===2?'e.g. signBlind':'e.g. 01a267c5').parentNode.id='search';
 if(i===2){
  control('group','Study',uniq(L.map(d=>d[1])));
  control('kind','Kind',uniq(L.map(d=>d[3])),'theorem');
  control('flag','Visibility or flag',['public','internal','private','unsafe']);
  $('hint').textContent='Theorems are selected first. Choose All under Kind for every declaration. Links open the local source file. Generated names may have no literal match in that file.';
 }else{
  control('group','Workspace',i===3?['v2','v3','v5','v6']:['v2','v3','v5','v6','reference']);
  control('lane','Lane',['main','delegated']);
  control('line','Segment line',null,'L243 or 200-300');
  control('day','Message date',[...days].reverse());
  control('tag','Message tag',tags);
  control('role','Role',uniq(M.map(m=>m[3])));
  control('window','Final answers',['in_window','prior_hash','new_hash']);
  if(i===3){
   control('atom','Expression type',['compound','simple_atom']);
   control('notation','Notation',uniq(F.map(f=>f[4])));
   control('match','Match',['exact'], '');
   $('match').options[0].text='Contains';
  }
  $('hint').textContent=i===3?'Search plain text, including TeX. Case matters. Spaces and minus variants are ignored. Each occurrence links to its thread. The list includes repeats and corrections. Inclusion confers no proof status.':(i===0?'One row per segment, including files without messages. Combined filters must match a single message. ':'')+'The window covers 12 December from 21:00 to 21:48 Chicago time. Prior hash marks a digest in an earlier v6 slice.';
 }
 filter()
}
function filter(){
 const val=id=>$(id).value.trim(),g=val('group'),q=val('query').toLowerCase().split(/\s+/);
 if(mode===2){
  const k=val('kind'),f=val('flag');
  results=L.filter(([n,a,b,t,z])=>(!g||a===g)&&(!k||k===t)&&(!f||(f==='public'?!/internal|private/.test(z):z.includes(f)))&&q.every(w=>(n+' '+a+' '+b).toLowerCase().includes(w)));
  results.sort((a,b)=>a[0].localeCompare(b[0]))
 }else{
  const lane=val('lane'),day=val('day'),line=val('line'),tag=val('tag'),role=val('role'),w=val('window');
  const bounds=line.match(/^L?(\d+)(?:\s*[-–]\s*L?(\d+))?$/i);
  const ok=s=>(!lane||s[2]===lane)&&(!g||s[1]===g)&&q.every(t=>s[0].includes(t));
  const test=([i,l,t,r,tags,f])=>(!line||(bounds&&l>=+bounds[1]&&l<=+(bounds[2]||bounds[1])))&&(!day||t.startsWith(day))&&(!role||role===r)&&(!tag||tags.split(',').includes(tag))&&(!w||(w==='in_window'?f:f===(w==='prior_hash'?2:1)));
  if(mode===3){
   const normalize=s=>s.replace(/\s/g,'').replaceAll('−','-');
   const pattern=normalize(val('expression')),atom=val('atom'),notation=val('notation'),exact=val('match');
   results=F.filter(([j,,,,type,simple,text])=>{
    const m=M[j];
    if(!ok(S[m[0]])||!test(m)||(notation&&type!==notation)||(atom&&simple!==+(atom==='simple_atom')))return false;
    return !pattern||(exact?normalize(text)===pattern:normalize(text).includes(pattern))
   })
  }else if(mode===1)results=M.filter(m=>(segment===null||m[0]===segment)&&ok(S[m[0]])&&test(m)).sort((a,b)=>b[2].localeCompare(a[2]));
  else results=S.filter(s=>ok(s)&&(!(line||day||tag||role||w)||s[8].some(i=>test(M[i])))).sort((a,b)=>b[4].localeCompare(a[4]));
 }
 page=0;render()
}
function render(){
 const n=results.length,start=page*size,box=$('items');box.replaceChildren();
 $('count').textContent=fmt(n)+' '+['segments','messages','declarations','formula occurrences'][mode];
 $('where').textContent=n?fmt(start+1)+'–'+fmt(Math.min(n,start+size))+' of '+fmt(n):'No matches';
 $('prev').disabled=!page;$('next').disabled=start+size>=n;
 for(const row of results.slice(start,start+size)){
  const a=add(box,'article',''),p=add(a,'p','');
  if(mode===2){
   const [name,g,file,kind,flags,deps]=row;
   add(p,'a',name,{href:'input/'+[g,...file.split('/')].map(encodeURIComponent).join('/')});
   add(a,'small',[g,file,kind,flags].filter(Boolean).join(' · '));
   if(deps)add(add(a,'p',''),'small','Axioms · '+deps);
   continue
  }
  const m=mode===3?M[row[0]]:row;
  const [id,g,lane,first,last,events,header,archived,lines]=mode?S[m[0]]:m;
  add(p,'span',label(g)+' · ',{className:g==='reference'?'ref':''});
  if(header)add(p,'a',id,{href:'codex://threads/'+id});
  else add(p,'a',id+' · export ID',{href:'history/Lineage.md'});
  if(!mode){
   add(a,'small',[first&&first+' – '+last,lane,archived?'archived':'',fmt(events)+' events',fmt(lines.length)+' messages'].filter(Boolean).join(' · '));
   if(lines.length)add(add(a,'p',''),'button','Show matching messages',{onclick:()=>{
    const active=[...form.elements].map(e=>[e.id,e.value]);choose(1);
    for(const [id,v] of active)$(id).value=v;
    $('query').value=id;segment=S.indexOf(row);$('hint').textContent='Only this segment is selected. Edit the thread ID or clear filters to search across segments.';
    filter();window.scrollTo(0,0)
   }})
  }else{
   const [,l,t,r,tags,f]=m;
   add(p,'strong',' · L'+l);
   add(a,'small',[t,human(r),lane,f?'window final':'',f===2?'prior hash':'','segment '+first].filter(Boolean).join(' · '));
   if(mode===3){
    const [,local,start,end,notation,atom,expression]=row;
    add(a,'code',expression);
    add(a,'small','Message line '+local+' · characters ['+start+', '+end+') · '+human(notation)+(atom?' · simple atom':''))
   }else if(tags)add(a,'p',tags.replaceAll(',', ' · '))
  }
 }
}
tabs.forEach((b,i)=>b.onclick=()=>choose(i));
form.onsubmit=e=>e.preventDefault();form.oninput=e=>{if(e.target.id==='query'&&segment!==null){segment=null;$('hint').textContent='Searching all segments.'}filter()};
$('reset').onclick=()=>{choose(mode);form.querySelectorAll('input,select').forEach(e=>e.value='');filter()};
for(const [id,step] of [['prev',-1],['next',1]])$(id).onclick=()=>{page+=step;render();$('count').scrollIntoView()};
choose(0);
</script></body></html>'''
data = json.dumps([segments,messages,lean,formulas], ensure_ascii=True, separators=(',',':')).replace('<',r'\u003c')
out.write_text(page.replace('__DATA__', data), encoding='utf-8')
print(out, 'segments',len(segments), 'messages',len(messages), 'window finals',len(finals), 'declarations',len(lean),'formulas',len(formulas))
