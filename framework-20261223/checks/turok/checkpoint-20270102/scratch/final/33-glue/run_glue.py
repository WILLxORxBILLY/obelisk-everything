"""Runs, in order: glue.py (240 attempts, writes glue.jsonl, about 15 minutes on 4 cores), match.py, parts.py, param.py."""
import subprocess, sys
for f in ('glue.py','match.py','parts.py','param.py'):
    print('=== %s'%f, flush=True); r=subprocess.run([sys.executable,f]+(['120'] if f=='glue.py' else []),capture_output=True,text=True)
    print('\n'.join(l for l in r.stdout.split('\n') if not l.startswith(('union formula','classes:','sums of','   of these','all unions','      '))),end='',flush=True); sys.stderr.write(r.stderr)
    if r.returncode: sys.exit(r.returncode)
