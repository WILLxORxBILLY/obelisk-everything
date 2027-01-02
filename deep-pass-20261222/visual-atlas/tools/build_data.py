"""Builds the atlas data modules from the repository: data/meta.js, data/claims.js and data/records.js. Own code, Python 3,
standard library only. Every number a page shows comes from here, and every mark keeps the file and line it came from.

  meta.js     which deep pass this atlas was built from (commit, checksums), the reading rounds, the four obligations
  claims.js   the claim graph of joint-audit-20270101/dag.json: nodes, edges, releases, replies, and for each the records it cites
  records.js  every reader record (readers/M.jsonl, R1.jsonl, ...), word for word

Nothing is inferred silently. Where this script adds something (a round, a level, the premises a claim stands on), the field
name says so and the page labels it as computed."""
import json, os, re, sys
from collections import OrderedDict, defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

ROUND_TITLES = {'backfill': 'First fold-in'}  # every other round has the name of its section in BACKFILL-20261231.md


def lineno(text, needle, start=0):
    i = text.find(needle, start)
    return None if i < 0 else text.count('\n', 0, i) + 1


# ------------------------------------------------------------------------------------------------ rounds
def rounds():
    """Reading rounds in the order the deep pass folded them in, with their pins and readers.
    These are collection metadata: when a batch was read. They are not times in the theory."""
    order = []
    for r, *_ in pins():
        if r not in order:
            order.append(r)
    txt = read(os.path.join(DEEP, 'BACKFILL-20261231.md'))
    secs = re.split(r'(?m)^(?=## \d+\. )', txt)
    who, head = {}, {}
    for s in secs:
        m = re.match(r'## (\d+)\. The ([\w-]+(?: \d+)?) (wave|round)([^\n]*)', s)
        if not m:
            continue
        # two rounds are called "evening", so a section that names its own lines in the pin list ('the heads are the "evening1:" lines') is joined by that name
        own = re.search(r'the heads are the "(\w+):" lines', s)
        name = own.group(1) if own else m.group(2).lower().replace(' ', '')
        head[name] = (int(m.group(1)), '%s %s' % (m.group(2).capitalize(), m.group(3)), m.group(4).strip(' ()'))
        rm = re.search(r'\bR(\d+) to R(\d+)(?: and R(\d+))?\b', s)
        if rm:
            who[name] = list(range(int(rm.group(1)), int(rm.group(2)) + 1)) + ([int(rm.group(3))] if rm.group(3) else [])
            who[name] += [int(k) for k in re.findall(r'\bReader R(\d+) \(\d+ records', s) if int(k) not in who[name]]        # a reader that the section names apart, for the Drive files
    # two rounds can have one title ("The night round"). Then the day in the same heading tells them apart
    titles = [v[1] for v in head.values()]
    head = {k: (n, t if titles.count(t) < 2 else '%s, %s' % (t, when.split(',')[0]), when) for k, (n, t, when) in head.items()}
    lost = [r for r in order if r not in head and r != 'backfill'] + [r for r in head if r not in order]
    if lost or len({v[1] for v in head.values()}) != len(head):
        raise SystemExit('rounds of PINNED-COMMITS.tsv and sections of BACKFILL-20261231.md do not match one to one: %s' % (lost or head))
    first = min((v[0] for v in who.values()), default=10)
    who['backfill'] = list(range(1, first))
    out = []
    for r in order:
        n = sum(1 for p in pins() if p[0] == r)
        ln = lineno(txt, '## %d. ' % head[r][0]) if r in head else lineno(txt, '## 1. What arrived')
        out.append(dict(id=r, title=ROUND_TITLES.get(r) or head[r][1], when=head[r][2] if r in head else 'Dec 31, files of 13:54 to 15:01 UTC and branches of Dec 28 to 31',
                        readers=['R%d' % k for k in who.get(r, [])], pins=n, source='%s:%d' % (rel(os.path.join(DEEP, 'BACKFILL-20261231.md')), ln or 1)))
    return out


