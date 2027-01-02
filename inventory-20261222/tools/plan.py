# Decide the new place of every tracked file. Prints old<TAB>new for whole folders/files.
import sys,os,re,csv,subprocess,collections
S,REPO=sys.argv[1:3]; sys.path.insert(0,S+'/scripts')
from topics import topic
os.chdir(REPO)
tracked=[p for p in subprocess.run(['git','ls-files','-z'],capture_output=True,text=True).stdout.split('\0') if p]
title={r['item']:r['title of main document'] for r in csv.DictReader(open('inventory-20261222/items.csv'))}
P='20261222-'
L='1-obl-language/';C='2-core-and-proofs/';ST='3-studies/';X='4-outside-problems/';V='5-conversations/';O='6-older/';B='7-background/'
T={'Exchange, witnesses and observers':'exchange-and-witnesses','Otherness and first principles':'otherness','Memory, records and recovery of information':'memory-and-records','Gravity and charge':'gravity-and-charge','P vs NP and computation cost':'computation','Outside open problems and papers':'outside-problems','.obl language':'obl-language','Whole-picture notes and reviews':'whole-picture-and-reviews','Conversations and recovery':'whole-picture-and-reviews','Apps and local tools':'apps-and-tools','Observatory (background only)':'observatory-NOT-AUTHORITATIVE','Not sorted by topic yet':'not-placed'}
FIX={}
def f(t,s):
    for k in s.split(): FIX[k]=t
f('gravity-and-charge','five-circles gravity-orthogonality gravity-fusion gravity-identity gravity-complexity')
f('otherness','geometry independent-realization logical-calculus occurrence occurrence-independence-20261218 disjoint-productions difference-of-differences otherness-computation otherness-capacity comparison-sufficiency a-theorem a-theorem-01a267c5 absence-multiplicity lean-walk stripped-01a288cc kappa-counterexample substrate-29078')
f('exchange-and-witnesses','five-01a290db gamma-growth-01a2913b gamma-joint-01a2913b law-29199 remainder-29199 typing-01a290db complete-01a2915b confluence-01a2915b projector-01a2915b separate-01a2915b endogenous-01a2915b categorical-overlap-14b1973 public-prediction cell-and-milieu gamma-frontier-01a2913b frontier-01a290db witness-frontier parity-frontier wave-function-01a288e6 wave-function-01a288f9 wave-function-01a28906 self-admit-29199')
f('memory-and-records','grouping opposite-pooling context-1220 ent-orth-cost quotient-3e80 echo-rigidity-3e80')
f('computation','commutation-elimination selection-01a2913b execution prior-art-2026-12-12 hc4-obl-compose')
f('obl-language','reground-29199 native-formation-3e80 exchange-concordance-285a9')
f('outside-problems','location-completion')
f('whole-picture-and-reviews','convergence-29203 vigilant-disposition-2026-12-19-v8 derivations-01a28a52 theorem-audit-2026-12-12 frontier-dec20-01a2913b higher-frontier-dec18 obelisk-foundational-attack-2026-12-19 tonight-theorems otherness-collected-2148 local-01a289f0 codex-composition-audit weave-third-01a28a52 prior-art-2026-12-11 synthesis-3e80-ports')
f('apps-and-tools','obelisk-3d-01a288d0')
f('otherness','obeliskal-theory three-01a2913b repair-lattice')
f('obl-language','arkenos-source-3e80')
f('not-placed','output tmp')
def key(n):
    n=re.sub(r'\.parts$|\.sha256$','',n); n=re.sub(r'\.zip$','',n)
    n=re.sub(r' \d+$','',n); 
    n=n[8:] if n.startswith('Obelisk-') else n
    return n.lower()
WT=P+'repo-obelisk-research-20261220/sources/worktree/'; DW=P+'drive-obelisk/obelisk-v6-wt/'
port=sorted({p[len(WT):].split('/')[0] for p in tracked if p.startswith(WT)}); drv=sorted({p[len(DW):].split('/')[0] for p in tracked if p.startswith(DW)})
ALIAS={'joint-record-memory':'joint-record-memory','light-and-cell':'light-inquiry','forcing-with-exchanges':'forcing','from-otherness':'otherness','otherness-tie':'otherness','native':'obelisk-native','memory-from-composition-v2':'memory-from-composition','memory-from-composition-v3':'memory-from-composition','gravity-five-circles':'gravity-five-circles'}
topicof={}
for base,names in ((WT,port),(DW,drv)):
    for n in names:
        k=ALIAS.get(key(n),key(n))
        if k in topicof: continue
        if k in FIX: topicof[k]=FIX[k]; continue
        i=base+re.sub(r'\.parts$|\.sha256$','',n); t=topic(i,title.get(i,'')); topicof[k]=T.get(t,'not-placed')
