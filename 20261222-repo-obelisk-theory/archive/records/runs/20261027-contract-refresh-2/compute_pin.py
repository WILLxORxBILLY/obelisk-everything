# tracker #61: recompute the checkedDocuments pin from its definition at a given commit (git ls-tree, no worktree reads).
import hashlib, json, re, subprocess, sys, collections
root, commit = sys.argv[1], sys.argv[2]
show = lambda p: subprocess.run(['git', '-C', root, 'show', f'{commit}:{p}'], check=True, capture_output=True).stdout
scope = json.loads(show('.github/scripts/program_scope.json'))
reading = json.loads(show('.github/scripts/research_contract.json'))['readingFiles']
listed = subprocess.run(['git', '-C', root, 'ls-tree', '-r', '-z', '--name-only', commit], check=True,
                        capture_output=True).stdout.decode().split('\0')
files = set(n for n in listed if n) | set(reading)
in_program = lambda n: any(n.startswith(p) for p in scope['included']) or not any(n == p or n.startswith(p) for p in scope['excluded'])
checked = sorted(n for n in files if n.endswith('.md') and in_program(n))
run = re.compile(r'^records/runs/[^/]+/')
pinned = sorted(n for n in checked if not run.match(n))  # Python sort == JS default order for ASCII paths
assert all(n.isascii() for n in pinned)
print('commit', subprocess.run(['git', '-C', root, 'rev-parse', commit], capture_output=True, text=True).stdout.strip())
print('checked', len(checked), 'run-folder', len(checked) - len(pinned), 'pinned', len(pinned))
print('sha256', hashlib.sha256(''.join(n + '\n' for n in pinned).encode()).hexdigest())
print('byTopFolder', json.dumps(collections.Counter(n.split('/')[0] for n in pinned).most_common()))
if len(sys.argv) > 3:
    old = sys.argv[3]
    prev = subprocess.run(['git', '-C', root, 'ls-tree', '-r', '-z', '--name-only', old], check=True, capture_output=True).stdout.decode().split('\0')
    prevset = set(n for n in prev if n) | set(reading)
    prevpinned = set(n for n in prevset if n.endswith('.md') and in_program(n) and not run.match(n))
    print('added since', old, sorted(set(pinned) - prevpinned))
    print('removed since', old, sorted(prevpinned - set(pinned)))
