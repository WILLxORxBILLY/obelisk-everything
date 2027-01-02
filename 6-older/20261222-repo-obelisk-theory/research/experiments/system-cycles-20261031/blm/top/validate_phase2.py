#!/usr/bin/env python3
"""Check the delivered top files and write a truthful phase-two completion record."""
import datetime, hashlib, json, re, subprocess, sys
from pathlib import Path
P=Path('/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031/blm/top')
W=P.parent/'pair-input/WORKING-STORY.json'
required=['STORY-SEED.md','STORY-SEED.json','PHASE1.json','REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json']
errors=[]
for f in required:
    if not (P/f).is_file() or (P/f).stat().st_size==0: errors.append('missing or empty: '+f)
if errors: print('\n'.join(errors)); sys.exit(1)
raw=W.read_bytes(); sha=hashlib.sha256(raw).hexdigest()
w=json.loads(raw); a=json.loads((P/'STORY-AGREEMENT.json').read_text()); m=json.loads((P/'MAP.json').read_text()); seed=json.loads((P/'STORY-SEED.json').read_text()); phase1=json.loads((P/'PHASE1.json').read_text())
expected=[r['id'] for r in w['moments']]
if expected!=['M%02d'%i for i in range(len(expected))]: errors.append('working IDs not sequential')
for doc,name in [(a,'agreement'),(m,'map')]:
    if doc['working_story_sha256']!=sha: errors.append(name+' digest mismatch')
    if [r['id'] for r in doc['moments']]!=expected: errors.append(name+' IDs mismatch')
    if [r['title'] for r in doc['moments']]!=[r['title'] for r in w['moments']]: errors.append(name+' title mismatch')
if a['status'] not in {'agree','agree_with_corrections','disagree'}: errors.append('agreement status invalid')
for i,row in enumerate(m['moments']):
    if row['story']!=a['moments'][i]['story']: errors.append(row['id']+' story mismatch')
    if row['prior_moment']!=(None if i==0 else expected[i-1]): errors.append(row['id']+' prior mismatch')
    if set(row['band_gap_tendencies'])!={'lower','middle','upper'}: errors.append(row['id']+' missing bands')
    for band,v in row['band_gap_tendencies'].items():
        if not all(v.get(k) for k in ('direction','possible_increase','possible_decrease_or_same')): errors.append(row['id']+' '+band+' incomplete')
    if set(row['angular_sector_expectations'])!={'global_0','output_90','local_180','input_270'}: errors.append(row['id']+' missing sectors')
    if row['whole_gap_direction'] not in ('baseline','up','down','same','underdetermined'): errors.append(row['id']+' invalid direction')
    if not all(row.get(k) for k in ('expected_population_and_placement_changes','whole_gap_conditions','rival_possibilities','evidential_status','conditional_shape_features')): errors.append(row['id']+' missing quality fields')
    if row['activation_L2'] is not None: errors.append(row['id']+' historical activation not null')
report=(P/'REPORT.md').read_text(); agreement_md=(P/'STORY-AGREEMENT.md').read_text()
for i in expected:
    if not re.search(r'\b'+i+r'\b',report) or not re.search(r'\b'+i+r'\b',agreement_md): errors.append('missing mention of '+i)
script='/Users/founder/.hermes/shared-skills/research/grounded-citations/scripts/sources.py'; ledger=str(P/'citations.json')
citation_checks={}
for name in ('REPORT.md','STORY-AGREEMENT.md'):
    x=subprocess.run([sys.executable,script,'--ledger',ledger,'verify',str(P/name)],text=True,capture_output=True)
    citation_checks[name]={'exit_code':x.returncode,'output':x.stdout.strip(),'warnings':x.stderr.strip()}
    if x.returncode: errors.append('citation verification failed '+name)
print(json.dumps({'errors':errors,'moments':len(expected),'candidate_cells':len(m['candidate_cells']),'bands_per_moment':3,'sectors_per_moment':4,'citations':citation_checks},indent=2))
if errors: sys.exit(1)
now=datetime.datetime.now(datetime.timezone.utc)
complete={
 'status':'complete_top_role_provisional_reconciliation',
 'phase1':'completed','phase2':'completed_by_top_worker','partner_assent':'not_claimed',
 'completed_at':now.isoformat(), 'deadline_utc':'2026-10-31T08:22:34.093Z',
 'before_deadline':now < datetime.datetime.fromisoformat('2026-10-31T08:22:34.093+00:00'),
 'working_story_sha256':sha, 'agreement_status':a['status'],
 'files':required+['citations.json','build_phase2_map.py','validate_phase2.py','COMPLETE.json'],
 'checks':{'required_files_exist_and_nonempty':True,'working_story_sha256_verified':True,'working_story_moments_and_titles_match_both_json_outputs':True,'reconciled_story_matches_across_machine_outputs':True,'report_and_agreement_md_contain_all_moment_ids':True,'prior_links_checked':True,'every_moment_has_three_directional_band_conditions':True,'every_moment_has_four_angular_sectors':True,'whole_gap_direction_and_rivals_checked':True,'historical_L2_null_for_every_moment':True,'citation_checks':citation_checks,'moment_count':len(expected),'provisional_cell_count':len(m['candidate_cells'])},
 'not_checked_or_not_run':['Partner phase-2 outputs and partner agreement were not read; no pair agreement is asserted.','No historical coordinates or gap volumes were calculated; no empirical calibration or validation, historical L2, L3, V or dynamics were computed.','Source verifier checks citation identifiers and source block, not factual sufficiency; organizer testimony is situated and other local perspectives remain incomplete.'],
 'unresolved':a['unresolved']
}
(P/'COMPLETE.json').write_text(json.dumps(complete,indent=2,ensure_ascii=False)+'\n')
print('COMPLETE.json written; before_deadline:',complete['before_deadline'])