latest={ALIAS.get(key(n),key(n)) for n in port}; dfold={ALIAS.get(key(n),key(n)) for n in drv if not re.search(r'\.(zip|parts|sha256)$',n)}
def study(n,drive):
    k=ALIAS.get(key(n),key(n)); 
    if k in('chatgpt-intake','operational-transgression','priority1-closures'): return C+'earlier/drive-obelisk-v6-wt/'+n
    if k.startswith('core-') or k.startswith('local-1'): return ST+'apps-and-tools/earlier/'+n
    z=bool(re.search(r'\.(zip|parts|sha256)$',n)); d=ST+topicof[k]+'/'
    if drive and (k in latest or (z and k in dfold)): return d+'earlier/'+n
    return d+n
DO=P+'drive-obelisk/'; M=P+'this-mac/'
def place(p):
    a=p.split('/'); t=a[0]
    if t in('AGENTS.md','CLAUDE.md','COLLECTION-LOG.md','rejoin.sh','.gitignore') or t.startswith('inventory-'): return p,p
    if len(a)==1 and p.endswith('.sha256'): return p,'inventory-20261222/original-checksums/'+p
    if p.startswith(WT): n=p[len(WT):].split('/')[0]; return WT+n,study(n,False)
    if p.startswith(DW): n=p[len(DW):].split('/')[0]; return DW+n,study(n,True)
    if p.startswith(DO):
        n=a[1]; s=DO+n
        if n.startswith(('obelisk_expression_session','obelisk_session_c_0b90')): return s,L+n
        if n.startswith('obelisk-v7-wave8'): return s,C+n
        if n.startswith('obelisk-survey'): return s,B+('' if 'v3' in n else 'earlier/')+n
        return s,X+n
    if t==M[:-1]:
        s='/'.join(a[:2])
        if a[1]=='claude-science': return s,C+'earlier/claude-science'
        if a[1]=='downloads' and a[2] in('obelisk-handoff.zip','obelisk-five-paths-handoff.zip'): return '/'.join(a[:3]),C+'earlier/'+a[2]
        return s,O+'this-mac/'+a[1]
    r={'repo-obelisk-obl-foundations':L,'repo-oblsk':L,'repo-obelisk-v6':C+'earlier/','repo-obelisk-v7-ship':C,'repo-obelisk-palomar':C,'repo-obelisk-research-20261220':X,'codex-recovery-additions':V,'codex-recovery-master-drive-latest':V+'','drive-exports-obelisk-parts':V,'observatory-context-NOT-AUTHORITATIVE':B}
    n=t[len(P):]
    if n=='repo-obelisk-v6': return t,C+t
    return t,(r[n] if n in r else O)+t
mv={}
for p in tracked:
    o,n=place(p); assert mv.setdefault(o,n)==n,(o,n,mv[o])
new=[ (n+p[len(o):]) for p in tracked for o,n in [place(p)]]
assert len(set(new))==len(tracked),[x for x,c in collections.Counter(new).items() if c>1][:5]
assert len({x.lower() for x in new})==len({x.lower() for x in tracked}),'case clash'
with open(S+'/moves.tsv','w') as g:
    for o,n in sorted(mv.items()):
        if o!=n: g.write(o+'\t'+n+'\n')
if __name__=='__main__':
    print(len(tracked),'files',len(mv),'moves; longest path',max(map(len,new)))
    c=collections.Counter(); names=collections.defaultdict(list)
    for o,n in mv.items():
        b=n.split('/'); q='/'.join(b[:2]) if b[0]=='3-studies' else b[0]
        c[q]+=1; names[q+('/earlier' if '/earlier/' in n else '')].append(b[-1])
    for k in sorted(names): print('\n',k,len(names[k]), ' ; '.join(names[k]) if 'not-placed' in k or not k.startswith('3-') or 'apps' in k or 'gravity' in k else '')
