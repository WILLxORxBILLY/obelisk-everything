#!/usr/bin/env python3
"""Fail-closed acceptance test for the complete reproducible proof run."""
from pathlib import Path
import json,subprocess,sys,importlib.util
r=Path(__file__).resolve().parent
assert (r/'verify_all.py').is_file(), 'Missing complete verification runner'
subprocess.run([sys.executable,str(r/'verify_all.py')],check=True)
v=json.loads((r/'verification.json').read_text())
required={'kernel','geometry','density','receptivity','allocation','adversary','composition','parent-review','semantic-composition','parent-dynamics','parent-symbolic','audit-regressions','matching-witness','matching-witness-test','adoption-distribution','axes-limits','unified-realization','typed-frontier-test','legacy-core','vacuity-diagnosis','repaired-core','real-analysis','geometry-certificate','semantics-certificate','dynamics-certificate','work-certificate','cone-certificate'}
assert v['status']=='passed'
assert {j['id'] for j in v['jobs']}==required
assert len(v['jobs'])==len(required)
assert all(j['exit_code']==0 for j in v['jobs'])
assert v['pins']['status']=='passed'
assert all(x['matches'] for x in v['pins']['dependencies'])
assert all(j.get('unexpected_axioms',[])==[] for j in v['jobs'])
spec=importlib.util.spec_from_file_location('verify_all',r/'verify_all.py')
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
for text in ['theorem bad : False := by sorry','axiom bad : False','theorem bad : False := by admit']:
    try:m.check_source(text)
    except ValueError:pass
    else:raise AssertionError('Source guard accepted a proof escape')
m.check_source('/- no sorry; nested /- axiom test -/ comment -/ theorem ok : True := by trivial')
print(json.dumps({'status':'passed','verified_jobs':len(required),'proof_escape_guard':'passed'}))
