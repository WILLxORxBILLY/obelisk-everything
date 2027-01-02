from pathlib import Path as P
import re,csv,json,collections,hashlib
base=P('../obelisk-final-20261220')
cov=P('../obelisk-coverage-20261220')
read=lambda name,b=base:list(csv.DictReader((b/(name+'.csv')).open(encoding='utf-8-sig')))
def emit(n,rows):
 with open(n+'.csv','w',encoding='utf-8-sig') as f:
  w=csv.DictWriter(f,list(rows[0]));w.writeheader();w.writerows(rows)
 P('tmp/'+n+'.json').write_text(json.dumps(rows,ensure_ascii=False))
def cnt(rows,key):return dict(collections.Counter(x[key]for x in rows))
mat=read('Matrix')
M={r['code']:r for r in mat}
sel=read('Selections');lib=read('Library')
keys='Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split()
new=P('additions.txt').read_text().splitlines()
for i in range(0,len(new),5):
 head,claim,crit,refs,why=new[i:i+5]
 code,title,verdict,values,status,wave,action=head.split('|')
 r=dict.fromkeys(mat[0],'');r.update(code=code,title=title,verdict=verdict,readiness=status,wave=wave,action=action,formulation=claim,comparisons=refs,evidence='Foundations',sources='R01–R20 and the new gate proofs',dossier='Foundations.md')
 r['referee finding']=crit
 assert len(why.split('|'))==7
 for n,v,s in zip(keys,values.split(),why.split('|')):r[n]=v;r[n+' reason']=s
 mat.insert({'F08':8,'F03':14,'F02':16,'F07':20,'F06':30,'F04':40,'F01':44,'F05':45,'U1':9,'U2':15,'U3':18,'U4':51,'U5':39,'U6':36}[code],r);M[code]=r
M['11']['action']='Anchor the foundations paper with F02 and D11 · Quantum / IEEE TIT'
M['16c']['action']='Retain 9–14 ANDs. F08 uses a different function and cost model · Boolean complexity'
M['16c']['Obelisk reason']='The four-cycle example tests lower-bound techniques. F08 supplies an independent case where encoder cost closes exactly.'
M['16c']['Obelisk']='5'
M['16c']['comparisons']='[Braulov et al., December 2026 · explicit scalar lower bounds](https://arxiv.org/abs/2612.22834)'
# Reattach the precise earlier evidence to secondary scorecards.
spec={'B05':'Problems 52 94','S3':'16a 28-36','S8':'Chain 3-13','D11':'Guard 5-11','S11':'Cube 5-22','B08':'Problems 50 71-78','S5':'09 18-28','B03d':'Problems 22 92','S6':'M12 5-16','S13':'Forks 7-11','S15':'Extra 39','CUT':'Emergence 15-21','B09':'Problems 80-89','S12':'Cube 28-52','S9':'Bell 16-19','SIDE':'Delta 17-24','S7':'Memory 5-13','D71':'Emergence 37-45','B10':'Problems 54 92','WRITE':'Delta 30','SCAN':'Emergence 49-51','JET':'Delta 7-13','16c':'16b 7-15','16t':'16b 38-42','03x':'03 1','M10':'Bell 24-27','S4':'Bell 7-11'}
spec.pop('03x')
def summary(s):
 s=re.sub(r'\[([^\]\n]+)\]\((?!https?://)(?:<[^>]*>|[^)]*)\)',r'\1',s)
 s=re.sub(r'(?:file://)?/Users/will/\S+','local source',s)
 s=re.sub(r'(?<!\w)(?:\.\./)+\S+','companion study',s)
 return s.replace('**Disposition.**','**Historical assessment.**').replace('`','')
for code,query in spec.items():
 label,*ranges=query.split()
 f=P('../frontier-second-pass-20261220/notes')/(label+'.md')
 if not f.exists():f=P('../frontier-audit-20261220/field')/(label+'.md')
 lines=f.read_text().splitlines()
 content=[]
 for rg in ranges:
  parts=rg.split('-');content+=lines[int(parts[0])-1:int(parts[-1])]+['']
 r=M[code]; r['formulation']=summary('\n'.join(content).strip())
 r['proof links']=str(f)
 if not r['referee finding']:r['referee finding']=r['Wait reason']
 if code=='16c':r['referee finding']='The cross-check leaves 9 ≤ cost ≤ 14. The 14-gate witness is an upper bound. The later profile filters still need a proof of necessity.'