def lane_of(branch):
    """A short lane name for a branch: the branch name without its prefix, date and hash parts."""
    b = re.sub(r'^(origin/)?(research|codex|claude|frontier)/', '', branch)
    fixed = {'obelisk-shared-boundary': 'shared-boundary', 'entropy-geometric-frontier': 'entropy', 'fork-beal-saturation': 'fork-beal', 'frontier-symmetry-permanent': 'frontier-symmetry',
             'obelisk-framework-walkthrough': 'framework', 'obelisk-algorithm-walkthrough': 'algorithm ledger', 'obl-language-walkthrough': 'obl-language', 'turok-files': 'turok', 'finster-ten-words': 'finster ten words',
             'charming-lamport-jwhw0a': 'Beal pick-up', 'ellis-least-gap': 'Ellis', 'lincoln-primitive-closure': 'Lincoln', 'joint-acquisition-frontier': 'joint frontier', 'consolidated': 'Codex base',
             'obelisk-visual-atlas': 'this atlas', 'modest-ramanujan-xt1cwm': 'deep pass', 'great-clarke-ndze9b': 'great-clarke', 'vibrant-mccarthy-nh87j8': 'vibrant-mccarthy'}
    b = re.sub(r'-20\d{6}', '', b)
    for k, v in fixed.items():
        if b.startswith(k):
            return v
    parts = b.split('-')
    while len(parts) > 1 and re.fullmatch(r'[0-9a-f]{4,10}', parts[-1]):
        parts.pop()
    return '-'.join(parts)


# ------------------------------------------------------------------------------------------------ records
def split_source(src, byref, bysha):
    """{kind, ref, commit, branch, path, line, url} for a record's source field. The field itself is kept word for word."""
    out = dict(kind='file', ref='', commit='', branch='', path='', line='', url='')
    if src.startswith('drive:'):
        m = re.match(r'drive:(.*?)(?::([\d-]+))?$', src)
        out.update(kind='drive', path=m.group(1), line=m.group(2) or '')
        return out
    m = re.match(r'(HEAD|[0-9a-f]{7,40}|origin/[\w./-]+):(.+\.pdf):(p\.\d+ .*)$', src)
    if m:
        out.update(kind='pdf', ref=m.group(1), path=m.group(2), line=m.group(3))
    else:
        m = re.match(r'(HEAD|[0-9a-f]{7,40}|origin/[\w./-]+):(.+?)(?::([\d-]+))?$', src)
        if not m:
            return dict(out, kind='other', path=src)
        out.update(ref=m.group(1), path=m.group(2), line=m.group(3) or '')
    ref = out['ref']
    if ref.startswith('origin/'):
        out['branch'] = ref[7:]
        out['commit'] = byref.get(ref[7:], '')
    elif ref == 'HEAD':
        out['branch'] = 'collected files'
        out['commit'] = 'HEAD'
    else:
        out['commit'] = ref
        out['branch'] = bysha.get(ref, '')
    if out['commit'] and out['kind'] == 'file':
        c = 'claude/modest-ramanujan-xt1cwm' if out['commit'] == 'HEAD' else out['commit']
        ln = out['line'].split('-')
        out['url'] = '%s/blob/%s/%s?plain=1%s' % (GH, c, out['path'].replace(' ', '%20'), ('#L' + '-L'.join(ln)) if out['line'] else '')
    return out


def lane_by_path(path):
    """the lane of a file quoted from a commit that is not a pinned head (the handoff, the two proofs, an earlier release), read off its study folder"""
    m = re.match(r'new/([^/]+)/', path)
    f = {'joint-acquisition-frontier': 'joint frontier', 'paper-frontier': 'frontier-symmetry', 'integration': 'integrative', 'framework-20261223': 'framework', 'algorithm-20261223': 'algorithm ledger', 'obl-20261223': 'obl-language', 'beal-pickup-20261223': 'Beal pick-up'}
    k = m.group(1) if m else path.split('/')[0]
    return f.get(k, k if m else 'other')


