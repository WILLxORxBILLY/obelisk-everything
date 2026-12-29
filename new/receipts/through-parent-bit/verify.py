"""Verify the through-Parent-Bit release, including the two separate companions."""
from pathlib import Path
import hashlib, zipfile, csv, posixpath, collections, re

folder=Path(__file__).resolve().parent
repo=folder.parents[2]
def check(ok,name):
    if not ok: raise ValueError(str(name))
def digest(b):return hashlib.sha256(b).hexdigest()
def hashes(p):
    items={}
    for s in p.read_text().splitlines():
        h,k=s.split('  ',1)
        check(k not in items and digest((repo/k).read_bytes())==h,k)
        items[k]=h
    return items

published=hashes(folder/'SHA256SUMS')
studies=hashes(folder/'studies.sha256')
bundles=hashes(folder/'packages.sha256')
check(len(bundles)==26 and len(studies)==1222,'totals')
groups=collections.defaultdict(set)
for path in studies: groups[path.split('/')[1]].add(path)
check(len(groups)==21,'study total')
for name,files in groups.items():
    base=repo/'new'/name
    manifest=base/'MANIFEST.sha256'
    want={str(manifest.relative_to(repo))}
    for row in manifest.read_text().splitlines():
        h,k=row.split('  ',1)
        key=(base/k).relative_to(repo).as_posix()
        check(studies[key]==h,key)
        want.add(key)
    check(files==want,name)
    print(name,len(files),'files')
in_original=set()
in_any=set()
for f in bundles:
    with zipfile.ZipFile(repo/f) as z:
        check(z.testzip() is None and len(set(z.namelist()))==len(z.namelist()),f)
        if f.endswith('Obelisk-Parent-Bit.zip'):
            check(len(z.namelist())==1289 and (repo/f).stat().st_size==2231445,f)
            check(bundles[f]=='754fa03a88d0a5d9a16d57111ebfd7bb43b4317d84c0a645864263b60a84dffb',f)
        for k in z.namelist():
            if k.endswith('MANIFEST.sha256'):
                for row in z.read(k).decode().splitlines():
                    h,p=row.split('  ',1)
                    entry=posixpath.normpath(posixpath.join(posixpath.dirname(k),p))
                    check(digest(z.read(entry))==h,(f,entry))
            key='new/'+k
            if key in studies and digest(z.read(k))==studies[key]:
                in_any.add(key)
                if f.endswith('Obelisk-Parent-Bit.zip'): in_original.add(key)
check(in_any==set(studies),'package coverage')
check(set(studies)-in_original==groups['active-self']|groups['shared-boundary-walkthrough'],'companion paths')
for stem,count in [('working-files',8918),('lean-objects',1083)]:
    with (folder/(stem+'.tsv')).open() as stream,zipfile.ZipFile(folder/(stem+'.zip')) as z:
        rows=list(csv.DictReader(stream,delimiter='\t'))
        check(len({r['original_path'] for r in rows})==len(rows)==count,stem)
        check({r['archive_entry'] for r in rows}==set(z.namelist()),stem)
        found={i.filename:(digest(z.read(i)),str(i.file_size)) for i in z.infolist()}
        for r in rows:check(found[r['archive_entry']]==(r['sha256'],r['bytes']),r['original_path'])
        print(stem,len(rows),'paths',len(found),'entries')
for page in [repo/'OBELISK-RESEARCH.md',folder/'README.md',repo/'new/README.md']:
    for href in re.findall(r'\]\(([^)]+)\)',page.read_text()):
        if not href.startswith(('http:', 'https:', '#')):check((page.parent/href.split('#')[0]).exists(),href)
print('PASS',len(published),'hashes, 21 studies, 26 original packages, 1,165 cumulative study files plus 57 companion files')