M['S14']['formulation']='Intermediate logical dimensions six through eight in the strictly self-dual CSS problem. The four existence questions were answered by Kornstein, Theorem 2 and Corollary 3. Only compare verified lengths at matched distance.'
M['S14']['referee finding']='The logical group, physical permutation action and equivalence convention must all match. No new existence claim survives.'
assert all(r['formulation'] for r in mat)
for i,r in enumerate(mat,1):r['rank']=str(i)
links={'MS129':'F05','MS131':'F05 + F06','P07':'F03 + F08','P08':'F03 + F04'}
for x in lib:
 if x['id'] in links:
  x.update({'current action':'Foundations · '+links[x['id']],'final bucket':'3','route':links[x['id']],'bucket':'3'})
 if x['id']=='P07':x.update(status='Convex gap and seven-state decoder replayed in Lean',scope='R05–R09. Join P08 with the two-level encoder. The gate cost changes when nonlinear readings are free.')
 if x['id']=='P08':x.update(status='Written entropy formula. Scaled threshold checked in Lean.',scope='R07–R11. Fair distinct causes. For fixed optimal width d the minimum is attained by a chain with 2^(d−1) points.')
 if x['id']=='MS131':x.update(status='StandardComplexity and Layer replayed. SAT runtime is a written proof.',scope='R12–R19. Same-formula, same-depth pairs suffice. Existence remains equivalent to separation.')
 if x['id']=='MS149':x['final bucket']='A';x['current action']='S14 · Archive existence. Only matched length and distance improvements remain candidates.'
 if x['id']=='MS050':x['current action']='16 · Six-mode statement. See R58 for the scope.'
for x in sel:
 if x['id']=='M02':x['current action']+=' R31 separates restriction from detection by fusion.'
 if x['id']=='M04':x['current action']='9–14 ANDs. The 14-gate upper bound does not prove optimality. See R19 and 16c.'
 if x['id']=='D11':x['current action']='Join F02 and 11. Retain the distinction between total and guarded commands.'
rest=read('Restored',P('tmp'))
updates=[r for r in read('Selections',P('tmp')) if r['collection']=='Integrated updates']
assert len(rest)==73 and len(updates)==44 and len(sel)==167 and len(lib)==269
for x in updates:
 if x['id'].startswith('X') or x['id'].startswith('H'):
  x['wave']='A' if not x['id'].startswith('H') and x['id']!='X16' else '2'
  if x['id'] in ('X09','X10','X11','X14'): x['decision']='Preserve the counterexample and exclude the failed claim from release.'
  if x['id'].startswith('H'):x['decision']='Research question. Do not count as a proved theorem.'
for j,x in enumerate(rest,1):
 if j<=20:
  tag=('F02 F02 F01 F01 F03 F08 F03 F03 F03 F04 F04 F05 F05 F05 F05 F05 F06 F06 16c F08').split()[j-1]
  x.update(program=tag,wave=M[tag]['wave'],decision=M[tag]['action'])
 else:
  x['wave']='3' if j<=30 or j in [55,56,57,63] else '2' if j in [31,32,34,35,36,38,45,46,47,50,58,59,60,61,62] else 'A'
  x['decision']={'2':'Use in the related project after checking the model and its closest antecedents.','3':'Retain in the architectural comparison with its stated access assumptions.','A':'Supporting evidence only. No independent publication claim.'}[x['wave']]
 if j==4:x['evidence']='2,825 kernels re-enumerated'
 if j==9:x['evidence']='Written extremum, integer threshold replayed'
 if j==17:x['evidence']='Lean finite pruning proof and written SAT equivalence'
 if j in [64,65,66,71,72,73]:
  x['program']='F03' if j==64 else 'F08';x['decision']=M[x['program']]['action'];x['wave']=M[x['program']]['wave']
 if j==64:x['evidence']='EntropyScale · arithmetic replay'
 if j==65:x['evidence']='TwoFlags · Lean injectivity replay'
 if j==73:x['evidence']='MissingWord · Lean parity contradiction and written degree proof'
 if j in [21,22,25,26,27,28,29,30,31,35]:
  x['program']={21:'U4',22:'U4',25:'U1',26:'U2',27:'U2',28:'U5',29:'U5',30:'U5',31:'U3',35:'U6'}[j]
  x['decision']=M[x['program']]['action'];x['wave']=M[x['program']]['wave']
