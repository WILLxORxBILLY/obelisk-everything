"""Check the exact published Report 19 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Transport-19"
STUDY = "new/blueprint-transport/"
PIN = "e2767509921c0bac2e6b064b1b0cefc92129b6d6"
DIGEST = "39776198c929134f2606abf569b273ae613f89e29b5005b6694c41c80b980732"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 2188540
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
    assert len(entries)==418
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==265 and manifest(study)==entries["verification/changed.sha256"]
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
    assert entries['Report-19.html']==(HERE/'Report-19.html').read_bytes()
    assert entries['Plates-19.pdf']==get('visual/plates.pdf')
    assert PIN.encode() in entries['verification/refs.txt']
    assert PIN.encode() in entries['Report-19.html']
    assert entries['verification/commits.txt'].decode().splitlines()[-1].split()[0]==PIN
    assert len(get('evidence/dependencies.tsv').splitlines())==36
    assert get('packet/marked-geometry-checks.json')==get('evidence/marked.json')
    assert len(get('lean/axioms.txt').splitlines())==158
    def records(name):
        return [json.loads(s) for s in get('evidence/'+name+'.jsonl').splitlines()]
    controls=records('controls')
    replicas=records('replicas')
    assert len(controls)==169 and len(replicas)==14
    bodies={}
    for row in controls+replicas:
        raw=get('native/'+row['name']+'.obl')
        src,mark=raw.split(b'\nprove ')
        inverse=src+b'\nrefute '+mark
        assert sha256(raw).hexdigest()==row['judged']
        assert sha256(inverse).hexdigest()==row['inverted']
        assert sha256(src+b'\n').hexdigest()==row['source']
        body=src.split(b'}\n',1)[1]+b'\n'
        bodies[row['name']]=body
        if 'cost' in row:
            c=row['cost']
            if 'body' in c:assert sha256(body).hexdigest()==c['body']
            assert len(body.splitlines())==c['statements']
            assert c['turns']==body.count(b'turn(')+body.count(b'braid(')
            for k,v in c['ops'].items():assert body.count(k.encode()+b'(')==v
    def header(n,F,x,y,z):
        B={6:[36,20,11,4,2,1,128,64,512,256],8:[22,41,73,134,97,146,148,104]}[n]
        def pair(v,w):
            return sum((B[i]&w).bit_count() for i in range(len(B)) if v>>i&1)%2
        names=[f'p{i}' for i in range(n)]+[f'r{i}' for i in range(n)]+['ask','arg','reader','shadow']
        names+=[f'aux{i}' for i in range(len(B)-n)]
        pv=[1<<i for i in range(n)]+F+[x,y,z,F[0]]+[1<<i for i in range(n,len(B))]
        table=json.dumps([[pair(i,j) for j in pv] for i in pv],separators=(',',':'))
        return ('model Installed {\n port ['+','.join(names)+']\n compare = '+table+'\n}\n').encode()
    def dot(x,y):return (x&y).bit_count()%2
    sessions=records('pipeline')
    base=flips=total=errors=0
    for t in sessions:
        n,F,v,s=t['n'],t['frame'],t['variant'],t['schedule']
        assert sorted(F)==t['answer'] and len(F)==n
        assert all(dot(x,y)==int(i==j) for i,x in enumerate(F) for j,y in enumerate(F))
        assert bodies[v+'Esetup']==bodies[v+'Usetup']
        assert sha256(header(n,F,0,0,0)+bodies[v+'Usetup']).hexdigest()==t['setup']
        body=bodies[v+('U' if s=='stagger' else s)+'data']
        delta=0
        for h,x,y,z,b,a,*res in t['records']:
            assert sha256(header(n,F,x,y,z)+body).hexdigest()==h
            assert sum(dot(x,w)*dot(y,w)*dot(z,w) for w in F)%2==b
            assert a in (0,1)
            delta+=b!=a
            xyz=(x,z,y) if s=='parallel' else (x,y,z)
            assert res==([dot(p,3)+2*dot(p,4)+4*dot(p,8)+8*dot(p,48) for p in xyz] if n==6 else [0]*3)
        assert t['flips']==delta
        total+=len(t['records'])
        errors+=delta
        if v in ('paper','eight'):
            base+=len(t['records'])
            flips+=delta
    assert (len(sessions),total,errors,base,flips)==(46,3584,78,1761,36)
    batches=records('exhaust')
    assert len(batches)==144 and sum(len(g['outputs']) for g in batches)==4608
    print('265 published study paths, 119 historical pins, 35 dependency receipts and 418 ZIP entries verified')
    print('All 183 judgments and single inversions matched. Rebuilt 46 setup jobs and 3584 calls with residuals.')
    print('Independent scalar arithmetic verified 78 injections, including 36 on the matched 1761 calls.')
    cold=(HERE/'extracted.log').read_bytes()
    assert cold.count(b'../blueprint-dec21/evidence/archive.tsv matched\n')==1
    for x in ('marked.json','pipeline.log','negative.log','replica.log','exhaust.log','rust.log',
              'ledger.log','costs.log','length.log','visual.log'):
        assert ('evidence/'+x+' matched\n').encode() in cold
    assert b'lean/axioms.txt matched\n' in cold
    assert cold.replace(b'../blueprint-dec21/evidence/archive.tsv matched\n',b'')==(HERE/'rechecked.log').read_bytes()
    print(file.name,file.stat().st_size,DIGEST)

if __name__=='__main__':main()
