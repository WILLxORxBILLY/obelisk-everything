"""Exact mass-ten tables and full circuit encodings of all nine filters."""
from itertools import product, combinations
from math import comb
from scale.scale import encode, gamma

def controls(small,pop,decode,binary):
    def make(t,z):
        gates=[]
        def gate(*args):
            assert all(0<=i<10+len(gates) for i in args)
            gates.append(list(args))
            return 9+len(gates)
        def either(x,y):
            return gate(gate(gate(x),gate(y)))
        def mux(en,x,y):
            return either(gate(en,x),gate(gate(en),y))
        # Eight random inputs, 8 = zero, 9 = one. Four disjoint attempts.
        win,hi,lo=8,8,8
        for x in reversed(range(0,8,2)):
            remap=[x,x+1,8,9]
            for row in small['gates']:
                remap.append(gate(*(remap[i] for i in row)))
            en=remap[small['out'][0]]
            state=[9]+[8]*(t-1)
            for bit in (x,x+1):
                neg=gate(bit)
                edges=[[] for _ in range(t)]
                for i,u in enumerate(state):
                    edges[(2*i)%t].append(gate(u,neg))
                    edges[(2*i+1)%t].append(gate(u,bit))
                assert all(len(e)==2 for e in edges)
                state=[either(*e) for e in edges]
            ok=gate(en,state[z])
            win,hi,lo=either(ok,win),mux(ok,x,hi),mux(ok,x+1,lo)
        a=sum(len(g)==2 for g in gates)
        b=len(gates)-a
        assert (a,b)==(4*(small['a']+6*t+1+7),4*(small['b']+6*t+2+11))
        u=(9+a+b).bit_length()
        out=[win,hi,lo]
        raw=''.join(gamma(i+1) for i in (8,a,b,2))+''.join(
            str(len(g)-1)+''.join(binary(i,u) for i in g) for g in gates)
        raw+=''.join(binary(i,u) for i in out)
        n,ops,ports=decode(raw,False)
        assert (n,ops,ports)==(8,gates,out)
        yes=[]
        for tape in product(range(2),repeat=n):
            w=list(tape)+[0,1]
            for op in ops:
                w.append(1-w[op[0]] if len(op)==1 else w[op[0]]&w[op[1]])
            trials=[2*x+y for x,y in zip(tape[::2],tape[1::2]) if x!=y and (2*x+y)%t==z]
            v=[w[i] for i in ports]
            assert v==([1,trials[0]//2,trials[0]%2] if trials else [0,0,0])
            if v[0]:
                yes.append(trials[0])
        assert len(yes) in (0,175) and len(set(yes))<=1
        return dict(t=t,z=z,word=binary(yes[0],2) if yes else None,count=len(yes),a=a,b=b,raw=raw)
    filters=[make(t,z) for t in range(2,5) for z in range(t)]
    checks=0
    for k in range(1,5):
        for words in combinations(range(16),k):
            for w in words:
                assert any(all(w%t!=v%t for v in words if v!=w)
                           for t in range(2,2*max(1,4*(k-1))+1))
                checks+=1
    assert {w for w in range(256) if all(dict(tab['counts'])[w & tab['mask']]>0
           for tab in pop['tables'] if tab['mask'].bit_count()==7)}==set()
    # Explicit mass-ten local controls with arbitrary fixed nonseed wires.
    def series(ell):
        q=2*ell+3
        u=(q-2).bit_length()
        raw=''.join(gamma(i+1) for i in (ell,ell,0,1))
        raw+=''.join('1'+binary(i,u)+binary(ell,u) for i in range(ell))
        raw+=binary(ell+1,u)*2
        assert decode(raw,False)==(ell,[[i,ell] for i in range(ell)],[ell+1]*2)
        cs=[[(ell+1,0)],[(ell+2,1)],[(ell+2,1)]]
        for i in range(ell):
            t,x,y=ell+3+i,i+1,ell+1
            cs.extend([[(t,0),(x,1)],[(t,0),(y,1)],[(x,0),(y,0),(t,1)]])
        cs.extend([[(0,0),(ell+2,1)],[(0,1),(ell+2,0)]])
        cnf=encode(q,cs)
        assert decode(cnf,True)==(q,cs)
        assert len(cs)==3*ell+5
        # All clauses have at least one fixed true literal. Repeated units
        # in the disclosed tagged CNF can be removed in the reduction.
        fixed=[1]+[None]*ell+[0,1]+[0]*ell
        assert all(any(fixed[i]==v for i,v in row) for row in cs)
        return dict(ell=ell,raw=raw,cnf=cnf,clauses=len(cs),clean=len(cs)-1,
                    upper=ell+3,needed=str(((1<<ell)+ell+2)//(ell+3)))
    def extremal(ell):
        full=(1<<ell)-1
        tables={}
        for m in range(full+1):
            if m.bit_count()>7:
                continue
            t={0:8-m.bit_count()}
            for i in range(ell):
                if (1<<i)&m:
                    t[1<<i]=1
            for pair in (3,12):
                x=pair&m
                t[x]=t.get(x,0)+1
            assert sum(t.values())==10 and min(t.values())>0
            tables[m]=t
        splits=0
        for m,t in tables.items():
            for i in range(ell):
                bit=1<<i
                if bit&m or not (m|bit) in tables:
                    continue
                u=tables[m|bit]
                for x in range(full+1):
                    if x&~m:
                        continue
                    assert t.get(x,0)==u.get(x,0)+u.get(x|bit,0)
                    splits+=1
        assert splits==sum(comb(ell,i)*2**i*(ell-i) for i in range(7))
        retained=[x for x in range(full+1) if all(x&m in t for m,t in tables.items())]
        assert set(retained)=={0,3,12}|{1<<i for i in range(ell)}
        return dict(ell=ell,splits=splits,retained=[binary(x,ell)[::-1] for x in retained])
    # Exhaust all families of four bits for d=3,k=4.
    seed_count=2**4
    tested=0
    best=0
    for family in range(1<<seed_count):
        xs=[w for w in range(seed_count) if family>>w&1]
        if all(len({w&~(1<<i) for w in xs})<=4 for i in range(4)):
            best=max(best,len(xs))
        tested+=1
    assert best==5
    print('PASS 9 filters x 256 tapes,',checks,'isolated word checks,',tested,
          'families of four bits, no seed retained at k=7')
    return dict(filters=filters,small=[extremal(e) for e in range(7,11)],
                series=[series(e) for e in [7,8,9,10,12,16,24,32,48,64,96,128]])