for x in sel+lib:
 if x['id'] in ['M02','MS154']:
  pg={'M02':'U3','MS154':'U6'}[x['id']];x['current action']=pg+' · '+M[pg]['action'];x['final bucket']='2'
for name,rows in [('Matrix',mat),('Selections',sel),('Library',lib),('Additions',updates+rest)]:emit(name,rows)
print('rows',len(mat),len(sel),len(lib),len(updates+rest),'manuscripts,shortlist',*[sum(x[k]=='True' for x in sel)for k in ['manuscript','shortlist']])
print('waves',cnt(mat,'wave'),cnt(sel,'final bucket'),cnt(lib,'final bucket'))
fw=(base/'framework.md').read_text()
fw=fw.replace('The 50 units','The 64 units').replace('imply 50 submissions','imply 64 submissions').replace('11 with D10, D11 and the release experiments','11 with F01–F07, D10, D11 and the release experiments')
fw=fw.replace('**The largest change in long-term value is 11.**','**The architectural anchor is 11, now paired with the binary detector and entropy results.**')
fw=fw.replace('**First paper.** Lead with a triangle and a fully specified experiment.', '**First paper.** Open with the unknown continuation in F02 and the height-two example in F03. Show how the critical cover F01, sensitivity correction F04 and the gate results F08 change the answer under different restrictions. Include F05 and F06 as an exact boundary on what this establishes about computation. F07 is this synthesis, with no separate priority claim.')
fw=fw.replace('**W2 packages**','**F08 · Run in parallel.** Send the balanced parity proof and the two-gate witness for independent checking. Compare unrestricted and systematic encoders. First unresolved example to target is levels six and five at seven output bits. Search for a three-gate construction or exclude it. The 14-gate directed cycle concerns a separate function.\n\n**W2 packages**')
fw=fw.replace('The ten-category [submitted-date query](close/recency.log) from 18 December 21:44 to 20 December 21:44 UTC returned [zero publicly indexed records](close/now.xml), with [341 in the previous interval](close/control.xml).','The ten-category [submitted-date query](recency.log) from 18 December 23:19 to 20 December 23:19 UTC returned [zero publicly indexed records](now.xml), with [328 in the previous interval](control.xml).')
fw=fw.replace('**Final time boundary.**','**Search cutoff.**')
fw=fw.replace('@@SELECT@@',str(cnt(sel,'final bucket'))).replace('@@LIB@@',str(cnt(lib,'final bucket')))
for w in '123A':fw=fw.replace('@@W'+w+'@@',', '.join('['+x['code']+'](#p'+x['code']+')'for x in mat if x['wave']==w))
fw=fw.replace('**W2 packages**','**Parallel reviews.** Audit U1 for the passage from a single orbit to arbitrary support. Run U3 against the November fusion formula next. In U2 count fresh preparations even when queries interleave. For U6 verify matched control access. U4 and U5 belong with 11.\n\n**W2 packages**')
P('framework.md').write_text(fw)
def row(x):
 return '| '+' | '.join([x['rank'],f"""[{x['code']} · {x['title']}](#p{x['code']})""",x['verdict']]+[x[k] for k in keys]+[x['readiness'],x['action']])+' |'
def card(x):
 return '<a id="p'+x['code']+'"></a>\n\n### '+x['code']+' · '+x['title']+'\n\n'+'\n\n'.join(x[k] for k in ['formulation','referee finding','comparisons','action'])+'\n\n'+'\n'.join('- **'+k+' '+x[k]+'** '+x[k+' reason']for k in keys)
P('Report.md').write_text(fw.replace('@@TABLE@@','\n'.join(map(row,mat))).replace('@@CARDS@@','\n\n'.join(map(card,mat))).replace('@@LOOKUP@@','See the reader register, including 44 integrated updates and R01–R73.'))