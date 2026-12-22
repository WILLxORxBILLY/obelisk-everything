from status import *
from urllib.parse import unquote
root=base;raw=(first/'Audit.md').read_text();ln=['']+raw.splitlines()
def past(t):
 def redirect(m):
  arg=m[1];z=arg.strip('<>')
  if z.startswith(('file:', 'https:', 'http:', '#','mailto:','../')) or z in ('Expanded.csv','Decisions.csv','Matrix.csv'):return m[0]
  return '](../frontier-audit-20261220/'+z+')'
 return re.sub(r'\]\(([^)\n]+)\)',redirect,t)
def note(k):
 path=P('notes/'+k+'.md') if k!='Stationarity' else P('work/delta/Stationarity.md')
 z=path.read_text().strip()
 if k=='Stationarity':z=z.replace('](Stationary.txt)','](work/delta/Stationary.txt)').replace('](stationarity.py)','](work/delta/stationarity.py)').replace('](../../../','](../../')
 if k=='Recovery':z=re.sub(r'\]\((/Volumes/[^)]*?):(\d+)\)',r'](file://\1#L\2)',z)
 if k=='Coverage':z+='\n\n'+P('work/packet-note.md').read_text()
 if k=='Integrity':
  tail=next((x for x in new if x['file']=='HelixRepaired.lean'),None)
  if tail and valid(tail):t='The remaining 4,921 lines needed three further local proof repairs and compiled as [a second module](work/repairs/HelixRepaired.lean) importing that prefix. This verifies the repaired split version. [Changes to the second module](work/repairs/HelixRepaired.diff).'
  else:t='The remainder showed three unsolved tactic steps at lines 3104, 4396 and 4737 of the split module. After [three corrections](work/repairs/HelixRepaired.diff), the [299-second run](work/lean/Repair/HelixRepaired.log) reported one error at line 4387, unknown List.nil_reverse. The [replacement](work/repairs/HelixFinal.diff) uses List.reverse_nil and [passed in isolation](work/repairs/Reverse.log) under Lean 4.36.0. The complete corrected module remains unchecked.'
  z=z.replace('HELIXTAIL',t)
 if k=='Problems':
  z=re.sub(r'(?m)^- \*\*B08 informational degradability.*','- **B08 informational degradability.** See the definitive exact certificate and receiver comparison below.',z)
  z=re.sub(r'(?m)^- \*\*B09 transversal non-Clifford CSS limits.*','- **B09 transversal non-Clifford CSS limits.** Use the exact frontier and corrected Singleton comparison below.',z)
 if k in ['Emergence','Delta','Problems','Priority','Indexes','Recovery','Stationarity']:
  z=z.replace('](../../','](@@').replace('](../work/','](work/').replace('](@@','](../')
 z=re.sub(r'\]\(<?(/Users/[^)\n>]+)>?\)',lambda m:'](<file://'+re.sub(r':(\d+)$',r'#L\1',m[1]).replace(' ','%20')+'>)',z)
 z=re.sub(r'(?m)^([#]+) ',lambda m:'#'*(len(m[1])+2)+' ',z)
 return '<a id="e'+k+'"></a>\n\n'+z+'\n\n[Ranking](#matrix) · [Publication sequence](#roadmap)\n'
T=dict(A='AHEAD-OF-CURVE',S='SOTA-NEW',J='HIGH-VALUE JOIN',L='INCREMENTAL',K='KNOWN/COLLISION',I='INCOMPLETE/BROKEN')
R=dict(C='Needs Audit Closure',G='Upper/Lower Gap',B='Broken Extension',R='Ready')
d={r['code']:r for r in table(first/'Matrix.csv')}
names=['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']
newlines=P('work/newscore').read_text().splitlines()
for firstline,why in zip(newlines[::2],newlines[1::2]):
 k,title,t,n,status,b,action,fields,ref=firstline.split('|')
 why=why.split('|');assert len(why)==7
 d[k]=dict(zip(list(d['S1']),['',k,title,T[t]]+n.split()+[R[status],b,action,fields,ref]+why))
for k,fields in {'S1':'Priority Problems','01':'Priority Indexes','16':'Integrity Delta','04':'Integrity','02':'Integrity','S2':'Integrity','S6':'Integrity','11':'Emergence Delta','S8':'Integrity','M10':'Integrity'}.items():d[k]['evidence']+=' '+fields
ids=P('work/order').read_text().split()
assert set(d)==set(ids) and len(ids)==len(d)
tabs=['|Rank|Program and canonical title|Verdict|N|H|D|O|S|R|W|Readiness|Action and venue ceiling|','|---:|---|---|---:|---:|---:|---:|---:|---:|---:|---|---|']
cards=[];oldcards={k:z for k,z in re.findall(r'<a id="p(.*?)"></a>(.*?)(?=<a id="(?:p|e))',raw,re.S)}
for i,k in enumerate(ids,1):
 x=d[k];x['rank']=i;vs=[x[n] for n in names];vs[-1]=format(int(vs[-1]),'+d')
 title=x['title'];b=x['wave'];status=x['readiness'];act=x['action'];t=x['verdict']
 tabs.append('|'+'|'.join([str(i),'['+k+' · '+title+'](#p'+k+')',t]+vs+[status,('Archive' if b=='A' else 'W'+b)+' · '+act])+'|')
 ref=''
 if k in oldcards:
  ref='\n'.join(l for l in oldcards[k].splitlines() if l.startswith('[') and not l.startswith(('[Evidence','[Back','[Ranking')) and 'file:' in l)
 txt='<a id="p'+k+'"></a>\n\n### '+k+' · '+title+'\n\n**'+t+'** · '+status+' · '+act+'\n\n'+' · '.join('[Evidence '+z+'](#e'+z+')' for z in x['evidence'].split())+'  \n'+past(ref)+'\n\n'
 for j,n in enumerate(names):txt+='- **'+n+' '+vs[j]+'** — '+x[n+' reason'].rstrip('.')+'.\n'
 cards.append(txt+'\n[Ranking](#matrix) · [Release plan](#roadmap)\n')
