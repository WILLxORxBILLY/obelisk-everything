# tracker #83 review probe (starscream): documents pin from git objects, written from the contract's prose definition.
import hashlib, json, re, subprocess, sys, collections
W = sys.argv[1]
def git(*a): return subprocess.run(['git', '-C', W, *a], check=True, capture_output=True, text=True).stdout
def pinned(rev):
    scope = json.loads(git('show', f'{rev}:.github/scripts/program_scope.json'))
    frozen = json.loads(git('show', f'{rev}:.github/scripts/research_contract.json'))
    files = set(git('ls-tree', '-r', '--name-only', '-z', rev).split('\0')) - {''}
    files |= set(frozen['readingFiles'])
    inprog = lambda n: any(n.startswith(p) for p in scope['included']) or not any(n == p or n.startswith(p) for p in scope['excluded'])
    checked = sorted(n for n in files if n.endswith('.md') and inprog(n))  # python sort == JS default for ASCII
    assert all(n.isascii() for n in checked)
    p = [n for n in checked if not re.match(r'^records/runs/[^/]+/', n)]
    return p, len(checked)
prev = None
for rev in sys.argv[2:]:
    p, nchecked = pinned(rev)
    sha = hashlib.sha256(''.join(n + '\n' for n in p).encode()).hexdigest()
    by = collections.Counter(n.split('/')[0] if '/' in n else n for n in p)
    print(rev, git('rev-parse', rev).strip()[:12], 'pinned', len(p), sha, 'checked', nchecked, 'run', nchecked - len(p), 'theory', by['theory'])
    if prev is not None: print('  added', sorted(set(p) - set(prev)), 'removed', sorted(set(prev) - set(p)))
    prev = p
