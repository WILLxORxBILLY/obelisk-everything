"""List unique source files. usage: python3 -I bw_find.py REGEX [--text|--bin] [--max N]
Prints: size_bytes <TAB> sha256[:10] <TAB> archive_date <TAB> label <TAB> disk_path   (add --uniq to list each distinct content once)
label = the citation path (zip members use 'zipname!member'); disk_path = where to open the file."""
import csv, re, sys
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
rx = re.compile(sys.argv[1], re.I); a = sys.argv[2:]
mx = int(a[a.index('--max') + 1]) if '--max' in a else 100000
n = 0
TEXT = {r['sha']: r['text'] for r in csv.DictReader(open(S + '/uniq.tsv'), delimiter='\t')}
seen = set()
for r in csv.DictReader(open(S + '/all_labels.tsv'), delimiter='\t'):
    if not rx.search(r['label']): continue
    if '--text' in a and TEXT.get(r['sha256']) != '1': continue
    if '--bin' in a and TEXT.get(r['sha256']) != '0': continue
    if '--uniq' in a:
        if r['sha256'] in seen: continue
        seen.add(r['sha256'])
    print(r['size'], r['sha256'][:10], r['date'] or '-', r['label'], r['disk'], sep='\t'); n += 1
    if n >= mx: break
