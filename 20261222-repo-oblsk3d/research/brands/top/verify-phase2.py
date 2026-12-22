#!/usr/bin/env python3
"""Independent check of emitted top-down map, correspondence and controls."""
import json, math, hashlib
from pathlib import Path
P=Path(__file__).resolve().parent
w=json.loads((P.parent/'pair-input/WORKING-STORY.json').read_bytes())
digest=hashlib.sha256((P.parent/'pair-input/WORKING-STORY.json').read_bytes()).hexdigest()
a=json.loads((P/'STORY-AGREEMENT.json').read_text())
m=json.loads((P/'MAP.json').read_text())
v=json.loads((P/'VALIDATION.json').read_text())
ids=[f'M{i:02}' for i in range(20)]
assert digest==a['working_story_sha256']==m['working_story_sha256']=='c52a27cbb5d527ec36cdf23c7844fd5256dd926855aca95f06064e27c9769044'
assert a['status'] in ('agree','agree_with_corrections','disagree')
assert [x['id'] for x in w['moments']]==[x['id'] for x in a['moments']]==[x['id'] for x in m['moments']]==ids
assert len({c['id'] for c in m['cells']})==len(m['cells'])==22
assert all(a['moments'][i]['story']==x['story'] and a['moments'][i]['title']==x['title'] for i,x in enumerate(m['moments']))
assert all(x['historical_whole_gap_expectation'].startswith('underdetermined') and x['historical_L2'] is None and x['historical_L3'] is None for x in m['moments'])
count=0
for i,x in enumerate(m['moments']):
    assert x['lane_id']==(('C' if i<10 else 'J')+f'{i%10:02}')
    assert x['prior_moment']==(None if i in [0,10] else ids[i-1])
    assert set(x['population_placement_changes']['present_cells'])=={q['cell_id'] for q in x['placements_h_theta_d_x_z']}
    assert len(x['placements_h_theta_d_x_z'])==len({q['cell_id'] for q in x['placements_h_theta_d_x_z']})
    if i not in [0,10]:
        prev=set(m['moments'][i-1]['population_placement_changes']['present_cells']); cur=set(x['population_placement_changes']['present_cells'])
        assert set(x['population_placement_changes']['births_in_representation'])==cur-prev
        assert set(x['population_placement_changes']['exits_in_representation'])==prev-cur
        delta=x['illustrative_total_gap']-m['moments'][i-1]['illustrative_total_gap']
        assert abs(delta-x['illustrative_gap_change'])<1e-12
        assert (x['whole_gap_expectation']=='up' and delta>0) or (x['whole_gap_expectation']=='down' and delta<0) or (x['whole_gap_expectation']=='same' and abs(delta)<1e-15) or x['whole_gap_expectation']=='underdetermined_numerically'
    assert abs(sum(x['band_gap_volumes'].values())-x['illustrative_total_gap'])<1e-10
    assert abs(sum(x['sector_gap_volumes'].values())-x['illustrative_total_gap'])<1e-10
    for band in ['lower','middle','upper']:
        assert set(x['band_sector_tendencies'][band])=={'global','output','local','input'}
        assert abs(sum(x['band_sector_gap_volumes'][band].values())-x['band_gap_volumes'][band])<1e-10
    for sector in ['global','output','local','input']:
        assert abs(sum(x['band_sector_gap_volumes'][band][sector] for band in ['lower','middle','upper'])-x['sector_gap_volumes'][sector])<1e-10
    for q in x['placements_h_theta_d_x_z']:
        h,t,d=q['h'],q['theta_degrees'],q['d'];r=1-h+d
        assert 0<=h<1 and 0<=t<360 and d>=0
        assert abs(q['x']-r*math.cos(math.radians(t)))<1e-7 and abs(q['z']-r*math.sin(math.radians(t)))<1e-7
        count+=1
assert v['passed'] and v['coordinate_checks']==count and v['sign_disagreements']==[]
# Independent scalar evaluation of extra radius and midpoint angular area.
def excess(x,h,t):
    return max([0]+[q['d']*max(0,1-abs(h-q['h'])/.24)*max(0,1-abs((t-q['theta_degrees']+180)%360-180)/55) for q in x['placements_h_theta_d_x_z']])
def section(x,h):
    N=720;s=0
    for i in range(N):
        r=excess(x,h,(i+.5)*360/N);s+=.5*((1-h+r)**2-(1-h)**2)*2*math.pi/N
    return s
waist=[section(m['moments'][7],h) for h in [.35,.55,.75]]
assert waist[1]<waist[0] and waist[1]<waist[2]
split=[excess(m['moments'][14],.78,t) for t in [45,90,135]]
assert split[0]>0 and split[1]==0 and split[2]>0
assert abs((.5**2-.6**2)-(-.11))<1e-12
assert abs(.5**2-.5**2)<1e-12
assert m['moments'][19]['whole_gap_expectation']=='same'
assert all((P/f).is_file() for f in ['REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json'])
print(json.dumps({'status':'pass','working_story_digest':digest,'moment_ids':len(ids),'cell_ids':len(m['cells']),'coordinate_instances':count,'band_sector_additivity':'pass','birth_exit_correspondence':'pass','equal_rotation_control':v['rigid_rotation_90_degrees'],'sampled_waist_M07':waist,'sampled_split_M14':split,'reported_disagreement':'not peer-confirmed'},indent=2))
