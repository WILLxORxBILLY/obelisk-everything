# Which lines of the new Drive text are already in the repo's text? (line level, letters and digits only)
import csv, re, os, sys, collections
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'; N = S + '/drive-new-20261223'
key = lambda s: re.sub(r'[\W_]+', '', s).lower()
seen = set(); nfiles = 0
for r in csv.DictReader(open(S + '/uniq.tsv'), delimiter='\t'):
    if r['text'] != '1' or int(r['size']) > 40_000_000: continue
    l = r['label']
    if not l.startswith(('5-conversations', '7-background', '1-obl-language', '3-studies/whole-picture', '4-outside-problems/20261222-repo-obelisk-research')): continue
    if not l.lower().endswith(('.md', '.txt', '.tex', '.json', '.jsonl', '.html', '.js')) and '.' in l.rsplit('/', 1)[-1]: continue
    try: t = open(r['disk'], encoding='utf8', errors='replace').read()
    except Exception: continue
    nfiles += 1
    if l.lower().endswith(('.json', '.jsonl', '.js')): t = t.replace('\\n', '\n')
    for ln in t.split('\n'):
        k = key(ln)
        if len(k) >= 40: seen.add(hash(k))
print('repo text files hashed', nfiles, 'lines', len(seen), file=sys.stderr)
rows = [r for r in csv.DictReader(open(N + '/members.tsv'), delimiter='\t') if r['in_repo'] == 'no' and os.path.splitext(r['path'])[1].lower() in ('.md', '.txt')]
out = open(N + '/new_lines.tsv', 'w'); tot = collections.Counter()
for r in rows:
    t = open(r['disk'], encoding='utf8', errors='replace').read(); a = b = 0
    for i, ln in enumerate(t.split('\n'), 1):
        k = key(ln)
        if len(k) < 40: continue
        if hash(k) in seen: a += len(ln)
        else: b += len(ln); out.write(f"{r['path']}\t{i}\t{ln}\n")
    tot['in_repo'] += a; tot['new'] += b
    if a + b > 3000: print(f"{r['path'][:70]:70} chars already in repo {a:>9,} | not found in repo {b:>9,}")
print(dict(tot))