def build_records(rnds):
    byref, bysha = {}, {}
    for r, b, c, _ in pins():
        if r == 'backfill':
            byref[b] = c
        bysha.setdefault(c, b)
    rd = {x: r['id'] for r in rnds for x in r['readers']}
    recs, files = [], []
    for name, path in readers():
        n = 0
        for i, l in enumerate(read(path).splitlines(), 1):
            if not l.strip():
                continue
            r = json.loads(l)
            n += 1
            s = split_source(r['source'], byref, bysha)
            recs.append(dict(id=r['id'], reader=name, round=rd.get(name, 'main') if name != 'M' else 'main', study=r.get('study', ''), kind=r['kind'],
                             obligations=r.get('obligations'), role=r.get('role'), claim=r['claim'], source=r['source'], src=s, lane=lane_of(s['branch']) if s['branch'] else ('Drive notes' if s['kind'] == 'drive' else lane_by_path(s['path'])),
                             status=r['status'], rests_on=r.get('rests_on', ''), link=r.get('deep_pass_link', ''), assessment=r.get('assessment', ''), at='%s:%d' % (rel(path), i)))
        files.append(dict(reader=name, file=rel(path), records=n, sha256=sha256(path)))
    return recs, files


# ------------------------------------------------------------------------------------------------ the claim graph
REC = re.compile(r'\b(?:R\d+|M|N\d+|M\d+[ab]?)-\d+\b')
REL = re.compile(r'\b(R\d+|P\d+|C\d+)\b(?!-\d)')


def cites(*texts):
    out = []
    for t in texts:
        for m in REC.findall(t or ''):
            if m not in out:
                out.append(m)
    return out


def node_round(n, rnds, first):
    """The round whose readers brought the claim in. Claims of the first edition of the graph belong to the audit of the Dec 31 handoff,
    which read the night round (AUDIT.md section 0). For a later claim it is the round of the first record that its own 'sources' field cites,
    and the word in that field must be the word in the round's title. Computed here."""
    hit = []
    for word, ids in re.findall(r'\b([A-Za-z]+\d*) \(([^)]*)\)', n['sources']):
        of = [r for i in re.findall(r'\bR\d+(?=-\d)', ids) for r in rnds if i in r['readers'] and r['title'].lower().replace(' ', '').startswith(word.lower())]
        hit += [of[0]['id']] if of and of[0]['id'] not in hit else []
    own = first or (not hit and re.match(r'(?:[RPC]\d+\b|handoff|this audit)', n['sources']))       # a claim of a release that the audit read
    if not own and not hit:
        raise SystemExit('no round found for the new claim %s: %s' % (n['id'], n['sources']))
    return ('night', hit) if own else (hit[0], hit[1:])


AUDIT_OF = re.compile(r'audits? (N\d+)')


STORE = os.path.join(ATLAS, 'data', 'editions.json')
SEEN = ('deep-pass-20261222/joint-audit-20270101', 'deep-pass-20261222/backfill-20261231', 'deep-pass-20261222/BACKFILL-20261231.md', 'deep-pass-20261222/STATE.md', 'deep-pass-20261222/candidates-20270101')


def editions():
    """Every committed edition of dag.json, oldest first: version, commit, what the commit says it did. Read from git. data/editions.json keeps a
    copy, and the build uses that copy when the git history is not there: in a shallow clone, or in a folder without git"""
    have = jload(STORE) if os.path.exists(STORE) else dict(head=None, editions=[])
    got = git_editions()
    if not got or len(got) < len(have['editions']):
        print('no full git history here: %d editions of dag.json read from data/editions.json' % len(have['editions']))
        return have['editions']
    c, _, subj = git('log', '-1', '--format=%H%x09%s', '--', *SEEN).partition('\t')
    # the newest numbered version: in the titles of the commits (a commit after it may carry no number), and in the list of versions of the write-up
    numbers = re.findall(r'(?i)deep pass v(\d+)', git('log', '-60', '--format=%s', '--', *SEEN))[:1] + re.findall(r'(?m)^\*\*Version (\d+)\.\*\*', read(os.path.join(DEEP, 'WRITE-UP.md')))[:1]
    if len(set(numbers)) != 1:
        print('the titles of the commits and the write-up name different versions: %s. The larger one counts.' % numbers)
    now = dict(head=dict(commit=c, subject=subj, version=max(map(int, numbers))), editions=got)
    if now != have:
        with open(STORE, 'w', encoding='utf8') as f:
            f.write('{"head":%s,\n"editions":[\n%s\n]}\n' % (json.dumps(now['head'], ensure_ascii=False), ',\n'.join(json.dumps(e, ensure_ascii=False, separators=(',', ':')) for e in got)))
    return got


