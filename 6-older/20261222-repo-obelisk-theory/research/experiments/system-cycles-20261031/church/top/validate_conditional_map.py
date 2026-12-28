#!/usr/bin/env python3
"""Independent domain, identity, numeric integration and rotation checks."""
import hashlib,json,math,sys
from pathlib import Path
p=Path(__file__).resolve().parent
j=json.loads((p/'MAP.json').read_text())
w=json.loads((p.parent/'pair-input'/'WORKING-STORY.json').read_text())
a=json.loads((p/'STORY-AGREEMENT.json').read_text())
checks=[]
def check(name,condition,detail=None):
    checks.append({'name':name,'pass':bool(condition),'detail':detail})
ids=[m['id'] for m in j['moments']]
check('moment_ids_match_working_story',ids==[m['id'] for m in w['moments']]==[m['id'] for m in a['moments']])
check('moment_ids_contiguous',ids==[f'M{i:02d}' for i in range(12)])
check('cell_vocabulary_matches_working_story',[c['id'] for c in j['cells']]==[c['id'] for c in w['cells']])
sha=hashlib.sha256((p.parent/'pair-input'/'WORKING-STORY.json').read_bytes()).hexdigest()
check('frozen_story_sha256',sha==a['working_story_sha256']=='3655ef9d02c27029dabbc4df0b08c328fa6f05dd003ac373ac1676f232fb1014',sha)
check('angles_cardinal_convention', all(x in j['coordinate_semantics']['theta_degrees'] for x in ['global 0','output 90','local 180','input 270']))
sectors=['global','output','local','input']; bands={'lower':(0,1/3),'middle':(1/3,2/3),'upper':(2/3,1)}
def sec(theta): return sectors[int(((theta+45)%360)//90)]
def independent_volume(cells, rotation=0):
    # Midpoint quadrature, not the analytic primitive in the builder.
    out={b:{s:0.0 for s in sectors} for b in bands}; n=6000
    for b,(lo,hi) in bands.items():
        dh=(hi-lo)/n
        for s in sectors:
            rs=[1-c['h']+c['d'] for c in cells if lo<=c['h']<hi and sec((c['theta_degrees']+rotation)%360)==s]
            if not rs:continue
            radius=max(rs)
            out[b][s]=sum(max(0.0,radius*radius-(1-(lo+(i+.5)*dh))**2) for i in range(n))*dh*math.pi/4
    return out
errors=[];max_quad=0;max_rotation=0; count=0
for i,m in enumerate(j['moments']):
    cells=m['cells']; count+=len(cells)
    if len({c['id'] for c in cells})!=len(cells): errors.append(m['id']+':duplicate cell')
    if m['prior_moment']!=(None if i==0 else ids[i-1]):errors.append(m['id']+':prior')
    for c in cells:
        h,t,d=c['h'],c['theta_degrees'],c['d']; r=1-h+d
        if not (0<=h<1 and 0<=t<360 and d>=0 and r>=1-h):errors.append(m['id']+c['id']+':domain')
        if abs(c['r']-r)>1e-8 or abs(c['x']-r*math.cos(math.radians(t)))>1e-8 or abs(c['z']-r*math.sin(math.radians(t)))>1e-8:errors.append(m['id']+c['id']+':cartesian')
        if c['sector']!=sec(t) or not (bands[c['band']][0]<=h<bands[c['band']][1]):errors.append(m['id']+c['id']+':classification')
    grid=independent_volume(cells); rotated=independent_volume(cells,90)
    total=sum(grid[b][s] for b in bands for s in sectors); rot=sum(rotated[b][s] for b in bands for s in sectors)
    max_rotation=max(max_rotation,abs(total-rot)); max_quad=max(max_quad,abs(total-m['whole_gap']['value']))
    for b in bands:
        max_quad=max(max_quad,abs(sum(grid[b].values())-m[b]['gap']))
        for s in sectors:max_quad=max(max_quad,abs(grid[b][s]-m['sectors'][s]['height_breakdown'][b]))
    if i:
        old=j['moments'][i-1]['whole_gap']['value']; delta=m['whole_gap']['value']-old
        if abs(delta-m['whole_gap']['change'])>2e-9:errors.append(m['id']+':delta')
        dsign='up' if delta>1e-8 else ('down' if delta < -1e-8 else 'same')
        if dsign!=m['whole_gap']['direction']:errors.append(m['id']+':sign')
check('all_present_cell_domains_projections_and_prior_ids',not errors,{'present_cell_records':count,'errors':errors})
check('independent_midpoint_quadrature_matches_analytic',max_quad<2e-8,{'max_absolute_error':max_quad,'midpoints_per_band_sector':6000})
check('quarter_turn_equal_volume',max_rotation<1e-12,{'max_absolute_error':max_rotation})
check('M04_no_transfer_no_shape_change',j['moments'][4]['whole_gap']['direction']=='same' and j['moments'][4]['cells']==j['moments'][3]['cells'])
check('M09_upper_down_lower_up_total_up',j['moments'][9]['upper']['direction']=='down' and j['moments'][9]['lower']['direction']=='up' and j['moments'][9]['whole_gap']['direction']=='up')
check('M09_exits_and_mandate_persists','C07' not in [c['id'] for c in j['moments'][9]['cells']] and 'C14' not in [c['id'] for c in j['moments'][9]['cells']] and 'C02' in [c['id'] for c in j['moments'][9]['cells']])
result={'status':'pass' if all(c['pass'] for c in checks) else 'fail','scope':'Coordinate consistency and coarse diagnostic arithmetic only; not empirical, theoretical, or partner validation.','checks':checks}
(p/'VALIDATION-TOP.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2));sys.exit(0 if result['status']=='pass' else 1)
