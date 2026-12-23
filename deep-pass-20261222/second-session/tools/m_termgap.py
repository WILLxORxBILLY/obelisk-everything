# Which words and word pairs are common in the checked claims and in the user-typed messages, and absent from my account?
import json, re, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
acc = open('/home/user/obelisk-everything/deep-pass-20261222/second-session/ALGORITHM-LATEST-FIRST.md', encoding='utf8').read().split('\n## Sources')[0].lower()
E = json.load(open(S + '/bw/d/evidence.json'))
STOP = set('the a an and or of to in is it that this for on with as be are was by at from not have has had we you i they he she its their our your but if so do does did can could would should will may might must than then there here which who what when where how why all any some no one two three more most other into out up down over under about also just only very much many such these those them us me my mine been being were am each both either neither per via vs etc ie eg yes ok okay like get got make made use used using new now still even same different true false'.split())
def toks(t): return [w for w in re.findall(r"[a-z][a-z0-9'\-]{2,}", t.lower()) if w not in STOP]
def grams(t):
    w = toks(t); out = set(w)
    out.update(' '.join(w[i:i + 2]) for i in range(len(w) - 1))
    return out
dec = collections.Counter(); usr = collections.Counter()
for i, e in E.items():
    d = str(e.get('time') or e.get('date') or '')[:10]
    if not ('2026-12-05' <= d <= '2026-12-23'): continue
    g = grams(str(e.get('quote')) + ' ' + str(e.get('claim') or ''))
    dec.update(g)
for l in open('/home/user/obelisk-everything/deep-pass-20261222/second-session/typed-messages/ALL-BY-DATE.jsonl', encoding='utf8'):
    m = json.loads(l)
    if m.get('kind') != 'typed' or not ('2026-12-05' <= str(m.get('date'))[:10] <= '2026-12-23'): continue
    usr.update(grams(m.get('text') or ''))
def absent(c, n, lab):
    rows = [(k, v) for k, v in c.most_common(6000) if k not in acc and v >= n and not re.search(r'\d{3,}|users|codex|attachments|pasted|http|json|png|\.md', k)]
    print(f'\n=== {lab}: {len(rows)} terms with at least {n} uses that are absent from the account')
    print('; '.join(f'{k} ({v})' for k, v in rows[:230]))
absent(usr, 6, 'USER-TYPED MESSAGES, 5 to 23 December')
absent(dec, 60, 'CHECKED CLAIMS dated 5 to 23 December')
