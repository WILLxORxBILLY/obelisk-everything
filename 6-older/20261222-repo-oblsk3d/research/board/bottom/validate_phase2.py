#!/usr/bin/env python3
"""Validate the generated bottom-up map against declared semantics and keyframes.

Run from any directory: python3 validate_phase2.py. Writes VALIDATION.json next
 to this script and exits nonzero on failure. This checks structural/geometric
 consistency, not the truth or empirical quality of any semantic assignment.
"""
import json, math, hashlib, pathlib, sys, datetime
P=pathlib.Path(__file__).resolve().parent
m=json.loads((P/'MAP.json').read_text()); a=json.loads((P/'STORY-AGREEMENT.json').read_text())
wbytes=(P.parent/'pair-input'/'WORKING-STORY.json').read_bytes(); w=json.loads(wbytes)
errors=[]; checked=0; comparisons=0; transition_count=0

def check(ok, message):
    global checked
    checked+=1
    if not ok: errors.append(message)

def close(a,b,tol=1e-8): return abs(a-b)<tol
sha=hashlib.sha256(wbytes).hexdigest()
check(sha=='be5f0926ab05a027a81bf46993387489211b36a16006393ca7f01416ff98768a','working story hash')
check(m['working_story_sha256']==sha==a['working_story_sha256'],'binding mismatch')
ids=[f'M{i:02d}' for i in range(12)]
check([v['id'] for v in w['moments']]==ids,'working sequence mismatch')
check([v['id'] for v in m['moments']]==ids,'map sequence mismatch')
check([v['id'] for v in a['moments']]==ids,'agreement sequence mismatch')
check(a['status'] in ('agree','agree_with_corrections','disagree'),'agreement status invalid')
check(all(x['story']==y['story'] and x['title']==y['title'] for x,y in zip(m['moments'],a['moments'])),'agreement and map story differ')
check([v['id'] for v in m['cells']]==[f'C{i:02d}' for i in range(18)],'cell IDs not stable and consecutive')
check(m['convention']['poles']=={'global':0,'output':90,'local':180,'input':270},'pole labels do not match')
for theta,x,z in [(0,1,0),(90,0,1),(180,-1,0),(270,0,-1)]:
    check(close(math.cos(math.radians(theta)),x) and close(math.sin(math.radians(theta)),z),f'quarter-turn {theta} wrong')
byid={c['id']:c for c in m['cells']}
check(len(byid)==len(m['cells']),'duplicate cell IDs')
for c in m['cells']:
    cid=c['id']; birth=c['birth']; last=c['last_present']; keys=c['keyframes']; ki=[v['moment'] for v in keys]
    check(birth in ids and last in ids and ids.index(birth)<=ids.index(last),f'{cid}: invalid presence bounds')
    check(len(ki)==len(set(ki)) and ki==sorted(ki),f'{cid}: duplicate/unsorted keyframes')
    check(all(k in ids and ids.index(birth)<=ids.index(k)<=ids.index(last) for k in ki),f'{cid}: keyframe outside presence')
    check(all(c['base_axis_rationale'].get(k,'').strip() for k in ('h','theta','d')),f'{cid}: missing base rationale')
    for key in keys:
        check(all(key['rationale'].get(k,'').strip() for k in ('h','theta','d')),f'{cid}/{key["moment"]}: missing rationale')
