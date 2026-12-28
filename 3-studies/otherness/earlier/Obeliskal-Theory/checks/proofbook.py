"""Offline proof reader with an exact link from a declaration to its reported dependencies."""
import os,csv,hashlib,json
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
rows=[];modules={}
for s,l,key,a,r,ln,h in list(csv.reader(open('theorems.tsv'),delimiter='\t'))[1:]:
 p=Path(s)
 assert hashlib.sha256(p.read_bytes()).hexdigest()==h
 module=modules.setdefault(s,p.read_text().splitlines())
 line=module[int(l)-1];result=Path(r).read_text().splitlines()[int(ln)-1]
 assert 'theorem '+key.split('.')[-1] in line and key in result,(s,l,key,line,result)
 rows.append([s,int(l),key,a,r,int(ln),h,result])
assert len(rows)==254 and len(modules)==27
page="""<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Obelisk · Proofs in Lean</title>
<style>
*{box-sizing:border-box}html{background:#faf8f2;color:#112e40}body{width:min(1460px,93%);margin:auto;font:16px/1.46 system-ui,sans-serif}header,footer,.tools,.keyline{display:flex;align-items:baseline;justify-content:space-between;flex-wrap:wrap;gap:12px}header,footer{padding:20px 0;border-bottom:2px solid #123147}footer{border:0;border-top:1px solid #a9bcbd;color:#39586a;font:14px/1.5 system-ui}a{color:#006962;text-underline-offset:3px}header,.k{letter-spacing:.1em;text-transform:uppercase;font-size:12px;font-weight:670}nav a{margin-right:15px}h1,h2{font:400 clamp(36px,4.8vw,63px)/1.06 Georgia;letter-spacing:-.03em;margin:30px 0 14px}h2{font-size:clamp(24px,2.4vw,35px);margin:8px 0 15px;overflow-wrap:anywhere}p{max-width:75ch;margin-top:8px}.tools{margin:22px 0 16px;align-items:end}.tools label{flex:1;min-width:min(225px,100%);font-size:13px;font-weight:600}.tools select,.tools input{font:16px system-ui;border:1px solid #83989d;border-radius:3px;padding:10px 11px;background:#fff;color:inherit;width:100%;display:block;margin-top:5px}.k{color:#a03b17}.tabs{display:flex;gap:10px 22px;flex-wrap:wrap}button{font:inherit;cursor:pointer;text-align:left;color:inherit}.tabs button{background:none;padding:0;border:0;text-decoration:underline;text-underline-offset:3px;color:#006962}main{display:grid;grid-template-columns:minmax(230px,27%) minmax(0,1fr);gap:30px;margin:20px 0 27px;border-top:2px solid #193746;padding-top:20px}#list{max-height:72vh;overflow:auto;padding-right:6px}#list button{display:block;border:0;border-bottom:1px solid #c0cecc;padding:10px 13px;width:100%;overflow-wrap:anywhere;background:transparent;font-size:16px}#list button small{display:block;font-size:12px;margin-bottom:3px}#list button:hover{background:#e4efec}#list button[aria-current]{color:#fff;background:#006865}.keyline{font-size:13px}#result{background:#e1efe9;padding:10px 16px;margin:12px 0;color:#135349;overflow-wrap:anywhere;font-size:14px}#code{max-height:55vh;overflow:auto;background:#fff;border:1px solid #cfdbd8;padding:10px 0;font:14px/1.65 ui-monospace,Menlo,monospace}#code>div{display:grid;grid-template-columns:4.4em auto;padding-right:12px;white-space:pre-wrap;overflow-wrap:anywhere}#code i{text-align:right;padding-right:15px;font-style:normal;color:#60737e;user-select:none}#code b{font-weight:400}#code .current{background:#f8e1c8;color:#682304;font-weight:650}#code .term b{color:#00645e;font-weight:650}#sha{font:12px/1.5 ui-monospace,monospace;overflow-wrap:anywhere;color:#3d5c69;padding:10px 0}
@media(max-width:760px){main{grid-template-columns:100%;gap:18px}#list{max-height:180px}#code{font-size:13px}#code>div{grid-template-columns:3.3em auto}#code i{padding-right:8px}.tools{display:grid;grid-template-columns:100%}.tools label{min-width:0}.tabs{font-size:14px}h1{margin-top:18px}}
</style>
<header><span>Obelisk &nbsp; / &nbsp; VI &nbsp; · &nbsp; Lean 4.36.0</span><nav><a href="Read.html">Reading room</a><a href="output/pdf/Otherness.pdf">Theory</a><a href="Verifier.html">Trials</a></nav></header>
<h1>The proofs in Lean</h1>
<p>Each entry opens the actual module at the theorem, with the compiler’s axiom report above it. Scroll up for definitions or down for the proof. The list includes helpers and finite examples.</p>
<div class="tabs"><button data-s="Obeliskal.audit">Recovery verifier</button><button data-s="Obeliskal.binary_repair">One-bit repair</button><button data-s="OthernessThreshold.exact_threshold">All 64 supports</button><button data-s="SharedLoop.frames_min">Quantum dimension</button><button data-s="Otherness.Sensor.joint_theorem">Sensor and entropy</button><button data-s="Otherness.Orientation.det_minimax">Loop orientation</button></div>
<div class="tools"><label>Find a declaration<input id="q" type="search" placeholder="Name, file or axiom" autocomplete="off"></label><label>Source module<select id="mod"><option value="">All 27 files</option></select></label><label>Reported axioms<select id="ax"><option value="any">Any set</option><option value="none">No axiom dependencies</option><option>propext</option><option>Classical.choice</option><option>Quot.sound</option></select></label></div>
<main><section><div class="k" aria-live="polite" id="n"></div><div id="list"></div></section><article><div class="keyline"><a id="src"></a><a id="log"></a></div><h2 id="name"></h2><div id="result"></div><div id="code" tabindex="0" aria-label="Lean module at selected declaration"></div><div id="sha"></div></article></main>
<footer><span>Results cover formal statements under their stated assumptions. The reader shows the recorded checks.</span><a href="checks/theorems.tsv">All statements and source digests</a></footer>
<script>
const modules=XXMODULESXX,rows=XXROWSXX;
const $=id=>document.getElementById(id),qu=$('q'),mod=$('mod'),ax=$('ax'),list=$('list'),code=$('code');
for(let p of Object.keys(modules).sort())mod.add(new Option(p,p));
function show(i,jump=false){
 let [p,l,key,dep,r,n,h,line]=rows[i];document.querySelector('article').hidden=false;
 $('src').href='checks/'+p;$('src').textContent=p+' · line '+l;
 $('log').href='checks/'+r;$('log').textContent='Compiler log · line '+n;
 $('name').textContent=key;$('result').textContent=line;$('sha').textContent='SHA-256  '+h;
 code.replaceChildren();let chosen;
 modules[p].forEach((s,k)=>{let div=document.createElement('div'),no=document.createElement('i'),txt=document.createElement('b');no.textContent=k+1;txt.textContent=s;div.append(no,txt);code.append(div);if(k+1===l){div.className='current';chosen=div}else if(/^(?:private )?(?:theorem|def|abbrev|structure) /.test(s))div.className='term'});
 code.scrollTop=chosen.offsetTop-code.firstChild.offsetTop-20;
 let prev=list.querySelector('[aria-current]');if(prev)prev.removeAttribute('aria-current');
 let b=$('d'+i);b.setAttribute('aria-current','true');if(jump)list.scrollTop=b.offsetTop-list.firstChild.offsetTop;
 history.replaceState(null,'','#'+encodeURIComponent(key))
}
function display(name=''){
 let indices=[];list.replaceChildren();
 rows.forEach(([p,l,key,dep],i)=>{if(mod.value&&mod.value!==p||ax.value==='none'&&dep||!['any','none'].includes(ax.value)&&!dep.includes(ax.value)||!(p+' '+key+' '+dep).toLowerCase().includes(qu.value.trim().toLowerCase()))return;
 indices.push(i);let b=document.createElement('button'),source=document.createElement('small');b.id='d'+i;source.textContent=p+' · '+l;b.append(source,document.createTextNode(key.split('.').at(-1)));b.onclick=()=>show(i);list.append(b)});
 $('n').textContent=indices.length+' of '+rows.length+' statements';
 if(!indices.length){document.querySelector('article').hidden=true;return}
 show(indices.find(i=>rows[i][2]===name)??indices[0],true)
}
function focusLine(){
 let hit=code.querySelector('.current'),b=list.querySelector('[aria-current]');if(hit)code.scrollTop=hit.offsetTop-code.firstChild.offsetTop-20;
 if(b)list.scrollTop=b.offsetTop-list.firstChild.offsetTop
}
window.addEventListener('resize',focusLine);new ResizeObserver(focusLine).observe(code);
qu.oninput=mod.onchange=ax.onchange=()=>display();
document.querySelectorAll('.tabs button').forEach(b=>b.onclick=()=>{qu.value=mod.value='';ax.value='any';display(b.dataset.s)});
display(decodeURIComponent(location.hash.slice(1))||'Obeliskal.audit');
</script></html>"""
for k,data in [('XXMODULESXX',modules),('XXROWSXX',rows)]:page=page.replace(k,json.dumps(data,ensure_ascii=False).replace('<',r'\u003c'))
Path('../Theorems.html').write_text(page)
