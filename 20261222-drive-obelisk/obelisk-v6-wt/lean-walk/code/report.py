"""Read kernel evidence, index theorem statements and follow local references."""
import csv, re, json, os, sys, collections as C, pathlib, html, base64, gzip
from pathlib import Path
here=Path(__file__).resolve().parent.parent
os.chdir(here)
data=here/'data'
repo=here.parent.parent/'obelisk-v6'
def read(f): return [json.loads(l) for l in (data/f).open()]
def save(f,cols,rows):
    with (data/f).open('w',newline='') as out:
        w=csv.writer(out);w.writerow(cols.split());w.writerows(rows)
def guards(file):
    s=file.read_text()
    it=re.finditer(r"^- `([^`]+)` \(axioms: ([^;\n)]+)([^\n]*)\)\n\n  ```lean\n([\s\S]*?)\n  ```",s,re.M)
    loc,line=0,1
    for m in it:
        line+=s.count('\n',loc,m.start()); loc=m.start()
        name,ax,tags,sig=m.groups()
        yield name,([] if ax=='none' else ax.split(', ')),tags.strip('; '),re.sub('^  ','',sig,flags=re.M),line
live={n:(a,t,s,l) for n,a,t,s,l in guards(repo/'WALL.md')}
archive=list(guards(repo/'archive/PROVED-archive.md'))
assert len(live)==10990 and len(archive)==6751
raw=read('kernel.ndjson')
k={}
for r in raw:
    n=r['name']
    if n in k:
        previous=k[n]
        for b in ['deps','typeDeps','hyp','result','axioms']:
            r[b]=sorted(set(r[b]+previous[b]))
    k[n]=r
for n,(a,t,s,l) in live.items():
    assert n in k and k[n]['args'] is not None,n
    assert set(a)==set(k[n]['axioms']),(n,a,k[n]['axioms'])
assert all(set(x['axioms'])<={'propext','Classical.choice','Quot.sound'} and x['kind']!='axiom' for x in raw)
tags={n:t for n,(a,t,s,l) in live.items() if t}
groups=['cited hypothesis','external certificate','external conjecture']
counts={key:sum(key in t for t in tags.values()) for key in groups}
print(len(tags),counts)
assert len(tags)==82
drops={x['id']:x for x in read('all-drops.ndjson')}
idx=lambda x:[a['index'] for a in (x['args'] or []) if a['premise'] and a['proof'] is False and a['later'] is False]
assert {n:idx(k[n]) for n in live if idx(k[n])}=={n:d['dropped'] for n,d in drops.items()}
sidePaths=['control','../disagreement-bridge/input','../disagreement-bridge','../obelisk-native','../obelisk-native/triality','../otherness','../minimum-recovery/from-otherness','../charge-recovery','../forcing/named']
def source(m):
    key=m.replace('.','/')+'.lean'
    for root in [repo/'core',repo,*map(Path,sidePaths)]:
        if (root/key).is_file():return os.path.relpath(root/key)
    raise ValueError(m)
paths={m:source(m) for m in sorted({x['module'] for x in raw})}
def loc(n):return [paths[k[n]['module']],k[n]['line']]
special='Anon.Population.criterion Anon.Population.calibrated Anon.Population.iff_fan Anon.Population.iff_design Anon.Population.optimal Anon.Fan.necessary Anon.Fan.rectangle Anon.Fan.device_gain Anon.Fan.impossible Anon.Fan.no_alignment Anon.Fan.tuned_corners Anon.Fan.same_direction Anon.Fan.iff_design Anon.Fan.optimal Anon.Fan.legal Anon.Fan.interior Anon.network Anon.optimal Anon.iff_design Pooled.radius Pooled.overlap Pooled.decode Pooled.single_height Pooled.forced_weights Pooled.minimal Pooled.sharp Pooled.generic_failure OneSite.eliminate TwoSides.jointly FormOverlap.on_record Overlap.supports DisagreementBridge.Tail.recover_histogram DisagreementBridge.Relative.no_common_unitary NativeJoin.endpoint_iff_turn'.split()
def closure(n):
    q=C.deque([[n]]); seen={}
    while q:
        path=q.popleft()
        last=path[-1]
        if last in seen:continue
        seen[last]=path
        for dep in sorted(k[last]['deps']):
            if dep not in seen: q.append(path+[dep])
    return seen
