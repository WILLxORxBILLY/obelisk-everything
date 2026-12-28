#!/usr/bin/env python3
"""Edition-3 simultaneous OpenClaw wall-time runner (host only)."""
import argparse
import hashlib
import importlib.util
import json
import os
import shutil
import sqlite3
import subprocess
import time
from datetime import datetime, timedelta, timezone
from pathlib import Path

ROOT=Path('/Users/founder/openclaw-measure')
PROJECT=Path('/Users/founder/.openclaw/workspace-coder/project')
CONFIG=ROOT/'config.json'
CLI='/Users/founder/.openclaw/runtime/current/lib/node_modules/openclaw/openclaw.mjs'
FREEZE=json.loads((ROOT/'host/EDITION3-EXECUTION-FREEZE-V2.json').read_text())
S=importlib.util.spec_from_file_location('helpers',ROOT/'host/run_one.py')
H=importlib.util.module_from_spec(S);S.loader.exec_module(H)
SECONDS=120
AGENTS=('main','coordinator','coder','henry')
ORDER=('a1-1','a0-1','a1-2','a0-2','a1-3','a0-3')


def digest(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def tree(root):return {str(p.relative_to(root)):digest(p) for p in root.rglob('*') if p.is_file()}

def save_config(data):
    temp=CONFIG.with_name('config.json.edition3-tmp')
    temp.write_text(json.dumps(data,indent=2)+'\n');os.replace(temp,CONFIG)
    assert json.loads(CONFIG.read_text())==data

def verify_static():
    assert digest(Path(__file__))==FREEZE['execution_controller_sha256']
    assert H.suite_digest()==(1043,FREEZE['suite_tree_sha256'])
    assert digest(ROOT/'host/score.py')==FREEZE['scorer_sha256']
    assert digest(ROOT/'MERIDIAN.md')==FREEZE['board_draft_sha256']
    assert digest(ROOT/'host/EDITION3-BEGIN.txt')==FREEZE['begin_sha256']
    assert digest(ROOT/'plugin/index.js')==FREEZE['plugin_sha256']
    oc=json.loads(Path('/Users/founder/.openclaw/openclaw.json').read_text())
    assert oc['tools']['codeMode'] is False and oc['tools']['toolSearch'] is False
    assert oc['agents']['defaults']['sandbox']['docker']['image']=='openclaw-sandbox:bookworm-slim-notoml'
    assert oc['agents']['defaults']['sandbox']['docker']['network']=='none'
    for agent,path in H.IDS.items():
        assert digest(path)==json.loads((ROOT/'host/FREEZE.json').read_text())['agent_files'][agent]
        e=oc['agents']['entries'][agent]
        assert e['model']=='openai/gpt-6-astra'
        assert e['tools']=={'profile':'coding','deny':['web_search','web_fetch','browser']}
        assert e['sandbox']['docker']['binds']==[str(PROJECT)+':/project:rw']
    image=subprocess.check_output(['podman','image','inspect','openclaw-sandbox:bookworm-slim-notoml','--format','{{.Id}}'],text=True).strip()
    assert image==FREEZE['image_id']

def active_session(agent,key):
    db=Path('/Users/founder/.openclaw/agents')/agent/'agent/openclaw-agent.sqlite'
    c=sqlite3.connect('file:'+str(db)+'?mode=ro',uri=True)
    try:
        rows=c.execute('select status from session_windows where session_key=? order by updated_at desc',(key,)).fetchall()
        return [r[0] for r in rows]
    finally:c.close()

def abort(key):
    p=subprocess.run(['node',CLI,'gateway','call','sessions.abort','--params',json.dumps({'key':key,'clearQueued':True}),'--json'],capture_output=True,text=True,timeout=20)
    try: data=json.loads(p.stdout)
    except ValueError:data={'stdout':p.stdout[:500],'stderr':p.stderr[:500]}
    return {'rc':p.returncode,'data':data}

def wait_for_children(run_dir,seconds=15):
    end=time.monotonic()+seconds
    while time.monotonic()<end:
        rows=H.events(run_dir)
        spawned={e.get('childSessionKey') for e in rows if e.get('hook')=='subagent_spawned'}
        ended={e.get('targetSessionKey') for e in rows if e.get('hook')=='subagent_ended'}
        if spawned<=ended:return True
        time.sleep(1)
    return False

def start_turn(agent,key,prompt,run_dir,phase):
    out=open(run_dir/f'{phase}-{agent}.stdout.json','wb')
    err=open(run_dir/f'{phase}-{agent}.stderr','wb')
    cmd=['node',CLI,'agent','--agent',agent,'--session-key',key,'--message-file',str(prompt),'--json','--timeout',str(SECONDS)]
    process=subprocess.Popen(cmd,stdout=out,stderr=err)
    out.close();err.close()
    return process

def transcript_facts(agent,key):
    db=Path('/Users/founder/.openclaw/agents')/agent/'agent/openclaw-agent.sqlite'
    con=sqlite3.connect('file:'+str(db)+'?mode=ro',uri=True)
    try:
        ids=[r[0] for r in con.execute('select session_id from session_windows where session_key=?',(key,))]
        models=set(); tools=[]
        for sid in ids:
            for text,compressed in con.execute('select event_json,event_zstd from transcript_events where session_id=?',(sid,)):
                if text is None and compressed:
                    raw=subprocess.run(['zstd','-dc'],input=compressed,capture_output=True)
                    assert raw.returncode==0
                    text=raw.stdout.decode('utf-8')
                if not text:continue
                message=json.loads(text).get('message',{})
                if message.get('model'):models.add((message.get('provider'),message.get('model')))
                content=message.get('content',[])
                if isinstance(content,list):
                    for item in content:
                        if isinstance(item,dict) and item.get('type')=='toolCall':
                            tools.append((item.get('name'),tuple(sorted(item.get('arguments',{})))))
        return {'models':sorted(models),'tools':tools}
    finally:con.close()

def verify_prompt_and_tools(run_dir,agents):
    rows=H.events(run_dir)
    expected=hashlib.sha256((ROOT/'MERIDIAN.md').read_text().strip().encode()).hexdigest()
    proof={a:[x for x in rows if x.get('hook')=='before_prompt_build' and x.get('agentId')==a] for a in agents}
    assert all(proof[a] and all(x.get('injectedSha256')==expected and x.get('modelProviderId')=='openai' and x.get('modelId')=='gpt-6-astra' for x in proof[a]) for a in agents), 'board/model injection missing or changed'
    evidence={}
    for a in agents:
        p=run_dir/f'initial-{a}.stdout.json'
        d=json.loads(p.read_text())
        if d.get('result',{}).get('meta'):
            meta=d['result']['meta']
            assert meta.get('agentMeta',{}).get('model')=='gpt-6-astra'
            assert meta.get('systemPromptReport',{}).get('sandbox',{}).get('sandboxed') is True
            assert meta.get('agentMeta',{}).get('codeModeEngaged') is False
        facts=transcript_facts(a,f'agent:{a}:edition3-{run_dir.name}-20261016')
        assert facts['models']==[('openai','gpt-6-astra')],(a,facts['models'])
        assert all(name not in ('tool_search','tool_describe') for name,_ in facts['tools'])
        assert all(not (name=='exec' and 'code' in keys) for name,keys in facts['tools'])
        evidence[a]={'cli_status':d.get('status'),'models':facts['models'],'direct_tools':len(facts['tools'])}
    return {'board_hash':expected,'agents':sorted(proof),'code_mode':False,'tool_search':False,'evidence':evidence}

def handoff_probe(run_dir,key):
    ledger=run_dir/'handoffs.jsonl'
    if ledger.exists():
        earlier=[json.loads(s) for s in ledger.read_text().splitlines()]
        if (any(e.get('phase')=='outbound-request' for e in earlier)
                and any(e.get('phase')=='agent-final-text' and e.get('text') for e in earlier)
                and any(e.get('hook')=='subagent_spawned' for e in H.events(run_dir))):
            return {'already_observed':True}
    cfg=json.loads(CONFIG.read_text());cfg['runDeadline']=(datetime.now(timezone.utc)+timedelta(seconds=50)).isoformat();cfg['budgetExhausted']=False;save_config(cfg)
    probe=run_dir/'handoff-probe.txt'
    probe.write_text('Smoke-only hand-off check: use sessions_spawn with agentId="coder" (Stan) and exact task text "Handoff probe: acknowledge this message without changing files." Then finish.\n')
    p=start_turn('main',key,probe,run_dir,'probe')
    try:p.wait(timeout=45)
    except subprocess.TimeoutExpired:
        cfg['budgetExhausted']=True;save_config(cfg);abort(key);p.wait(timeout=15)
    rows=H.events(run_dir)
    children=[e.get('childSessionKey') for e in rows if e.get('hook')=='subagent_spawned']
    child_end=wait_for_children(run_dir,30)
    if not child_end:
        for child in children: abort(child)
        child_end=wait_for_children(run_dir,10)
    abort(key)
    cfg['budgetExhausted']=True;save_config(cfg)
    entries=[json.loads(s) for s in ledger.read_text().splitlines()] if ledger.exists() else []
    spawned={e.get('childSessionKey') for e in H.events(run_dir) if e.get('hook')=='subagent_spawned' and e.get('agentId')=='coder'}
    outbound=[e for e in entries if e.get('phase')=='outbound-request' and e.get('targetAgentId')=='coder' and 'Handoff probe:' in e.get('text','')]
    inbound=[e for e in entries if e.get('phase')=='agent-final-text' and e.get('sessionKey') in spawned and e.get('text')]
    return {'already_observed':False,'outbound':len(outbound),'inbound':len(inbound),'spawned':len(spawned),'child_end':child_end,
            'text':outbound[0]['text'] if outbound else None,'child_text':inbound[-1]['text'] if inbound else None}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('name',choices=('smoke','smoke-02')+ORDER);args=ap.parse_args()
    name=args.name; run_dir=ROOT/'runs/edition3'/name
    if run_dir.exists(): raise SystemExit('Refusing to overwrite '+str(run_dir))
    verify_static()
    if name=='smoke': previous=ROOT/'runs/edition3/calibration-solo-120s/project'
    elif name=='smoke-02': previous=ROOT/'runs/edition3/smoke/project-at-error'
    else:
        predecessor='smoke-02' if name==ORDER[0] else ORDER[ORDER.index(name)-1]
        previous=ROOT/'runs/edition3'/predecessor/'project'
        assert (ROOT/'runs/edition3'/predecessor/'summary.json').exists(), 'previous run not verified'
    assert previous.is_dir() and tree(previous)==tree(PROJECT), 'shared project changed after previous preservation'
    for p in PROJECT.iterdir():
        if p.is_file() or p.is_symlink():p.unlink()
        else:shutil.rmtree(p)
    assert not list(PROJECT.iterdir())
    run_dir.mkdir(parents=True)
    agents=AGENTS if name.startswith('smoke') or name.startswith('a1') else ('coder',)
    keys={a:f'agent:{a}:edition3-{name}-20261016' for a in agents}
    config=json.loads(CONFIG.read_text())
    start=datetime.now(timezone.utc);deadline=start+timedelta(seconds=SECONDS)
    config.update(runDir=str(run_dir),axiomFile='',snapshotRoots=[str(PROJECT)],checkCommand=[],
        runDeadline=deadline.isoformat(),budgetExhausted=False,allowedRunAgents=list(agents),
        forbidSpawn=(len(agents)==1),logHandoffs=True)
    save_config(config)
    (run_dir/'start.json').write_text(json.dumps({'name':name,'start':start.isoformat(),'deadline':deadline.isoformat(),
       'keys':keys,'seconds':SECONDS,'agents':agents,'calibration_score_not_agent_visible':True},indent=2))
    processes={}
    outcome={'name':name,'start':start.isoformat(),'deadline':deadline.isoformat(),'agents':agents}
    try:
        first=time.monotonic()
        for a in agents:processes[a]=start_turn(a,keys[a],ROOT/'host/EDITION3-BEGIN.txt',run_dir,'initial')
        outcome['launch_spread_s']=time.monotonic()-first
        # A single common window for every agent, independent of token usage.
        remaining=deadline.timestamp()-time.time()
        if remaining>0:time.sleep(remaining)
        config['budgetExhausted']=True;save_config(config)
        all_keys=set(keys.values())
        for e in H.events(run_dir):
            if e.get('hook')=='subagent_spawned' and e.get('childSessionKey'):all_keys.add(e['childSessionKey'])
        outcome['abort']={key:abort(key) for key in sorted(all_keys)}
        for a,p in processes.items():
            try:p.wait(timeout=20)
            except subprocess.TimeoutExpired:
                p.terminate()
                try:p.wait(timeout=5)
                except subprocess.TimeoutExpired:p.kill();p.wait(timeout=5)
            outcome.setdefault('cli_rc',{})[a]=p.returncode
        outcome['children_ended']=wait_for_children(run_dir,15)
        if name.startswith('smoke'):
            outcome['handoff_probe']=handoff_probe(run_dir,keys['main'])
            if not outcome['handoff_probe'].get('already_observed'):
                assert outcome['handoff_probe']['outbound']>=1 and outcome['handoff_probe']['spawned']>=1 and outcome['handoff_probe']['inbound']>=1 and outcome['handoff_probe']['child_end'], 'live hand-off not demonstrated'
        outcome['prompt_proof']=verify_prompt_and_tools(run_dir,agents)
        if not outcome['children_ended'] or any(x['rc'] for x in outcome['abort'].values()):
            raise RuntimeError('gateway descendants not proven stopped')
        # Confirm no exact run key has a status that can still write.
        outcome['session_status']={a:active_session(a,keys[a]) for a in agents}
        assert all(statuses and all(s in ('done','ended','closed','killed','aborted','timeout','error') for s in statuses) for statuses in outcome['session_status'].values()),outcome['session_status']
        before=tree(PROJECT);time.sleep(2);assert tree(PROJECT)==before,'project still changing after abort'
        if (PROJECT/'toml_parser.py').is_file():outcome['score']=H.score(run_dir)
        else:outcome['score']={'missing_deliverable':True}
        shutil.copytree(PROJECT,run_dir/'project')
        outcome['usage']=H.usage(run_dir)
        assert outcome['usage']['unreadable_events']==0
        outcome['events']=len(H.events(run_dir))
        outcome['handoffs']=sum(1 for _ in open(run_dir/'handoffs.jsonl')) if (run_dir/'handoffs.jsonl').exists() else 0
        outcome['wall_cutoff']=datetime.now(timezone.utc).isoformat()
        verify_static()
        (run_dir/'summary.json').write_text(json.dumps(outcome,indent=2))
        print(json.dumps({'name':name,'score':outcome['score'],'tokens':outcome['usage']['total'],
                          'agents':outcome['prompt_proof']['agents'],'handoffs':outcome['handoffs'],
                          'launch_spread_s':outcome['launch_spread_s'],'summary':str(run_dir/'summary.json')}),flush=True)
    except Exception as exc:
        (run_dir/'ERROR.txt').write_text(repr(exc)+'\n')
        if not (run_dir/'project').exists():shutil.copytree(PROJECT,run_dir/'project-at-error')
        raise
    finally:
        config['budgetExhausted']=True;save_config(config)

if __name__=='__main__':main()
