"""Read back STEP independently. Reject overlapping material and compare fitted volumes."""
import cadquery as cq
import csv,json,itertools
from math import isclose
def run():
    solids=cq.importers.importStep('mechanism/IX.step').solids().vals()
    rows=list(csv.DictReader(open('mechanism/installation.csv')))
    assert len(solids)==len(rows)==50
    vals=[]
    for s in solids:
        assert s.isValid()
        b=s.BoundingBox()
        v=s.Volume()
        low=(b.xmin,b.ymin,b.zmin)
        high=(b.xmax,b.ymax,b.zmax)
        row=min(rows,key=lambda t: max(abs(i-float(j)) for i,j in zip((*low,*high,v),list(t.values())[1:])))
        assert all(abs(i-float(j)) < .0003 for i,j in zip((*low,*high),list(row.values())[1:7]))
        assert abs(v-float(row["volume_mm3"]))<.1,row
        rows.remove(row)
        vals.append((s,row['solid'],low,high))
    count=0;worst=0
    for (s,n,lo,hi),(t,m,a,b) in itertools.combinations(vals,2):
        if any(max(i,k)>=min(j,l)-1e-5 for i,j,k,l in zip(lo,hi,a,b)):continue
        volume=s.intersect(t).Volume()
        assert volume<1e-5,(n,m,volume)
        worst=max(worst,volume)
        count+=1
    return dict(solids=len(solids),pairs=len(vals)*(len(vals)-1)//2,boolean_intersections=count,
        max_overlap_mm3=round(worst,6))
if __name__=='__main__':print(json.dumps(run(),indent=2))