reach={n:closure(n) for n in special}
focus=set().union(*(set(reach[t]) for t in special[:5]))
branches=C.defaultdict(list)
links=[];sizes=[]
for root,tree in reach.items():
    ext=sorted(set(tree)&set(tags)); removed=sorted(set(tree)&set(drops))
    sizes.append([root,len(tree),sum(s in live for s in tree),len(ext),len(removed), ' '.join(ext), ' '.join(removed)])
    for n,seq in tree.items():
        branches[n].append(root)
        links.append([root,n,*loc(n),k[n]['kind'],len(seq)-1,' → '.join(seq),tags.get(n,''),n in drops])
print('roots',sizes[:5], 'focus',len(focus))
save('reach.csv','root name file line kind distance shortest_reference_path wall_external premise_removed',links)
save('reach-summary.csv','root declarations live_theorems external_count replayed_count external_names replayed_names',sizes)
save('external.csv','name file line WALL_line input statement',([n,*loc(n),live[n][3],t,live[n][2]] for n,t in tags.items()))
witnesses={'generators_anticommute':('same_generator',12,'A generator compared with itself has zero sign difference.'),
 'proper_abelian':('full_group',20,'The full quaternion group is a nonabelian subgroup.'),
 'share_one_unbounded':('same_iteration',24,'An admissible off-port start exists. At two equal iteration indices the vectors coincide.'),
 'sq_one_iff':('excluded_element',34,'The excluded element squares to the identity but lies outside K3.'),
 'separated':('same_state',37,'No word separates a state from itself.'),
 'back':('all_false_marks',44,'Choose one true cover bit and all three marks false. The output has no true bit.'),
 'third_unique':('different_colours',50,'Once the entire exclusion premise is dropped, the proposed remaining colors can be 0 and 1.')}
prem=[];removed=[];theorems=[];app=[];ng=[]
def csvstr(x):return ', '.join(sorted(set(x)))
def flag(x):return {True:'yes',False:'no',None:'unknown'}[x]
def add(group,name,path,line,sig,note,extra=''):
    app.append([group.split(),name,path,line,sig,note,extra])
for n in [*live,*sorted(n for n,x in k.items() if n not in live and x['args'] is not None)]:
    x=k[n]; rec=live.get(n)
    name='live' if rec else 'research'
    sig=rec[2] if rec else x['sig']
    hyp=csvstr(x['hyp']); goal=csvstr(x['result'])
    ax=csvstr(x['axioms']);tag=tags.get(n,'')
    group=[name]; pieces=[]; caption=[]
    if n in focus:group.append('fraction')
    if n in special:group.append('start')
    if hyp: group.append('hyp');caption.append('Input · '+hyp)
    if goal:group.append('result');caption.append('Result · '+goal)
    if tag:
        group.append('external');pieces.append(tag.replace('**','').replace('`',''))
    for a in x['args']:
        d=a['index'] in drops.get(n,{}).get('dropped',[])
        neg=csvstr(a['negative'])
        row=[n,*loc(n),a['index'],a['arg'],a['text'],neg,a['instance'],a['premise'],flag(a['proof']),flag(a['later']),d,n in focus]
        prem.append(row)
        if neg:
            why='Occurs in this proof. Necessity is untested.'
            if d:why='Removed and kernel checked.'
            if a['proof'] is None:
                w,ln,reason=witnesses[n.rpartition('.')[2]]
                assert 'Walk.Witnesses.'+w in (data/'witnesses.log').read_text()
                group.append('witness')
                why=f'Deletion refuted by code/Witnesses.lean line {ln}. {reason}'
                pieces.append(why)
            if n in focus:
                group.append('five')
                wc,ln,ex={
                  'Anon.Fan.device_gain':('gain_without_ne',18,'Removable by a new proof. A fair coin gives the required zero gain.'),
                  'Anon.Fan.exists_device':('no_nonzero_gain',31,'Deletion fails. Perpendicular coordinate axes rule out nonzero gain.'),
                  'Anon.Fan.of_affine':('zero_fan',44,'Deletion fails. A constant detector loses the two distinct legal fractions.'),
                  'Anon.recover_affine':('zero_affine',54,'Deletion fails. A zero slope sends different real targets to one output.'),
                  'Anon.flat':('constant_target',62,'Deletion fails. A constant target is recovered even by a varying readout.')}[n]
                assert 'Walk.Five.'+wc in (data/'five.log').read_text()
                why=ex+f' See code/Five.lean line {ln}.'
                pieces.append(why)
            ng.append(row+[why])
        if d:
            removed.append(row)
            if neg: group.append('negdrop')
            pieces.append('Removed #'+str(a['index'])+'  '+a['arg']+'  '+a['text'])
        elif neg:
            pieces.append('Input #'+str(a['index'])+'  '+a['text']+'  ·  proof occurrence '+flag(a['proof'])+'  ·  later type '+flag(a['later']))
    if n in drops:
        group.append('drop'); pieces.append('Rechecked type\n'+drops[n]['type'])
    theorems.append([name,n,*loc(n),hyp,goal,tag,ax,n in focus,sig])
    if n in branches:pieces.append('Used by  '+', '.join(branches[n]))
    pieces.append('Lean axioms  '+(ax or 'none'))
    add(' '.join(dict.fromkeys(group)),n,*loc(n),sig,'   /   '.join(caption),'\n\n'.join(pieces))