for i, moment in enumerate(m['moments']):
    mid=moment['id']; points=moment['coordinates']; observed=[p['cell'] for p in points]
    expected=[c['id'] for c in m['cells'] if ids.index(c['birth'])<=i<=ids.index(c['last_present'])]
    check(len(observed)==len(set(observed)),f'{mid}: duplicate cell instance')
    check(set(observed)==set(expected),f'{mid}: birth/exit presence mismatch')
    for p in points:
        cid=p['cell']; c=byid[cid]; h=p['h']; theta=p['theta_deg']; d=p['d']; r=p['r']; x=p['x']; z=p['z']
        check(all(math.isfinite(v) for v in [h,theta,d,r,x,z]),f'{mid}/{cid}: nonfinite')
        check(0<=h<1,f'{mid}/{cid}: height outside cell domain, apex excluded')
        check(0<=theta<360,f'{mid}/{cid}: theta outside domain')
        check(d>=0,f'{mid}/{cid}: negative departure / cone interior')
        check(close(r,1-h+d),f'{mid}/{cid}: radius formula')
        check(r>=1-h-1e-8,f'{mid}/{cid}: inside cone')
        check(close(x,r*math.cos(math.radians(theta))) and close(z,r*math.sin(math.radians(theta))),f'{mid}/{cid}: Cartesian formula')
        check(close(math.hypot(x,z),r),f'{mid}/{cid}: radial projection')
        angle=math.degrees(math.atan2(z,x))%360
        check(abs((angle-theta+180)%360-180)<1e-6,f'{mid}/{cid}: inverse azimuth')
        check(all(p['axis_rationale'].get(k,'').strip() for k in ('h','theta','d')),f'{mid}/{cid}: missing axis rationale')
        applicable=[k for k in c['keyframes'] if ids.index(k['moment'])<=i]
        if applicable:
            k=applicable[-1]; expected_vals=(k['h'],k['theta_deg'],k['d']); keymid=k['moment']; rationale=k['rationale']
        else: expected_vals=tuple(c['initial_h_theta_d']); keymid=c['birth']; rationale=c['base_axis_rationale']
        check(all(close(q,v) for q,v in zip((h,theta,d),expected_vals)),f'{mid}/{cid}: keyframe step-hold mismatch')
        check(p['coordinate_keyframe']==keymid and p['axis_rationale']==rationale,f'{mid}/{cid}: provenance mismatch')
        comparisons+=1
    if i:
        previous={p['cell']:p for p in m['moments'][i-1]['coordinates']}; current={p['cell']:p for p in points}
        for cid in previous.keys() & current.keys():
            changed=any(not close(previous[cid][k],current[cid][k]) for k in ('h','theta_deg','d'))
            if changed:
                transition_count+=1
                check(any(v['moment']==mid for v in byid[cid]['keyframes']),f'{mid}/{cid}: unkeyed transition')
inv=m['invocations'][0]; check(inv['moments']==ids,'invocation moment scope')
check(0<inv['L2']['value']<=1 and inv['L1'].startswith('1 '),'L1/L2 stipulation contradictory')
check(len(m['invocations'])==1,'unexpected invocation count')
# JSON must be standard finite JSON, not Python's permissive NaN handling.
for name in ['MAP.json','STORY-AGREEMENT.json','PHASE1.json','STORY-SEED.json']:
    json.loads((P/name).read_text(), parse_constant=lambda v: (_ for _ in ()).throw(ValueError(v)))
    check(True,f'{name}: strict JSON')
result={'status':'pass' if not errors else 'fail','checked_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'working_story_sha256':sha,'checks':checked,'moments':len(ids),'cells':len(byid),'coordinates_checked':comparisons,'transitions_checked':transition_count,'angular_poles_checked':[0,90,180,270],'checks_cover':['strict JSON','working-story SHA-256 and exact moment IDs','agreement/map story equality','unique stable cell IDs','birth/last-presence and keyframe domains','each cell point finite and 0 <= h < 1, 0 <= theta < 360, d >= 0','cone interior exclusion (surface permitted) and r=1-h+d','Cartesian projection, inverse angle and pole convention','every point step-hold expansion and per-axis rationale provenance','each changed transition corresponds to a declared keyframe','stipulated L1/L2 consistency'],'not_checked':['empirical meaning, calibration or representativeness','truth of scenario or alternative causal accounts','envelope, gap volume, L3 or V','partner acceptance'], 'errors':errors}
(P/'VALIDATION.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2)); sys.exit(1 if errors else 0)
