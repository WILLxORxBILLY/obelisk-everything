"""Exact data for the second atlas and self-contained browser assembly."""
from pathlib import Path
import csv,json,base64
from fractions import Fraction as Q
from itertools import product
if not __debug__:raise SystemExit(2)
def read(p):return list(csv.DictReader(open(p)))
def export(p,rows):
    with open(p,'w',newline='') as f:csv.writer(f,lineterminator='\n').writerows(rows)
def data():
    old=json.loads(Path('../../residual/atlas/atlas.json').read_text())
    obj={k:old[k] for k in ('stars','actors')}
    for f,p in [('planes','axes'),('transport','selectors'),('transport','clock'),('transport','correlations'),('higher','endpoints')]:
        obj[p]=read('../'+f+'/'+p+'.csv')
    prices=dict(W=(Q(1,80),Q(9,80)),D=(Q(5,512),Q(23,128)),P=(Q(3,160),Q(3,40)),
        H=(Q(7,240),Q(1,15)),C=(Q(5,256),Q(329,64)),J=(Q(19,640),Q(23,160)))
    # J is a ten-edge complement with independent signs at a=2.
    # q=.3 disjoint, .1 same, .6 incident -> s=.4+1.5=1.9, t=.5+1.2+.6=2.3
    assert 256*(prices['J'][0]+prices['J'][1]/8-Q(17,640))==18*Q(3,10)
    obj['prices']=prices
    G=[['curve','added_mass','S','T']]
    for a in range(201):
        x=Q(a,200)
        rows={'HP':(Q(9,80)-Q(5,4)*(Q(1,15)+x*x/120),Q(1,15)+x*x/120),
              'PW':((24+8*x-16*x*x)/1280,(96+32*x+16*x*x)/1280),
              'WC':((16-32*x+41*x*x)/1280,(144+1152*x+5284*x*x)/1280)}
        for k,g,u in [('WD',Q(5,4),Q(3,2)),('PD',Q(3,2),Q(0))]:
            i,j=k
            row=tuple((1-x)**2*prices[i][h]+x*x*prices[j][h]+2*x*(1-x)*(g/64 if h==0 else (g+u)/16) for h in range(2))
            rows[k]=row
        for k,(s,t) in rows.items():
            G.append([k,x,s,t])
            if x==0 or x==1: assert (s,t)==prices[k[int(x)]]
            assert s+t/8>=Q(17,640)
    export('budget.csv',G)
    obj['curves']=read('budget.csv')
    obj['coords']={'W':[tuple(2*s*int(i==j) for i in range(5)) for j in range(5) for s in (1,-1)],
                   'D':[v for v in product((-1,1),repeat=5) if sum(v)%4==1]}
    assert len(obj['coords']['D'])==16
    tab=[['law','index','sign_pattern_in_units_of_1_over_sqrt2','cosine','multiplicity','pair_S','pair_T']]
    for k,V in obj['coords'].items():
        a=Q(sum(i*i for i in V[0]),2)
        totals=[0,0]
        for j,v in enumerate(V):
            dots=[Q(sum(x*y for x,y in zip(v,w)),2) for w in V]
            for dot in sorted(set(dots)):
                g=max(Q(0),(1+dot)**2-(a-1)**2)
                s,t=g/64,(g+(a-1)**2)/16
                tab.append([k,j,' '.join(map(str,v)),dot/a,dots.count(dot),s,t])
                totals[0]+=s*dots.count(dot)
                totals[1]+=t*dots.count(dot)
        assert tuple(v/len(V)**2 for v in totals)==prices[k]
    export('geometry.csv',tab)
    obj['geometry']=read('geometry.csv')
    left=Q(7,172)
    obj['switch']=[]
    for v in [Q(1,36),Q(5,124),left,Q(1,16),Q(1,8)-Q(1,2**39),Q(1,8),Q(1,8)+Q(1,2**39),Q(1,6),Q(5,4)]:
        row={n:s+v*t for n,(s,t) in prices.items()}
        if v==left:assert row['D']==row['W']
        if v==Q(1,6): assert row['W']==row['P']
        if v==Q(5,4): assert row['P']==row['H']
        if v==Q(1,36): assert row['W']-row['D']==Q(1,1152)
        obj['switch'].append({'k':v,**row})
    export('phase.csv',[['k',*prices]]+[list(r.values()) for r in obj['switch']])
    modes=[['m','D','K','norm_squared_minus','raw_defect','selected_defect']]
    for m in range(2,17):
        d=2**m;k=2*m+1
        fs={Q(v['Fminus']) for v in obj['selectors'] if int(v['m'])==m}
        assert len(fs)==1
        f=fs.pop()
        w=Q((d+2)*(d-k+1),2*d*k*(d+1))
        assert w*d*d==Q(d*(d+1)-d*(k-1),2*k)-Q(d,2*(d+1))
        modes.append([m,d,k,w,d*d*w,d*d*w*f*f])
    export('gram.csv',modes)
    obj['gram']=read('gram.csv')
    print('1005 rational budget rows, 356 ordered W/D pairs, 9 multiplier comparisons, 15 Gram modes PASS')
    return obj
if __name__=='__main__':
    config=json.dumps(data(),default=str,separators=(',',':'))
    Path('data.json').write_text(config+'\n')
    pages=['domain/domain.html','results/coverage.html','atlas/slack/index.html']
    old=[base64.b64encode(Path('../../residual/'+p).read_bytes()).decode() for p in pages]
    Path('Structure.html').write_text(Path('source.html.in').read_text().replace('__DATA__',config).replace('__OLD__',json.dumps(old)))
