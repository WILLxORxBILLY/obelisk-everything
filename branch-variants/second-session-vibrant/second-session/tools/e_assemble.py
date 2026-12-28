# Join the top section and the revised sections, check every citation, add the sources table, write the account.
import os, re, subprocess, sys, shutil, glob
S = '/tmp/claude-0/s/359679107335/scratchpad'; R = '/home/user/obelisk-everything/deep-pass-20261222/second-session'
order = ['S0-top', 'S0b-joined', 'S1b-overnight', 'S1-now', 'S2-december-core', 'S4-in-use', 'S5-what-runs', 'S3-before', 'S6-open-missing', 'S7-changes', 'S0c-drive-and-checks']
parts = []
for k in order:
    p = f'{S}/bw/d/drafts/{k}.final.md'
    if not os.path.exists(p): p = f'{S}/bw/d/drafts/{k}.md'; print('NOTE: using', os.path.basename(p))
    if not os.path.exists(p): print('NOTE: no section', k); continue
    parts.append(open(p, encoding='utf8').read().strip())
body = '\n\n'.join(parts) + '\n'
tmp = f'{S}/bw/d/ACCOUNT-body.md'; open(tmp, 'w', encoding='utf8').write(body)
r = subprocess.run([sys.executable, '-I', f'{S}/tools/e_check_doc.py', tmp, '--sources', f'{S}/bw/d/ACCOUNT-sources.md'], capture_output=True, text=True)
print(r.stdout.strip()); print('check exit code', r.returncode)
out = body + '\n' + open(f'{S}/bw/d/ACCOUNT-sources.md', encoding='utf8').read()
open(f'{R}/ALGORITHM-LATEST-FIRST.md', 'w', encoding='utf8').write(out)
os.makedirs(f'{R}/review/account-sections', exist_ok=True)
for f in glob.glob(f'{S}/bw/d/drafts/*'): shutil.copy2(f, f'{R}/review/account-sections/' + os.path.basename(f))
print('written', len(out), 'chars;', len(re.findall(r'\w+', body)), 'word tokens in the body (ids counted)')
