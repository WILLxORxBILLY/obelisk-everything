from pathlib import Path as P
s=P('../obelisk-ios-20261220/make.cjs').read_text()
s=s.replace("load(root+'Report.md'),fw=load(root+'framework.md')","load('Report.md'),fw=load('framework.md')")
s=s.replace("let err=[]","""let err=[]
const extra=require('./tmp/Additions.json'),fscreen=require('./tmp/Folders.json')
const topics=(load('session.md')+'\\n'+load('Foundations.md')).split(/^@/m).slice(1).map(t=>{let [h,...b]=t.trim().split('\\n');return [...h.split('|'),b.join('\\n')]})
const toplinks=(pairs)=>'<div class="menu">'+pairs.map(([id,title],i)=>nav(id,'<em>'+String(i+1).padStart(2,'0')+'</em><b>'+title+'</b>')).join('')+'</div>'
const sectionsFor={F01:'cover',F02:'memory',F03:'bound',F04:'dtc',F05:'pnp',F06:'layer',F07:'correction',F08:'gmodel',U1:'redraw',U2:'acquire',U3:'fusion',U4:'receiptlaw',U5:'receiptlaw'}
function core(){
let t=cover('02','The foundations','Exact storage, the cost of computing it and the limits of the P versus NP argument.',[
['index','All chapters'],['fmerge','What the two reviews share'],['forbits','The orbit law and its entropy limit'],['facquire','Acquiring a record with feedback'],['fmemory','The critical binary exponentials'],['fbound','Sharp entropy bounds'],['fgparity','Why the last output matters'],['flayer','The local SAT criterion']],'The proof companion covers the other research programs. Here each short chapter opens on a fresh page.')
for(let i=0;i<topics.length;i+=11)t+=page('index'+(i||''),'Foundations / '+(1+i)+'–'+Math.min(i+11,topics.length),'<h1>Chapter guide</h1>'+toplinks(topics.slice(i,i+11).map(([id,cap,title])=>['f'+id,title]))+(i+11<topics.length?'<p class="accent">'+nav('index'+(i+11),'More chapters →')+'</p>':''))
for(let [i,[id,cap,title,body]] of topics.entries())t+=page('f'+id,nav('index'+(Math.floor(i/11)*11||''),'Guide')+' · '+cap,md(body),'topic')
return t
}
""")
s=s.replace('All 50 rankings','All 64 rankings').replace('50 programs','64 programs').replace('The publication decisions, mathematical findings and verification limits in the final portfolio audit.','Integrated publication audit and decisions. The two reviews share a single ranking and evidence standard.')
s=s.replace("['brief','The three lead papers']","['changes','What moved and why'],['brief','The three lead papers']")
s=s.replace("out+=page('brief'", """out+=page('changes','Decisions / Revised edition','<h1>Four decisions</h1><p><b>Protect three independent papers.</b> '+nav('pB03a','B03a')+' resolves the scaling question under the stated inputs. '+nav('pS1','S1')+' has the shortest counterexample. '+nav('p01','01')+' has the all-parameter noisy parity law.</p><p><b>Open two new reviews.</b> '+nav('pF08','F08')+' proves the exact nonlinear cost of a minimum-width balanced encoder. '+nav('pU1','U1')+' extends a transvection result to countable quandle orbits. The extensions have written proofs and a narrower formal core.</p><p><b>Unify the architecture.</b> '+nav('p11','11')+' and '+nav('pF02','F02')+' price reusable answers. '+nav('pU2','U2')+' counts fresh preparations. '+nav('pU5','U5')+' prices restoration. The same word “information” cannot pay all three bills.</p><p><b>Retire failed claims.</b> Keep the 9–14 gate interval for four-cycle parity, withdraw the nine-mode certificate and remove prior existence claims for S14. The P versus NP criterion remains an equivalence.</p><div class="accent">64 ranked units · 24 in Wave 1 · 14 in Wave 2 · 20 in Wave 3 · 6 archived. F07 is a synthesis. The counts include supporting results.</div>')
out+=page('brief'""")
s=s.replace("md(chunk(11,15))","md(chunk(11,15))").replace("md(chunk(94,96))","md(chunk(94,96))+'<p>Also included are 44 updates, 73 recovered entries and the folder review. The register keys entries by collection and identifier. The 107 earlier archive gaps are marked on the corresponding library entries.</p>'")
s=s.replace("let content=(r.formulation?'<p>'+esc(r.formulation)+'</p><p>'+esc(r['referee finding'])+'</p>':'')", """let content=(r.formulation?'<div class="claim">'+(r['proof links'].includes('/field/')||r['proof links'].includes('/notes/')?md(r.formulation):'<p>'+esc(r.formulation)+'</p>')+'</div><p><b>Review</b> &nbsp;'+esc(r['referee finding'])+'</p>':'')
 if(sectionsFor[r.code])content+='<p class="muted">Foundations reader · '+topics.find(t=>t[0]==sectionsFor[r.code])[2]+'</p>'""")
