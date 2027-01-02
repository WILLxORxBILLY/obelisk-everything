#!/usr/bin/env python3
"""Independently check every emitted coordinate, keyframe and transition."""
import copy, json, math, hashlib
from pathlib import Path
from datetime import datetime, timezone
P=Path(__file__).resolve().parent
m=json.loads((P/'MAP.json').read_text())
a=json.loads((P/'STORY-AGREEMENT.json').read_text())
wpath=P.parent/'pair-input'/'WORKING-STORY.json'
w=json.loads(wpath.read_text())

def check(data):
    errors=[]; npoint=0; nkey=0; transitions=0
    def require(ok,msg):
        if not ok: errors.append(msg)
    expected=[f'M{i:02}' for i in range(12)]
    ids=[c['id'] for c in data['cell_vocabulary']]; cells={c['id']:c for c in data['cell_vocabulary']}
    require(len(ids)==len(set(ids)) and ids==[f'C{i:02}' for i in range(21)],'cell ID sequence or uniqueness')
    require([s['id'] for s in data['moments']]==expected,'moment ID sequence or uniqueness')
    poles=data['axis_convention']['azimuth_deg']
    require(poles=={'global':0,'output':90,'local':180,'input':270},'azimuth pole definitions')
    for angle,expected_xy in [(0,(1,0)),(90,(0,1)),(180,(-1,0)),(270,(0,-1))]:
        xy=(math.cos(math.radians(angle)),math.sin(math.radians(angle)))
        require(all(abs(a-b)<1e-12 for a,b in zip(xy,expected_xy)),f'azimuth trigonometry {angle}')
    for cid,c in cells.items():
        start=int(c['first_represented'][1:]); stop=int(c['last_represented'][1:]); keys=c['keyframes']
        require(0<=start<=stop<12, f'{cid}: presence interval')
        ki=[int(k['moment'][1:]) for k in keys]
        require(ki==sorted(set(ki)) and ki[0]==start and all(start<=k<=stop for k in ki),f'{cid}: ordered unique keyframes')
        for previous, current in zip(keys, keys[1:]):
            require(any(previous[q] != current[q] for q in ('h','theta_deg','d')), f'{cid} {current["moment"]}: unchanged keyframe mislabeled as change')
        for k in keys:
            nkey+=1
            require(0<=k['h']<1 and 0<=k['theta_deg']<360 and k['d']>=0,f'{cid} {k["moment"]}: keyframe domain')
            require(set(k['rationale'])=={'h','theta','d'} and all(k['rationale'].values()),f'{cid} {k["moment"]}: axis reasons')
    for i,s in enumerate(data['moments']):
        pointids=[p['cell_id'] for p in s['points']]; absids=s['not_represented']
        require(len(pointids)==len(set(pointids)) and len(absids)==len(set(absids)),f'{s["id"]}: duplicate cells')
        require(set(pointids).isdisjoint(absids) and set(pointids)|set(absids)==set(ids),f'{s["id"]}: presence partition')
        events=s['transitions']; transitions+=len(events)
        actual={(e['cell_id'],e['event']) for e in events}
        require(len(actual)==len(events),f'{s["id"]}: duplicate events')
        anticipated=set()
        for cid,c in cells.items():
            start=int(c['first_represented'][1:]); end=int(c['last_represented'][1:]); present=start<=i<=end
            require((cid in pointids)==present,f'{s["id"]} {cid}: interval consistency')
            if i==start: anticipated.add((cid,'representation_birth'))
            if i==end+1: anticipated.add((cid,'representation_exit'))
            if i>start and i<=end and any(k['moment']==s['id'] for k in c['keyframes']): anticipated.add((cid,'keyframe_change'))
        require(actual==anticipated,f'{s["id"]}: transition set mismatch')
        for p in s['points']:
            npoint+=1; cid=p['cell_id']; h=p['h']; theta=p['theta_deg']; d=p['d']; r=1-h+d
            require(0<=h<1 and 0<=theta<360 and d>=0, f'{s["id"]} {cid}: domain')
            require(math.isfinite(h) and math.isfinite(theta) and math.isfinite(d),f'{s["id"]} {cid}: finite')
            require(abs(p['r']-r)<1e-12 and r+1e-12>=1-h,f'{s["id"]} {cid}: outside/surface')
            require(abs(p['x']-r*math.cos(math.radians(theta)))<1e-12 and abs(p['z']-r*math.sin(math.radians(theta)))<1e-12,f'{s["id"]} {cid}: Cartesian')
            require(abs(math.hypot(p['x'],p['z'])-r)<1e-12,f'{s["id"]} {cid}: radial verification')
            k=[x for x in cells[cid]['keyframes'] if int(x['moment'][1:])<=i][-1]
            require(p['anchor_moment']==k['moment'] and all(p[q]==k[q] for q in ('h','theta_deg','d')),f'{s["id"]} {cid}: hold/interpolation rule')
            require(p['axis_rationale']==k['rationale'],f'{s["id"]} {cid}: rationale consistency')
        require(s['activation_L2'] is None and s['gap'] is None and s['L3'] is None and s['V'] is None,f'{s["id"]}: fabricated historical measurement')
    return errors,{'coordinates_checked':npoint,'keyframes_checked':nkey,'transitions_checked':transitions,
                   'moments_checked':len(data['moments']),'cell_ids_checked':len(ids),'angular_poles_checked':4}

