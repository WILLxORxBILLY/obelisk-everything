"""Validate the committed integration links, source pins and snapshot references."""
from pathlib import Path
import json, re, subprocess as sp
from catalog import build
from advance import validate, compare
from intake import git, ROOT, PINS, ORIGIN

if not (PINS/'audit.json').is_file():
    raise SystemExit('Missing evidence ledger')
build(PINS,True)
count=0
links=set()
heading_cache={}
for p in [ROOT/x for x in ('README.md','START-HERE.md','AGENTS.md')]+list((ROOT/'canonical').rglob('*.md')):
    for dest in re.findall(r'\]\(([^)]+)\)',p.read_text()):
        dest,_,frag=dest.partition('#')
        if dest.startswith(ORIGIN+'/'):
            kind,c,*rest=dest[len(ORIGIN)+1:].split('/')
            if kind not in ('blob','tree') or not re.fullmatch('[a-f0-9]{40}',c):
                raise SystemExit('Unpinned '+dest)
            links.add(c+':'+'/'.join(rest) if rest else c+'^{tree}')
        elif dest.startswith('https://'):
            raise SystemExit('Check external URL '+dest)
        else:
            target=(p.parent/dest).resolve() if dest else p
            if not target.is_relative_to(ROOT):
                raise SystemExit('Outside repository '+dest)
            if not target.exists():
                links.add('HEAD:'+str(target.relative_to(ROOT)))
            line = re.fullmatch(r'L([1-9][0-9]*)(?:-L([1-9][0-9]*))?',frag)
            if line and target.suffix != '.md':
                first = int(line[1])
                last = int(line[2] or line[1])
                if not first <= last <= len(target.read_bytes().splitlines()):
                    raise SystemExit('Invalid line range '+frag)
            elif frag:
                if target not in heading_cache:
                    heading_cache[target]={re.sub('[^a-z0-9 -]','',x.lower()).replace(' ','-')
                                           for x in re.findall(r'^#+ (.*)$',target.read_text(),re.M)}
                if frag not in heading_cache[target]:
                    raise SystemExit('Missing anchor '+frag)
        count+=1
names=sorted(links)
for i in range(0,len(names),64):
    group=names[i:i+64]
    result=git('rev-parse',*group).decode().splitlines()
    if len(result)!=len(group) or any(not re.fullmatch('[0-9a-f]{40}',oid) for oid in result):
        raise SystemExit('Missing Git target')
print('PASS',count,'documentation links checked against files or Git objects')

# Guard the handoff range against a missing report, companion or replaced file.
pins=json.loads((PINS/'sources.json').read_text())
entries={(v['path'],v['blob']) for group in ('imports','anchors') for v in pins[group].values()}
base='ea5460784431c84698c8910cd62d141d6bac1727'
requested='8b062e519bc9bc8ceb77fe68ce6c92ec8990fde3'
through='60f8ba02ddfdbcbd99c5afaf657bb5e4957b94ae'
latest='06d6c3e33b621a45798587bf7d6af28387cf79db'
# Named checkpoints can predate the pinned tips. Their history must survive.
snapshot=json.loads((PINS/'manifest.json').read_bytes())['refs']
for lane,checkpoint in {
    'research/joint-acquisition-frontier-20261231':requested,
    'claude/charming-lamport-jwhw0a':'01c313193d876272908564757dc614555c3e8a38',
    'research/master-unification-d92abba-7f31':'7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6',
    'research/obelisk-shared-boundary-5d1b7f0-7e7d98cd':'51b03ca12285d751ad78dd568c72d4803c3e138f',
    'research/full-reuse-01cb11a5-8821':'47ea83327ba87d5e44ed9e0067d023a60507869f',
    'research/track-t-face-flux-a25691':'d2233ba9fb86e2699b81d4d4b3b22f68aa03ff9e',
    'claude/obelisk-framework-walkthrough':'73184597f5e47c8dcc99cbe0c1857f899b4d9469',
}.items():
    git('merge-base','--is-ancestor',checkpoint,snapshot['heads/'+lane]['oid'])
print('PASS seven named checkpoints')

# The portfolio map lives on a separate research branch from the old programs.
import csv
portfolio = git('cat-file', 'blob', pins['anchors']['B53']['blob']).decode()
programs = list(csv.reader(portfolio.splitlines(), delimiter='\t'))[1:]
if len(programs) != 64 or len({r[1] for r in programs}) != 64:
    raise SystemExit('Historical program identifiers changed')
for r in programs:
    spec = '8de022d471f67a481a2bd96e3844c7040e960a61:' + r[6]
    if git('rev-parse', spec).decode().strip() != r[7]:
        raise SystemExit('Historical program version mismatch for ' + r[1])
print('PASS 64 historical portfolio pins')
seal='f0266c1abe7500c9db391a63c836310614b71842'
charge='74a795ef5631948b7e77000faf22eba462e7ea7c'
acquisition='e816c382c2d9bf4c5a95a946be466623815ce54b'
lift='3bd96b9e9c12f6877556c63126203d35ce70125e'
central='b1a637041e7c76a05f7e90ede22d75d15d9d5319'
menu='ae67195a26f6d132ceea904b4bb65df4e3d2a3cb'
cross='9ecb622d39c07fa87676744b59cd835257408298'
optimum='29e0909a2efec69b53640dd07e90db7480325a05'
counts='2c85a779b9b5563e4e10d0267f31cf0d2fb16457'
one_particle='5e137a673a1daf4447978ea94df64959ffa096ee'
adaptive='aebb3e2b15c51c63ddb5936bf1ff4820a05c634e'
product='b903e5a002339b415a16a744e0f2afe70b6b6c5d'
companion='56e8e9813de6c41ce9f584c55c7ea61e7e9faf3e'
p='new/joint-acquisition-frontier/core-concordance-v1/core83-positive-product-force-complexity.js'
if (p,git('rev-parse',companion+':'+p).decode().strip()) not in entries:
    raise SystemExit('Missing Core LXXXIII companion')