def git_editions():
    out = []
    path = rel(os.path.join(AUDIT, 'dag.json'))
    for l in git('log', '--reverse', '--format=%H%x09%s', '--', path).splitlines():
        c, subj = l.split('\t', 1)
        v = re.search(r'\bv(\d+)', subj)
        out.append(dict(version=int(v.group(1)) if v else None, commit=c, subject=re.sub(r'^\[skip ci\] ', '', subj), audits=AUDIT_OF.findall(subj), dag=json.loads(git('show', '%s:%s' % (c, path)))))
    return out


def history():
    """What later editions changed, claim by claim and relation by relation, old text beside new. Read from git; nothing is inferred
    except 'why': the audit findings, among those the commit says it applied, whose text names the claim."""
    E = editions()
    finds = {}
    adir = os.path.join(DEEP, 'audit-20261228')
    for f in os.listdir(adir):
        if re.fullmatch(r'N\d+\.jsonl', f):
            finds[f[:-6]] = [dict(r, section=r.get('section') or r.get('location') or '', at='%s:%d' % (rel(os.path.join(adir, f)), i)) for i, r in enumerate(map(json.loads, filter(str.strip, read(os.path.join(adir, f)).splitlines())), 1)]
    nodes, edges, log = defaultdict(list), defaultdict(list), []
    kind = lambda d: {(e['source'], e['target']): e.get('kind', 'rests') for e in d['edges']}
    for old, new in zip([None] + E, E):
        nn, tag = {n['id']: n for n in new['dag']['nodes']}, dict(version=new['version'], commit=new['commit'])
        on = {n['id']: n for n in old['dag']['nodes']} if old else {}
        ok_, nk = kind(old['dag']) if old else {}, kind(new['dag'])
        # an id that is also an English word ('silent', 'prices', 'Q') counts only where the finding uses it as an id
        pat = lambda i: r'(?<![\w-])%s(?![\w-])' % re.escape(i) if re.search(r'[-\d]', i) else r'(?:\bnodes? |[\'"`]|-> ?|→ ?)%s(?![\w-])|(?<![\w-])%s(?:[\'"`]| ?->| ?→| node)' % (re.escape(i), re.escape(i))
        why = lambda i: [dict(id=f['id']) for a in new['audits'] for f in finds.get(a, []) if re.search(pat(i), ' '.join(str(f.get(k, '')) for k in ('section', 'claim', 'problem', 'fix', 'evidence')))]
        ent = dict(tag, subject=new['subject'], audits=new['audits'], nodes=len(nn), edges=len(nk), added=[i for i in nn if i not in on] if old else [], removed=[i for i in on if i not in nn], reworded=[], roles=[], moved=[], edges_added=[], edges_removed=[], edges_changed=[])
        for i, n in nn.items():
            if i in on and n != on[i]:
                for k in n:
                    if n[k] != on[i].get(k):
                        nodes[i].append(dict(tag, field=k, old=on[i].get(k), new=n[k], why=[w['id'] for w in why(i)]))
                        ent['roles' if k == 'status' else 'moved' if k == 'obligation' else 'reworded'].append(i) if k in ('status', 'obligation', 'label') else None
        if old:
            for k in nk:
                if k not in ok_:
                    ent['edges_added'].append([*k, nk[k]])
                elif ok_[k] != nk[k]:
                    edges['%s>%s' % k].append(dict(tag, field='kind', old=ok_[k], new=nk[k]))
                    ent['edges_changed'].append([*k, ok_[k], nk[k]])
            for k in ok_:
                if k not in nk:
                    edges['%s>%s' % k].append(dict(tag, field='removed', old=ok_[k], new=None))
                    ent['edges_removed'].append([*k, ok_[k]])
        log.append(ent)
    used = {w for l in nodes.values() for c in l for w in c['why']}
    return dict(editions=log, nodes=nodes, edges=edges, findings={f['id']: dict(id=f['id'], severity=f['severity'], problem=f['problem'], fix=f['fix'], section=f['section'], at=f['at']) for l in finds.values() for f in l if f['id'] in used}), E


