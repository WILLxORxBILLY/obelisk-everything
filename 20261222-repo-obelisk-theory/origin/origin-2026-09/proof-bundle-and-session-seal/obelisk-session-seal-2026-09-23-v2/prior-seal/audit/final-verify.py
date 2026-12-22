from pathlib import Path
import contextlib,hashlib,io,json,sqlite3,subprocess
R=Path('/Users/founder/.hermes/tmp/obelisk-155232187-audit')
REPO=Path('/Users/founder/Developer/canonicle-desk')
def digest(p): return hashlib.sha256(p.read_bytes()).hexdigest()
b=json.loads((R/'source-baseline.json').read_text())
head=subprocess.check_output(['git','rev-parse','HEAD'],cwd=REPO,text=True).strip()
status=subprocess.check_output(['git','status','--short'],cwd=REPO,text=True)
assert head==b['head'] and status==b['git_status']==''
changed=[x['path'] for x in b['baseline_files'] if digest(REPO/x['path'])!=x['sha256']]
assert not changed, changed
sourcefiles=['DIALOGUE.md','dialogue.json','visible-source-rows.jsonl']
source_digest_matches=[p for p in sourcefiles if digest(R/p)==b['source_sha256']]
assert source_digest_matches
rows=[json.loads(x) for x in (R/'visible-source-rows.jsonl').read_text().splitlines()]
c=sqlite3.connect(Path('/Users/founder/.hermes/state.db').as_uri()+'?mode=ro',uri=True)
c.execute('PRAGMA query_only=ON')
for row in rows:
    live=c.execute('SELECT role,content FROM messages WHERE id=? AND session_id=?',(row['id'],row['session_id'])).fetchone()
    assert live==(row['role'],row['content']), row['id']
c.close()
events=json.loads((R/'dialogue.json').read_text())
byid={x['id']:x for x in rows}
for event in events:
    for rowid in event['source_ids']:
        assert (byid[rowid]['role'],byid[rowid]['content'])==(event['role'],event['content'])
users=[x['message_id'] for x in events if x['role']=='user']
assert len(users)==len(set(users))==b['expected_founder_messages']==22
assert set(users)==set(b['founder_message_ids'])
coverage=json.loads((R/'source-coverage.json').read_text())
assert {x['source_message'] for x in coverage['entries']}==set(users)

maps={
'source-review': {'F01':[3,4],'F02':[2,11],'F03':[4],'F04':[8],'F05':[8],'F06':[6,7],'F07':[5,7],'F08':[5,9],'F09':[4,7],'F10':[9],'F11':[4,10],'F12':[10]},
'math-review': {'MATH-01':[5],'MATH-02':[6],'MATH-03':[5,7],'MATH-04':[6],'MATH-05':[2,11],'MATH-06':[3],'MATH-07':[4],'MATH-08':[4,10],'MATH-09':[10],'MATH-10':[7,9],'MATH-11':[2,5,9],'MATH-12':[1]},
'cross-review': {'CR-01':[8],'CR-02':[1,8],'CR-03':[2,4],'CR-04':[4],'CR-05':[3,4],'CR-06':[5,6,7],'CR-07':[6],'CR-08':[4,7],'CR-09':[8],'CR-10':[9],'CR-11':[4,9,10],'CR-12':[7,10]}}
original_review_bindings={}
dispositions=[]
assessment=(R/'UPDATE-ASSESSMENT.md').read_text()
for role,mapping in maps.items():
    d=json.loads((R/role/'findings.json').read_text())
    assert {x['id'] for x in d['findings']}==set(mapping)
    for path in sorted((R/role).glob('*')):
        if path.is_file(): original_review_bindings[str(path.relative_to(R))]=digest(path)
    for f in d['findings']:
        sections=mapping[f['id']]
        for section in sections: assert f'## {section}. ' in assessment
        dispositions.append({'review':role,'finding':f['id'],'title':f['title'],'assessment_sections':sections,'disposition':'incorporated with parent scope/attribution qualifications; see REVIEW-ADJUDICATION.md'})
source_review=json.loads((R/'source-review/findings.json').read_text())
assert {x['message_id'] for x in source_review['source_accounting']}==set(users)
assert len(dispositions)==36

# Reproduce the independent numerical witnesses without changing their source
# or original output. Only the output destination is rebound in memory.
p=R/'math-review/diagnostics.py'
text=p.read_text()
old='out = "/Users/founder/.hermes/tmp/obelisk-155232187-audit/math-review/diagnostics.json"'
assert text.count(old)==1
text=text.replace(old,'out = "/Users/founder/.hermes/tmp/obelisk-155232187-audit/math-diagnostics-parent-replay.json"')
with contextlib.redirect_stdout(io.StringIO()):
    exec(compile(text,str(p),'exec'),{'__name__':'__main__'})
replayed=json.loads((R/'math-diagnostics-parent-replay.json').read_text())
assert replayed==json.loads((R/'math-review/diagnostics.json').read_text())
assert replayed['D1_affine_shared_endpoints']['gap_integrand']=='0'
assert replayed['D2_equal_volume_distinct_shape']['difference']=='0'
assert replayed['D3_h10_population_count_nonidentification']['Gprime_for_each_N']==['-pi/40','-pi/40']
assert replayed['D4_c3_auxiliary_effort_direction']['difference_high_minus_low']=='-1/2'
assert all(digest(R/p)==sha for p,sha in original_review_bindings.items())
parent=json.loads((R/'parent-diagnostics.json').read_text())
assert parent['status']=='PASS' and len(parent['checks'])==8
assert len({x['name'] for x in parent['checks']})==8

(R/'review-dispositions.json').write_text(json.dumps({'finding_count':len(dispositions),'entries':dispositions,'original_review_bindings':original_review_bindings},indent=2)+'\n')
result={'status':'PASS_READ_ONLY_UPDATE_ASSESSMENT','head':head,'git_status':status,'baseline_files_verified_unchanged':len(b['baseline_files']),'source_rows_matched_read_only_store':len(rows),'dialogue_events':len(events),'founder_messages_covered':len(users),'source_digest_matches':source_digest_matches,'review_findings_dispositioned':len(dispositions),'original_review_files_unchanged':len(original_review_bindings),'parent_diagnostics':len(parent['checks']),'independent_diagnostics_reproduced':len([k for k in replayed if k.startswith('D')]),'scope':'Source/theorem-interface audit and synthetic exact diagnostics only; no canonical edits, no new theory ratification, no empirical validation.'}
(R/'final-verification.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
