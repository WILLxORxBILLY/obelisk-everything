"""Check the exact failure phase of archival negative and incomplete examples."""
from pathlib import Path
import collections, gzip, json, subprocess as sp, sys, tempfile
from intake import git, PINS, dump
from replay import require, CORE, WORK
from banks import BIN

rejections={
    'transform-as-word':('expects SignedWord operands','0d6964283'),
    'read-as-graph-port':('expects Port at arg 1','b183539eb cd74ea1c3'),
    'unknown-operator':("unknown operator 'issue'",'c947e3df4'),
    'profile-as-port':('cannot implicitly cast Profile to Port',
        '2d0f9049c 33a8ab7a9 3bdd34a3e 41219c163 668aeb4cb 9a901309d b650f90e4 be7293c6c bfd578694 d99a33a67 f339b2926 ca6de9a45'),
    'partial-transform':('requires total enabled','02693cbd7 a4e364ec1'),
    'read-as-actor':('expects Port/Profile operands','1a877eac5 1f0224099'),
    'raw-transition':('raw integer transition arrays','24abef063'),
    'profile-as-word':('expects string or Word','3ac1aad5c fed5ed6b0'),
    'case-identity':('case domain must enumerate active','47597740a'),
    'word-as-read':('cannot interpret Word','49c61d014 fd94ce1c2'),
    'profile-as-enact-argument':('enact(word, ...) expects','4eb32195e a0536cef4'),
    'recursive-binding':('unbound identifier','50647c154 a1ddba850'),
    'graph-as-profile':('expects Port/Profile or slot tuple','9afad4eca c453306f9'),
    'collapsed-line':('NoIdleState','eae8f2cfb e2aaa80ad'),
    'template':('unexpected character','7adb43b85'),
}
adapted={'dialects':'7f65e8721 db68fcb58 d401b66b9 ab9a54f09 f24f1e4a7 92bd8c2ef 06529c7f2 60bedd553 f102d8c9e 9ebb6cb4b a4e60f7c4 cf02e4a1e',
         'sparse':'da47be344 c48856a91','controller':'b0b85fd11'}

def check(root):
    records=collections.defaultdict(list)
    for row in gzip.open(root/'retry.tsv.gz','rt'):
        oid,block,status,data=row.split('\t')
        records[oid].append((block,status,len(json.loads(data))))
    core={git('hash-object',str(p)).decode().strip() for p in CORE.glob('*.obl')}
    refs={oid[:9]:oid for oid in records}
    require(len(refs)==len(records),'ambiguous retry prefix')
    results={}
    for oid,items in records.items():
        if oid in core:
            results[oid]='compat'
        elif all(k=='agree' for _,k,n in items):
            results[oid]='whole' if items[0][0]=='0' else 'blocks'
    for name,prefixes in adapted.items():
        for prefix in prefixes.split():
            results[refs[prefix]]=name
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        path=Path(tmp)/'input.obl'
        for label,(needle,keys) in rejections.items():
            for key in keys.split():
                oid=refs[key]
                path.write_bytes(git('cat-file','blob',oid))
                r=sp.run([BIN,'run',path],capture_output=True,timeout=30)
                require(r.returncode>0 and needle.encode() in r.stderr,oid)
                results[oid]=label
    require(set(results)==set(records),'classify new failures before adoption')
    counts=collections.Counter(results.values())
    dump(root/'boundaries.json',dict(files=results,counts=counts,
        scope='Observed errors or replay routes for first-pass exceptions. No intent inferred.'))
    print(counts)

if __name__=='__main__':
    check(Path(sys.argv[1]) if len(sys.argv)>1 else PINS)
