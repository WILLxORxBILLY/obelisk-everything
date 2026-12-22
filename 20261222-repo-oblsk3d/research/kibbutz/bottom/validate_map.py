#!/usr/bin/env python3
"""Validate every supplied cell coordinate/keyframe and the frozen story binding."""
import hashlib,json,math,sys
from pathlib import Path
P=Path(__file__).resolve().parent
m=json.loads((P/'MAP.json').read_text()); a=json.loads((P/'STORY-AGREEMENT.json').read_text())
w=P.parent/'pair-input'/'WORKING-STORY.json'
errs=[]; counts={'cells':0,'moments':0,'positions_checked':0,'keyframes_checked':0,'transitions_checked':0,'absent_cells_checked':0,'pole_checks':0}
def check(cond,msg):
    if not cond: errs.append(msg)
def mid(s):
    check(isinstance(s,str) and len(s)==3 and s[0]=='M' and s[1:].isdigit(),f'invalid moment ID {s!r}')
    return int(s[1:])
def near(a,b,tol=4e-8): return abs(a-b)<=tol
sha=hashlib.sha256(w.read_bytes()).hexdigest()
check(sha=='7a45979f7a8a9ca1b4d53ca86fcd9f434b9cb5add878d379142e1726e0420999','working story hash mismatch')
check(a['working_story_sha256']==sha and m['working_story_sha256']==sha,'artifact story hashes differ')
ids=[x['id'] for x in m['cells']]; mids=[x['id'] for x in m['moments']]
check(ids==[f'C{i:02}' for i in range(len(ids))],'cell IDs not sequential and unique')
check(mids==[f'M{i:02}' for i in range(11)],'moment IDs not M00-M10')
check([x['id'] for x in a['moments']]==mids,'agreement moment IDs mismatch')
check(all(x['story']==y['story'] and x['title']==y['title'] for x,y in zip(m['moments'],a['moments'])),'map story differs from agreement')
counts['cells']=len(ids); counts['moments']=len(mids)
for deg,ex,ez in [(0,1,0),(90,0,1),(180,-1,0),(270,0,-1)]:
    check(near(math.cos(math.radians(deg)),ex) and near(math.sin(math.radians(deg)),ez),f'bad pole {deg}')
    counts['pole_checks']+=1
byid={c['id']:c for c in m['cells']}
seen={id:[] for id in ids}
for c in m['cells']:
    cid=c['id']; first=mid(c['presence']['first']); last=mid(c['presence']['last'])
    check(0<=first<=last<11,f'{cid} invalid interval')
    ks=c['keyframes']; ki=[mid(k['moment']) for k in ks]
    check(len(ks)>=2 and ki==sorted(set(ki)),f'{cid} unordered/duplicate keyframes')
    check(ki[0]==first and ki[-1]==last,f'{cid} anchors mismatch presence')
    check(all(c['axis_basis'].get(k) for k in ['h','theta','d']),f'{cid} missing axis meaning')
    check(bool(c['placeability']) and bool(c['uncertainty']),f'{cid} missing placeability or uncertainty')
    for k in ks:
        h,t,d=k['h'],k['theta_degrees'],k['d']; counts['keyframes_checked']+=1
        check(all(isinstance(x,(float,int)) and math.isfinite(x) for x in (h,t,d)),f'{cid} nonfinite keyframe')
        check(0<=h<1 and 0<=t<360 and d>=0,f'{cid} out-of-domain anchor {k}')
        check(all(k.get(f'{x}_rationale') for x in ['h','theta','d']),f'{cid} missing anchor reasoning')
    for k1,k2 in zip(ks,ks[1:]):
        delta=((k2['theta_degrees']-k1['theta_degrees']+180)%360)-180
        check(abs(delta)<180,f'{cid} ambiguous 180 degree transition')
        counts['transitions_checked']+=1
    check(c['presence']['birth']==('present at start' if first==0 else f'first appears M{first:02}'),f'{cid} invalid birth')
    check(c['presence']['exit']==('present at end' if last==10 else f'absent after M{last:02}'),f'{cid} invalid exit')
for t,moment in enumerate(m['moments']):
    pos=moment['coordinates']; posids=[p['cell_id'] for p in pos]
    check(len(posids)==len(set(posids)),f'M{t:02} duplicate cell')
    expected={cid for cid,c in byid.items() if mid(c['presence']['first'])<=t<=mid(c['presence']['last'])}
    check(set(posids)==expected,f'M{t:02} presence mismatch missing {expected-set(posids)} extra {set(posids)-expected}')
    counts['absent_cells_checked']+=len(ids)-len(posids)
    check(moment['gap'] is None,f'M{t:02} unexpected computed gap')
    for p in pos:
        counts['positions_checked']+=1; cid=p['cell_id']; seen[cid].append(t)
        vals=[p[k] for k in ('h','theta_degrees','d','x','z')]
        check(all(isinstance(x,(float,int)) and math.isfinite(x) for x in vals),f'{cid}/M{t:02} nonfinite')
        h,theta,d,x,z=vals
        check(0<=h<1 and 0<=theta<360 and d>=0,f'{cid}/M{t:02} out of domain')
        r=1-h+d
        check(r>=1-h-4e-8,f'{cid}/M{t:02} inside reference cone')
        check(near(x,r*math.cos(math.radians(theta))) and near(z,r*math.sin(math.radians(theta))),f'{cid}/M{t:02} Cartesian mismatch')
        check(near(math.hypot(x,z),r),f'{cid}/M{t:02} radius mismatch')
        ks=byid[cid]['keyframes']
        for k1,k2 in zip(ks,ks[1:]):
            t1,t2=mid(k1['moment']),mid(k2['moment'])
            if t1<=t<=t2:
                q=(t-t1)/(t2-t1); delta=((k2['theta_degrees']-k1['theta_degrees']+180)%360)-180
                expectedh=k1['h']+q*(k2['h']-k1['h']); expectedd=k1['d']+q*(k2['d']-k1['d']); expectedtheta=(k1['theta_degrees']+q*delta)%360
                check(near(h,expectedh) and near(d,expectedd) and near(theta,expectedtheta),f'{cid}/M{t:02} interpolation mismatch')
                break
        else: check(False,f'{cid}/M{t:02} no bracketing anchors')
for cid,ts in seen.items():
    c=byid[cid]; check(ts==list(range(mid(c['presence']['first']),mid(c['presence']['last'])+1)),f'{cid} discontinuous presence')
result={'status':'pass' if not errs else 'fail','checks':counts,'errors':errs,
 'tolerance':4e-8,'working_story_sha256':sha,
 'scope':'Syntax/domain/geometry, interpolation and presence checks only. No empirical validation, drawing, gap, L3, V or causal claim.',
 'pole_convention':{'global':0,'output':90,'local':180,'input':270},
 'files_checked':['MAP.json','STORY-AGREEMENT.json','../pair-input/WORKING-STORY.json']}
(P/'VALIDATION.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2)); sys.exit(bool(errs))
