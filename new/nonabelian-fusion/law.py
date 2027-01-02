"""Five indicial observations on actual comparison laws. Standard library only."""
from fractions import Fraction as F
from itertools import product,combinations
from pathlib import Path

def residual(r,x,b,c,u):
    def q(p,inner=0):
        return (p*(p-1)+(b-(1+int(inner!=0))*c)*p-
                (1+int(inner!=0))*x*u-b*inner)/x
    y=r*x
    return q(x),q(y),q(x,x),q(y,x),q(0,y)

def witnesses(r):
    assert r>1
    A,B,C,D,E=r*r+1,3*r-1,r*r+2*r+2,F(5),2*r+1
    return [(r,(r-1)/A,r/A,(r-2)/(2*A),-r*r/(2*A)),
            (r,(r-1)/B,r/B,r*(r-2)/(2*B),-r*r/(2*B)),
            (r,r/C,2*r/C,(r-2)/C,-r*r/C),
            (r,1/D,2/D,(r-2)/D,-r/D),
            (r,1/E,r/E,F(0),-r/E)]

def optimal(r):
    W=3*r**3+4*r*r+14*r-3
    return (r,(3*r*r+2*r-3)/W,r*(5*r+3)/W,4*r*(r-2)/W,-r*(2*r*r+3*r-1)/W)

def cases():
    for bits in product(range(2),repeat=5):
        w=[row for z,row in zip(bits,witnesses(F(3))) if z]
        model=tuple(sum(c)/len(w) for c in zip(*w)) if w else optimal(F(2))
        assert model[1]>0 and model[0]>1 and model[2]>0
        assert tuple(int(x!=0) for x in residual(*model))==bits
        yield bits,model

def bank():
    port='ABCDEFGHIJ'
    def expr(s):
        return s[0] if len(s)==1 else 'other('+s[0]+','+expr(s[1:])+')'
    def seq(s):return '['+','.join(map(str,s))+']'
    def names(S):return seq('m'+str(i) for i in S)
    rows=list(cases())
    lines=['# Toggle the failure verdicts of P,Q,L,M,V. Each of the 32 masks',
           '# indexes one rational law in law.py. The chosen turns act on masks.',
           'model Indicial {',' port '+seq(port),' compare = '+
           seq(seq(int(i^j==1) for j in range(10)) for i in range(10)),
           '}','base = '+expr(port[1::2])]
    for k,(bits,_) in enumerate(rows):
        s=[p for p,v in zip(port[::2],bits) if v]
        lines.append('m'+str(k)+' = '+('other(base,'+expr(s)+')' if s else 'base'))
    lines+=['case laws = '+names(range(32))]
    ids='pqlmv'
    for i,a in zip(ids,port[1::2]):
        lines+=['read '+i+' = compare('+a+',laws)']
    lines+=['read record = '+seq(ids),'read one = '+seq([1]*32),
            'read pq = change(other(one,p),other(one,q))',
            'read lm = change(other(one,l),other(one,m))',
            'read test = change(change(pq,lm),other(one,v))',
            'read hit = '+seq([int(not any(residual(*law))) for _,law in rows])]
    turns=seq('turn('+p+')' for p in port[::2])
    lines+=['refute derive('+seq(c)+',hit)' for c in combinations(ids,4)]
    lines+=['prove derive('+seq(ids)+',hit)','prove covers(hit,test)','prove covers(test,hit)',
            'refute reuse(laws,hit,'+turns+')','prove reuse(laws,record,'+turns+')',
            'prove compile(laws,hit,'+turns+',32)','refute compile(laws,hit,'+turns+',31)']
    return '\n'.join(lines)+'\n'

def squares(d):
    masks=[m for m in range(1<<d) if not (m&(m>>1))]
    edges=[(m,i) for m in masks for i in range(d) if m&(1<<i)]
    rows,selected=[],[]
    for m,i in edges:
        for j in range(i+1,d):
            if m&(1<<j):
                v=sum(1<<edges.index(e) for e in ((m,i),(m,j),(m^(1<<i),j),(m^(1<<j),i)))
                rows.append(v)
                if j==m.bit_length()-1:selected.append(v)
    def rank(vs):
        piv={}
        for v in vs:
            while v and v.bit_length() in piv:v^=piv[v.bit_length()]
            if v:piv[v.bit_length()]=v
        return len(piv)
    assert rank(rows)==rank(selected)==len(selected)==len(edges)-len(masks)+1
    # Every vertex rephasing is in the kernel. Only the common one is silent.
    phases=[sum(1<<k for k,(m,i) in enumerate(edges) if a in (m,m^(1<<i))) for a in masks]
    assert rank(phases)==len(masks)-1
    assert all((e&v).bit_count()%2==0 for e in phases for v in rows)
    return len(masks),len(edges),len(rows),len(selected)

if __name__=='__main__':
    assert bank()==Path('Indicial.obl').read_text()
    for r in map(F,['11/10','5/3','2','9/4','3','7','101']):
        W=3*r**3+4*r*r+14*r-3
        t=r*(r-1)*(r-2)/W
        assert residual(*optimal(r))==(-t,t,t,-t,-t)
        for i,law in enumerate(witnesses(r)):
            assert [j for j,x in enumerate(residual(*law)) if x]==([] if r==2 else [i])
    for d in range(1,10):squares(d)
    print('Indicial law: 32 rational models and distinct translates, minimax at r=3 is',
          abs(residual(*optimal(F(3)))[0]))
    print('Nine comb: kets, flips, diamonds, independent parity checks',squares(6))
