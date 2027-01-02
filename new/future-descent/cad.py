"""100-turn address plate, dimensions in mm for inspection. No device function implied."""
import cadquery as c,math,sys
from core import *
def build(name):
    p=[c.Solid.makeBox(58,58,2,(-7,-7,-2)),c.Solid.makeBox(4,1,1,(-6,-6,0))]
    for k,(a,b)in enumerate(p10):
        p.append(c.Solid.makeCylinder(.8+.1*b,1.6*(a+1),(5*(k%10),5*(k//10),0)))
    c.exporters.export(c.Compound.makeCompound(p),name)
    f=Path(name);f.write_text('\n'.join(s.rstrip()for s in f.read_text().splitlines())+'\n')
def check(name):
    p=c.importers.importStep(name).solids().vals()
    assert len(p)==102
    d={};key=base=False
    for v in p:
        assert v.isValid()
        x,y,z=v.Center().toTuple()
        if z<0:
            assert abs(v.Volume()-58*58*2)<1e-5
            base=True;continue
        if y< -3:
            assert abs(x+4)+abs(y+5.5)+abs(z-.5)+abs(v.Volume()-4)<1e-5
            key=True;continue
        i,j=round(x/5),round(y/5);a=round(z/.8)-1;b=round(10*((v.Volume()/(math.pi*2*z))**.5-.8))
        assert abs(x-5*i)+abs(y-5*j)+abs(z-.8*(a+1))+abs(v.Volume()-math.pi*2*z*(.8+.1*b)**2)<1e-5
        d[i+10*j]=a,b
    W=[d[i]for i in range(100)]
    assert W==p10 and key and base
    for x in H:
        t=[u+1 for u in ten[x]]
        for a,b in W:
            t[b]^=t[a];assert t[b]
        assert t==[u+1 for u in ten[shift(x)]]
    print('STEP 102 valid solids / 100 recovered instructions / 2700 positive XOR checks')
if __name__=='__main__':
    if len(sys.argv)==1:build('plates/Program.step')
    check(sys.argv[1]if len(sys.argv)>1 else 'plates/Program.step')