def build_claims(recs, rnds):
    dag = jload(os.path.join(AUDIT, 'dag.json'))
    raw, builder = read(os.path.join(AUDIT, 'dag.json')), read(os.path.join(AUDIT, 'build_dag.py'))
    notes = jload(os.path.join(HERE, 'claims_notes.json'))['nodes']
    rel_ids = {r['id'] for r in dag['releases']}
    ins, outs = defaultdict(list), defaultdict(list)
    for e in dag['edges']:
        if e['kind'] == 'rests':
            ins[e['target']].append(e['source'])
            outs[e['source']].append(e['target'])
    byid = {n['id']: n for n in dag['nodes']}

    def up(i, seen=None):
        seen = set() if seen is None else seen
        for s in ins[i]:
            if s not in seen:
                seen.add(s)
                up(s, seen)
        return seen

    lvl = {}

    def level(i):
        if i not in lvl:
            base = 0 if byid[i]['status'] == 'supplied' else 1
            lvl[i] = max([base] + [level(s) + 1 for s in ins[i]])
        return lvl[i]

    nodes = []
    solid = jload(os.path.join(HERE, 'algebra_notes.json'))['exhibits']        # which solid object shows a claim, stands on it, or is limited by it
    hist, eds = history()
    first = {n['id'] for n in eds[0]['dag']['nodes']}
    replies = [k for k in dag if k.endswith('replies')]
    for n in dag['nodes']:
        x = notes.get(n['id'], {})
        rnd, later = node_round(n, rnds, n['id'] in first)
        bare = n['status'] != 'supplied' and not ins[n['id']]                # the graph draws nothing that it rests on
        if bare != ('terms' in x) or x.get('terms', '') not in n['label']:
            raise SystemExit('claims_notes.json: %s needs the words of its label that name what it assumes, for dag.json draws %s support' % (n['id'], 'no' if bare else 'a'))
        rk = x.get('recheck') or ('none' if not n['checked_here'] else 'unreviewed')
        nodes.append(dict(n, short=x.get('short') or '', tex=x.get('tex', ''), recheck=rk, recheck_why=x.get('why', ''), terms=x.get('terms') if bare else None, round=rnd, also=later, level=level(n['id']), changes=len({c['version'] for c in hist['nodes'].get(n['id'], [])}),
                          premises=sorted(s for s in up(n['id']) if byid[s]['status'] == 'supplied'), cites=cites(n['sources'], n['evidence'], n['checked_here']),
                          releases=[r for r in OrderedDict.fromkeys(REL.findall(n['sources'])) if r in rel_ids],
                          solid=[[i, x['name'], how] for i, x in solid.items() for how, l in (('shows', x['claims']), ('limited', x['limits']), ('stands', [q for q, _ in x['conditions'] if q])) if n['id'] in l],
                          at='%s:%d' % (rel(os.path.join(AUDIT, 'dag.json')), lineno(raw, '"id": "%s"' % n['id'], raw.index('"nodes"'))),
                          built_at='%s:%d' % (rel(os.path.join(AUDIT, 'build_dag.py')), lineno(builder, "('%s', '" % n['id']) or 0)))
    edges = []
    pos = raw.index('"edges"')
    for e in dag['edges']:
        k = raw.index('"source": "%s"' % e['source'], pos)
        edges.append(dict(e, at='%s:%d' % (rel(os.path.join(AUDIT, 'dag.json')), raw.count('\n', 0, k) + 1)))
        pos = k + 1
    releases = [dict(r, cites=cites(r['quote'][1], r['premises'], r['evidence'], r['missing'], r['novelty'], r['change'])) for r in dag['releases']]
    # what each obligation's row says now, word for word, from AUDIT.md section 6
    aud = read(os.path.join(AUDIT, 'AUDIT.md'))
    status = []
    for i, l in enumerate(aud.splitlines(), 1):
        m = re.match(r'\| (O\d) ([^|]+) \| ([^|]+) \| ([^|]+) \| ([^|]+) \|$', l)
        if m:
            status.append(dict(id=m.group(1), name=m.group(2).strip(), before=m.group(3).strip(), added=m.group(4).strip(), now=m.group(5).strip(), at='%s:%d' % (rel(os.path.join(AUDIT, 'AUDIT.md')), i)))
    checks = []
    for i, l in enumerate(aud.splitlines(), 1):
        m = re.match(r'\| (`tools/|— )([^|]*) \| ([^|]+) \| (.+) \|$', l)
        if m:
            checks.append(dict(tool=(m.group(1) + m.group(2)).strip(), what=m.group(3).strip(), result=m.group(4).strip(), at='%s:%d' % (rel(os.path.join(AUDIT, 'AUDIT.md')), i)))
    # the novelty rows of AUDIT.md section 8: what is published elsewhere, per lane result. Each row is that audit's reading.
    novelty, inside = [], False
    for i, l in enumerate(aud.splitlines(), 1):
        inside = l.startswith('## 8.') or (inside and not l.startswith('## '))
        m = re.match(r'\| (.+?) \| (.+?) \| (.+) \|$', l) if inside else None
        if m and not m.group(1).startswith(('Lane result', '---')):
            novelty.append(dict(result=m.group(1), nearest=m.group(2), same=m.group(3), cites=cites(m.group(1)), at='%s:%d' % (rel(os.path.join(AUDIT, 'AUDIT.md')), i)))
    verdict, vline = next(((l.strip('* '), i) for i, l in enumerate(aud.splitlines(), 1) if l.startswith('**Verdict of this audit:')))
    # how each countermodel was checked: read off the verdict itself. 'full' only if a claim that carries the verdict was rechecked in full
    m = re.search(r'I rechecked those for (.+?)\. Those for (.+?) are written proofs', verdict)
    if not m or 'under the existing primitives, none of the four is forced' not in verdict:
        raise SystemExit('the verdict of AUDIT.md has new words: read it, and then change build_data.py')
    did = dict(re.findall(r'(O\d) \(([^)]*)\)', m[1]))
    full = {n['obligation'] for n in nodes if n['recheck'] == 'full' and any(e['source'] == n['id'] and e['target'] == 'Q' and e['kind'] == 'rests' for e in dag['edges'])}
    evidence = {o: dict(state='full' if o in full else 'part', words=did[o]) if o in did else dict(state='none', words='') for o in ('O1', 'O2', 'O3', 'O4')}
    if set(did) | set(re.findall(r'O\d', m[2])) != set(evidence):
        raise SystemExit('the verdict of AUDIT.md does not name all four obligations')
    open_line = next((l for l in aud.splitlines() if l.startswith('**What stays open**')), '')
    want = set()
    for n in nodes:
        want |= set(n['cites'])
    for r in releases:
        want |= set(r['cites'])
    for k in replies:
        for r in dag[k]:
            want.add(r['record'])
    want |= set(cites(aud))
    for f in sorted(os.listdir(HERE)):                     # records that the other views cite, listed in their reviewed text files
        if f.endswith('_notes.json') and f != 'claims_notes.json':
            want |= set(re.findall(r'"((?:R\d+|M)-\d+)"', read(os.path.join(HERE, f))))
    if os.path.exists(os.path.join(ATLAS, 'RESULTS.md')):
        want |= set(re.findall(r'\b(?:R\d+|M)-\d+\b', read(os.path.join(ATLAS, 'RESULTS.md'))))
    rmap = {r['id']: r for r in recs}
    at = places(nodes)
    cited = {i: dict(rmap[i], seen=at.get(i, [])) for i in sorted(want) if i in rmap}
    finds = {}
    adir = os.path.join(DEEP, 'audit-20261228')
    for f in sorted(os.listdir(adir)):
        if f.endswith('.jsonl'):
            for i, l in enumerate(read(os.path.join(adir, f)).splitlines(), 1):
                if l.strip():
                    r = json.loads(l)
                    if r['id'] in want and r['id'] not in cited:
                        finds[r['id']] = dict(id=r['id'], severity=r['severity'], section=r.get('section') or r.get('location') or '', claim=r['claim'], problem=r['problem'], fix=r['fix'], at='%s:%d' % (rel(os.path.join(adir, f)), i))
    missing = sorted(w for w in want if w not in cited and w not in finds)
    return dict(title=dag['title'], obligations=dag['obligations'], status=status, checks=checks, verdict=verdict, verdict_at='%s:%d' % (rel(os.path.join(AUDIT, 'AUDIT.md')), vline), verdict_short='Under the existing primitives none of the four obligations is forced', evidence=evidence, open=open_line, novelty=novelty, nodes=nodes, edges=edges, releases=releases, replies=[dict(r, group=k) for k in replies for r in dag[k]], history=hist, records=cited, findings=finds, unresolved=missing)


