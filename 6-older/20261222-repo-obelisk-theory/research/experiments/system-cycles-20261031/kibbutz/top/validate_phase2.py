import json, hashlib, math, re
from pathlib import Path
from datetime import datetime, timezone
p=Path(__file__).resolve().parent
wp=p.parent/'pair-input'/'WORKING-STORY.json'
w=json.loads(wp.read_text()); a=json.loads((p/'STORY-AGREEMENT.json').read_text()); m=json.loads((p/'MAP.json').read_text()); report=(p/'REPORT.md').read_text(); agreement=(p/'STORY-AGREEMENT.md').read_text()
sha=hashlib.sha256(wp.read_bytes()).hexdigest(); ids=[x['id'] for x in w['moments']]; mids=[x['id'] for x in m['moments']]; aids=[x['id'] for x in a['moments']]
checks={}
def check(k,v): checks[k]=bool(v)
check('working_story_hash_exact',sha=='7a45979f7a8a9ca1b4d53ca86fcd9f434b9cb5add878d379142e1726e0420999'==a['working_story_sha256']==m['working_story_sha256'])
check('moment_ids_unique_and_identical',len(set(ids))==len(ids) and ids==mids==aids and ids==[f'M{i:02}' for i in range(11)])
check('titles_match_working_story',all(x['title']==y['title']==z['title'] for x,y,z in zip(w['moments'],a['moments'],m['moments'])))
check('all_stories_nonempty',all(x['story'].strip() for x in a['moments']))
check('all_reconciled_stories_in_report',all(x['story'] in report for x in a['moments']))
check('prior_moments_correct',all(x['prior_moment']==(ids[i-1] if i else None) for i,x in enumerate(m['moments'])))
check('all_bands_and_sectors_nonempty',all(set(x['height_band_expectations'])=={'upper','middle','lower'} and all(x['height_band_expectations'].values()) and set(x['angular_sector_redistribution'])=={'global','output','local','input'} and all(x['angular_sector_redistribution'].values()) for x in m['moments']))
check('all_moments_have_conditional_band_tendencies',all(set(x['band_gap_tendencies'])=={'upper','middle','lower'} and all(t['direction'] in ('underdetermined','baseline_no_comparison') and t['conditional_tendency'] for t in x['band_gap_tendencies'].values()) for x in m['moments']))
check('all_moments_have_population_shape_rival_and_condition',all(all(x[k] for k in ['population_and_placement_changes','shape_interpretation','rival_possibility','whole_gap_conditions','evidential_status']) for x in m['moments']))
check('whole_gap_uncomputed',all(x['whole_gap_direction']=='underdetermined' for x in m['moments']))
check('cell_ids_same_as_working',m['cells']==w['cells'] and len({c['id'] for c in m['cells']})==16)
check('agreement_status_explicit',a['status']=='agree_with_corrections' and a['corrections'] and a['unresolved'])
check('report_has_all_moment_headings',all(re.search(r'^### '+i+r' —',report,re.M) for i in ids))
check('candidate_poles',m['coordinates_semantics']['azimuth_poles_degrees']=={'global':0,'output':90,'local':180,'input':270})
h=.5; d=0.; r=1-h+d; vectors=[(r*math.cos(t),h-1,r*math.sin(t)) for t in (0,math.pi)]; dot=sum(u*v for u,v in zip(*vectors))
check('opposition_example_dot_zero',math.isclose(dot,0.,abs_tol=1e-12) and 0<=h<1 and d>=0)
check('named_deliverables_exist',all((p/f).is_file() for f in ['STORY-SEED.md','STORY-SEED.json','PHASE1.json','REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json']))
result={'run_at_utc':datetime.now(timezone.utc).isoformat(),'checks':checks,'pass_count':sum(checks.values()),'fail_count':sum(not x for x in checks.values()),'moment_count':len(ids),'cell_count':len(m['cells']),'dot_product_example':dot,'working_story_sha256':sha,'limitations':['Structural checks and citation identifier validation are not scientific validation.','No pair approval, actual numerical coordinate map, envelope volume or historical activation was checked.','No source body was accessed beyond material recorded in report.']}
(p/'VALIDATION.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
raise SystemExit(1 if result['fail_count'] else 0)