s=s.replace("let h=c.querySelector('h3')","let h=c.querySelector('h3:last-of-type')").replace("if(h.offsetTop-c.offsetTop<690)c.classList.add('long')","if((h.offsetTop-c.offsetTop)%715>230)c.classList.add('long')")
s=s.replace("['Selected entries',sel],","""['Selected entries',sel],['Integrated updates',extra.slice(0,44)],['Restored studies',extra.slice(44)],""")
s=s.replace('167 selected entries and 269 expanded library records. The two collections overlap.','284 reading entries and 269 overlapping library records. Search by code or subject.').replace("['Status',r.status],['Review',r['current action']]","['Status',r.status],['Review',r['current action']],['Archive',r['archive state']],['Comparison',r['archive comparison']]")
s=s.replace("r['register evidence']]]:[","r['register evidence']]]:i<=2?[['Claim',r.statement],['Scope',r.scope],['Evidence',r.evidence],['Decision',(r.program||'')+' '+r.decision]]:[")
s=s.replace("wave(r['final bucket'])","wave(r['final bucket']||r.wave)")
s=s.replace("let out=cover('03'","let out=cover('04'").replace("let out=cover('02','Proof","let out=cover('03','Proof")
s=s.replace("const all=[['Obelisk-Audit'", """function folders(){
let t=cover('05','Coverage ledger','415 previously unmatched folders. Counts describe source versions, independent of the number of mathematical results.',[['audit','How to interpret the ledger'],['find','Directory ranges']],'The accompanying research register carries the archive review against each library entry. This ledger is a source screen.')
t+=page('audit','Source coverage','<h1>What the counts mean</h1><p>The earlier inventory screened 634 eligible folders in the main worktree. Of those, 515 lacked direct path links. Content matching left 415 without a manifest match. Each appears here with a representative heading, folder name and disposition.</p><p>The follow-up compared 10,978 file occurrences spanning 7,078 distinct versions. First seen counts previously unseen digests in this sequence. Repeated support files, fragments and generated summaries share the same treatment.</p><p>Comparison to the captured file list showed six changed and 34 additional versions. Screens do not attest to the truth of a theorem. Some inputs are historical copies. Review numbers F001–F415 are separate from the two-digit program codes.</p><div class="accent">The earlier archive held 147 library entries. Of these, 107 needed individual comparisons. Recomputed source digests matched all 107, including the recovered P35 copy. A matching digest establishes provenance only.</div>')
const blocks=Array.from({length:Math.ceil(fscreen.length/12)},(_,i)=>fscreen.slice(i*12,i*12+12))
t+=page('find','Folder review','<h1>Directory ranges</h1><div class="ranges">'+blocks.map((g,i)=>nav('dir'+i,g[0].id+' – '+g.at(-1).id)).join('')+'</div>')
for(let [i,g] of blocks.entries())t+=page('dir'+i,nav('find','Directory ranges'),g.map(r=>'<div class="rec folder"><div class="tag">'+r.id+' · '+r.files+' files · '+r.first_here+' first seen</div><h3>'+esc(r.title)+'</h3><p>'+esc(r.folder)+'</p><p>'+esc(r.scope)+'</p></div>').join(''))
return t
}
const all=[['Obelisk-Foundations',core,'Foundations'],['Obelisk-Coverage',folders,'Coverage ledger'],['Obelisk-Audit'""")
s=s.replace("const pages=JSON.parse(load(\"tmp/\"+name+\".json\"))","const pages=fs.existsSync('tmp/'+name+'.json')?JSON.parse(load('tmp/'+name+'.json')):{}")
s=s.replace('await document.fonts.ready',"""await document.fonts.ready
 for(const c of document.querySelectorAll('.topic')){if(c.offsetHeight>705)c.classList.add('small');if(c.offsetHeight>705)c.classList.add('tiny')}
""")
s=s.replace('bad.slice(0,5)','bad.slice(0,10),[...document.querySelectorAll(".topic")].filter(c=>c.offsetHeight>708).map(c=>[c.id,c.offsetHeight])')
P('make.cjs').write_text(s)