def places(nodes):
    """where the atlas shows a record: {record id: [[link, view, what stands there], ...]}, in the order of the views"""
    P = defaultdict(list)

    def put(ids, *where):
        for i in OrderedDict.fromkeys(ids):
            if list(where) not in P[i]:
                P[i].append(list(where))
    note = lambda f: jload(os.path.join(HERE, f + '_notes.json'))
    for n in nodes:
        put(n['cites'], 'claims.html#n=' + n['id'], 'Claims', n['short'] or n['label'])
    for o, n in note('twins').items():
        if re.fullmatch(r'O\d', o):
            put(n['cites'] + [i for a in n['adds'] for i in a['cites']], 'twins.html#' + o, 'Twins', 'the two worlds of ' + o)
    for k, n in note('shares').items():
        if isinstance(n, dict) and 'cites' in n:
            put(n['cites'] + (n.get('control') or {}).get('cites', []), 'shares.html#' + k, 'Shares', n['nav'].lower())
    J = note('join')
    for c in J['cases']:
        put(c['records'], 'join.html#t=' + c['id'], 'Join', c['name'])
    for c in J['likes'] + J['facts']:
        put(c['records'], 'join.html', 'Join', 'beside the trials')
    for k, n in note('algebra')['exhibits'].items():
        put(n['cites'], 'algebra.html#e=' + k, 'Algebra', n['name'])
    here = None
    for l in read(os.path.join(ATLAS, 'RESULTS.md')).splitlines():
        m = re.match(r'#+ \**(Definition|Theorem|Proposition|Lemma|Corollary|Example) (\d+)', l)
        here = m and (m[1].lower() + '-' + m[2], m[1] + ' ' + m[2]) or (None if l.startswith('#') else here)
        put(re.findall(r'\b(?:R\d+|M)-\d+\b', l), *(('results.html#' + here[0], 'Results', here[1]) if here else ('results.html', 'Results', 'the text')))
    for l in P.values():
        if any(w[0].startswith('results.html#') for w in l):                # the statement itself is the better place
            l[:] = [w for w in l if w[0] != 'results.html']
    return P


