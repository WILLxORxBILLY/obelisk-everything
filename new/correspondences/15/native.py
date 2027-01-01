import sys,tempfile,subprocess,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from physical import *
def vec(x):return '['+','.join(x)+']'
def lit(a):
 def string(m,s):return ''.join(s if m>>i&1 else 'I' for i in range(8))
 return 'word("'+string(a,'X')+'","'+string(L[a],'Z')+'")'
def run(src,rev=False):
 if rev:src=src.replace('prove ','ZZ ').replace('refute ','prove ').replace('ZZ ','refute ')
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
import split
def put(a):
    k='s'+str(len(lines));lines.append(k+' = '+a);return k
def other(a,b):return put('other('+a+','+b+')')
def change(a,b):return put('change('+a+','+b+')')
def comp(a,b):return put('compare('+a+','+b+')')
def prod(a,b):return put('enact('+a+','+b+')')
def iv(a):return prod(a,'"inv"')
def sign(a):return prod(a,'"sign"')
def write(n,X):lines.append('read '+n+' = '+vec(list(map(str,X))))
def done():return '\n'.join(lines)+'\n'
def verify(name,src,values):
    global instances,total
    if name:
        p=Path(name+'.obl')
        if '--write'in sys.argv:p.write_text(src)
        assert p.read_text()==src
    instances+=1;digest.update(src.encode())
    count=sum(l.startswith(('prove ','refute '))for l in src.splitlines());total+=count
    if len(sys.argv)>1:
        v,n,o=run(src)
        assert all(v[k]==r for k,r in values.items())and n==count,(name,count,n)
        run(src,True)
def testgate(r,reverse):
    global lines
    t,a,x=r['tag'],r['a'],r['x']
    V=bank(t,a,x);p=r['cold']
    if reverse:move(V,a,7)
    rows=proposals(V,a,p)
    lines=header('Edges',V,len(rows))
    one=comp('p'+str(a),'p7')
    Y=[];Z=[];target=[];actual=[]
    for pair,st,v,good in rows:
        G=['p'+str(i)for i in range(9)]
        if pair:
            i,j=pair;G[j]=put('turn('+G[i]+','+G[j]+')')
        vals=[]
        for mask0 in p[1:3]:
            group=reduce(other,[g for i,g in enumerate(G) if mask0>>i&1])
            z=comp(G[7],group);vals.append(other(z,one)if reverse else z)
        Y.append(vals[0]);Z.append(vals[1]);target.append(good);actual.append(change(*vals))
    for n,vals in [('first',Y),('second',Z),('goal',target),('joint',actual)]:write(n,vals)
    lines+=['refute covers(first,goal)','refute covers(second,goal)','prove force(first,1,goal,"free")',
            'prove force(second,1,goal,"free")','prove covers([first,second],goal)','prove derive([first,second],goal)',
            'prove force(joint,1,goal,1)','prove force(joint,0,goal,0)','refute force(joint,1,goal,0)']
    v={'joint':target,'first':[(y&1)^reverse for _,_,y,_ in rows],'second':[(y>>1)^reverse for _,_,y,_ in rows]}
    verify((t+('Pop'if reverse else 'Push')) if x==128 and a==6 else '',done(),v)
