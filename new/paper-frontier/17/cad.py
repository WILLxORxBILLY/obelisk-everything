"""Maximal one-runs of each cell of X at the 75 paid sections."""
from data import *
def sections(c):
    a=[0]*9;states=[]
    for i in map(int,c['w']):
        a[i]^=(1<<i)^reduce(xor,[x for j,x in enumerate(a)if c['g'][i]>>j&1],0)
        states.append(a.copy())
    return states
def bars(c):
    A=sections(c);n=0
    for i in range(9):
        for j in range(9):
            start=None
            for k,row in enumerate(A+[[0]*9],1):
                if row[i]>>j&1:
                    if start is None:start=k
                elif start is not None:
                    n+=k-start;yield i,j,start,k-1;start=None
    assert n==sum(x.bit_count()for row in A for x in row)
if __name__=='__main__':
    import cadquery as cq
    for key,c in zip('AB',json.load(open('data.json'))):
        path=sys.argv[1]+'/'+key+'.step'
        B=list(bars(c))
        parts=[cq.Solid.makeBox(3.2,3.2,b-a+1,(4*j-1.6,4*i-1.6,a-1)) for i,j,a,b in B]
        shape=cq.Compound.makeCompound(parts)
        cq.exporters.export(shape,path)
        obj=cq.importers.importStep(path).val()
        assert obj.isValid() and len(obj.Solids())==len(parts) and abs(obj.Volume()-shape.Volume())<.00001
        print(key,len(parts),'solids',round(obj.Volume()/10.24),'occupied cells')