def primitives():
    """F1 and F2 in the words of the collection's foundations file, each with its place"""
    base, out = '1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/', []
    for f, pat in (('F1', r'(`U` is the collection of available items\.)'), ('F2', r'\|[^|]+\|[^|]+\| (.+?)\s*\|$')):
        for i, l in enumerate(read(os.path.join(REPO, base, f, 'text.md')).splitlines(), 1):
            m = re.match(pat, l)
            if m and m[1].strip(' -') and m[1].strip() != 'Meaning':
                out.append(dict(id=f, text=m[1].strip(), at='%s%s/text.md:%d' % (base, f, i)))
    if [p['id'] for p in out] != ['F1', 'F2', 'F2', 'F2']:
        raise SystemExit('F1 and F2 have new words: read them, and then change build_data.py')
    return out


def main():
    rnds = rounds()
    recs, files = build_records(rnds)
    claims = build_claims(recs, rnds)
    sha, subj = (jload(STORE)['head'][k] for k in ('commit', 'subject'))          # written by editions() from git when the history is there
    ver = jload(STORE)['head'].get('version')
    spec = os.path.join(REPO, '1-obl-language', '20261222-repo-obelisk-obl-foundations', 'sources', 'spec', '_layers', '01-foundation.preamble.md')
    is_ = re.search(r'^> Obelisk is ([^.]+)\.', read(spec), re.M)          # what Obelisk is, in the words of its register
    eye = jload(os.path.join(ATLAS, 'stills', 'renders.json')).get('verdict-at', {})        # where the camera of the picture of the verdict saw each claim
    # one status for the result that four pages show, so that they cannot say different things
    equal = next(r for r in jload(os.path.join(HERE, 'ledger_notes.json'))['results'] if r['id'] == 'equal')
    meta = dict(equal=dict(say=equal['range'][1], needs=equal['needs']), eye=eye, obelisk=dict(text=is_[1], at='%s:%d' % (rel(spec), read(spec).count('\n', 0, is_.start()) + 1)), primitives=primitives(), tour=[{k: s[k] for k in ('page', 'at', 'title', 'text')} for s in jload(os.path.join(HERE, 'tour.json'))['steps']], sheets=[[v['id'], p['name'], 'paper' not in p] for v in jload(os.path.join(HERE, 'views.json')) for p in v.get('plates', [])], deep_pass_commit=sha, deep_pass_version=ver, deep_pass_subject=re.sub(r'^\[skip ci\] ', '', subj), rounds=rnds, readers=files, record_count=len(recs),
                sources=[dict(file=rel(p), sha256=sha256(p)) for p in (os.path.join(AUDIT, 'dag.json'), os.path.join(AUDIT, 'AUDIT.md'), os.path.join(AUDIT, 'releases.tsv'), os.path.join(BACK, 'PINNED-COMMITS.tsv'), *(os.path.join(DEEP, 'candidates-20270101', f) for f in ('REGISTER-UPDATE.md', 'CROSS-FAMILY.md', 'c24cell/DOSSIER.md', 'fermion/DOSSIER.md', 'bellrig/DOSSIER.md')), os.path.join(DEEP, 'BACKFILL-20261231.md'), os.path.join(DEEP, 'STATE.md'), os.path.join(DEEP, 'PREMISE-LEDGER.md'))])
    write_js('meta.js', 'meta', meta, 'What this atlas was built from.')
    write_js('claims.js', 'claims', claims, 'The claim graph of joint-audit-20270101/dag.json.')
    write_js('records.js', 'records', recs, 'Every reader record, word for word.')
    print('rounds %s' % ', '.join('%s(%s, %d pins)' % (r['id'], ' '.join(r['readers'][:1] + r['readers'][-1:]), r['pins']) for r in rnds))
    print('records %d from %d reader files; claim graph %d nodes, %d edges, %d releases, %d replies; cited records %d, audit findings %d, unresolved %s' %
          (len(recs), len(files), len(claims['nodes']), len(claims['edges']), len(claims['releases']), len(claims['replies']), len(claims['records']), len(claims['findings']), claims['unresolved'] or 'none'))
    for e in claims['history']['editions']:
        print('  edition v%s: %d claims, %d relations; +%d claims, %d reworded, %d roles, %d moved; relations +%d, -%d, %d redrawn' % (e['version'], e['nodes'], e['edges'], len(e['added']), len(e['reworded']), len(e['roles']), len(e['moved']), len(e['edges_added']), len(e['edges_removed']), len(e['edges_changed'])))


if __name__ == '__main__':
    main()
