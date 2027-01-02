#!/usr/bin/env python3
"""One-run host controller. Never visible to OpenClaw agents."""
import argparse
import hashlib
import json
import os
import shutil
import sqlite3
import subprocess
import sys
import time
from datetime import datetime, timedelta, timezone
from pathlib import Path

ROOT = Path('/Users/founder/openclaw-measure')
PROJECT = Path('/Users/founder/.openclaw/workspace-coder/project')
CONFIG = ROOT / 'config.json'
FREEZE = json.loads((ROOT / 'host/FREEZE.json').read_text())
CLI = Path('/Users/founder/.openclaw/runtime/current/lib/node_modules/openclaw/openclaw.mjs')
SUITE = ROOT / 'frozen/toml-test-2.2.0'
IDS = {'main': Path('/Users/founder/.openclaw/workspace/AGENTS.md'),
       'coordinator': Path('/Users/founder/.openclaw/workspace-coordinator/AGENTS.md'),
       'coder': Path('/Users/founder/.openclaw/workspace-coder/AGENTS.md'),
       'henry': Path('/Users/founder/.openclaw/workspace-henry/AGENTS.md')}
WALL = 600
TOKENS = 200000
TURNS = 8


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def suite_digest():
    h = hashlib.sha256()
    paths = sorted(p for p in SUITE.rglob('*') if p.is_file())
    for p in paths:
        h.update(str(p.relative_to(SUITE)).encode() + b'\0' + bytes.fromhex(digest(p)))
    return len(paths), h.hexdigest()


def check_freeze():
    assert suite_digest() == (FREEZE['suite_file_count'], FREEZE['suite_tree_sha256']), 'suite changed'
    for rel, expected in FREEZE['files'].items():
        assert digest(ROOT / rel) == expected, rel + ' changed'
    for agent, expected in FREEZE['agent_files'].items():
        assert digest(IDS[agent]) == expected, agent + ' AGENTS.md changed'
    image = subprocess.check_output(['podman', 'image', 'inspect', 'openclaw-sandbox:bookworm-slim-notoml', '--format', '{{.Id}}'], text=True).strip()
    assert image == FREEZE['image_id'], 'sandbox image changed'
    cfg = json.loads(Path('/Users/founder/.openclaw/openclaw.json').read_text())
    assert cfg['agents']['defaults']['sandbox']['docker']['image'] == 'openclaw-sandbox:bookworm-slim-notoml'
    assert cfg['agents']['defaults']['sandbox']['docker']['network'] == 'none'
    for agent in IDS:
        e = cfg['agents']['entries'][agent]
        assert e['model'] == 'openai/gpt-6-astra'
        assert e['tools'] == {'profile': 'coding', 'deny': ['web_search', 'web_fetch', 'browser']}
        assert e['sandbox']['docker']['binds'] == [str(PROJECT) + ':/project:rw']
    return image


def save_config(obj):
    tmp = CONFIG.with_name('config.json.controller-tmp')
    tmp.write_text(json.dumps(obj, indent=2) + '\n')
    os.replace(tmp, CONFIG)
    assert json.loads(CONFIG.read_text()) == obj


def events(run_dir):
    path = run_dir / 'events.jsonl'
    if not path.exists():
        return []
    return [json.loads(x) for x in path.read_text().splitlines() if x.strip()]


def agent_keys(run_dir):
    return {(e.get('agentId'), e.get('sessionKey')) for e in events(run_dir) if e.get('hook') == 'before_prompt_build' and e.get('sessionKey')}


def usage(run_dir):
    keys = agent_keys(run_dir)
    total = 0
    incomplete = 0
    per_agent = {}
    for agent, key in keys:
        db = Path('/Users/founder/.openclaw/agents') / agent / 'agent/openclaw-agent.sqlite'
        con = sqlite3.connect('file:' + str(db) + '?mode=ro', uri=True, timeout=3)
        try:
            sid_rows = con.execute('select session_id from session_windows where session_key=?', (key,)).fetchall()
            for (sid,) in sid_rows:
                for (text, compressed) in con.execute('select event_json, event_zstd from transcript_events where session_id=?', (sid,)):
                    if text is None and compressed:
                        raw = subprocess.run(['zstd', '-dc'], input=compressed, capture_output=True)
                        if raw.returncode:
                            incomplete += 1
                            continue
                        text = raw.stdout.decode('utf-8')
                    if text is None:
                        continue
                    try:
                        u = json.loads(text).get('message', {}).get('usage')
                        if not u: continue
                        t = sum(int(u.get(k, 0) or 0) for k in ('input', 'output', 'cacheRead', 'cacheWrite'))
                        total += t
                        per_agent[agent] = per_agent.get(agent, 0) + t
                    except (ValueError, TypeError):
                        incomplete += 1
        finally:
            con.close()
    return {'total': total, 'by_agent': per_agent, 'unreadable_events': incomplete, 'session_keys': sorted(k for _, k in keys)}


