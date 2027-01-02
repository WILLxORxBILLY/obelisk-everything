#!/usr/bin/env python3
"""Structural and numerical checks for this top-down conditional story map."""
import hashlib, json, math, pathlib, re, sys, types
P=pathlib.Path('/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031/fbi/top')
W=P.parent/'pair-input/WORKING-STORY.json'
sha=hashlib.sha256(W.read_bytes()).hexdigest()
w=json.loads(W.read_text()); m=json.loads((P/'MAP.json').read_text()); a=json.loads((P/'STORY-AGREEMENT.json').read_text())
checks=[]
def check(name, value, detail=None):
    checks.append({'name':name,'pass':bool(value),'detail':detail})
ids=[x['id'] for x in w['moments']]; cellids=[c['id'] for c in w['cells']]
check('working_story_sha256',sha==a['working_story_sha256']=='b673b1b7ce6a4dd741b703787cd82fadd5c75dfc0ae49ebdcab02f562d9a1196',sha)
check('moment_sequence',ids==[f'M{i:02d}' for i in range(12)]==[x['id'] for x in m['moments']]==[x['id'] for x in a['moments']],ids)
check('moment_titles', all(x['title']==y['title']==z['title'] for x,y,z in zip(w['moments'],m['moments'],a['moments'])))
check('partner_cell_ids',cellids==[c['id'] for c in m['cells']] and len(set(cellids))==20)
check('explicit_one_sided_signoff',a['status']=='agree_with_corrections' and bool(a['corrections']) and any('Partner has not signed' in x for x in a['unresolved']))
check('boundary_and_A',m['boundary']==w['boundary'] and m['candidate_A']==w['candidate_A'])
check('required_files_exist',all((P/name).is_file() for name in ['REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json']))
check('axes_quarter_turns',all(abs(x-y)<1e-12 for x,y in [(math.cos(0),1),(math.sin(math.pi/2),1),(math.cos(math.pi),-1),(math.sin(3*math.pi/2),-1)]))
errs=[]; ncoords=0
for i,mo in enumerate(m['moments']):
    check('fields_'+mo['id'],all(k in mo for k in ['prior_moment','story_premise','population_placement_change','angular_redistribution','shape_interpretation','band_gap_tendencies','sector_gap_tendencies','whole_gap_expectation','whole_gap_conditions','rival_possibilities','evidential_status']))
    check('prior_'+mo['id'],mo['prior_moment']==(ids[i-1] if i else None))
    coords=mo['representative_cells']; pids=[p['id'] for p in coords]
    if len(pids)!=len(set(pids)) or set(pids)-set(cellids): errs.append(mo['id']+': duplicate/unknown cell')
    for p in coords:
        ncoords+=1; h,t,d,x,z=(p[k] for k in ['h','theta_deg','d','x','z'])
        if not all(math.isfinite(v) for v in [h,t,d,x,z]) or not (0<=h<1 and 0<=t<360 and d>=0): errs.append(mo['id']+'/'+p['id']+': domain')
        r=1-h+d
        if abs(x-r*math.cos(math.radians(t)))>1e-12 or abs(z-r*math.sin(math.radians(t)))>1e-12: errs.append(mo['id']+'/'+p['id']+': cartesian')
        if math.hypot(x,z)+1e-12<1-h: errs.append(mo['id']+'/'+p['id']+': inside cone')
    for grid in ['shadow_estimate','coarse_shadow_estimate']:
        x=mo[grid]
        if abs(sum(x['bands'].values())-x['total'])>1e-11 or abs(sum(x['sectors'].values())-x['total'])>1e-11: errs.append(mo['id']+': partition')
    if i:
        def sg(x): return 'up' if x>1e-5 else 'down' if x < -1e-5 else 'same_within_numerical_tolerance'
        prev=m['moments'][i-1]
        for gr in ['shadow_estimate','coarse_shadow_estimate']:
            now,old=mo[gr],prev[gr]
            if sg(now['total']-old['total'])!=mo['whole_gap_expectation']: errs.append(mo['id']+': whole sign '+gr)
            for group,field in [('bands','band_gap_tendencies'),('sectors','sector_gap_tendencies')]:
                for key in now[group]:
                    if sg(now[group][key]-old[group][key])!=mo[field][key]: errs.append(mo['id']+': '+group+'/'+key+' sign '+gr)
check('all_coordinate_domain_cartesian_and_partitions',not errs,{'coordinates_checked':ncoords,'errors':errs})
check('resolution_whole_sign_agreement',all(r['same'] for r in m['checks']['resolution_sign_comparison']))
check('no_historical_activation',m['activation']['historical_L2'] is None)
delta=m['moments'][7]['shadow_estimate']['total']-m['moments'][8]['shadow_estimate']['total']
l3=math.tanh(math.atanh(.1)*delta/.1)
check('fictional_normalization_example',abs(delta-.017954762363877608)<1e-14 and abs(l3-.018013024649673325)<1e-14 and abs(.6*l3-.010807814789803994)<1e-14)
# Compare the independent package implementation at the exact same fine grid.
# Avoid editing/installing the shared source: load its real submodules with a
# temporary module namespace because its distribution metadata is not installed.
mod=types.ModuleType('obelisk'); mod.__path__=['/Users/Shared/obelisk-claude-review/repo/package/src/obelisk']; sys.modules['obelisk']=mod
from obelisk.geometry import Place
from obelisk.drawing import shadow_rule
comparisons=[]
for idx in [0,4,7,8,11]:
    mo=m['moments'][idx]
    places=[Place(p['x'],p['z'],p['h']) for p in mo['representative_cells']]
    value=shadow_rule(places,n_z=72,n_phi=216,n_mu=60).gap
    expected=mo['shadow_estimate']['total']
    comparisons.append({'moment':mo['id'],'package_gap':value,'map_gap':expected,'abs_difference':abs(value-expected)})
check('same_grid_against_shared_package_implementation',all(c['abs_difference']<1e-10 for c in comparisons),comparisons)
report=(P/'REPORT.md').read_text()
check('report_moment_coverage',all(mid in report for mid in ids))
check('six_distinct_sources',len(set(re.findall(r'\[(\d+)\]',report)))==6)
check('same_moment_texts_in_signoff_json',all(len(x['story'])>30 for x in a['moments']))
failures=[x for x in checks if not x['pass']]
out={'status':'pass' if not failures else 'fail','scope':'Input and output consistency, numeric domain, signs, same-grid implementation comparison; does not validate history, semantics, operativity, peer agreement, numerical convergence or empirical values.','checks':checks,'failed_count':len(failures)}
(P/'VALIDATION-TOP.json').write_text(json.dumps(out,indent=2)+'\n')
print('checks:',len(checks),'failed:',len(failures),'coordinates:',ncoords)
for c in failures: print('FAIL',c)
for c in comparisons: print('package cross-check',c)
if failures: sys.exit(1)
