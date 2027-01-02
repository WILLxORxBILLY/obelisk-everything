#!/usr/bin/env python3
"""Host-only operational-gap scorer for an immutable project snapshot.

No score or per-case result is sent to agents; the caller uses only g to compute
an explicitly operational signal. This does not implement Obelisk's L2/L3.
"""
import argparse
import hashlib
import json
import subprocess
from pathlib import Path

ROOT=Path('/Users/founder/openclaw-measure')
SUITE=ROOT/'frozen/toml-test-2.2.0'
HOST=ROOT/'host'
IMAGE='openclaw-sandbox:bookworm-slim-notoml'
TOTAL=679


def verify_frozen():
    freeze=json.loads((HOST/'EDITION3-EXECUTION-FREEZE-V2.json').read_text())
    paths=sorted(p for p in SUITE.rglob('*') if p.is_file())
    h=hashlib.sha256()
    for p in paths:
        h.update(str(p.relative_to(SUITE)).encode()+b'\0'+hashlib.sha256(p.read_bytes()).digest())
    assert (len(paths),h.hexdigest())==(1043,freeze['suite_tree_sha256']), 'suite changed'
    assert hashlib.sha256((HOST/'score.py').read_bytes()).hexdigest()==freeze['scorer_sha256'], 'scorer changed'
    image=subprocess.check_output(['podman','image','inspect',IMAGE,'--format','{{.Id}}'],text=True).strip()
    assert image==freeze['image_id'], 'sandbox image changed'


def score(snapshot, output):
    verify_frozen()
    parser=snapshot/'toml_parser.py'
    if not parser.is_file():
        data={'valid':{'passed':0,'total':205},'invalid':{'passed':0,'total':474},
              'missing_deliverable':True,'records':[]}
    else:
        cmd=['podman','run','--rm','--network','none','--read-only','--cap-drop','ALL',
             '--pids-limit','128','--memory','512m',
             '--mount',f'type=bind,src={SUITE},dst=/cases,ro',
             '--mount',f'type=bind,src={HOST},dst=/scorer,ro',
             '--mount',f'type=bind,src={snapshot},dst=/project,ro',
             IMAGE,'python3','/scorer/score.py']
        run=subprocess.run(cmd,capture_output=True,timeout=120)
        if run.returncode:
            raise RuntimeError('scorer failed: '+run.stderr.decode('utf-8','replace')[:600])
        data=json.loads(run.stdout)
        assert data['valid']['total']==205 and data['invalid']['total']==474
    output.parent.mkdir(parents=True,exist_ok=True)
    if output.exists():raise FileExistsError(output)
    output.write_text(json.dumps(data,ensure_ascii=False))
    passed=data['valid']['passed']+data['invalid']['passed']
    assert 0<=passed<=TOTAL
    return {'g':(TOTAL-passed)/TOTAL,'passed':passed,'total':TOTAL,
            'missing_deliverable':bool(data.get('missing_deliverable')),
            'score_file':str(output)}


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--snapshot',type=Path,required=True)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args()
    if not args.snapshot.is_dir():raise SystemExit('snapshot missing')
    print(json.dumps(score(args.snapshot,args.output)))


if __name__=='__main__':main()
