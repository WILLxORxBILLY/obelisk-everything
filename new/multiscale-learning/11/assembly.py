"""Read back STEP independently. Reject overlapping material and compare fitted volumes."""
import cadquery as cq
import csv,json,itertools
from math import isclose
def run(name,total):
    solids=cq.importers.importStep('mechanism/'+name+'.step').solids().vals()
    rows=list(csv.DictReader(open('mechanism/'+name+'.csv')))
    assert len(solids)==len(rows)==total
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
    if name=="Matrix":reconstruct(vals)
    if name=="Pair":recoverpair(vals)
    return dict(solids=len(solids),pairs=len(vals)*(len(vals)-1)//2,boolean_intersections=count,
        max_overlap_mm3=round(worst,6))

def reconstruct(vals):
    """Infer columns, rail stops, lift and both slots from material positions only."""
    import math
    rows=[dict(stops=[],lifts=[],slots=[]) for _ in range(48)]
    for s,n,lo,hi in vals:
        dx,dy,dz=(round(j-i,4) for i,j in zip(lo,hi))
        col=round((lo[0]+hi[0])/32)
        if (dx,dy,dz)==(3,10,3):
            k=round((-26-hi[2])/18)
            assert abs(hi[2]+26+18*k)<.001
            rows[col]['stops' if hi[1]<0 else 'lifts'].append(k)
        if dx==6 and dz>700:
            ends=set()
            for p in s.Vertices():
                x,y,z=p.toTuple()
                if abs(math.hypot(y,360-z)-352.5)<.001:
                    a=(-math.atan2(y,360-z)*27/math.pi-.5)%54
                    ends.add(round(a,5))
            assert len(ends)==4,ends
            slots=sorted({round(a)%54 for a in ends})
            assert len(slots)==2
            assert all(abs(abs(a-round(a))-.21)<.0001 for a in ends)
            rows[col]['slots']=slots
    with open('pins.csv') as f:original=list(csv.reader(f))
    with open('recovered.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(original[0])
        for k,r in enumerate(rows):
            a,b=sorted(r['stops'])
            c,=r['lifts']
            assert sorted(map(int,original[k+1][1:3]))==[a,b]
            assert list(map(int,original[k+1][3:]))==[c,*r['slots']]
            w.writerow([k,a,b,c,*r['slots']])
def recoverpair(vals):
    import math
    rows=[dict(stops=[],lifts=[],slots=[]) for _ in range(60)]
    for s,n,lo,hi in vals:
        dx,dy,dz=(round(j-i,4) for i,j in zip(lo,hi))
        col=round((lo[0]+hi[0])/32)
        if (dx,dy,dz)==(3,10,3):
            k=round((-26-hi[2])/18)
            assert abs(hi[2]+26+18*k)<.001
            rows[col]['stops' if hi[1]<0 else 'lifts'].append(k)
        if dx==6 and dz>380:
            ends=set()
            for p in s.Vertices():
                x,y,z=p.toTuple()
                if abs(math.hypot(y,200-z)-192.5)<.001:
                    a=(-math.atan2(y,200-z)*13.5/math.pi-.5)%27
                    ends.add(round(a,5))
            slots=sorted({round(a)%27 for a in ends})
            assert 1<=len(slots)<=2 and 2*len(slots)==len(ends)
            assert all(abs(abs(a-round(a))-.21)<.0001 for a in ends)
            rows[col]['slots']=slots
        if (dx,dy,dz)==(968,9,6):
            i=round((-26-lo[2])/18)
            z=lo[2]+26+18*i
            assert abs(z-(1.25 if lo[1]>0 else .35 if i<16 else .85))<.001
    with open('pair-readback.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['rod','steps','stops','lift'])
        for k,r in enumerate(rows):
            c,=r['lifts']
            w.writerow([k,' '.join(map(str,r['slots'])),' '.join(map(str,sorted(r['stops']))),c])
    assert open('pair-readback.csv').read()==open('pivot.csv').read()
if __name__=='__main__':
    print(json.dumps(dict(wheel=run('Wheel',11),matrix=run('Matrix',289),dual=run('DualRead',3),pair=run('Pair',513)),indent=2))
