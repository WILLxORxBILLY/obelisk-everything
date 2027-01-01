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

ROUND_TITLES = {'backfill': 'First fold-in', 'evening': 'Evening round', 'night': 'Night round', 'dawn': 'Dawn round', 'morning': 'Morning round'}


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
        m = re.match(r'## (\d+)\. The (\w+) (?:wave|round)([^\n]*)', s)
        if not m:
            continue
        name = m.group(2).lower()
        head[name] = (int(m.group(1)), 'The %s %s' % (m.group(2), m.group(0).split(' ')[4] if len(m.group(0).split(' ')) > 4 else 'round'), m.group(3).strip(' ()'))
        rm = re.search(r'\bR(\d+) to R(\d+)\b', s)
        if rm:
            who[name] = list(range(int(rm.group(1)), int(rm.group(2)) + 1))
    first = min((v[0] for v in who.values()), default=10)
    who['backfill'] = list(range(1, first))
    out = []
    for r in order:
        n = sum(1 for p in pins() if p[0] == r)
        ln = lineno(txt, '## %d. ' % head[r][0]) if r in head else lineno(txt, '## 1. What arrived')
        out.append(dict(id=r, title=ROUND_TITLES.get(r, r.capitalize() + ' round'), when=head[r][2] if r in head else 'Dec 31, files of 13:54 to 15:01 UTC and branches of Dec 28 to 31',
                        readers=['R%d' % k for k in who.get(r, [])], pins=n, source='%s:%d' % (rel(os.path.join(DEEP, 'BACKFILL-20261231.md')), ln or 1)))
    return out


def lane_of(branch):
    """A short lane name for a branch: the branch name without its prefix, date and hash parts."""
    b = re.sub(r'^(origin/)?(research|codex|claude)/', '', branch)
    fixed = {'obelisk-shared-boundary': 'shared-boundary', 'entropy-geometric-frontier': 'entropy', 'fork-beal-saturation': 'fork-beal', 'frontier-symmetry-permanent': 'frontier-symmetry',
             'obelisk-framework-walkthrough': 'framework', 'obelisk-algorithm-walkthrough': 'algorithm ledger', 'obl-language-walkthrough': 'obl-language', 'turok-files': 'turok', 'finster-ten-words': 'finster ten words',
             'charming-lamport-jwhw0a': 'Beal pick-up', 'ellis-least-gap': 'Ellis', 'lincoln-primitive-closure': 'Lincoln', 'joint-acquisition-frontier': 'joint frontier', 'consolidated': 'Codex base',
             'modest-ramanujan-xt1cwm': 'deep pass', 'great-clarke-ndze9b': 'great-clarke', 'vibrant-mccarthy-nh87j8': 'vibrant-mccarthy'}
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


def node_round(n):
    """The round whose readers brought the claim in, read off the node's own 'sources' field (computed here)."""
    w = re.match(r'(\w+) \(', n['sources'])
    if w and w.group(1).lower() in ROUND_TITLES and w.group(1).lower() != 'handoff':
        return w.group(1).lower()
    if w and re.match(r'^[A-Z]-', n['id']) and not n['id'].startswith('S-') and not re.match(r'^(R|P|C)\d', w.group(1)) and w.group(1).lower() not in ('handoff', 'this', 'framework'):
        return w.group(1).lower()
    return 'night'


def build_claims(recs):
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
    for n in dag['nodes']:
        x = notes.get(n['id'], {})
        rk = x.get('recheck') or ('none' if not n['checked_here'] else 'unreviewed')
        nodes.append(dict(n, short=x.get('short') or '', tex=x.get('tex', ''), recheck=rk, recheck_why=x.get('why', ''), round=node_round(n), level=level(n['id']),
                          premises=sorted(s for s in up(n['id']) if byid[s]['status'] == 'supplied'), cites=cites(n['sources'], n['evidence'], n['checked_here']),
                          releases=[r for r in OrderedDict.fromkeys(REL.findall(n['sources'])) if r in rel_ids],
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
    verdict = next((l.strip('* ') for l in aud.splitlines() if l.startswith('**Verdict of this audit:')), '')
    open_line = next((l for l in aud.splitlines() if l.startswith('**What stays open**')), '')
    want = set()
    for n in nodes:
        want |= set(n['cites'])
    for r in releases:
        want |= set(r['cites'])
    for r in dag['replies'] + dag['later_replies']:
        want.add(r['record'])
    want |= set(cites(aud))
    rmap = {r['id']: r for r in recs}
    cited = {i: rmap[i] for i in sorted(want) if i in rmap}
    finds = {}
    adir = os.path.join(DEEP, 'audit-20261228')
    for f in sorted(os.listdir(adir)):
        if f.endswith('.jsonl'):
            for i, l in enumerate(read(os.path.join(adir, f)).splitlines(), 1):
                if l.strip():
                    r = json.loads(l)
                    if r['id'] in want and r['id'] not in cited:
                        finds[r['id']] = dict(id=r['id'], severity=r['severity'], section=r['section'], claim=r['claim'], problem=r['problem'], fix=r['fix'], at='%s:%d' % (rel(os.path.join(adir, f)), i))
    missing = sorted(w for w in want if w not in cited and w not in finds)
    return dict(title=dag['title'], obligations=dag['obligations'], status=status, checks=checks, verdict=verdict, open=open_line, nodes=nodes, edges=edges, releases=releases, replies=dag['replies'],
                later_replies=dag['later_replies'], records=cited, findings=finds, unresolved=missing)


def main():
    rnds = rounds()
    recs, files = build_records(rnds)
    claims = build_claims(recs)
    deep = git('log', '-1', '--format=%H%x09%s', '--', 'deep-pass-20261222/joint-audit-20270101', 'deep-pass-20261222/backfill-20261231', 'deep-pass-20261222/BACKFILL-20261231.md', 'deep-pass-20261222/STATE.md')
    sha, _, subj = deep.partition('\t')
    ver = re.search(r'v(\d+)', subj)
    meta = dict(deep_pass_commit=sha, deep_pass_version=int(ver.group(1)) if ver else None, deep_pass_subject=re.sub(r'^\[skip ci\] ', '', subj), rounds=rnds, readers=files, record_count=len(recs),
                sources=[dict(file=rel(p), sha256=sha256(p)) for p in (os.path.join(AUDIT, 'dag.json'), os.path.join(AUDIT, 'AUDIT.md'), os.path.join(AUDIT, 'releases.tsv'), os.path.join(BACK, 'PINNED-COMMITS.tsv'), os.path.join(DEEP, 'BACKFILL-20261231.md'), os.path.join(DEEP, 'STATE.md'))])
    write_js('meta.js', 'meta', meta, 'What this atlas was built from.')
    write_js('claims.js', 'claims', claims, 'The claim graph of joint-audit-20270101/dag.json.')
    write_js('records.js', 'records', recs, 'Every reader record, word for word.')
    print('rounds %s' % ', '.join('%s(%s, %d pins)' % (r['id'], ' '.join(r['readers'][:1] + r['readers'][-1:]), r['pins']) for r in rnds))
    print('records %d from %d reader files; claim graph %d nodes, %d edges, %d releases, %d + %d replies; cited records %d, audit findings %d, unresolved %s' %
          (len(recs), len(files), len(claims['nodes']), len(claims['edges']), len(claims['releases']), len(claims['replies']), len(claims['later_replies']), len(claims['records']), len(claims['findings']), claims['unresolved'] or 'none'))


if __name__ == '__main__':
    main()
