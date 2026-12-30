"""Extract weak *accepted* cases for reproducible audits. Requires pass log and binary tree."""
import sys,struct,heapq
from pathlib import Path
def paths(blob):
    data=iter(blob)
    def walk(path):
        tag=next(data)
        if tag==9:
            yield from walk(path+'*')
        elif tag<6:
            yield from walk(path+chr(65+2*tag))
            yield from walk(path+chr(66+2*tag))
        elif tag>=16:
            yield tag,path
        else:
            assert tag in [6,7]
    out=list(walk('*'))
    assert next(data,None) is None
    return out
def main(log,binary,count):
    best=heapq.nsmallest(count,(r for r in map(str.split,open(log)) if r[3]=='1'),key=lambda r:float.fromhex(r[9]))
    targets={int(r[0]) for r in best}
    trees={}
    with open(binary,'rb') as f:
        while targets:
            i,n=struct.unpack('<II',f.read(8))
            data=f.read(n)
            if i in targets:trees[i]=paths(data);targets.remove(i)
    for r in best:
        entries=trees[int(r[0])]
        assert len(entries)==int(r[8])
        tag=max(t for t,p in entries)
        assert tag==16-int(r[9].split('p')[1])
        print(*r[:3],r[9],*(p for t,p in entries if t==tag))
if __name__=="__main__":
    main(*sys.argv[1:3],int(sys.argv[3]))
