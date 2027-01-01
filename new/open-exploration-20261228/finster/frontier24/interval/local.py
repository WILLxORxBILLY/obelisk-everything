"""Audit endpoint contact trees and re-price the worst leaves using pure fractions."""
from pathlib import Path
import gzip,runpy,sys,csv
f=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(exist_ok=True)
h=runpy.run_path('../../contact22/local/independent.py')
exact,Q=h['exact'],h['Q']
with open(out/'local.csv','w') as dest:
    w=csv.writer(dest,lineterminator='\n')
    w.writerow('tag visited accepted outside depth corners monomials vertexLo curvatureHi tailHi replayLo directedLo'.split())
    for tag in ('same','opp','other'):
        bits=(f/(tag+'.w')).read_bytes()
        (out/(tag+'.w.gz')).write_bytes(gzip.compress(bits,mtime=0))
        counts,point,status=(f/(tag+'.log')).read_text().splitlines()
        counts=counts.split();status=status.split()
        weak=list(map(exact,point.split()[1:]))
        grid=[int(v*(1<<42)) for v in weak]
        assert all(v*(1<<42)==x for v,x in zip(weak,grid))
        n,k,x,d=h['cover'](bits,grid)
        assert [n,k,x,d]==list(map(int,[status[1],status[3],counts[1],counts[3]]))
        assert 64*(n-x)==int(counts[5])
        ch,cost,tail=h['weakest'](f/(tag+'.dat'),weak)
        lower=ch-cost-tail
        reported=-exact(status[-1])
        assert lower>=reported>Q(1,1<<17)
        low=lambda v:int((v*10**15).floor())
        w.writerow([tag,n,k,x,d,counts[5],counts[7],low(ch),-low(-cost),-low(-tail),low(lower),low(reported)])