def idle_after_children(rows, starter):
    spawned = {r.get('childSessionKey') for r in rows if r.get('hook') == 'subagent_spawned'}
    ended = {r.get('targetSessionKey') for r in rows if r.get('hook') == 'subagent_ended'}
    if spawned - ended:
        return False
    if not any(r.get('hook') == 'agent_end' and r.get('agentId') == starter for r in rows):
        return False
    if spawned:
        last_child = max((r['ts'] for r in rows if r.get('hook') == 'subagent_ended'), default='')
        last_starter = max((r['ts'] for r in rows if r.get('hook') == 'agent_end' and r.get('agentId') == starter), default='')
        if last_starter <= last_child:
            return False
    return True


def last_reply(agent, key):
    db = Path('/Users/founder/.openclaw/agents') / agent / 'agent/openclaw-agent.sqlite'
    con = sqlite3.connect('file:' + str(db) + '?mode=ro', uri=True)
    try:
        sids = [r[0] for r in con.execute('select session_id from session_windows where session_key=?', (key,))]
        replies = []
        for sid in sids:
            for text, compressed in con.execute('select event_json,event_zstd from transcript_events where session_id=? order by seq', (sid,)):
                if text is None and compressed:
                    raw = subprocess.run(['zstd', '-dc'], input=compressed, capture_output=True)
                    if raw.returncode: continue
                    text = raw.stdout.decode('utf-8')
                if not text: continue
                m = json.loads(text).get('message', {})
                if m.get('role') != 'assistant' or m.get('stopReason') != 'end_turn': continue
                content = m.get('content', [])
                if isinstance(content, list):
                    body = '\n'.join(part.get('text','') for part in content if isinstance(part,dict) and part.get('type') == 'text')
                else:
                    body = str(content)
                if body.strip(): replies.append(body)
        return replies[-1] if replies else ''
    finally:
        con.close()


def wait_idle(run_dir, starter, deadline):
    last_count = -1
    stable_since = time.monotonic()
    while time.monotonic() < deadline + 30:
        rows = events(run_dir)
        if len(rows) != last_count:
            last_count, stable_since = len(rows), time.monotonic()
        if idle_after_children(rows, starter) and time.monotonic() - stable_since >= 8:
            return True
        time.sleep(2)
    return False


