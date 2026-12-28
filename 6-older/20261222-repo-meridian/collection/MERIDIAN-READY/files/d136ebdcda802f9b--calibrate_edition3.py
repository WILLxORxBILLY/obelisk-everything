#!/usr/bin/env python3
"""Edition-3 SOLO calibration only. No scored arm and no live board install."""
import argparse
import hashlib
import importlib.util
import json
import os
import shutil
import subprocess
import time
from datetime import datetime, timedelta, timezone
from pathlib import Path

ROOT = Path('/Users/founder/openclaw-measure')
PROJECT = Path('/Users/founder/.openclaw/workspace-coder/project')
CONFIG = ROOT / 'config.json'
CLI = '/Users/founder/.openclaw/runtime/current/lib/node_modules/openclaw/openclaw.mjs'
RUNNER = ROOT / 'host/run_one.py'
spec = importlib.util.spec_from_file_location('old_runner_helpers', RUNNER)
helpers = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helpers)


def hash_files(root):
    return {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest()
            for p in root.rglob('*') if p.is_file()}


def save_config(data):
    tmp = CONFIG.with_name('config.json.edition3-tmp')
    tmp.write_text(json.dumps(data, indent=2) + '\n')
    os.replace(tmp, CONFIG)
    assert json.loads(CONFIG.read_text()) == data


def abort_key(key):
    params = json.dumps({'key': key, 'clearQueued': True})
    call = subprocess.run(['node', CLI, 'gateway', 'call', 'sessions.abort', '--params', params, '--json'],
                          capture_output=True, text=True, timeout=20)
    return {'rc': call.returncode, 'stdout': call.stdout[:1000], 'stderr': call.stderr[:1000]}


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('seconds', type=int, choices=[60,90,120,180,240])
    args=ap.parse_args()
    seconds=args.seconds
    run_dir=ROOT/'runs/edition3'/f'calibration-solo-{seconds}s'
    if run_dir.exists(): raise SystemExit('Refusing existing calibration directory: '+str(run_dir))
    previous=ROOT/'runs/edition2/a1-3/project-at-stop'
    assert previous.is_dir() and hash_files(previous)==hash_files(PROJECT), 'project changed since stop'
    freeze=json.loads((ROOT/'host/FREEZE.json').read_text())
    assert helpers.suite_digest()==(freeze['suite_file_count'],freeze['suite_tree_sha256'])
    assert hashlib.sha256((ROOT/'host/score.py').read_bytes()).hexdigest()==freeze['files']['host/score.py']
    oc=json.loads(Path('/Users/founder/.openclaw/openclaw.json').read_text())
    assert oc['tools']['codeMode'] is False and oc['tools']['toolSearch'] is False
    assert oc['agents']['defaults']['sandbox']['docker']['network']=='none'
    assert oc['agents']['defaults']['sandbox']['docker']['image']=='openclaw-sandbox:bookworm-slim-notoml'
    assert all(helpers.digest(path)==freeze['agent_files'][agent] for agent,path in helpers.IDS.items())
    for p in PROJECT.iterdir():
        if p.is_file() or p.is_symlink(): p.unlink()
        else: shutil.rmtree(p)
    assert not list(PROJECT.iterdir())
    run_dir.mkdir(parents=True)
    board=(ROOT/'drafts/MERIDIAN-next-edition.md').read_text()
    contract=board[board.index('\nA: ')+1:]
    prompt=contract+'\nBegin.\n'
    (run_dir/'prompt.txt').write_text(prompt)
    config=json.loads(CONFIG.read_text())
    assert config['runDir'].endswith('/runs/idle')
    start=datetime.now(timezone.utc)
    deadline=start+timedelta(seconds=seconds)
    key=f'agent:coder:edition3-calibration-{seconds}s-20261016'
    config.update(runDir=str(run_dir), axiomFile='', snapshotRoots=[str(PROJECT)],
                  runDeadline=deadline.isoformat(), budgetExhausted=False,
                  allowedRunAgents=['coder'], forbidSpawn=True, logHandoffs=True)
    save_config(config)
    (run_dir/'start.json').write_text(json.dumps({'start':start.isoformat(),'deadline':deadline.isoformat(),
      'seconds':seconds,'session_key':key,'calibration_only':True},indent=2))
    outcome={'cli':None,'abort':None,'idle':False,'score':None}
    try:
        cmd=['node',CLI,'agent','--agent','coder','--session-key',key,'--message-file',str(run_dir/'prompt.txt'),
             '--json','--timeout',str(seconds)]
        try:
            result=subprocess.run(cmd,capture_output=True,timeout=seconds+8)
            (run_dir/'agent.stdout.json').write_bytes(result.stdout)
            (run_dir/'agent.stderr').write_bytes(result.stderr)
            outcome['cli']={'rc':result.returncode,'stdout_bytes':len(result.stdout),'stderr_bytes':len(result.stderr)}
        except subprocess.TimeoutExpired as exc:
            outcome['cli']={'timeout':True,'seconds':seconds,'stdout_bytes':len(exc.stdout or b''),'stderr_bytes':len(exc.stderr or b'')}
            (run_dir/'agent.partial.stdout').write_bytes(exc.stdout or b'')
            (run_dir/'agent.partial.stderr').write_bytes(exc.stderr or b'')
        # Always issue an exact-session abort at the wall boundary, including if
        # a CLI reply arrived early; do not let its gateway turn keep writing.
        delay=deadline.timestamp()-time.time()
        if delay>0: time.sleep(delay)
        config['budgetExhausted']=True;save_config(config)
        outcome['abort']=abort_key(key)
        for _ in range(20):
            rows=helpers.events(run_dir)
            ended=any(e.get('hook')=='agent_end' and e.get('agentId')=='coder' for e in rows)
            if ended:
                outcome['idle']=True
                break
            time.sleep(1)
        (run_dir/'cutoff.json').write_text(json.dumps(outcome,indent=2))
        if not outcome['idle'] or outcome['abort']['rc']:
            raise RuntimeError('Gateway run not proven stopped; scorer and reset held')
        assert not any(e.get('hook')=='subagent_spawned' for e in helpers.events(run_dir))
        outcome['score']=helpers.score(run_dir)
        shutil.copytree(PROJECT,run_dir/'project')
        assert helpers.suite_digest()==(freeze['suite_file_count'],freeze['suite_tree_sha256'])
        outcome['usage']=helpers.usage(run_dir)
        outcome['end']=datetime.now(timezone.utc).isoformat()
        outcome['elapsed_s']=(datetime.fromisoformat(outcome['end'])-start).total_seconds()
        (run_dir/'summary.json').write_text(json.dumps(outcome,indent=2))
        print(json.dumps({'run':str(run_dir),'score':outcome['score'],'tokens':outcome['usage']['total'],
                          'elapsed_s':outcome['elapsed_s'],'abort':outcome['abort']}),flush=True)
    finally:
        config['budgetExhausted']=True;save_config(config)

if __name__=='__main__':main()
