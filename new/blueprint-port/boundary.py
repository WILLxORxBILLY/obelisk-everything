"""Compile observable affine ports. Bit 0 is the first row, matrices are row masks."""
import json
from pathlib import Path
from itertools import product

def pull(row,matrix):
    v=0
    while row:
        b=row&-row
        v^=matrix[b.bit_length()-1]
        row-=b
    return v

def evaluate(a,matrix):
    return sum(((a&r).bit_count()&1)<<i for i,r in enumerate(matrix))

class Span:
    def __init__(self):
        self.rows=[]
        self.pivots={}
    def reduce(self,row):
        y=0
        while row and row.bit_length() in self.pivots:
            r,a=self.pivots[row.bit_length()]
            row^=r
            y^=a
        return row,y
    def add(self,r):
        row,a=self.reduce(r)
        if row:
            self.pivots[row.bit_length()]=(row,a^(1<<len(self.rows)))
            self.rows.append(r)
            return True
        return False
    def express(self,row):
        r,a=self.reduce(row)
        assert not r
        return a

def compile_ports(name,widths,read,edges,budget=0):
    assert len(read)==len(widths)
    assert len({(a,s) for a,s,t,m,c in edges})==len(edges)
    spans=[Span() for _ in widths]
    for i,cols in enumerate(read):
        for r in cols:
            assert 0<=r<1<<widths[i]
            spans[i].add(r)
    change=True
    while change:
        change=False
        for a,s,t,m,c in edges:
            assert len(m)==widths[t] and 0<=c<1<<widths[t] and a in [0,1]
            assert all(0<=r<1<<widths[s] for r in m)
            for r in list(spans[t].rows):
                change|=spans[s].add(pull(r,m))
    charts=[]
    for a,s,t,m,c in edges:
        mat=[spans[s].express(pull(r,m)) for r in spans[t].rows]
        rank=Span()
        if not all(rank.add(r) for r in mat):
            raise ValueError("refine image or use explicit graph")
        off=evaluate(c,spans[t].rows)
        charts.append([a,s,list(map(str,mat)),str(off)])
        if widths[s]<=8:
            for x in range(1<<widths[s]):
                y=evaluate(x,m)^c
                assert evaluate(y,spans[t].rows)==evaluate(evaluate(x,spans[s].rows),mat)^off
    return dict(name=name,widths=[len(p.rows) for p in spans],edges=[e[:3] for e in edges],
                charts=charts,budget=budget,reads=[[spans[i].express(r) for r in v] for i,v in enumerate(read)],
                bases=[s.rows for s in spans])

def guards(b,budget):
    # Report 05 feedback module plus an actual erasure to an external terminal.
    es=[]
    def wire(s,j,t):
        for i in range(2):
            es.append([i^j,2*s+i,2*t+(i^j)])
    for triple in [(0,0,0),(1,0,0),(0,1,6+b),(6+b,0,6+b),(6+b,1,2),(2,0,3),(2,1,6),
                   (3,0,4),(3,1,5),(4,0,3),(4,1,0),(5,0,0),(5,1,0)]:
        wire(*triple)
    for s in range(6,6+b):
        wire(s,0,0)
        if s+1<6+b:
            wire(s,1,s+1)
    n=2*(7+b)
    wire(5+b,1,7+b)
    return dict(name=f"guard-{b}-{budget}",widths=[24]*n+[0,0],edges=es,budget=budget)

def examples():
    loop=(0,0,0,[1,2],3)
    for label,edges in [('flip',[loop]),('reset',[loop,(1,0,0,[1,0],0)])]:
        try:
            c=compile_ports(label,[2],[[3]],edges)
        except ValueError:
            assert label=='reset'
            # Full rank-two memory forced by a future reset. Explicit residuals.
            c=dict(name=label,widths=[0]*4,budget=0,edges=[
                [a,x,evaluate(x,m)^v] for a,_,_,m,v in edges for x in range(4)])
        c['probes']=[[a,str(x)] for a,x in product(range(2),range(5))]
        yield c
    for b in [3,128]:
        for shared in [True,False]:
            n=b if shared else 2*b
            read=[[1<<i for i in range(b)]+[1<<(i if shared else i+b) for i in range(b)],[]]
            c=compile_ports(('shared-' if shared else 'independent-')+str(b),[n,0],read,[(0,0,1,[],0)])
            c['probes']=[[0,str(x)] for x in [0,1,(1<<n)-1,1<<n,-1]]
            yield c
    c=compile_ports('affine',[3,2],[[1,2,4],[1,2]],[(0,0,1,[6,3],0),(1,1,1,[2,3],1)])
    c['probes']=[[a,str(x)] for a,x in product(range(2),range(13))]
    yield c
    for b in (3,7):
        for t in (0,5 if b==3 else 35,10000):
            yield guards(b,t)
    e=[[0,0,0],[1,0,1],[1,1,1],[0,1,0]]
    yield dict(name="balance",widths=[2,2,35],edges=e+[[1,2,0]],budget=0)
    yield dict(name="leak",widths=[2,2,35],edges=e+[[0,2,0]],budget=0)
    big=compile_ports('long-read',[72],[[1]],[(0,0,0,[1<<((i+1)%72) for i in range(72)],0)])
    assert big['widths']==[72]
    yield big

if __name__=='__main__':
    for example in examples():
        print(json.dumps(example,separators=(',',':')))
