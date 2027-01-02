"""Independent forward modular contractions, exterior arithmetic and reversals."""
from audit import *
from bridge import save
from math import comb
def probe(q,r):
    cert=json.loads(Path(f'certificates/cut-{q}-{r}.json').read_text())
    doc=json.loads(Path(f'data/proof-{q}-{r}.json').read_text())
    p=1000003
    v=[pow(i+87,117,p) for i in range(N)]
    lhs=sum(x*y for x,y in zip(v,doc['row']))%p
    rhs=0
    for w in range(3):
        gs=groups(q,r,w)
        assert all(p*int(abs(T).sum(2).max())<2**53 for g in gs for T in g.values())
        Y=raw(gs,np.array(v,dtype=float)[labels],p).astype(np.int64)
        d={b[0]:b for b in atoms(gs)}
        for key,I,t in cert:
            if key[0]!=str(w):continue
            h=block(Y,d[key[1:]])[np.ix_(I,I)]
            a=np.array([x%p for x in t],dtype=np.int64)
            assert len(t)*p**2<2**63
            rhs=(rhs+int(a@((h@a)%p)))%p
    assert lhs==rhs and rhs!=0
    assert rhs!=(-lhs)%p
    print('independent forward comparison',q,r,rhs,'sign reversal rejected')
def controls():
    rows=equations()
    for q,r in ((26,20),(28,24),(32,8)):
        z=json.loads(Path(f'certificates/{q}-{r}.json').read_text())
        assert all(comb(q,i)*2**(q-i)%256==0 for i in range(r))
        # corrupt one nontrivial trace comparison
        z[rows[0][0][0]]+=1
        assert any(sum(z[k]*t for k,t in row)for row in rows)
        print(q,'unit perturbation rejected')
    for M in ([[1,2],[2,1]],[[0,1],[1,0]],[[2,-1],[0,2]]):
        try:psd(np.array(M,dtype=object))
        except AssertionError:pass
        else:raise AssertionError(M)
    assert psd(np.array([[4,-2],[-2,1]],dtype=object))==1
    print('three false PSD controls rejected and singular PSD accepted')
    for q,r in ((20,16),(23,16),(24,20),(25,20)):
        assert next(j for j in range(q+1)if comb(q,j)*2**(q-j)%256)==r
        probe(q,r)
def lean():
    a=json.loads(Path('data/transport.json').read_text())[-1]
    h=[abs(F(t))for _,t in a['residual']]
    den=lcm(*(t.denominator for t in h))
    assert den%6144==0
    values=[int(t*den) for t in h]
    s=['import Std','namespace Residual36']
    for i in range(0,len(values),25):
        f=values[i:i+25]
        s.append('def b%d : Nat := '%i+' + '.join(map(str,f)))
    s.append('def full : Nat := '+' + '.join('b%d'%i for i in range(0,len(values),25)))
    s+=['set_option maxRecDepth 4000 in',f'theorem exactSum : full = {den//6144} * 325766974567111553405809700461100845435 := by decide',
        '#print axioms exactSum','end Residual36']
    save('Residual.lean','\n'.join(s)+'\n')
    print(len(h),'nonzero residual terms')
if __name__=='__main__':lean();controls()