errors,counts=check(m)
sha=hashlib.sha256(wpath.read_bytes()).hexdigest()
if sha!=m['working_story_sha256'] or sha!=a['working_story_sha256']: errors.append('working story hash mismatch')
if [x['id'] for x in a['moments']]!=[x['id'] for x in m['moments']] or [x['title'] for x in a['moments']]!=[x['title'] for x in m['moments']]: errors.append('agreement-to-map moment mismatch')
if [x['id'] for x in w['moments']]!=[x['id'] for x in m['moments']]: errors.append('working story moment mismatch')

# Mutation tests show the checker actually rejects important defects.
mutations={}
for name, mutate in [
 ('h_at_apex',lambda d: d['moments'][0]['points'][0].__setitem__('h',1)),
 ('negative_departure',lambda d: d['moments'][0]['points'][0].__setitem__('d',-.1)),
 ('cartesian_error',lambda d: d['moments'][0]['points'][0].__setitem__('x',999)),
 ('angular_pole_error',lambda d: d['axis_convention']['azimuth_deg'].__setitem__('input',180)),
 ('missing_transition',lambda d: d['moments'][0]['transitions'].pop()),
 ('duplicate_cell_id',lambda d: d['cell_vocabulary'][1].__setitem__('id','C00')),
]:
    test=copy.deepcopy(m); mutate(test)
    try: test_errors,_=check(test); mutations[name]={'rejected':bool(test_errors),'first_error':test_errors[0] if test_errors else None}
    except (KeyError,IndexError,TypeError,ValueError) as exc: mutations[name]={'rejected':True,'first_error':type(exc).__name__+': '+str(exc)}
    if not mutations[name]['rejected']: errors.append('mutation escaped: '+name)
output={'status':'pass' if not errors else 'fail','checked_at_utc':datetime.now(timezone.utc).isoformat(),
 'working_story_sha256':sha,'counts':counts,'checks':['all h in [0,1), theta in [0,360), d nonnegative',
 'all positions outside or on reference surface and never apex','all Cartesian values and radius via independent recomputation',
 'four angular poles and trigonometric directions','all labels unique and all moments partition present/absent',
 'all keyframes, initial anchors, represented births and exits, and changed-anchor events','all point-to-anchor hold rules and axis rationale keys',
 'agreement and frozen working spine IDs and SHA','historical L2, gap, L3 and V remain null'],
 'mutation_tests':mutations,'errors':errors,
 'limits':'These are structural and arithmetic checks. They do not establish empirical truth, A operativity, coordinate scale calibration, cell placeability, historical causality, or geometric volume.'}
(P/'VALIDATION.json').write_text(json.dumps(output,ensure_ascii=False,indent=2)+'\n')
print(json.dumps(output,indent=2))
if errors: raise SystemExit(1)
