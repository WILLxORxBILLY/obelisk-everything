#!/usr/bin/env python3
"""Independent numerical/structural checks of the top storyboard artifacts."""
import json, math, re, hashlib
from pathlib import Path
R=Path(__file__).resolve().parent
m=json.loads((R/'MAP.json').read_text()); a=json.loads((R/'STORY-AGREEMENT.json').read_text())
wpath=R.parent/'pair-input'/'WORKING-STORY.json'; w=json.loads(wpath.read_text())
hashval=hashlib.sha256(wpath.read_bytes()).hexdigest()
assert hashval==m['working_story_sha256']==a['working_story_sha256']=='0966c20ad4f211dee2d996de8fd9b96540452620b4fd429c02add8e00cdca85d'
assert a['status'] in {'agree','agree_with_corrections','disagree'}
expected=[(x['id'],x['title']) for x in w['moments']]
assert [(x['id'],x['title']) for x in a['moments']]==expected==[(x['id'],x['title']) for x in m['moments']]
assert len(expected)==11 and len({c['id'] for c in m['cells']})==18
ids={c['id'] for c in m['cells']}; count=0; samples=[]
# Independent midpoint quadrature, not analytic integration used by builder.
def midpoint(cells, rotate=0, nang=360, nh=300):
    total=0.0
    for i in range(nang):
        t=(i+.5)*2*math.pi/nang
        for j in range(nh):
            y=(j+.5)/nh
            d=max((c['d'] for c in cells.values() if y<c['h'] and abs((t-math.radians((c['theta_degrees']+rotate)%360)+math.pi)%(2*math.pi)-math.pi)<math.pi/6),default=0)
            total+=(d*(1-y)+d*d/2)*2*math.pi/nang/nh
    return total
for i,row in enumerate(m['moments']):
    cells=row['present_cells']; absent=set(row['absent_or_unplaced'])
    assert set(cells).isdisjoint(absent) and set(cells)|absent==ids
    assert row['prior_moment']==(None if i==0 else expected[i-1][0])
    for c in cells.values():
        h,t,d,x,z=(c[k] for k in ('h','theta_degrees','d','x','z'))
        assert 0<=h<1 and 0<=t<360 and d>=0
        assert abs(math.hypot(x,z)-(1-h+d))<1e-6
        assert abs(((math.degrees(math.atan2(z,x))-t+180)%360)-180)<1e-4
        count+=1
    gap=row['conditional_gap']; vals=list(gap['unitless_band_volumes'].values())
    assert abs(sum(vals)-gap['whole_gap'])<3e-8
    for key in ('upper','middle','lower','angular_sectors','rival_possibility','population_placement_changes'): assert row[key]
    if i:
        difference=gap['whole_gap']-m['moments'][i-1]['conditional_gap']['whole_gap']
        assert ('up' if difference>1e-7 else 'down' if difference< -1e-7 else 'same')==gap['direction']
        for b,(v,p) in zip(['lower','middle','upper'],zip(vals,m['moments'][i-1]['conditional_gap']['unitless_band_volumes'].values())):
            assert ('up' if v-p>1e-7 else 'down' if v-p< -1e-7 else 'same')==gap['band_tendencies'][b]
    else: assert gap['direction']=='baseline'
    approx=midpoint(cells)
    err=abs(approx-gap['whole_gap'])
    assert err<.012,(row['id'],approx,gap['whole_gap'],err)
    samples.append({'id':row['id'],'midpoint_approx':round(approx,6),'analytic':gap['whole_gap'],'absolute_error':round(err,6)})
# Rotation by 90 degrees is exactly on the 1-degree numerical angular grid.
original=midpoint(m['moments'][5]['present_cells']); rotated=midpoint(m['moments'][5]['present_cells'],rotate=90)
assert abs(original-rotated)<1e-10
# Verify exact stored citation URLs against each cited source, separately from
# the external citation tool's known parenthesized-URL parsing issue.
ledger=json.loads((R/'citations.json').read_text())
report=(R/'REPORT.md').read_text(); agreement=(R/'STORY-AGREEMENT.md').read_text()
body,source_block=report.split('## Sources',1)
cited={int(n) for n in re.findall(r'\[(\d+)\]',body)}
expected_urls={s['id']:s['url'] for s in ledger['sources'] if s['id'] in cited}
listed={int(n):url for n,url in re.findall(r'^\[(\d+)\]\s+(https?://\S+)',source_block,re.M)}
assert expected_urls==listed, (expected_urls,listed)
assert set(m['cell_placement_rationale'])==ids
for profile in m['cell_placement_rationale'].values(): assert all(profile.get(k) for k in ('height','azimuth','departure'))
for id,title in expected:
    assert id in report and id in agreement
for u in ['https://wacohistory.org/items/show/177','https://corescholar.libraries.wright.edu/etd_all/1733','https://www.upi.com/Archives/1993/04/14/Cult-leader-David-Koreshs-lawyer-said-Wednesday-his-client/2392734760000','https://en.wikisource.org/wiki/Press_release_announcing_delivery_of_the_Danforth_report_(November_8,_2000)','https://irp.fas.org/congress/2001_hr/062001_danforth.html']:
    assert u in report
result={'status':'pass','working_story_sha256':hashval,'moment_count':len(expected),'cell_vocabulary_count':len(ids),'checked_present_coordinates':count,'moment_titles_ids_match':True,'bounds_radius_azimuth_checks':'pass','band_sum_and_sign_checks':'pass','midpoint_quadrature_resolution':'360 azimuth x 300 height','midpoint_results':samples,'rotation_test':{'moment':'M05','degrees':90,'original':original,'rotated':rotated,'absolute_difference':abs(original-rotated),'status':'pass'},'citations':'All cited IDs and exact full URLs independently match ledger; standard citations verifier fails on known parenthesized-URL parser issue. This check verifies identifiers, not factual support.'}
(R/'VALIDATION.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
