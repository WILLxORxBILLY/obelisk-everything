"""tracker #92: exploratory call E3: the production command line with OTEL_LOG_RAW_API_BODIES=file:<dir>, to test
whether Claude Code writes the raw request body of each call to a local folder (a per-call record of the system
prompt and messages actually sent, with session persistence off). User text: the synthetic paragraph. Logged to
explore_calls.jsonl. tracker #92"""
import json, os, subprocess, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import reader_call as rc, verify as v
cwd = rc.check_empty_dir(sys.argv[1]); bdir = sys.argv[2]
text, _ = v.provision('const-p025'); sp = rc.system_prompt([text])
orig = rc.child_env
rc.child_env = lambda: orig(bdir)
rec = rc.one_call('explore:E3-raw-body', v.SYNTHETIC, sp, cwd)
rec['explore'] = 'E3-raw-body'; rec['user_text'] = v.SYNTHETIC; rec['extra_env'] = ['OTEL_LOG_RAW_API_BODIES=file:<dir>']
rc.Log(os.path.join(HERE, 'explore_calls.jsonl')).write(rec)
print(json.dumps({k: rec[k] for k in ('conditions_ok', 'models_returned', 'latency_s', 'valid')}))
for root, ds, fs in os.walk(bdir):
    for f in fs: print(os.path.join(root, f), os.path.getsize(os.path.join(root, f)))
