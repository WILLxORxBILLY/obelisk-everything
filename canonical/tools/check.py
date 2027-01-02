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
for p in [ROOT/x for x in ('README.md','START-HERE.md','AGENTS.md')]+list((ROOT/'canonical').rglob('*.md')):
    for dest in re.findall(r'\]\(([^)]+)\)',p.read_text()):
        dest,_,frag=dest.partition('#')
        if dest.startswith(ORIGIN+'/'):
            kind,c,*rest=dest[len(ORIGIN)+1:].split('/')
            if kind not in ('blob','tree') or not re.fullmatch('[a-f0-9]{40}',c):
                raise SystemExit('Unpinned '+dest)
            git('rev-parse','--verify',c+':'+'/'.join(rest) if rest else c+'^{tree}')
        elif dest.startswith('https://'):
            raise SystemExit('Check external URL '+dest)
        else:
            target=(p.parent/dest).resolve() if dest else p
            if not target.is_relative_to(ROOT):
                raise SystemExit('Outside repository '+dest)
            if not target.exists():
                git('rev-parse','--verify','HEAD:'+str(target.relative_to(ROOT)))
            if frag:
                headings=[re.sub('[^a-z0-9 -]','',x.lower()).replace(' ','-')
                          for x in re.findall(r'^#+ (.*)$',target.read_text(),re.M)]
                if frag not in headings:
                    raise SystemExit('Missing anchor '+frag)
        count+=1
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
for start,end,expected in [(base,requested,40),(requested,through,5),(through,latest,8),(latest,seal,10),(seal,charge,10),(charge,acquisition,4),(acquisition,lift,4),(lift,central,2),(central,menu,3),(menu,cross,2),(cross,optimum,4),(optimum,counts,4),(counts,one_particle,2)]:
    paths=git('diff','--no-renames','--name-status',start,end).decode().splitlines()
    if len(paths)!=expected:
        raise SystemExit('Unexpected concordance delta')
    for change in paths:
        kind,path=change.split('\t')
        if kind!='A' or (path,git('rev-parse',end+':'+path).decode().strip()) not in entries:
            raise SystemExit('Missing or changed concordance source '+path)
print('PASS all 40 handoff files and 58 subsequent files through Core LXXVIII')

if (PINS/'advances.json').is_file():
    delta=json.loads((PINS/'advance-native.json').read_bytes())
    if sorted(delta)!=validate(PINS):
        raise SystemExit('Incomplete supplementary native bank set')
    expected=json.loads((PINS/'advance-native.json').read_bytes())
    compare(delta)
    if delta!=expected:
        raise SystemExit('Stale supplementary bank comparisons')
    print('PASS supplementary refs, ancestry and native controls')