for start,end,expected in [(base,requested,40),(requested,through,5),(through,latest,8),(latest,seal,10),(seal,charge,10),(charge,acquisition,4),(acquisition,lift,4),(lift,central,2),(central,menu,3),(menu,cross,2),(cross,optimum,4),(optimum,counts,4),(counts,one_particle,2),(one_particle,adaptive,4),(adaptive,product,5)]:
    paths=git('diff','--no-renames','--name-status',start,end).decode().splitlines()
    if len(paths)!=expected:
        raise SystemExit('Unexpected concordance delta')
    for change in paths:
        kind,path=change.split('\t')
        if kind!='A' or (path,git('rev-parse',end+':'+path).decode().strip()) not in entries:
            raise SystemExit('Missing or changed concordance source '+path)
# The parent also carried two administrative notes outside the research set.
post = pins['anchors']['U22']['commit']
after = set(git('diff','--no-renames','--name-only',product,post).decode().splitlines())
notes = {'new/joint-acquisition-frontier/CLAUDE-'+suffix+'-20270102.md'
         for suffix in ('CHECKPOINT-RECEIPTS', 'TAKEOVER')}
if len(after) != 8 or not notes <= after:
    raise SystemExit('Unexpected parent intake')
for path in after - notes:
    if (path,git('rev-parse',post+':'+path).decode().strip()) not in entries:
        raise SystemExit('Unpinned later source '+path)
manuscripts = pins['anchors']['W13']
pdfs = [pins['anchors'][f'W{i:02}'] for i in range(1,13)]
listed = dict(re.findall(rb'^- (\S+\.pdf): ([a-f0-9]{40})',
                         git('cat-file','blob',manuscripts['blob']),re.M))
if len(listed) != 12 or listed != {Path(v['path']).name.encode():v['blob'].encode() for v in pdfs}:
    raise SystemExit('V7 paper receipts differ')
for key,name in [('C84','core84-interface-width.js'),('C85','core85-signed-arithmetic-tensor.js'),('C86','core86-robust-signed-tensor.js'),('C87','core87-native-cut.js'),('C89','core89-reader-orbits.js')]:
    report=pins['anchors'][key]
    embedded=git('cat-file','blob',report['blob']).split(b'```js\n')
    if len(embedded)!=2 or embedded[1].split(b'```')[0]!=(ROOT/'canonical/concordance'/name).read_bytes()+(b'\n' if key=='C84' else b''):
        raise SystemExit(key+' embedded program differs')
report = pins['anchors']['C88']
recipe = (ROOT/'canonical/concordance/core88-ternary.py').read_bytes()
if git('cat-file','blob',report['blob']).split(b'```python\n')[1].split(b'```')[0] != recipe:
    raise SystemExit('C88 embedded program differs')
report = pins['anchors']['C90']
orbit = (ROOT/'canonical/concordance/core90-charged-orbits.py').read_bytes()
if git('cat-file','blob',report['blob']).split(b'```python\n')[1].split(b'```')[0] != orbit + b'\n':
    raise SystemExit('C90 embedded program differs')
print('PASS all 40 handoff files, 76 subsequent Core research files through the XC supplement and V7 receipts')

companions = json.loads((PINS/'companions.json').read_bytes())
for item in companions.values():
    if git('rev-parse', item['commit']+':'+item['path']).decode().strip() != item['blob']:
        raise SystemExit('Unpinned companion '+item['path'])
    entries.add((item['path'],item['blob']))
start = pins['anchors']['U31']['commit']
end = json.loads((PINS/'advances.json').read_bytes())['changes']['heads/research/joint-acquisition-frontier-20261231']['tip']
folder = 'new/joint-acquisition-frontier/core-concordance-v1'
delta = git('diff','--no-renames','--name-status',start,end,'--',folder).decode().splitlines()
if len(delta) != 131:
    raise SystemExit('Unexpected continuation delta')
for change in delta:
    code, path = change.split('\t')
    if code != 'A' or (path, git('rev-parse', end+':'+path).decode().strip()) not in entries:
        raise SystemExit('Missing continuation '+path)
print('PASS 131 Core XCI through CXXXIII reports and companions')

if (PINS/'advances.json').is_file():
    delta=json.loads((PINS/'advance-native.json').read_bytes())
    newer=json.loads((PINS/'current/native.json').read_bytes())
    if set(delta)&set(newer) or sorted([*delta,*newer])!=validate(PINS):
        raise SystemExit('Incomplete supplementary native bank set')
    expected=json.loads((PINS/'advance-native.json').read_bytes())
    compare(delta)
    compare(newer)
    if newer!=json.loads((PINS/'current/native.json').read_bytes()):
        raise SystemExit('Stale later native controls')
    if delta!=expected:
        raise SystemExit('Stale supplementary bank comparisons')
    print('PASS supplementary refs, ancestry and native controls')

from continuations import check_controls, modules
check_controls(False)
modules()

from repair_status import receipts, verify
repairs, repair_pins = receipts()
verify(repair_pins)
print('PASS', len(repairs), 'Lean dispositions and', len(repair_pins), 'source and companion pins')