def chart(r):
    global lines
    t,a,x,j,p=r['tag'],r['a'],r['x'],r['j'],r['path']
    V=bank(t,a,x)
    lines=header('Isolation',V)
    one=comp('p'+str(a),'p7')
    neg=put('word("-IIIIIIII")')
    G=['p'+str(i)for i in range(9)]
    M=[put(lit(h&255))for h in V];S=M[:]
    R=V[:];undo=[]
    for n,(i,l) in enumerate(p):
        G[l]=other(G[l],G[i])if n==len(p)-1 else put('turn('+G[i]+','+G[l]+')')
        reverse=bool(i==7 and hit(R[a],R[l]))
        M[l]=prod(M[l],iv(M[i]) if reverse else M[i])
        undo.append((i,l,reverse))
        signed_move(R,i,l,reverse,int(n!=len(p)-1))
    out0=comp(G[7],G[j]);G[7]=put('turn('+G[a]+','+G[7]+')');out1=comp(G[7],G[j])
    write('pulse',[out0,out1])
    base=prod(M[7],M[a]);control=prod(M[j],M[a])
    tests=[]
    for y in [base,prod(base,neg)]:
        d=sign(prod(iv(control),y));tests.append(other(d,one) if r['offset'] else d)
    write('detect',tests)
    roots=S[:];M[7]=base;S[7]=prod(S[7],S[a]);undo.append((a,7,False))
    Q=stage(V,a,p);move(Q,a,7)
    for n,(i,l)in enumerate(reversed(p)):
        if i!=7:
            undo.append((i,l,True));M[l]=prod(M[l],iv(M[i]));signed_move(Q,i,l,True,int(n!=0))
        elif hit(Q[a],Q[l]):
            undo.extend([(a,l,False),(7,l,True)]);M[l]=prod(prod(M[l],M[a]),iv(M[7]));signed_move(Q,a,l);signed_move(Q,7,l,True)
        else:
            undo.extend([(7,l,False),(a,l,False)]);M[l]=prod(prod(M[l],M[7]),M[a]);signed_move(Q,7,l);signed_move(Q,a,l)
    write('restored',[sign(prod(iv(i),l))for i,l in zip(S,M)])
    for i,l,b in reversed(undo):M[l]=prod(M[l],M[i] if b else iv(M[i]))
    write('back',[sign(prod(iv(i),l))for i,l in zip(roots,M)])
    write('truth',[0,1]);lines+=['prove force(pulse,0,truth,0)','prove force(pulse,1,truth,1)','prove covers(detect,truth)']
    verify(t+'Chart' if a==6 and x==128 else '',done(),{'pulse':[0,1],'detect':[0,1],'restored':[0]*9,'back':[0]*9})
def receipt():
    global lines
    for p,g in product(split.part,range(4)):
        lines=header('Receipt',[1,2],10)
        zero=comp('p0','p0');one=comp('p0','p1')
        z=[zero,one]
        raw=[z[p>>j&1]if j<6 else zero for j in range(9)]
        for i,m in enumerate((75,385)):
            for j in range(9):
                if m>>j&1:raw[j]=other(raw[j],z[g>>i&1])
        accepted=[]
        for bad in range(-1,9):
            y=raw[:]
            if bad!=-1:y[bad]=other(y[bad],one)
            # Two flags for a nonempty prefix and at least two. Majority recurrence.
            any1=y[0];many=zero
            for b in y[1:]:
                carry=change(any1,b)
                many=other(many,change(other(any1,many),b))
                any1=other(other(any1,b),carry)
            accepted.append(other(one,many))
        write('accept',accepted);write('expected',[int(g==p==0)]*10)
        lines+=['prove covers(accept,expected)','prove force(accept,'+str(int(g==p==0))+',expected,'+str(int(g==p==0))+')']
        verify('Receipt' if (p,g)==(7,1) else '',done(),{'accept':[int(g==p==0)]*10})
def refusal():
    global lines
    V=enter('E',0)
    for i in [6,1,8,5]:move(V,i,7)
    assert not hit(V[2],V[7])
    lines=header('Refusal',V,3);old='p7';z=[old]
    for i in range(2):z.append(put('turn(p2,'+z[-1]+')'))
    rs=[]
    for i in range(9):
        name='r'+str(i);write(name,[comp(x,'p'+str(i))for x in z]);rs.append(name)
    write('exact',[0,1,0]);write('started',[0,1,1]);write('again',[0,0,1])
    lines+=['refute covers('+vec(rs)+',exact)','prove force(r2,0,exact,"free")','refute covers(started,exact)',
            'refute covers(again,exact)','prove derive([started,again],exact)']
    verify('Stationary',done(),{'r2':[0,0,0]})
digest=hashlib.sha256();instances=total=0
for r in json.load(open('windows.json')):
    for k in [0,1]:testgate(r,k)
    chart(r)
receipt();refusal()
print('native corpus',instances,total,digest.hexdigest())
