# sniff every unique file for markers of user-typed turns; write candidates TSV
import csv, re, sys, os, collections
from multiprocessing import Pool
csv.field_size_limit(10**9)
S = sys.argv[1]
MARK = {
 'json_role_user': rb'"role"\s*:\s*"(user|human)"',
 'json_author_user': rb'"author"\s*:\s*\{[^{}]{0,200}"role"\s*:\s*"user"',
 'json_type_user': rb'"type"\s*:\s*"(user|user_message|human|user_input)"',
 'json_sender': rb'"(sender|from|speaker|who|actor)"\s*:\s*"(human|user|billy|will|william)"',
 'json_prompt_key': rb'"(user_message|userPrompt|user_prompt|user_text|user_input|human_message)"\s*:',
 'esc_role_user': rb'\\"role\\"\s*:\s*\\"(user|human)\\"',
 'md_user_head': rb'(?mi)^\s{0,3}(#{1,6}\s*)?(\*\*|__)?\s*(user|human|you|billy|will|william|author)\s*(\*\*|__)?\s*[:\xc2]',
 'md_request': rb'(?m)^\*\*Request\s*\xc2\xb7',
 'md_my_request': rb'## My request',
 'md_you_said': rb'(?i)\byou said:',
 'codex_U': rb'(?m)^\d+ \d+\.\d+\.\d+ U ',
 'html_user': rb'data-message-author-role="user"|user-query|human-turn|font-user-message|class="[^"]{0,40}\buser\b',
 'billy_says': rb'(?i)\b(billy|will|william)\s*(\(typed\)|said|says|wrote|typed|ruled|asked)\s*[:,"]',
 'allcaps_cmd': rb'(?m)^[A-Z][A-Z0-9 ,.\'!?-]{120,}$',
}
RX = {k: re.compile(v) for k, v in MARK.items()}
def sniff(row):
    disk, size = row['disk'], int(row['size'])
    try:
        with open(disk, 'rb') as f:
            b = f.read(64_000_000)
    except Exception as e:
        return None
    out = {}
    for k, rx in RX.items():
        n = sum(1 for _ in rx.finditer(b))
        if n: out[k] = n
    return out
rows = [r for r in csv.DictReader(open(f'{S}/uniq.tsv'), delimiter='\t') if r['text'] == '1' and int(r['size']) > 60]
print('text files', len(rows), sum(int(r['size']) for r in rows) / 1e6, 'MB', file=sys.stderr)
with Pool(4) as P:
    res = P.map(sniff, rows, chunksize=200)
w = csv.writer(open(f'{S}/sniff.tsv', 'w'), delimiter='\t')
w.writerow(['label', 'size', 'date', 'copies', 'disk'] + list(MARK))
agg = collections.defaultdict(lambda: [0, 0, 0])
for r, o in zip(rows, res):
    if not o: continue
    w.writerow([r['label'], r['size'], r['date'], r['copies'], r['disk']] + [o.get(k, 0) for k in MARK])
    ext = os.path.splitext(r['label'])[1].lower() or '(none)'
    top = r['label'].split('/')[0]
    for k in o:
        a = agg[(k, top, ext)]; a[0] += 1; a[1] += o[k]; a[2] += int(r['size'])
for k, v in sorted(agg.items(), key=lambda x: (x[0][0], -x[1][1])):
    if v[1] >= 5: print(k[0].ljust(18), k[1].ljust(20), k[2].ljust(8), 'files', str(v[0]).rjust(5), 'hits', str(v[1]).rjust(8), 'MB', round(v[2] / 1e6, 1))
