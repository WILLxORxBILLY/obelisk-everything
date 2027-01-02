import sys, itertools; sys.dont_write_bytecode=True
import LineScan as Q, PassingScan as P
def autos(B,st):
    """all ways to rename the start things that keep every comparison"""
    n=len(st); out=[]
    def go(f):
        k=len(f)
        if k==n: out.append(tuple(f)); return
        for y in range(n):
            if y not in f and all(B[st[k]][st[i]]==B[st[y]][st[f[i]]] for i in range(k)): go(f+[y])
    go([]); return out
for nm,J,st,_ in Q.STARTS:
    B=Q.frame(J,st)[0]; a=autos(B,st); deg=[sum(B[x][y] for y in st) for x in st]; print(nm,st,'others',deg,'renamings that keep all comparisons:',len(a),[tuple(st[i] for i in f) for f in a[1:4]])
    if len(a)==1:
        # does some order of the start give an unbroken path? then it can be told without names
        o=next((o for o in itertools.permutations(st) if P.turns(J,list(o),60)),None); print('    unbroken path from',o)
