#!/usr/bin/env python3
"""Actual relocated bootstrap regression (RED before the export fix).

This reuses the already-verified official Lean distribution through a task-local
symlink, but creates an independent pinned Mathlib checkout. It does not fake a
compiler, cache response, dependency, or successful output. Provider secrets are
never logged. The reproduction tree is separate from the delivered proof root.
"""
from pathlib import Path
import datetime
import json
import os
import shutil
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parent
SOURCE=ROOT/'workstreams/12-real-analysis-certificate'
STAGE=ROOT.parent/(ROOT.name+'-reproduction')/'workstreams/12-real-analysis-certificate'
MODE=sys.argv[1] if len(sys.argv)>1 else 'red'
if MODE not in ('red','green'):
    raise SystemExit('usage: test_reproduction.py red|green')
files=['Certificate.lean','bootstrap.sh','verify.sh','pin_dependencies.py']
if MODE=='red':
    if STAGE.exists():
        raise SystemExit(f'refusing to replace existing red reproduction: {STAGE}')
    STAGE.mkdir(parents=True)
    (STAGE/'toolchain').mkdir()
    (STAGE/'toolchain/lean-4.34.0-darwin_aarch64').symlink_to(ROOT/'workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64',target_is_directory=True)
    history=ROOT/'diagnostics/12-original'
    history.mkdir(parents=True,exist_ok=True)
    for name in files+['REPORT.md']:
        shutil.copy2(SOURCE/name,history/name)
else:
    if not STAGE.is_dir():
        raise SystemExit('red reproduction must have run first')
    if (SOURCE/'verify_pins.py').exists(): files.append('verify_pins.py')
for name in files:
    shutil.copy2(SOURCE/name,STAGE/name)
env=os.environ.copy()
env.pop('LEAN_HOME',None)
env.pop('LEAN_PATH',None)
log=ROOT/'verification-runs'/f'bootstrap-{MODE}.txt'
log.parent.mkdir(parents=True,exist_ok=True)
started=time.time()
started_iso=datetime.datetime.now().astimezone().isoformat()
command=['/bin/sh',str(STAGE/'bootstrap.sh')]
try:
    with log.open('w') as output:
        result=subprocess.run(command,cwd=STAGE,env=env,stdout=output,stderr=subprocess.STDOUT,timeout=1800)
    rc=result.returncode
    timed_out=False
except subprocess.TimeoutExpired:
    rc=None
    timed_out=True
text=log.read_text()
report={'mode':MODE,'command':command,'started_at':started_iso,'finished_at':datetime.datetime.now().astimezone().isoformat(),'wall_seconds':time.time()-started,'exit_code':rc,'timed_out':timed_out,'log':str(log),'staging_directory':str(STAGE),'lean_home_removed_from_initial_environment':True,'toolchain_reused_via_local_symlink':True,'independent_mathlib_checkout':True,'expected_missing_default_toolchain_error_observed':('missing Lean at' in text and '/../07-formal/toolchain/' in text),'status':'passed' if rc==0 else 'failed'}
(ROOT/'verification-runs'/f'bootstrap-{MODE}.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
assert rc==0, f'actual relocated bootstrap failed: exit={rc}; see {log}'
