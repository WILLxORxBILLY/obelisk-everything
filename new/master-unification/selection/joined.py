"""Exact independent join. The stored carrier and action labels are different coordinate systems."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
sys.argv[1]=str(dst)
from pair import B,C,J,K,I,gate
from lift import lift,L
from fractions import Fraction as F
m=json.loads((dst/'meter.json').read_text())
p=json.loads((dst/'privacy.json').read_text())
mask=json.loads(Path('../matching/data/mask.json').read_text())
eq=np.array_equal
for k,j,f in zip('EU',(J,K),(B,C)):
    src=(dst/('Closure'+k+'.obl')).read_text().split('read m1 =')[0]
    # Z remains a supplied silent label under these two original turns.
    src+='''dA = turn(p2,p1)
dB = turn(p4,dA)
dC = turn(p4,dB)
dD = turn(p2,dC)
read forward = compare(dB,bank)
read reverse = compare(dD,bank)
read seven = compare(p7,bank)
read original = compare(p1,bank)
prove covers(forward,seven)
prove covers(reverse,original)
prove covers(original,forward)
'''
    v,tests=panel('Mark'+k,src)
    assert v['forward']==f[7].tolist() and v['reverse']==f[1].tolist() and not tests[-1]['satisfied']
    # Every selected read conjugates grade 6 by at most one original turn.
    for h in set(y for _,_,y in m['plans']):
        if h!=6:
            A=I+j[h^6]
            assert any(eq(A@j[6]@A.T,s*j[h]) for s in [2,-2])
    words=[w['word'] for w in m['example'][k]]
    q=p[k]['q']
    G=gate(words[0],j)
    # Full controlled use, read, correction and restoration. Check every
    # operator on the input by checking the matrices, not selected vectors.
    H=j[6]
    corrected=[]
    for case,w in enumerate(words):
        z=gate(w[1:],j)@j[4]@gate(w[:1],j)
        assert eq(H@z@H,(-1)**case*z)
        D=G.T@((-1)**(1-case)*j[m['example'][k][case]['grade']])@z
        assert eq(D,16*I)
        corrected.append(D//16)
    assert eq(lift(words[0]),-lift(words[1]))
    labels=[0]
    for a in p[k]['axes']:labels+=[a^x for x in labels]
    addressed=np.array(p[k]['translation'])
    assert sorted(addressed)==list(range(256))
    # Signed matrix of each conditional payload is a member of one Bell basis.
    traces=j.reshape(256,-1)
    assert eq(traces@traces.T,16*np.eye(256,dtype=int))
    counts=np.zeros((2,256),int)
    for b in range(256):
        Q=q[b]
        assert Q==int(not eq(j[b],j[b].T))
        for seed in range(32):
            y=labels[addressed[b]^seed]
            e,h=mask[b^y]
            A=j[h]@j[e]@corrected[Q]@j[b]
            assert eq(A,j[y]) or eq(A,-j[y])
            counts[Q,y]+=1
    assert (counts[0]==17).all() and (counts[1]==15).all()
    print(k,'coupling pullback, live record, correction and 8192 protected operator paths PASS')
    def tv(weights):
        z=sum(weights)
        return F(sum(abs(256*a-z) for a in weights),512*z)
    # Seven independent signs on a fixed hyperplane leave one detectable character.
    for c in (0,1):
        vec=[int(u==c) for u in q]
        assert tv(vec)==[F(15,32),F(17,32)][c]
        for h in range(1,256):
            total=[sum(a for b,a in enumerate(vec) if f[b,h]==bit) for bit in (0,1)]
            assert tv([total[f[y,h]] for y in range(256)])==[F(1,34),F(1,30)][c]
    # Individually safe answers can jointly expose q. A fresh fair coin r and r XOR q.
    for r in (0,1):
        for t in (0,1):
            assert tv([int(v==r^t) for v in q])>0
        assert tv([sum(int(v==r^t) for t in (0,1)) for v in q])==0
    print(k,'510 hyperplane floors, two-record joint attack PASS')
save('joined-receipts',receipts)
