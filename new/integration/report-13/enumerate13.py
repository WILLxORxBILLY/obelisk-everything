"""Independent comparisons with the larger Report 11 list and high-offset arms."""
from stairs import *
from shapes import code13,structural13,compile13
from bands import templates
import json
def enumerate_check():
    total=0;cases=0
    for k in range(2,6):
        for j in range(1,k+1):
            r=3+(k+j)%2
            for v in [F(636,1000),F(43,50)]:
                raw=set()
                for par,link,sv,extra in templates(k,j):
                    total+=1
                    row=par,sv,extra
                    if structural13(row,r,v):raw.add(code13(row))
                new=diagrams13(k,j,r,v)
                assert raw==set(new)
                for row in new.values():
                    blocks=list(compile13(row,r))
                    assert sum(sum(t['savings']) for t in blocks)==k
                    assert sum(len(t['parents'])+sum(t['leaves']) for t in blocks)<=(r-1)*k+j
                    assert all(min(t['leaves'])>=0 for t in blocks)
                cases+=1
    print(total,'ordered templates compared after filtering in',cases,'unlabelled set checks')
    for r in [3,4,10**9]:
        for k,v,ct in [(5,F(9015,10000),2),(6,F(8801,10000),1),(7,F(831,1000),1),(8,F(80001,100000),0)]:
            assert len(diagrams13(k,2,r,v))==ct
    counts=[]
    for r in [3,4]:
        for k in range(5,13):
            rows=diagrams13(k,2,r)
            sizes=[sum(max(t[1])==b for t in rows.values()) for b in [1,2,3]]
            assert sum(sizes)==len(rows)
            counts.append(dict(k=k,r=r,byMaxSaving=sizes))
    text=json.dumps(counts,indent=1)+'\n'
    p=Path('certificates/counts.json')
    if '--write' in sys.argv:p.write_text(text)
    assert p.read_text()==text
    print('Arm counts 2,1,1,0 at three degrees and',sum(sum(z['byMaxSaving']) for z in counts),'baseline diagrams across sixteen inputs')
if __name__=='__main__':enumerate_check()
