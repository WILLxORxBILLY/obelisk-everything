"""Generate temporal queries from native signed words. Exact replay on reversible multigraphs."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product
from fractions import Fraction as Q
from collections import Counter
import numpy as np
src=Path('../../continuity/data')
refs={}
for name in ['Join','Return','AdvanceE','AdvanceU','WordsE','WordsU']:
    body=(src/(name+'.obl')).read_text()
    assert body==sp.check_output(['git','show','7e2f3f98dc3aed90596c6a89b8a0b370cf7772ec:new/master-unification/continuity/data/'+name+'.obl']).decode()
    refs[name]=test(name,body)
for ch in 'EU':
    assert refs['Advance'+ch]['s96']['coord']==99 and refs['Advance'+ch]['s99']['coord']==96
    assert refs['Words'+ch]['signs'][96]==0
    source=(src/('Advance'+ch+'.obl')).read_text()+'''case forks = [p96,s96,p99,s99]
read old = [0,0,1,1]
read issue = [0,1,0,1]
read seen = compare(p96,forks)
read expected = other(old,issue)
prove force(old,0,seen,"free")
prove force(old,1,seen,"free")
refute covers(old,seen)
refute covers(issue,seen)
prove covers([old,issue],seen)
prove derive([old,issue],seen)
prove covers(expected,seen)
'''
    val=test('Switch'+ch,source)
    assert val['seen']==val['expected']==[0,1,1,0]
# Use enacted signs, not a table assumed for the products.
J=refs['Join']
paths=list(zip(J['u'],J['v'],J['w']))
prefix=(src/'Join.obl').read_text().split('read out')[0]
for name,i,j in [('ab',0,1),('bc',1,2),('ac',0,2)]:
    words=['idw','minus']
    prefix+='read '+name+' = '+line('enact(enact('+words[p[i]]+','+words[p[j]]+'),"sign")' for p in paths)+'\n'
values=test('Signs',prefix+'''read blank = [0,0,0,0,0,0,0,0]
refute covers(blank,ac)
refute covers(ab,ac)
refute covers(bc,ac)
prove covers([ab,bc],ac)
prove derive([ab,bc],ac)
refute covers([ab,bc,ac],w)
prove force(ac,0,u,"free")
''')
flag={p:tuple(1-2*values[k][i] for k in ('ab','bc','ac')) for i,p in enumerate(paths)}
assert len(flag)==8
# Bell plane check with unnormalized eigenvectors and the real tensor observable.
Y=np.array([[0,-1j],[1j,0]])
YY=np.kron(Y,Y)
assert not np.any(YY.imag)
for (a,b,c),(_,_,v) in flag.items():
    psi=np.kron([1,1j*(-1)**a],[1,1j*(-1)**c])
    assert np.array_equal(YY@psi,v*psi)
# All symmetric integer adjacency tables on four states with row sum four.
def edges(r,i=0):
    if i==3:
        yield [(r[i],)]
        return
    for a in product(*(range(r[j]+1) for j in range(i+1,4))):
        if sum(a)>r[i]:continue
        for b in edges(r[:i+1]+[r[j]-a[j-i-1] for j in range(i+1,4)],i+1):
            yield [(r[i]-sum(a),*a),*b]
I=range(4);rows=[];ex=[]
for e in edges([4]*4):
    M=[[e[min(i,j)][abs(i-j)] for j in I] for i in I]
    assert all(sum(r)==4 for r in M)
    for bits in [(0,1,1,1),(0,0,1,1),(0,0,0,0)]:
        f=[1-2*x for x in bits]
        scores=[0]*3
        for i,j,k in product(I,repeat=3):
            for t,y in enumerate(flag[bits[i],bits[j],bits[k]]):
                scores[t]+=y*M[i][j]*M[j][k]
        assert scores[0]==scores[1]
        pred=[sum(x*y for x,y in zip(r,f)) for r in M]
        B=sum(p*p for p in pred)
        a,b,u=Q(scores[0],64),Q(scores[2],64),Q(sum(f)**2,16)
        assert b==Q(B,64)
        assert 4*u<=(1+a)**2 and (1-2*a+b)*u<=b-a*a
        rows.append((scores[0]+64,scores[2]+64,B,int(B==0),sum(f)**2,int(B==4*sum(f)**2)))
        ex.append([M,bits,pred])
print(len(rows),'counted banks with',len(set(rows)),'distinct records')
names='adjacent skipped risk fair bias constant'.split()
bank='model Reversible { case '+str(len(rows))+' }\n'
for name,v in zip(names,zip(*rows)):bank+='read '+name+' = '+line(v)+'\n'
questions=[('adjacent','fair'),('skipped','fair'),('skipped','risk'),('[adjacent,skipped]','bias'),('[adjacent,skipped]','constant'),('[skipped,bias]','constant')]
# Query every proposed cover first, then confirm both directions.
def query():
    p=dst/'Probe.obl'
    p.write_text(bank+''.join(f'prove covers({r},{t})\n' for r,t in questions))
    r=sp.run([exe,'run',p],capture_output=True)
    assert r.returncode==2,r.stderr[:250]
    return json.loads(r.stdout)['payload']['result']['judgments']
answers=query()
assert [j['satisfied'] for j in answers]==[False,True,True,False,False,True]
witness={}
for (r,t),j in zip(questions,answers):
    bank+=('prove' if j['satisfied'] else 'refute')+f' covers({r},{t})\n'
    if not j['satisfied']:
        i,k=j['evidence']['collision']
        assert all(rows[i][names.index(c)]==rows[k][names.index(c)] for c in r.strip('[]').split(','))
        assert rows[i][names.index(t)]!=rows[k][names.index(t)]
        witness[t]=[[i,rows[i],ex[i]],[k,rows[k],ex[k]]]
        print('collision',r,t,i,k,rows[i],rows[k])
save('witness',witness)
test('Reversible',bank+'''prove force(adjacent,64,fair,"free")
prove force(skipped,64,fair,1)
''')
save('receipt',receipts)
# Check all biased two-sign chains over an 8-point denominator grid.
for i,j in product(range(9),repeat=2):
    if i+j==0:continue
    u=Q((i-j)**2,(i+j)**2)
    lam=1-Q(i+j,8)
    a=u+(1-u)*lam;b=u+(1-u)*lam**2
    assert (1-u)*(1-2*a+b)==(1-a)**2
    if a!=1:assert (a-b)/(1-a)==lam and (b-a*a)/(1-2*a+b)==u
print('binary identification PASS')
# Realizable four-state exact frontier. Enumerate all length-eight emitted transcripts.
states=list(product((-1,1),repeat=2))
for a,b in [(Q(1),Q(0)),(Q(0),Q(0)),(Q(1,4),Q(1,4)),(Q(-1,2),Q(1,3)),(Q(1),Q(-1))]:
    P=[[(1+a*h*v)*(1+b*s*u)/4 for u,v in states] for h,s in states]
    for x,(h,s) in enumerate(states):
        assert sum(P[x])==1 and min(P[x])>=0 and sum(row[x] for row in P)==1
        assert sum(P[x][j]*states[j][1] for j in I)==a*h
        assert sum(P[j][x]*states[j][1] for j in I)==b*h
    bank={():[Q(1,4)]*4}
    for step in range(8):
        nxt={}
        for seq,w in bank.items():
            for v in (-1,1):
                nxt[seq+(v,)]=[sum(w[i]*P[i][j] for i in I if states[i][1]==v) for j in I]
        assert sum(map(sum,nxt.values()))==1
        bank=nxt
    for seq,w in bank.items():
        law=Q(1,4)
        for x,y in zip(seq,seq[2:]):law*=(1+a*b*x*y)/2
        assert law==sum(w)
    print('a,b',a,b,'length',step+1,'exact hidden law PASS')
# A quantum instrument on a qubit with four noncommuting conditional effects.
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);I2=np.eye(2,dtype=int)
for amp in range(6):
    # 20 E_y = 5 I +/- amp X, 5 I +/- amp Z in a 4-symbol frame.
    ops=[5*I2+amp*r for r in (X,-X,Z,-Z)]
    assert np.array_equal(sum(ops),20*I2)
    assert sum(np.trace(u@u) for u in ops)-2*400//4==sum(np.trace((u-5*I2)@(u-5*I2)) for u in ops)
    if amp:assert not np.array_equal(ops[0]@ops[2],ops[2]@ops[0])
print('noncommuting effect frame PASS')
# Finite transcript obstruction to inferring reverse balance without an extra condition.
for n in range(1,9):
    c=Counter()
    for bits in product([0,1],repeat=n):
        for i in range(n):
            c[bits[i:]+bits[:i]]+=1
    assert len(c)==2**n and set(c.values())=={n}
print('periodic imitation through eight observations PASS')
