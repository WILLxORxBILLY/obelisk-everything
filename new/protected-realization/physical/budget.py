from aperture import *
def report(w):
    n=20 if w==74 else 1
    cx,h,cz,z=(190,42,62,60) if w==74 else (10882,4,5,3)
    peak=w+8
    rec=n*peak+w+5+w+4
    assert rec==(1797 if w==74 else 13337)
    slots=7*(cx+h+cz+z)
    # Plus one transversal H for the destructive logical X measurement.
    live=7*(cx*52+h*33+cz*36+z*8+33)
    # Each recovery first uses m in plus six times, 24 CX and 12 CZ.
    # A retry takes another six X reads of m plus 12 each CX,CZ.
    # Upper bound includes two Pauli corrections per site.
    low=12*33+24*52+12*36
    high=low+12*33+12*52+12*36+7*16
    enc=3*33+30*52
    raw=8*n
    measured=raw*8*(13*52+2*33)
    fixed=raw*(1184+3*33)
    signed=raw*151
    f=n*56130
    loads={74:(55,32,0),4440:(12056,20210+1376,2048)}
    t,x,z0=loads[w]
    return dict(label_wires=w,live_slots=slots,service_whole=live,resource_count=n,
      live_peak_sites=7*peak,site_reads=7*(3*n+1),block_recoveries=rec,cut_turn_bounds=[low*rec,high*rec],
      work_encoder=enc,verified_lots_whole=f,raw_states=raw,
      timing_mean=dict(stops=raw*48,whole=measured),
      midpoint=dict(stops=raw*8,whole=fixed),
      compact=dict(signed_calls=raw,whole=signed),
      verified_midpoint_total_per_K=dict(whole_bounds=[live+rec*r+enc+f+fixed for r in (low,high)],stops=raw*8),
      trusted_initial_midpoint=dict(whole=t*1250+x*52+z0*8+(w+4)*enc,stops=t*8))
if __name__=='__main__':
    b=[report(w) for w in (74,4440)]
    for v in b:print('verified midpoint',v['label_wires'],v['verified_midpoint_total_per_K'])
    Path(sys.argv[1]).write_text(json.dumps(b,indent=2)+'\n')
