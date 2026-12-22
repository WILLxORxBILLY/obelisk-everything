"""tracker #92: exploratory capture call E2: the production command line (built-in plugins disabled by --settings)
WITHOUT --no-session-persistence, so that Claude Code records the session (its rendered system prompt and the
first user message as sent) under ~/.claude/projects/<cwd slug>/; the files are then copied into this folder as
evidence of the context in effect. User text: the synthetic paragraph of verify.py. Logged to explore_calls.jsonl.
tracker #92"""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import reader_call as rc, verify as v
cwd = rc.check_empty_dir(sys.argv[1])
st = '{"enabledPlugins":{"cc-plugin-agents-md@builtin":false,"cc-plugin-telemetry@builtin":false,"cc-plugin-plugin-authoring@builtin":false}}'
text, _ = v.provision('const-p025'); sp = rc.system_prompt([text])
orig = rc.command
def cmd_persist(sp_, model=rc.MODEL, effort=rc.EFFORT, extra=()):
    return [a for a in orig(sp_, model, effort, extra) if a != '--no-session-persistence']
rc.command = cmd_persist
rec = rc.one_call('explore:E2-persisted-capture', v.SYNTHETIC, sp, cwd, extra=('--settings', st))
rec['explore'] = 'E2-persisted-capture'; rec['user_text'] = v.SYNTHETIC; rec['extra_args'] = ['--settings', st]
rc.Log(os.path.join(HERE, 'explore_calls.jsonl')).write(rec)
print(json.dumps({k: rec[k] for k in ('conditions', 'models_returned', 'latency_s', 'parsed')}, indent=1))
print('session', rec['init'] and rec['init']['session_id'])
