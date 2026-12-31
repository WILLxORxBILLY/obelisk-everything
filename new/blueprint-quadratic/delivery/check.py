"""Check the exact published Report 18 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Quadratic-18"
STUDY = "new/blueprint-quadratic/"
PIN = "c6b597b59fd63a5eb3221b438336579556f77a97"
DIGEST = "60f4cb72cb5900342a5c3a188b197168cb69ddd81d175b06490060c0f9782aab"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 1441085
    assert sha256(file.read_bytes()).hexdigest() == DIGEST
    assert (HERE/"SHA256SUMS").read_text()==f"{DIGEST}  {file.name}\n"
    with ZipFile(file) as z:
        assert z.testzip() is None
        entries = {}
        for entry in z.infolist():
            p = PurePosixPath(entry.filename)
            assert p.parts[0]==NAME and ".." not in p.parts and str(p)==entry.filename
            key = p.relative_to(NAME).as_posix()
            assert key not in entries
            entries[key]=z.read(entry)
    assert len(entries)==273
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==135 and manifest(study)==entries["verification/changed.sha256"]
    for p,data in study.items():
        assert (HERE.parent/p[len(STUDY):]).read_bytes()==data, p
    # The 119 archived inputs are pinned independently in earlier research commits.
    pins = {}
    for tag in ("members","engine","programs","sources"):
        for line in entries["new/blueprint-dec21/archive/"+tag+".sha256"].decode().splitlines():
            digest, path = line.split()
            pins[("recovered/" if tag=="members" else "")+path] = digest
    for line in entries["new/shared-boundary/modules.txt"].decode().splitlines():
        _,path,digest=line.split()
        pins[path]=digest
    assert len(pins)==119
    assert all(sha256(entries[path]).hexdigest()==h for path,h in pins.items())
    from hashlib import sha1
    for line in entries[STUDY+'evidence/dependencies.tsv'].decode().splitlines()[1:]:
        name,h,blob,rev,path=line.split('\t')
        data=entries[path if name.startswith('../') else STUDY+name]
        assert sha256(data).hexdigest()==h
        assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==blob
    def get(k):
        return entries[STUDY+k]
    assert entries['Report-18.html']==(HERE/'Report-18.html').read_bytes()
    assert entries['Plates-18.pdf']==get('visual/plates.pdf')
    assert PIN.encode() in entries['verification/refs.txt']
    assert PIN.encode() in entries['Report-18.html']
    assert entries['verification/commits.txt'].decode().splitlines()[-1].split()[0]==PIN
    assert len(get('evidence/dependencies.tsv').splitlines())==15
    assert get('packet/quadratic-checks.json')==get('evidence/quadratic.json')
    assert len(get('lean/axioms.txt').splitlines())==38
    controls=[json.loads(x) for x in get('evidence/controls.jsonl').splitlines()]
    assert len(controls)==53
    for row in controls:
        raw=get('native/'+row['name']+'.obl')
        src,mark=raw.split(b'\nprove ')
        inverse=src+b'\nrefute '+mark
        assert sha256(raw).hexdigest()==row['audit']
        assert sha256(inverse).hexdigest()==row['inverted']
        assert sha256(src+b'\n').hexdigest()==row['source']
    # Independently reconstruct every actual source, including the installation and input rows.
    def expected(n,F,values):
        B={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}[n]
        def pair(v,w):
            return sum((B[i]&w).bit_count() for i in range(n) if v>>i&1)%2
        def dot(x,y):return (x&y).bit_count()&1
        basis=[1<<i for i in range(n)]
        pins=[f'p{i}' for i in range(n)]+[f'r{i}' for i in range(n)]+['ask','arg','reader','shadow']
        template=get('native/E'+str(n)+'First.obl').split(b'}\n',1)[1]
        assert template==get('native/U'+str(n)+'First.obl').split(b'}\n',1)[1]
        for h,x,y,z,b,v in values:
            assert sum(dot(x,a)*dot(y,a)*dot(z,a) for a in F)%2==b
            assert v in [0,1]
            pv=basis+F+[x,y,z,F[0]]
            table=json.dumps([[pair(i,j) for j in pv] for i in pv],separators=(',',':'))
            head='model Installed {\n port ['+','.join(pins)+']\n compare = '+table+'\n}\n'
            assert sha256(head.encode()+template).hexdigest()==h
    rows=[json.loads(x) for x in get('evidence/requests.jsonl').splitlines()]
    pos=0; total=turns=setup=errors=0
    for t in json.loads(get('evidence/traces.json'))+[dict(n=6,frame=json.loads(get('evidence/walk.json'))['frame'],count=1080),
                   dict(n=6,**json.loads(get('evidence/stochastic.json')))]+json.loads(get('evidence/paired.json')):
        n=t['n']
        if 'requests' in t:
            items=t['requests']
        else:
            k=t.get('count',sum(len(a['queries']) for a in t.get('steps',[])))
            items=rows[pos:pos+k]; pos+=k
        expected(n,t['frame'],items)
        total+=len(items)
        turns+=len(items)*(48 if n==6 else 80)
        setup+=84 if n==6 else 128
        errors+=sum(b!=v for *_,b,v in items)
    assert (pos,total,errors,turns,setup)==(1731,1761,36,90480,1440)
    print('Verified 135 research files, 119 historical pins, 14 dependency receipts and 273 ZIP entries')
    print('Independently rebuilt 1761 native sources, 36 flips, 91920 turns including calibration')
    print('53 verdicts and all single inversions matched')
    cold=(HERE/'extracted.log').read_bytes()
    extra=b'../blueprint-dec21/evidence/archive.tsv matched\n'
    assert cold.count(extra)==1 and cold.replace(extra,b'')==get('evidence/verified.log')
    print('Extracted replay agreed with the verified log including an additional archive check')
    print(file.name,file.stat().st_size,DIGEST)

if __name__=='__main__':main()
