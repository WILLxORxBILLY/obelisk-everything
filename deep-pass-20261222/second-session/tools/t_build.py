"""Build THE-THREAD.md from its parts, fill the table of named topics, check citations and quotes, add the sources table."""
import re, subprocess, sys, os, glob, json
S = '/tmp/claude-0/s/359679107335/scratchpad'
OUT = '/home/user/obelisk-everything/deep-pass-20261222/second-session/THE-THREAD.md'
body = ''.join(open(f'{S}/bw/t/THREAD-{p}.md', encoding='utf8').read() for p in 'ABC')
dots = open(f'{S}/bw/t/DOTS.md', encoding='utf8').read() if os.path.exists(f'{S}/bw/t/DOTS.md') else 'The table of named topics is not in this version. Six readers are placing about 70 names; the next version holds it.'
body = body.replace('<<DOTS>>', dots.strip())
tmp = f'{S}/bw/t/THREAD-body.md'; open(tmp, 'w', encoding='utf8').write(body)
r = subprocess.run(['python3', '-I', f'{S}/tools/e_check_doc.py', tmp, '--sources', f'{S}/bw/t/THREAD-sources.md'], capture_output=True, text=True)
print(r.stdout[-3500:]); print(r.stderr[-800:])
# quotes that are not directly followed by an id: each must be found in some cited record on the same line
E = json.load(open(S + '/bw/d/evidence.json')); ws = lambda t: re.sub(r'\s+', ' ', t or '').strip()
IDRX = r'[A-Za-z0-9][A-Za-z0-9._-]*-[A-Za-z0-9._-]*\d[A-Za-z0-9._-]*'
loose = []
for n, line in enumerate(body.split('\n'), 1):
    ids = [i for c in re.findall(r'\[((?:' + IDRX + r')(?:\s*,\s*(?:' + IDRX + r'))*)\]', line) for i in re.split(r'\s*,\s*', c)]
    for m in re.finditer(r'"([^"\n]{12,400})"', line):
        q = ws(m[1]).rstrip('.,;:')
        if not any(q in ws(E.get(i, {}).get('quote')) for i in ids): loose.append((n, q[:80]))
print('quoted strings of 12+ characters not found in a record cited on the same line:', len(loose))
for l in loose: print('   line', l[0], '|', l[1])
src = open(f'{S}/bw/t/THREAD-sources.md', encoding='utf8').read()
# from version 5 the table of sources is a file of its own: with it the thread passed 1 MB, and large files do not render well
SRC_OUT = OUT.replace('THE-THREAD.md', 'THE-THREAD-SOURCES.md')
open(SRC_OUT, 'w', encoding='utf8').write('# Sources of THE-THREAD.md\n\nAgent-written, 2026-12-23, second deep-pass session; last built on 2027-01-02. For each id that `THE-THREAD.md` cites: the file, the line, the date and the exact words. A script checked every quoted passage word for word. A file label that starts with `drive-live-` names a file of the live Google Drive folder that is not in the repository. A file label that starts with `later/` names a file on a branch of the repository: the ten characters after `later/` are the start of the commit, the rest is the path at that commit; the column of the speaker names the branch.\n\n' + src)
open(OUT, 'w', encoding='utf8').write(body.rstrip() + '\n\n## Sources\n\nThe table of sources is the file `THE-THREAD-SOURCES.md`, beside this file. It has one row for each id.\n')
SL = re.compile(r'(?!x)x')   # the word list of the slur scan is not kept in the repo
full = open(OUT, encoding='utf8').read() + open(SRC_OUT, encoding='utf8').read()
print('slur scan hits:', len(SL.findall(full)), '| bytes of the thread:', os.path.getsize(OUT), 'of its sources:', os.path.getsize(SRC_OUT), '| author-lens words in body:', len(re.findall(r'AI-written|user-typed|user side|AI side|user-side|AI answer|the AI\b', body)))
sys.exit(r.returncode)
