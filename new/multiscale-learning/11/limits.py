"""Worst-case separation of modes and a conditional load budget. Static SI loads, mm lengths."""
from math import sin,cos,radians,asin,degrees,pi
from itertools import product
import csv,json
def run():
    pitch=360/54
    # Distance to each notch flank normalized by one index pitch.
    footprint=degrees(asin(2/352.5))/pitch
    assert .21-footprint-.012>45/360
    # At a new slot boundary the cam must positively return every old rod.
    assert .5-.43-.012>footprint
    # Rod travel from the three unilateral ceilings. Isolated end errors.
    samples={}
    for bits in product((0,1),repeat=3):
        z=[]
        for e1,e2,e3,e4,e5 in product((-.12,.12),repeat=5):
            c,a,b=bits
            rod=max(0,min(7.5*c+e1,.35+7.5*a+e2,.35+7.5*b+e3))
            z.append(max(0,rod-(.8+e4))+e5)
        samples[''.join(map(str,bits))]=[round(min(z),4),round(max(z),4)]
        if all(bits):
            assert 10.5+min(z)>16 and 4+max(z)<13 and 10.5+max(z)<20
        else:assert 10.5+max(z)<13
    # Worst vertical clearance to a lug at the next station.
    clearance=18-3-(.35+7.5+.12+6)
    assert clearance>1
    assert degrees(asin(1/13.5))+2.9+2<23
    with open('recovered.csv') as f:
        rows=[list(map(int,r)) for r in list(csv.reader(f))[1:]]
    fan=0
    for k in range(54):
        selected=[(a,b,t) for _,a,b,t,x,y in rows if k in (x,y)]
        assert not {t for _,_,t in selected}&{i for a,b,_ in selected for i in (a,b)}
        assert len({t for _,_,t in selected})==len(selected)
        fan=max(fan,max(sum(i in (a,b) for a,b,t in selected) for i in range(24)))
    # Example admissible generalized forces. Include guide losses at the stated reference.
    # Wedge and brake values below are bounds to test, no measured ratings.
    spring=(1.8,2.2)
    lift_load=1.2
    guide=.25
    assert spring[0]>lift_load+guide
    reaction=fan*spring[1]+.8
    mu=.08
    # Read contact offset includes the entire 1 mm half-shoe.
    hold=reaction*(.001+mu*.021)
    assert hold<.055
    # Bound the active read torque separately with only follower load.
    moving=.8*(.021*(1+mu)) # assumes normal load <=0.8 N during travel
    brake_peak=.075
    load=brake_peak+moving+.005
    # 10 degree contact departure plus arctan(.55) flare slope.
    from math import atan
    beta=radians(10)+atan(.55)
    arm=(50-50/2**.5)*cos(beta)-mu*(31.5+1.30)
    pin_N=1000*load/arm
    # Upper bound on crank torque just from the nested pin contacts.
    drive=8*pin_N*(1+mu)*(50/2**.5+1.3)/1000
    # Pressure angle bound at the inner end of the notch ramp plus follower width.
    normal=degrees(atan((360*cos(radians(.22*pitch))-352.5)/(360*sin(radians(.22*pitch)))))+.22*pitch+footprint*pitch
    assert normal<45
    drums=48*(spring[1]+guide)/(cos(pi/4)-mu*sin(pi/4))*(1+mu)*.36
    # Steel shaft examples. N m, Pa, metres.
    twist=degrees((drive+drums/54+1)*1.2/(80e9*pi*.025**4/32))
    return dict(drum_Nm=round(drums,4),pressure_upper_deg=round(normal,4),
      combined_Nm=round(drive+drums/54+1,4),shaft_twist_deg=round(twist,4),
      full_depth_guard_deg=round((.21-footprint-.012)*360-45,4),
      park_guard_deg=round((.5-.43-.012-footprint)*360,4),stroke_mm=samples,
      cross_level_gap_mm=round(clearance,4),max_stop_fan=fan,peak_stop_N=round(reaction,3),
      holding_torque_Nm=round(hold,5),moving_resistance_Nm=round(load,5),
      pin_arm_lower_mm=round(arm,5),normal_load_upper_N=round(pin_N,5),
      eight_pin_torque_upper_Nm=round(drive,5))
if __name__=='__main__':print(json.dumps(run(),indent=1))
