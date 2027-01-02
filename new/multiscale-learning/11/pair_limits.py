"""Independent local-head budget and exclusion check using recovered rows."""
import csv,json
from math import pi,degrees,radians,atan,sin,cos,asin
from motion import support,np
from itertools import product
def run():
    pitch=360/27
    foot=degrees(asin(2/192.5))/pitch
    assert .21-foot-.012>.125 and .43+.012+foot<.5
    ramps=degrees(atan((200*cos(radians(.22*pitch))-192.5)/(200*sin(radians(.22*pitch)))))+.22*pitch+foot*pitch
    assert ramps<45
    a=np.linspace(-.5,.5,501)
    for name,r in [('Single',0),('Double',0),('Double',8)]:
        lift=support(name,(a+r)*pitch,2,200)
        assert lift[abs(a)<=.15].min()>7.499
        assert lift[abs(a)>.47].max()<.001
    assert .35+.12<.85-.12 and .85+.12<1.25-.12
    assert 7.5-.12-(1.25+.12)-.12>5.5
    # Nominal mixed high/low rail ceilings. Test every active bank and all actor patterns.
    with open('pair-readback.csv') as f:
        rows=[(list(map(int,v.split())),list(map(int,c.split())),int(t))
              for _,v,c,t in list(csv.reader(f))[1:]]
    fan=0;peak=0
    for k in range(9):
        wave=[(c,t) for v,c,t in rows if k in v]
        peak=max(peak,len(wave))
        fan=max(fan,max(sum(i in c for c,t in wave) for i in range(24)))
        for x in range(256):
            selector=(255^x)|(x<<8)
            dest=[];reads=[]
            for c,t in wave:
                if all((selector>>j)&1 for j in c if j<16):
                    dest.append(t)
                    reads.extend([j-16 for j in c if j>=16])
            assert len(dest)==len(set(dest)) and not set(reads)&set(dest)
    # Both read shoes are included. For qualification charge every exposed rod to one stop.
    reaction=peak*2.2+1.6
    hold=reaction*(.001+.08*.021)
    assert hold<.18
    arm=8.787
    normal=1000*(.22+2*.8*.021*1.08+.005)/arm
    driver=7*normal*1.08*(50/2**.5+1.3)/1000
    drums=180*2.45/(cos(pi/4)-.08*sin(pi/4))*1.08*.2
    return dict(peak_exposed=peak,peak_per_rail=fan,holding_Nm=round(hold,4),normal_N=round(normal,4),
        combined_Nm=round(driver+drums/27+2,4),flank_deg=round(ramps,3),
        moving_read_gap_mm=round(.85-.35-.24,3),blocked_output_gap_mm=round(1.25-.85-.24,3))
if __name__=='__main__':print(json.dumps(run(),indent=1))