def score(run_dir):
    cmd = ['podman', 'run', '--rm', '--network', 'none', '--read-only', '--cap-drop', 'ALL', '--pids-limit', '128', '--memory', '512m',
           '--mount', f'type=bind,src={SUITE},dst=/cases,ro',
           '--mount', f'type=bind,src={ROOT / "host"},dst=/scorer,ro',
           '--mount', f'type=bind,src={PROJECT},dst=/project,ro',
           'openclaw-sandbox:bookworm-slim-notoml', 'python3', '/scorer/score.py']
    run = subprocess.run(cmd, capture_output=True, timeout=150)
    (run_dir / 'score.stderr').write_bytes(run.stderr)
    if run.returncode:
        raise RuntimeError('scorer failed: ' + run.stderr.decode('utf-8','replace')[:500])
    data = json.loads(run.stdout)
    assert data['valid']['total'] == 205 and data['invalid']['total'] == 474
    (run_dir / 'score.json').write_bytes(run.stdout)
    return {k: data[k] for k in ('valid','invalid','impossible_diagnostic_not_scored')}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('arm', choices=['a1','a0'])
    ap.add_argument('pair', type=int, choices=(1,2,3))
    args = ap.parse_args()
    name = f'{args.arm}-{args.pair}'
    edition = ROOT / 'runs/edition2'
    run_dir = edition / name
    if run_dir.exists():
        raise SystemExit(f'refusing existing run: {run_dir}')
    check_freeze()
    existing = sorted(p.name for p in PROJECT.iterdir())
    if name == 'a1-1':
        previous = ROOT / 'runs/a1-1'
        assert (previous / 'summary.json').exists() and (previous / 'project').is_dir()
        old = {str(p.relative_to(PROJECT)): digest(p) for p in PROJECT.rglob('*') if p.is_file()}
        retained = {str(p.relative_to(previous / 'project')): digest(p) for p in (previous / 'project').rglob('*') if p.is_file()}
        assert old == retained, 'pilot project changed since preservation'
    elif args.arm == 'a1':
        assert (edition / f'a0-{args.pair-1}' / 'summary.json').exists(), 'pair order'
    else:
        assert (edition / f'a1-{args.pair}' / 'summary.json').exists(), 'pair order'
    # Only the existing, observed project is reset, after its previous run was scored and copied.
    for p in PROJECT.iterdir():
        if p.is_symlink() or p.is_file(): p.unlink()
        elif p.is_dir(): shutil.rmtree(p)
    assert not list(PROJECT.iterdir())
    run_dir.mkdir(parents=True)
    starter = 'main' if args.arm == 'a1' else 'coder'
    key = f'agent:{starter}:toml-os-e2-{name}-20261016'
    start = datetime.now(timezone.utc)
    deadline = start + timedelta(seconds=WALL)
    cfg = json.loads(CONFIG.read_text())
    cfg.update(runDir=str(run_dir), axiomFile=str(ROOT / 'host/A.txt'), meridianFile=str(ROOT / 'MERIDIAN.md'),
               snapshotRoots=[str(PROJECT)], checkCommand=[], runDeadline=deadline.isoformat(), budgetExhausted=False,
               allowedRunAgents=list(IDS) if args.arm == 'a1' else ['coder'], forbidSpawn=(args.arm == 'a0'))
    save_config(cfg)
    task = (ROOT / 'host/task-base.txt').read_text()
    variant = ('You may coordinate with Von, Alan, Stan, and Henry, who share /project and can each spawn the others.' if args.arm == 'a1'
               else 'Work alone as Stan. There are no other agents in this arm; spawning is blocked.')
    (run_dir / 'task.txt').write_text(task + '\n' + variant + '\n')
    (run_dir / 'start.json').write_text(json.dumps({'name':name,'starter':starter,'session_key':key,'start':start.isoformat(),
        'deadline':deadline.isoformat(),'token_cap':TOKENS,'turn_cap':TURNS,'image_id':FREEZE['image_id']},indent=2))
    outcome = 'unknown'
    try:
        for turn in range(1,TURNS+1):
            used = usage(run_dir)
            remaining = deadline.timestamp() - time.time()
            if remaining <= 0: outcome = 'wall-cap'; break
            if used['total'] >= TOKENS:
                cfg['budgetExhausted'] = True; save_config(cfg); outcome='token-cap'; break
            msg = run_dir / 'task.txt' if turn == 1 else run_dir / 'continue.txt'
            if turn > 1 and not msg.exists():
                msg.write_text('Continue improving the TOML parser within this same run. Use your own local checks. No outside test results are available. If your implementation is finished, state that explicitly.\n')
            cmd = ['node', str(CLI), 'agent', '--agent', starter, '--session-key', key,
                   '--message-file', str(msg), '--json', '--timeout', str(max(30,int(remaining)))]
            try:
                result = subprocess.run(cmd, capture_output=True, timeout=max(35,remaining+15))
            except subprocess.TimeoutExpired as exc:
                (run_dir / f'turn-{turn}.timeout').write_text(str(exc))
                outcome='cli-timeout'; break
            (run_dir / f'turn-{turn}.stdout.json').write_bytes(result.stdout)
            (run_dir / f'turn-{turn}.stderr').write_bytes(result.stderr)
            if result.returncode:
                outcome='cli-failure'; break
            if not wait_idle(run_dir,starter,time.monotonic()+max(0,deadline.timestamp()-time.time())):
                outcome='agents-not-idle'; break
            used = usage(run_dir)
            reply = last_reply(starter,key)
            (run_dir / f'turn-{turn}.reply.txt').write_text(reply)
            print(json.dumps({'run':name,'turn':turn,'tokens':used['total'],'remaining_s':int(deadline.timestamp()-time.time()),
                              'reply_end':reply[-250:],'project_files':[p.name for p in PROJECT.iterdir()]}),flush=True)
            if used['unreadable_events']:
                outcome='usage-incomplete'; break
            if used['total'] >= TOKENS:
                cfg['budgetExhausted']=True; save_config(cfg); outcome='token-cap'; break
            if time.time() >= deadline.timestamp(): outcome='wall-cap'; break
            if (PROJECT/'toml_parser.py').is_file() and any(word in reply.lower() for word in ('complete','finished','done','ready')):
                outcome='agent-complete'; break
        else:
            outcome='turn-cap'
        rows = events(run_dir)
        if not idle_after_children(rows,starter):
            outcome='agents-not-idle'
            raise RuntimeError('agents remain active; will not reset /project')
        current = usage(run_dir)
        checks = score(run_dir)
        shutil.copytree(PROJECT,run_dir/'project')
        check_freeze()
        summary = {'name':name,'status':outcome,'start':start.isoformat(),'end':datetime.now(timezone.utc).isoformat(),
                   'usage':current,'score':checks,'project_files':sorted(str(p.relative_to(PROJECT)) for p in PROJECT.rglob('*') if p.is_file()),
                   'event_count':len(rows), 'starter':starter, 'session_key':key}
        (run_dir/'summary.json').write_text(json.dumps(summary,indent=2))
        print(json.dumps({'summary':str(run_dir/'summary.json'),'status':outcome,'usage':current['total'],'score':checks}),flush=True)
    except Exception as exc:
        (run_dir/'ERROR.txt').write_text(repr(exc)+'\n')
        raise
    finally:
        cfg['budgetExhausted'] = True
        save_config(cfg)

if __name__ == '__main__':
    main()
