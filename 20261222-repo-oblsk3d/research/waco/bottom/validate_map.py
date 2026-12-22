#!/usr/bin/env python3
"""Independent checks of MAP.json against the frozen spine and keyframes."""
import collections, hashlib, json, math, pathlib, sys
P=pathlib.Path(__file__).resolve().parent
raw=(P/'../pair-input/WORKING-STORY.json').read_bytes()
w=json.loads(raw); a=json.loads((P/'STORY-AGREEMENT.json').read_text()); m=json.loads((P/'MAP.json').read_text())
errors=[]; checks=collections.Counter(); stats=collections.Counter(); tol=2e-10

def ck(ok,msg,group):
    checks[group]+=1
    if not ok: errors.append(msg)

def close(x,y): return math.isclose(x,y,rel_tol=tol,abs_tol=tol)

sha=hashlib.sha256(raw).hexdigest()
ck(sha==a['working_story_sha256']==m['working_story_sha256'],'frozen spine hash mismatch','identity')
ids=[v['id'] for v in w['moments']]
ck(ids==[f'M{i:02}' for i in range(len(ids))], 'frozen moments not sequential','identity')
ck(ids==[v['id'] for v in a['moments']]==[v['id'] for v in m['moments']], 'moment mismatch', 'identity')
ck([v['title'] for v in w['moments']]==[v['title'] for v in m['moments']]==[v['title'] for v in a['moments']], 'title mismatch','identity')
cids=[c['id'] for c in m['cells']]
ck(len(cids)==len(set(cids)) and len(cids) in range(12,25),'cell count/duplicate','identity')
ck(set(cids)==set(m['keyframes']),'keyframe/cell id mismatch','identity')
for theta,x,z in [(0,1,0),(90,0,1),(180,-1,0),(270,0,-1)]:
    ck(close(math.cos(math.radians(theta)),x) and close(math.sin(math.radians(theta)),z),f'axis pole {theta}','axis')
valid={'present','present_conditional','not_present','ended','unknown'}
for c in m['cells']:
    ck(all(c.get(x) for x in ('id','meaning','kind','height_rationale','theta_rationale','departure_rationale','evidence','uncertainty')),f'missing cell metadata {c["id"]}','identity')
for cid,anchors in m['keyframes'].items():
    anchor_idx=[ids.index(v['moment']) if v['moment'] in ids else -1 for v in anchors]
    ck(anchor_idx and anchor_idx[0]==0 and anchor_idx==sorted(set(anchor_idx)), f'bad anchors {cid}','transitions')
    for an in anchors:
        ck(an['status'] in valid and bool(an['rationale']),f'bad keyframe {cid} {an}','transitions')
        ck((an['status'] in {'present','present_conditional'})==(an['h_theta_d'] is not None),f'keyframe placement mismatch {cid} {an}','transitions')
for mi,mon in enumerate(m['moments']):
    states=mon['cells']; by={q['cell_id']:q for q in states}
    ck(len(states)==len(cids) and len(by)==len(cids) and set(by)==set(cids),f'wrong cell states at {mon["id"]}','identity')
    ck(mon['L2'] is None and mon['gap'] is None, f'fabricated historical reading {mon["id"]}', 'reading')
    for cid in cids:
        q=by[cid]; status=q['status']; stats[status]+=1
        ck(status in valid, f'invalid status {mon["id"]}:{cid}', 'transitions')
        eligible=[v for v in m['keyframes'][cid] if ids.index(v['moment'])<=mi]
        anchor=eligible[-1]
        ck(q['anchor_moment']==anchor['moment'] and status==anchor['status'] and q['anchor_reason']==anchor['rationale'],f'not held from latest anchor {mon["id"]}:{cid}', 'transitions')
        positioned=status in {'present','present_conditional'}
        coordkeys=('h','theta_degrees','d','r','x','z')
        if not positioned:
            ck(not any(k in q for k in coordkeys),f'coordinates on missing cell {mon["id"]}:{cid}','domain')
            continue
        stats['coordinates_checked']+=1
        ck(all(isinstance(q.get(k),(int,float)) and math.isfinite(q[k]) for k in coordkeys),f'nonfinite/missing {mon["id"]}:{cid}', 'domain')
        h,t,d,r,x,z=(q[k] for k in coordkeys)
        ck(0<=h<1 and 0<=t<360 and d>=0,f'domain fail {mon["id"]}:{cid}','domain')
        ck(r>=1-h-tol and r>0, f'cone/apex exclusion fail {mon["id"]}:{cid}','domain')
        ck(close(r,1-h+d) and close(x,r*math.cos(math.radians(t))) and close(z,r*math.sin(math.radians(t))), f'Cartesian fail {mon["id"]}:{cid}', 'geometry')
        ck(close(math.hypot(x,z),r) and close(((math.degrees(math.atan2(z,x))%360)-t)%360,0) or (close(math.hypot(x,z),r) and close(((math.degrees(math.atan2(z,x))%360)-t)%360,360)), f'angle inverse fail {mon["id"]}:{cid}', 'geometry')
        ck(all(q.get(k) for k in ('rationale_h','rationale_theta','rationale_d')),f'axis rationale absent {mon["id"]}:{cid}','identity')
        ck(all(close(v,b) for v,b in zip((h,t,d),anchor['h_theta_d'])),f'anchor value mismatch {mon["id"]}:{cid}','transitions')
        if status=='present_conditional':
            ck(mi>=9 and mon['L1']=='unknown',f'conditional is not marked unknown-L1 {mon["id"]}:{cid}','reading')
ck(next(c for c in m['moments'][9]['cells'] if c['cell_id']=='C08')['status']=='ended','destroyed site shelter not ended','history_guards')
ck(next(c for c in m['moments'][10]['cells'] if c['cell_id']=='C19')['status']=='present_conditional','survivor memorial not conditional','history_guards')
ck(all(m['moments'][i]['L1']=='unknown' for i in (9,10)),'post-fire L1 asserted','history_guards')
# Explicitly report state transitions, without calling unknown an exit or death.
transitions=collections.Counter()
for before,after in zip(m['moments'],m['moments'][1:]):
    b={c['cell_id']:c for c in before['cells']}; z={c['cell_id']:c for c in after['cells']}
    for cid in cids:
        if b[cid]['status']!=z[cid]['status']: transitions[b[cid]['status']+' -> '+z[cid]['status']]+=1
result={'status':'pass' if not errors else 'fail','working_story_sha256':sha,'map_sha256':hashlib.sha256((P/'MAP.json').read_bytes()).hexdigest(),'moment_count':len(ids),'cell_count':len(cids),'cell_states':sum(stats[s] for s in valid),'positioned_coordinates_checked':stats['coordinates_checked'],'statuses':{s:stats[s] for s in sorted(valid)},'status_transitions':dict(transitions),'checks_executed':dict(checks),'errors':errors,'limitations':['These are domain, identity, reproducibility and bookkeeping checks, not historical or semantic validation.','No historical gap, L3, empirical L2, State Law value or empirical calibration was calculated.','Conditional post-fire placements do not establish that A remains operative.']}
(P/'VALIDATION.json').write_text(json.dumps(result,indent=2,ensure_ascii=False)+'\n')
print(json.dumps(result,indent=2,ensure_ascii=False))
sys.exit(bool(errors))
