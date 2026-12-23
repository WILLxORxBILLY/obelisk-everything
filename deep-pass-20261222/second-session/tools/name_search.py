# Every file in the collection (repo files, unpacked zip members, text taken from PDFs) that has the phrase "obelisk algorithm":
# one row per different content, with the date the label carries, to find the earliest use of the name.
import csv, re, os, sys, subprocess, collections, json
csv.field_size_limit(10**9)
S = '/tmp/claude-0/s/359679107335/scratchpad'
RX = re.compile(rb'obelisk[\s_\-]{0,3}algorithm', re.I)
rows = list(csv.DictReader(open(S + '/uniq.tsv'), delimiter='\t'))
out = []; n = 0; pdf = 0; pdfhit = 0
for r in rows:
    p = r['disk']; l = r['label']
    try: sz = int(r['size'])
    except Exception: continue
    if sz > 80_000_000 or not os.path.exists(p): continue
    low = l.lower()
    if low.endswith(('.png', '.jpg', '.jpeg', '.gif', '.mp4', '.mov', '.zip', '.gz', '.bin', '.parts', '.dylib', '.o', '.a', '.olean', '.ttf', '.woff', '.woff2', '.ico', '.sqlite', '.db')): continue
    try:
        if low.endswith('.pdf'):
            pdf += 1
            b = subprocess.run(['pdftotext', '-q', p, '-'], capture_output=True, timeout=60).stdout
        else:
            b = open(p, 'rb').read()
    except Exception: continue
    n += 1
    m = RX.search(b)
    if m:
        if low.endswith('.pdf'): pdfhit += 1
        a = max(0, m.start() - 100); ctx = b[a:m.end() + 140].decode('utf8', 'replace').replace('\n', ' ')
        out.append(dict(label=l, date=r.get('date', ''), n=len(RX.findall(b)), ctx=ctx))
json.dump(out, open(S + '/bw/j/name_hits.json', 'w'), ensure_ascii=False)
print('contents searched', n, '| pdfs', pdf, '| contents with the phrase', len(out), '| of them pdf', pdfhit)
top = collections.Counter(o['label'].split('/')[0] for o in out)
print(dict(top))
old = [o for o in out if o['label'].startswith('6-older')]
print('in 6-older:', len(old))
for o in old[:25]: print('  ', o['date'], o['label'][:150], '|', o['ctx'][:200])
