# copy outputs of finished agents into the repo folder (no commit here)
import json, os, shutil, glob, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'
D = '/home/user/obelisk-everything/deep-pass-20261222/second-session'
W = '/root/.claude/projects/-home-user-obelisk-everything/0fc4ba0e-0779-5cca-a716-d5c54c505705/subagents/workflows'
def done(wf):
    st = {}; res = {}
    p = f'{W}/{wf}/journal.jsonl'
    if not os.path.exists(p): return {}
    for l in open(p):
        try: e = json.loads(l)
        except Exception: continue
        if e.get('type') == 'started': st[e['key']] = e['label']
        if e.get('type') == 'result' and isinstance(e.get('result'), dict): res[st.get(e['key'], '?')] = e['result']
    return res
def cp(src, dst):
    if os.path.exists(src):
        os.makedirs(os.path.dirname(dst), exist_ok=True); shutil.copy2(src, dst); return 1
    return 0
n = 0; results = {}
for wf in sys.argv[1:]:
    for label, r in done(wf).items():
        results[label] = r
        kind, _, key = label.partition(':')
        if kind in ('extract', 'repair'):
            for ext in ('.jsonl', '.md', '-added.jsonl'): n += cp(f'{S}/bw/raw/{key}{ext}', f'{D}/typed-messages/{key}{ext}')
        elif kind == 'read' and key.startswith('c'):
            for ext in ('.labels.tsv', '.claims.jsonl', '.md'): n += cp(f'{S}/bw/read/{key}{ext}', f'{D}/steering-record/{key}{ext}')
        elif kind == 'check':
            for ext in ('.verify.json', '.added.claims.jsonl'): n += cp(f'{S}/bw/read/{key}{ext}', f'{D}/steering-record/{key}{ext}')
        elif kind in ('code', 'read') and key.startswith('X-'):
            n += cp(f'{S}/bw/x/claims/{key}.jsonl', f'{D}/code-and-dropped-text/claims/{key}.jsonl'); n += cp(f'{S}/bw/x/reports/{key}.md', f'{D}/code-and-dropped-text/reports/{key}.md')
        elif kind == 'refute':
            n += cp(f'{S}/bw/x/verify/{key}.json', f'{D}/code-and-dropped-text/verify/{key}.json')
        elif kind in ('sweep', 'vet', 'cluster', 'write', 'judge', 'final', 'critic2', 'factcheck'):
            for f in glob.glob(f'{S}/bw/d/**/{key}*', recursive=True): n += cp(f, f.replace(f'{S}/bw/d', f'{D}/review'))
for f in ('READ-BRIEF.md', 'READ-VERIFY-BRIEF.md', 'EXTRACT-BRIEF.md', 'VERIFY-BRIEF.md'): n += cp(f'{S}/bw/{f}', f'{D}/briefs/{f}')
for f in ('CODE-BRIEF.md', 'CODE-VERIFY-BRIEF.md'): n += cp(f'{S}/bw/x/{f}', f'{D}/briefs/{f}')
for f in glob.glob(f'{S}/bw/d/*.md'): n += cp(f, f'{D}/briefs/' + os.path.basename(f)) if os.path.basename(f).endswith('-BRIEF.md') else 0
for f in glob.glob(f'{S}/tools/*.py') + glob.glob(f'{S}/tools/*.sh'): n += cp(f, f'{D}/tools/' + os.path.basename(f))
cp(f'{S}/bw/read/chunks/index.json', f'{D}/steering-record/chunks-index.json')
json.dump(results, open(f'{D}/agent-results.json', 'w'), indent=1, ensure_ascii=False, sort_keys=True)
print('copied', n, 'files;', len(results), 'finished agents')
