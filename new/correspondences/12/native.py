"""Source generator. The braid register uses current profile values only.
The independent signed path is a fixture, never a source of routing controls."""
import sys,tempfile,subprocess,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from meter import *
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
 return ['model '+name+' { port '+vec(ports)+' case '+vec(['c'+str(i) for i in range(n)])+' compare = '+str([[b(x,y) for y in V] for x in V])+' }']
def build(plan,case):
 bank=next(p for p in banks if p['tag']==plan['tag'] and p['h']==plan['seed'])
 init=tags[bank['tag']]+[bank['h']]
 V=plan['ready'];L0=header('Gate',init)
 a,k=plan['pair'];t=7;U=['p'+str(i) for i in range(9)];M=[]
 for i,x in enumerate(init):
    M.append('w'+str(i));L0.append(f'w{i} = '+lit(x))
 out=[];test=[]
 def let(expr):
    key='f'+str(len(L0));L0.append(key+' = '+expr);return key
 def pair(i,j,hit=True,undo=False):
    key=let('compare('+U[i]+','+U[j]+')');test.append((key,int(hit)))
    U[j]=let('braid(['+U[i]+','+U[j]+'],[0])')
    if hit:
        op=let('enact('+M[i]+',"inv")') if undo else M[i]
        M[j]=let('enact('+op+','+M[j]+')')
 def block(I,w):
    # The interpreter projects a nonempty list to its first element.
    # To expose later coordinates in a value expression use inverse letters.
    x=let('braid('+vec([U[i] for i in I])+','+vec(w)+')')
    U[I[0]]=x
    for j in [1,2]:
        seq=[str(l) for l in range(j-1,-1,-1) for _ in range(5)]
        U[I[j]]=let('braid('+x+','+vec(seq)+')')
 for i,j in bank['ops']+plan['ops']:pair(i,j)
 slots=[V.index(r) for r in H]
 A=slots[0]
 # Extra record in this diagnostic lane. No reference enters the grade meter.
 ref=let('enact('+M[A]+','+M[t]+')')
 initial=M[t]
 base=let(f'compare({U[plan["probe"]]},{U[a]})')
 for j,e in enumerate(case,1):
    if j==5:pair(slots[4],t,False)
    pair(slots[e],t)
    if j in (2,6):
        I=[a,t,k]
        block(I,list(map(str,PULSE)))
        # Two equal turns have identity grade effect. Signed repair verified
        # by meter.py. Here M tracks the clean service independently.
        for _ in range(2):U[t]=let(f'braid([{U[a]},{U[t]}],[0])')
    out.extend(f'compare({U[t]},p{n})' for n in range(8))
 z=let(f'other(compare({U[plan["probe"]]},{U[a]}),{base})')
 L0.append('prediction = '+z)
 # The grade output alone selects a fixed idle or swap word.
 one=let(f'compare({U[slots[0]]},{U[slots[1]]})')
 inv=let(f'other({one},{z})')
 block([a,k,slots[3]],['0' if j=='0' else inv for j in '0000100010001'])
 out.extend(f'compare({U[i]},p{j})' for i in range(9) for j in range(8))
 def residue(x):
    return let(f'enact(enact(enact({ref},"inv"),enact({M[A]},{x})),"sign")')
 r=residue(M[t])
 fault=let(f'enact(word("-IIIIIIII"),{M[t]})')
 s=residue(fault)
 # Rebuild an actor A along a different expression D*(D*A), or
 # negate it once, or negate it for both occurrences. D squares to +1.
 alt=let(f'enact({M[slots[3]]},enact({M[slots[3]]},{M[A]}))')
 minus=let(f'enact(word("-IIIIIIII"),{M[A]})')
 rr=[]
 for mode in range(3):
    T=initial;seen=False
    for e in case:
        a0=M[slots[e]]
        if e==0:
            if mode==0:a0=alt
            elif mode==2 or not seen:a0=minus
            seen=True
        T=let(f'enact({a0},{T})')
    rr.append(residue(T))
 L0.append('read substitutions = '+vec(rr))
 # Sign target contains both opposite cases independently of order.
 L0+=['read ordinary = [prediction,prediction]',f'read literal = [{r},{s}]',
      'read worlds = [0,1]','read replacement = ['+r+','+rr[0]+']',
      'refute covers(ordinary,worlds)','prove covers(literal,worlds)','refute covers(replacement,worlds)']
 # Both conditional continuations are evaluated, including the non-selected one.
 for j,orig in enumerate([M[t],fault]):
    T=orig
    for i in [0,1,2]*2:T=let(f'enact({M[slots[i]]},{T})')
    L0.append('fix'+str(j)+' = '+T)
 L0+=['old = '+initial,'returned = '+M[t],'inserted = '+fault]
 for i,j in reversed(bank['ops']+plan['ops']):pair(i,j,True,True)
 out.extend(f'compare({U[i]},p{j})' for i in range(9) for j in range(8))
 L0+=['read grades = '+vec(out)]
 return '\n'.join(L0)+'\n',test,init,V
def shift(tag):
 s=tags[tag]
 zed=[z for z in range(256) if all(not b(z,h) for h in H)]
 F=header('Shift',s);F+=['zero = other(p0,p0)']
 def grade(x):
    k=next(j for j in range(256) if reduce(xor,[v for i,v in enumerate(s) if j>>i&1],0)==x)
    w='zero'
    for i in range(8):
        if k>>i&1:w=f'other({w},p{i})'
    return w
 O=[];ans=[]
 for n,z in enumerate(zed):
    for j,a in enumerate(H):F.append(f'h{n}g{j} = '+grade(a^z))
    t='p7';x=128
    for j,a in enumerate(H):
        y=a^z;z0=f'h{n}g{j}'
        O.append(f'compare({z0},{t})');ans.append(b(y,x))
        if not b(y,x):break
        x^=y;F.append(f'r{n}g{j} = turn({z0},{t})');t=f'r{n}g{j}'
    for j in ([1,3,4,7] if tag=='E' else [1,2,4,7]):
        O.append(f'compare(h{n}g0,p{j})');ans.append(b(s[j],36^z))
 F+=['read hits = '+vec(O)]
 return '\n'.join(F)+'\n',ans
def file(name,src):
 p=Path(name+'.obl')
 if '--write' in sys.argv:p.write_text(src)
 assert p.read_text()==src
if __name__=='__main__':
 digest=hashlib.sha256();N=0
 for plan in json.load(open('plans.json'))[:10]:
    for w,g,s in fibre():
        src,test,init,V=build(plan,w)
        digest.update(src.encode())
        if plan['seed']==96 and w[:5]==[0,1,2,3,3]:
            file(plan['tag']+('Negative' if s else 'Positive'),src)
        if len(sys.argv)>1:
            v,n,count=run(src)
            assert n==3 and all(v[k]==a for k,a in test)
            assert v['substitutions']==[s,1-s,s]
            assert v['prediction']==s and v['literal']==[s,1-s]
            assert v['old']==v['fix'+str(1-s)] and v['old']==v['inserted' if s else 'returned']
            assert v['grades']==[b(x,y) for x in g[1:]+V+init for y in init[:8]]
            _,n2,_=run(src,True);assert n2==3;N+=1
    print(plan['tag'],plan['seed'],count if len(sys.argv)>1 else 'generated')
 for tag in tags:
    src,ans=shift(tag);file(tag+'Shift',src)
    digest.update(src.encode())
    if len(sys.argv)>1:assert run(src)[0]['hits']==ans
 print('PASS corpus',digest.hexdigest(),'reversal pairs',N)
