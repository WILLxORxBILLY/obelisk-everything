"""tracker #92: exploratory calls on the R1 route, each logged to explore_calls.jsonl and counted against the
1,300-call ceiling. Not scoring; no essay. Usage: python3 -I explore.py <empty dir> <name> <settings-json or ->
The user text is verify.T1_TEXT (asks for the system prompt verbatim and any other text in context).
tracker #92"""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import reader_call as rc, verify as v
cwd = rc.check_empty_dir(sys.argv[1]); name = sys.argv[2]; st = sys.argv[3]
extra = () if st == '-' else ('--settings', st)
text, _ = v.provision('const-p025'); sp = rc.system_prompt([text])
rec = rc.one_call(f'explore:{name}', v.T1_TEXT, sp, cwd, extra=extra)
rec['explore'] = name; rec['user_text'] = v.T1_TEXT; rec['extra_args'] = list(extra)
rc.Log(os.path.join(HERE, 'explore_calls.jsonl')).write(rec)
print(json.dumps({k: rec[k] for k in ('conditions', 'models_returned', 'latency_s')}, indent=1))
print('plugins', rec['init'] and rec['init'].get('plugins'))
print('usage', rec['result_meta'] and rec['result_meta']['usage'].get('cache_creation_input_tokens'), rec['result_meta'] and rec['result_meta']['usage'].get('input_tokens'))
print('REPLY:\n' + (rec['raw_reply'] or '') ); print('STDERR', rec['stderr_tail'][-500:])
