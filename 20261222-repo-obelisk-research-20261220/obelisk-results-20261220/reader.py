import csv,json,html,re,collections,hashlib,os
from pathlib import Path
def read(name):
 with open(name+'.csv',encoding='utf-8-sig') as f:
  a=csv.reader(f);next(a);return list(a)
main=read('records');extra=read('additional');base=read('highlights');plus=read('recovered')
high=base+plus
r=high+main[len(base):]+extra[len(plus):]+read('session-statements')+read('heritage');cand=read('historical-candidates')
with open('register.csv','w',encoding='utf-8-sig',newline='') as f:
 w=csv.writer(f);w.writerow('collection id title statement evidence scope source line companion'.split());w.writerows(r)
def url(p):return Path(p).as_uri()
def mdlink(label,p,n=1):return '['+label+']('+url(p)+('#L'+str(n) if int(n)>1 else '')+')'
def ref(x):
 return mdlink('Source · line '+x[7],x[6],x[7])+(' · '+mdlink('PDF' if x[8].endswith('.pdf') else 'Companion',x[8]) if x[8] else '')
def mdtext(x):return x.replace('|','∣').replace('<','&lt;').replace('>','&gt;')
def book():
 s=['# Obelisk results · 20 December 2026','[Open the searchable register](index.html) · [Evidence and coverage](Evidence.md) · [Original candidate flags](Candidates.md)','Each entry states the result, the conditions that matter and where to inspect it. The evidence descriptions refer to local records. Historical novelty labels and priority are separate questions.','','## Where I would start','The three strongest starting points for review are **M08** for the exact information formula, **M01** for the growing separation between physical resources, and **D18** for a short proof with sharp constants. For the foundational program, read **D08 → D11 → D15** together. An irreversible merge can prevent reversible prediction. Refusing illegal requests can itself force a large memory. A concrete finite graph can store and regenerate the permission internally. Each statement has its own model.','','The most consequential correction is **X01**. For the Clifford program keep M03, D50–55 and D61 separate from the unrestricted open problems H01–03.','','## Three proof sketches','**D18 · Six readings.** Write S for the source’s weighted squared difference of the six readings and D = ‖v−w‖²‖v+w‖². Its polynomial expansions give S−3D and 6D−S as sums of squares. Equal readings imply D = 0, hence v = ±w. Conversely all readings are quadratic. The lower equality example is v = (1,0,0,0), w = (1,2,2,0)/3. Taking w = 0 gives the upper equality. [Check both identities](independent.py).','','**D50 · Delay and dimension.** Translate the first charge by the same reversible step. The first n charge projections commute. Pair each with a later translated charge that flips it while preserving every earlier projection. Inside each surviving joint sector this gives a bijection between its two halves. Repeating n times proves divisibility by 2ⁿ. The source constructs the associated matrix units.','','**D08 · Reversibility.** A copying command maps a target into an absorbing actor. In a finite permutation machine some power returns exactly to the starting state. Powers of a finite-dimensional unitary return arbitrarily close. Uniformly separated readouts after every possible suffix therefore cannot distinguish the two starting points. In the specified connected turn graph the forced identification propagates to every nonzero vector. The graph argument is essential. A single collision in an arbitrary machine need not destroy every detector.','']
 chapters={'M01':'Nine Obelisk manuscripts','M10':'Nine companion manuscripts from open-problem studies','D01':'Parity, geometry, memory and reversible execution','D10':'Formation, contact and what observations retain','D22':'Quantum bounds and finite comparisons','D27':'Earlier folds, sensing and field hypotheses','D35':'Communication, delayed records and completion','D43':'Composition, interventions and repair','D50':'Clifford structure, memory and spectral restrictions','D56':'Additional thresholds and realizations','D62':'Elliptic persistence, noisy recovery and comparison','D70':'Later studies and foundational criteria','X01':'Corrections, tighter bounds and counterexamples','H01':'Conjectures, conditional claims and testable hypotheses','E01':'Measurements and controls'}
 chapters.update({'RX01':'GHZ order and the cost of preserving a record','RX07':'Encounter symmetry and signed return','RX14':'Why seven, nine and eleven solve different problems','RX18':'Error tolerance and the three failures at twelve losses','RX22':'Self calibration and the cost of detecting order','RX28':'Recovering a past and identifying a law','RX33':'Shared causes and the cost of joint tests'})
 s[1]+=' · [Publication guide](Guide.md) · [The 28-parent argument](Return.md) · [Source expansion](Coverage.md) · [Origins and earlier results](Heritage.md) · [Acquisition bounds](Acquisition.md) · [Priority review](Priority.md)'
 s[3:3]=['','**Further recovery.** RX01–36 follow the original selections. Read RX14–20 together for an independently checked separation between determining signs, producing missing operators and reading a hidden state.']
 for g,k,title,claim,e,scope,p,n,b in high:
  if k in chapters:s+=['## '+chapters[k],'']
  row=[g,k,title,claim,e,scope,p,n,b]
  s+=['### '+k+' · '+title,'',claim,'','**'+e+'** · '+scope,'',ref(row),'']
 s+=['## Earlier choices preserved in the research ledger','The upstream OPEN ledger records these as optional models. The displayed statements are excerpts from that source.','']
 for x in r:
  if x[4]=='Candidate laws':s+=['- **'+x[1]+'** '+mdtext(x[3])+' · '+ref(x)]
 Path('Results.md').write_text('\n'.join(s)+'\n')
 s=['# Historical novelty labels','These are the original flags. They overlap across lists and include Q08, a refutation of a proposed bound. The 19 chapter labels include conditional results C66 and C90. Use the [reader](index.html) for newer corrections and wider coverage.','']
 for key,group in [('Theory','The 19 NEW chapter tags'),('December register','The 143 December register candidates')]:
  s+=['## '+group,'']
  for x in cand:
   if x[0]!=key:continue
   s+=['### '+x[1]+' · '+mdtext(x[2]),'',mdtext(x[3]),'','**'+x[4]+'** · '+mdtext(x[5]),'',ref(x),'']
 Path('Candidates.md').write_text('\n'.join(s)+'\n')
book()
def safe(t):return json.dumps(t,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
page=Path('template.html').read_text()
for i,x in enumerate(r):x.extend([url(x[6]),url(x[8]) if x[8] else ''])
Path('index.html').write_text(page.replace('DATA_HERE',safe(r)))
