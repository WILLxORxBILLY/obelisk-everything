"""Source generator. The braid register uses current profile values only.
The independent signed path is a fixture, never a source of routing controls."""
import sys,tempfile,subprocess,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
def vec(x):return '['+','.join(x)+']'
def lit(a):
 def string(m,s):return ''.join(s if m>>i&1 else 'I' for i in range(8))
 return 'word("'+string(a,'X')+'","'+string(L[a],'Z')+'")'
def run(src,rev=False):
 if rev:src=src.replace('prove covers','TEMP covers').replace('refute covers','prove covers').replace('TEMP covers','refute covers')
 with tempfile.TemporaryDirectory() as d:
    p=Path(d)/'Bank.obl';p.write_text(src)
    z=subprocess.run([sys.argv[1],'run',str(p)],capture_output=True)
    if not z.stdout:raise ValueError(z.stderr.decode()[:400])
    r=json.loads(z.stdout)['payload']
    assert r['input']['source_sha256']==sha(src)
    R=r['result']
    assert R['all_satisfied']!=rev and all(j['satisfied']!=rev for j in R['judgments'])
    return R['values'],len(R['judgments']),R['occurrences']['total_leaf_occurrences']
def sha(s):return hashlib.sha256(s.encode()).hexdigest()
def header(name,V,n=2):
 ports=['p'+str(i) for i in range(len(V))]
 return ['model '+name+' { port '+vec(ports)+' case '+vec(['c'+str(i) for i in range(n)])+' compare = '+str([[hit(x,y) for y in V] for x in V])+' }']
def build(tag,m,w,f,late):
 V=tags[tag];U=['p'+str(i) for i in range(8)]
 lines=header('Original',V)
 def let(rhs):
    k=f'w{len(lines)}';lines.append(k+' = '+rhs);return k
 def prod(a,b):return let(f'enact({a},{b})')
 def inverse(a):return prod(a,'"inv"')
 def sign(a):return prod(a,'"sign"')
 def diff(a,b):return sign(prod(inverse(a),b))
 def cmp(a,b):return let(f'compare({a},{b})')
 def demand(name,x):lines.append('read '+name+' = '+vec(x))
 unit=let('word("IIIIIIII")');minus=let('word("-IIIIIIII")')
 M=[let(lit(x)) for x in V]
 M=[prod(minus,v) if m>>i&1 else v for i,v in enumerate(M)]
 start=M[:]
 hits=[]
 def move0(i,j,undo=False,silent=False):
    hits.append(cmp(U[i],U[j]))
    U[j]=let(('other' if silent else 'turn')+'('+U[i]+','+U[j]+')')
    M[j]=prod(M[j],inverse(M[i]) if undo else M[i])
 U.append(let('produce(p0,p1)'));M.append(prod(M[0],M[1]))
 # Silent turn and produce are both inadequate. Compare to all roots.
 d=let('turn(p6,'+U[8]+')');z=let('produce(p6,'+U[8]+')')
 move0(6,8,silent=True)
 demand('silent',[cmp(k,'p'+str(i)) for k in (d,z,U[8]) for i in range(8)])
 for i,j in ops[tag]:move0(i,j)
 S=[grades(enter(tag,0)).index(x) for x in H]
 n=N(tag)
 x=M[7];W=prod(x,M[n]);A=prod(x,M[6]);first=sign(x)
 alt=x;once=x;twice=x
 for k,t in enumerate(w):
    if k==4:
        hits.append(cmp(U[S[4]],U[7]))
        U[7]=let('turn('+U[S[4]]+','+U[7]+')')
    i=S[t];actor=M[i]
    alt=prod(alt,prod(prod(actor,M[5]),M[5]) if k==0 else actor)
    once=prod(once,prod(minus,actor) if k==0 else actor)
    twice=prod(twice,prod(minus,actor) if w[0]==t else actor)
    move0(i,7)
 if f:M[7]=prod(M[7],minus)
 Y=M[7];Z=prod(Y,M[n])
 bit=diff(W,Z)
 temporal=let('other('+first+','+sign(Y)+')')
 demand('answers',[bit,temporal,diff(A,prod(Y,M[6]))])
 demand('substitutions',[diff(x,v) for v in (alt,once,twice)])
 demand('binding',[diff(alt,twice),diff(alt,once)])
 demand('twin',[diff(x,alt),diff(x,twice)])
 # Conditional inverse/forward selected by the actual equal-grade comparison.
 if late:Z=prod(Z,minus)
 result=prod(Z,'read(['+inverse(M[n])+','+M[n]+'],'+bit+')')
 mismatch=diff(W,prod(result,M[n]))
 corrected=prod(result,'read(['+unit+','+minus+'],'+mismatch+')')
 demand('guard',[diff(x,result),mismatch,diff(x,corrected)])
 M[7]=corrected
 for i,j in reversed(ops[tag]):move0(i,j,True)
 move0(6,8,True,True)
 demand('child',[diff(M[8],prod(M[0],M[1]))])
 demand('restored',[diff(a,b) for a,b in zip(start,M)])
 demand('grades',[cmp(a,'p'+str(j)) for a in U for j in range(8)])
 demand('contacts',hits)
 lines+=['read both = [0,1]','prove covers(binding,both)','refute covers(twin,both)','read repaired = ['+diff(M[0],start[0])+','+diff(M[7],start[7])+']','refute covers(repaired,both)']
 return '\n'.join(lines)+'\n'
if __name__=='__main__':
 dig=hashlib.sha256();total=rev=0
 for tag in tags:
    counts=[]
    for i,(w,s) in enumerate(words()):
        for f,late in product(range(2),repeat=2):
            m=(i*73+f*151+late*31)%256
            src=build(tag,m,w,f,late)
            dig.update(src.encode())
            if label(w) in ['ABCDDABC','ABCDDCBA'] and (f,late) in [(0,0),(1,1)]:
                p=Path(tag+label(w)+('Fault' if f else '')+'.obl')
                if '--write' in sys.argv:p.write_text(src)
                assert src==p.read_text()
            if len(sys.argv)>1:
                v,k,c=run(src);counts.append(c)
                assert k==3 and v['answers']==[s^f]*3 and v['guard']==[late,late,0]
                assert v['substitutions']==[s,s^1,s] and v['child']==[0] and v['restored']==[0]*8
                assert v['contacts']==[0]+[1]*9+[0]+[1]*9+[0]
                assert v['grades']==[hit(a,b) for a in tags[tag]+[3] for b in tags[tag]]
                assert v['silent']==[hit(a,b) for a in [3,0,67] for b in tags[tag]]
                total+=1
                assert run(src,True)[1]==3
                rev+=1
    if counts:print(tag,'occurrences',min(counts),max(counts))
 print('PASS',dig.hexdigest(),total,'inversions',rev)