for n,a,t,s,l in archive:
    add('archive',n,'../../obelisk-v6/archive/PROVED-archive.md',l,s,'Archived statement',t+'\nListed axioms  '+(', '.join(a) or 'none'))
    theorems.append(['archive',n,'../../obelisk-v6/archive/PROVED-archive.md',l,'not extracted','not extracted',t,', '.join(a),'',s])
cols='name file line binder_index binder text negation instance proposition proof_occurrence later_type_occurrence removed fraction_path'
save('negatives.csv',cols+' verdict',ng)
save('fraction-negatives.csv',cols+' verdict',[r for r in ng if r[-2]])
save('premises.csv',cols,prem);save('removed.csv',cols,removed);save('removed-negative.csv',cols,[r for r in removed if r[6]])
save('theorems.csv','group name file line input_negation output_negation external marked_axioms fraction_path statement',theorems)
assert not any('sorryAx' in (data/f).read_text() or 'error:' in (data/f).read_text() for f in ('witnesses.log','five.log','kernel.log','extra.log','replay.log'))
assert len(ng)==1454 and sum(x[-2] for x in ng)==5
assert sum('Deletion refuted' in x[-1] for x in ng)==7
assert set(line.split()[-1] for f in ('extra.log','replay.log') for line in (data/f).read_text().splitlines() if line.startswith('Checking ')) <= set(paths)
print('premises',len(prem),'removed',len(removed),'negative',sum(bool(r[6]) for r in removed))
print('live negative',sum(bool(k[n]['hyp'] or k[n]['result']) for n in live))
for g in ['live','research','archive','hyp','result','fraction','start']:
    print(g,sum(g in r[0] for r in app))
first={}
for r in csv.DictReader(open(data/'paths.csv')):first.setdefault(r['sha256'],r)
for line in open(data/'source.ndjson'):
    zone,rel,ln,t,words,txt,hint,start,digest=json.loads(line)
    if t=='language feature': continue
    root=first[digest]['root']
    path=os.path.relpath(Path(root)/rel)
    label={'negation in code':'notation','negative name or tactic':'names','negation in text':'prose','trust token':'trust','trust in text':'comments'}[t]
    w=', '.join(tok for tok,i in words)
    add(label,w+'   ·   '+Path(path).name,path,ln,txt,zone+'   /   '+t,('Nearest declaration hint  '+hint if hint else '')+'\nSHA256  '+digest)
app.sort(key=lambda r:(special.index(r[1]) if r[1] in special else 100,r[2],r[3]))
summary=dict(kernel_records=len(raw),unique_names=len(k),modules=len({r['module'] for r in raw}),live=len(live),archived=len(archive),tags=counts,external=len(tags),removed=len(removed),removed_neg=sum(bool(r[6]) for r in removed),focus=len(focus),live_negative=sum(bool(k[n]['hyp'] or k[n]['result']) for n in live),live_input=sum(bool(k[n]['hyp']) for n in live),live_result=sum(bool(k[n]['result']) for n in live),external_reached=sorted(focus&set(tags)),replayed_reached=sorted(focus&set(drops)),reader=C.Counter(g for r in app for g in r[0]))
(data/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
template=Path('code/template.html')
if template.exists():
    payload=json.dumps(app,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
    Path('index.html').write_text(template.read_text().replace('@@DATA@@',payload))