save('Matrix',[d[k] for k in ids])
old=[ln[717],ln[718],ln[719], '', 'The following table records the initial December screen. The second-pass coverage, certificate corrections and priority decisions above take precedence. [Original search log](Searches.csv) · [Original arXiv listings](Listings.csv) · [December review](Recency.csv) · [Original proceedings](Venues.csv).','']+ln[729:747]+ln[749:2032]
for i,l in enumerate(old):
 if l.startswith('**Priority candidate.**'):old[i]='**Prior publication found.** The following computations establish the local constructions. [Kornstein’s October deposit](#ePriority) supersedes the existence claim.'
 if l.startswith('**Publication decision.** Put the four actions'):old[i]='**Publication decision.** Keep this as a replication appendix. Compare the shorter lengths against codes with the same distance before asserting an improvement.'
 if l.startswith('**MS149 passed'):old[i]='The MS149 certificate checks stand. Publication priority is lost. [Detailed comparison](#ePriority).'
 if l.startswith('Koh, Majidy, Chakraborty, Gong, Tan and Yao (September 2026) explicitly'):old[i]='The September questions were answered on October 29. [See comparison of the four actions](#ePriority).'
 if 'For X01, normalized' in l:old[i]=l+' A second row correction raises failures to 240. [Recalculation](#eIntegrity).'
 if 'no independent' in l.lower() and 'MS149' in l:print('check',l[:75])
chapter=past('\n'.join(old))
back=raw[raw.index('<a id="sleepers">'):]
back=re.sub(r'(?m)^- \*\*S1 and S14\*\*.*','- **S1 and B03a** deserve first release. S14 is now a replication. The strongest buried leads came from the nested B03, B05 and B08 studies. [Crosswalk](work/extra-crosswalk.tsv) · [Nested drafts](work/extra-child-titles.tsv).',back)
back=back.replace('Retire the incorrect cubic row and its 233 failed saved lists','Replace both normalization-dependent rows and recertify all 240 failed lists')
back=re.sub(r'(?m)^\| 2 • days 0–3 \| S14.*','| 2 • days 0–3 | B03a, permutation CNOT scaling | State the quantifiers of Problem 6.2, the fixed logical basis and the weight-nine transfer. Supply the finite flag example. |',back)
back=back.replace('### Wave 2','''**Run two parallel specialist tracks during days 3–14.** In coding theory, release B03b once the large-prime cutoff and mixed-Pauli pivot proof are checked. Include B03c with B03d as one finite classification and symmetry paper. Omit any unaudited global equivalence counts. In quantum information, send B08 after one check of the rational arithmetic against the definitions, then B05 with the multiplicity-two control. Send CUT with an explicit distinction between the $K_{11}$ calculation and the new general argument. Keep B03a independent so the finite tables cannot delay it.

### Wave 2''')
back=back.replace('### Wave 3','''6. **B09 and B10.** Publish the check-weight frontier only after naming which transversal gates imply the mask assumptions. Pull the joint-distance claim. Pair B10 with the precise small exception and the group ceiling. For S14 seek equal-distance comparisons at fixed logical action. Archive it if neither shorter construction wins such a comparison.
7. **SIDE.** Allow one sprint for a biased binary prior or a mixed-state example. If the one-parameter reduction fails, show the failure explicitly and use the sharp pure-state curve in the acquisition paper.

### Wave 3''')
back=back.replace('### Archive and internal use','''**New supporting results.** Lead with D11 and its all-length minimal state theorem. Put D10, D71, SCAN and WRITE into the first paper as worked examples of different physical costs. Keep the original rules, times and output alphabets visible. Include the JET correction in the second paper only to delimit the stationary proof method. Correct the internal claim now. The B03 and S1 papers can circulate with no dependence on this architecture.

### Archive and internal use''')
back=back.replace('BranchChecks.csv','../frontier-audit-20261220/BranchChecks.csv')
back=back.replace('if allowed','with the recovered inputs')
extras='Priority Problems Integrity Guard Delta Stationarity Emergence Indexes Coverage Recovery'.split()
links=' · '.join('['+k+'](#e'+k+')' for k in extras)+'\n\n'+ln[68]
body=P('work/front2.md').read_text()+'\n\n'+'\n\n'.join(ln[i] for i in [15,17,19]).replace('regulatory distinction','distinction')+'\n\n'+'\n'.join(tabs)+'\n\n<a id="dossiers"></a>\n\n## 2. Program dossiers and prior-art evidence\n\nThe ranking governs the decisions. Each card links to its proof review. Specialist notes include earlier proposals where the final scorecard narrows the claim. A new check or explicit correction supersedes the older account.\n\n'+links+'\n\n'+'\n\n'.join(cards)+'\n\n'+'\n\n'.join(note(k) for k in extras)+'\n\n'+chapter+'\n\n'+back
P('Audit.md').write_text(body)
print('ranked',len(d),'waves',Counter(x['wave'] for x in d.values()),'words',len(body.split()))
