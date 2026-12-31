"""Check the exact published Report 20 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Lease-20"
STUDY = "new/blueprint-lease/"
PIN = "9a15a078bf35ac3e6473a85f9567bf7e7d946f79"
DIGEST = "94e2887b7c6a459b465900b34ef570c3e779154ec76620b89a4c3f18c6f923f6"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 3462391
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
    assert len(entries)==398
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==244 and manifest(study)==entries["verification/changed.sha256"]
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
    assert entries['Report-20.html']==(HERE/'Report-20.html').read_bytes()
    assert entries['Plates-20.pdf']==get('visual/plates.pdf')
    assert PIN.encode() in entries['verification/refs.txt']
    assert PIN.encode() in entries['Report-20.html']
    assert entries['verification/commits.txt'].decode().splitlines()[-1].split()[0]==PIN
    assert len(get('evidence/dependencies.tsv').splitlines())==49
    def records(k):
        return list(map(json.loads,get("evidence/"+k+".jsonl").splitlines()))
    assert len(get('lean/axioms.txt').splitlines())==34
    controls=records("controls")+records("bit-controls")
    assert len(controls)==340
    saved=0
    for r in controls:
        if not r['save']:continue
        raw=get('native/'+r['file']+'.obl')
        body,tail=raw.split(b'\nprove ')
        assert [sha256(x).hexdigest() for x in (raw,body+b'\nrefute '+tail)]==r['hashes']
        body+=b'\n'
        assert sha256(body).hexdigest()==r['source']
        assert len(body)==r['bytes']
        rem=body[r['headerBytes']:]
        for t in r['phases']:
            chunk,rem=rem[:t['bytes']],rem[t['bytes']:]
            assert sha256(chunk).hexdigest()==t['body']
            assert len(chunk.splitlines())==t['statements']
            for op,v in t['ops'].items():assert chunk.count(op.encode()+b'(')==v
        assert rem==b''
        saved+=1
    assert saved==154
    def dot(a,b):return (a&b).bit_count()&1
    base={a['session']:a for a in map(json.loads,entries['new/blueprint-transport/evidence/pipeline.jsonl'].splitlines()) if a['variant'] in ('paper','eight')}
    assert len(base)==14
    cases=records('sessions')+records('bit-sessions')
    counted=set();nq=0;noise=0
    for a in cases:
        t=base[a['session']]
        assert a['answer']==sorted(t['frame'])
        assert [r[1:6] for r in t['records']]==a['trace']
        assert sum(b!=c for *_,b,c in a['trace'])==a['flips']
        for x,y,z,b,c in a['trace']:
            assert b==sum(dot(v,x)*dot(v,y)*dot(v,z) for v in a['answer'])%2
        counted.add((a['mode'],a['schedule'],a['session']))
        nq+=len(a['trace']);noise+=a['flips']
    assert (len(counted),nq,noise)==(140,17610,360)
    import csv
    starts=list(csv.DictReader(get('entropy/input/packet.csv').decode().splitlines()))[286:]
    target=[str(int(t['four_slide']=='-1'))+str(int(t['original']=='-1'))+'0' for t in starts]
    assert len(target)==4096
    joined=records("joined")
    assert len(joined)==5
    for a in joined:
        assert a['q']+3*len(a['issued'])==a['budget']
        if a['issued']:assert a['issued']==target
        for prev in a['prior']:
            t=base[prev['name']]
            assert a['frame']==t['frame']
            raw=json.dumps([r[1:6] for r in t['records']],separators=(',',':'))+'\n'
            assert sha256(raw.encode()).hexdigest()==prev['transcript']
    assert sum(a['budget'] for a in joined)==50913
    assert sum(a['job']['phases'][0]['turns'] for a in joined)==784
    m=json.loads(get('evidence/menu.json'))
    total=json.loads(get('evidence/totals.json'))
    for name,price in total.items():
        key,s=name.rsplit(' ',1)
        if key=='Strict':continue
        for k in ('sites','turns','statements','compare','read','change','assigned'):
            count=0
            for n,jobs,scalar in [(6,8,1575),(8,6,186)]:
                def value(label,stage,schedule):
                    x,=[v[k] for v in m if (v['name'],v['mode'],v['schedule'],v['n'])==(label,stage,schedule,n)]
                    return x
                setup=value(key,'setup',s) if key in ('Dwire','Blueprint 19') else value('Capture','setup','once')+value('Close','close','once')
                count+=jobs*setup+scalar*value(key,'data',s)
            assert price[k]==count
    assert total['Strict stagger']['turns']==143187+1575*12+186*32
    print('398 archive entries and 244 checked-out study files matched')
    print('119 historical files and 48 dependency pins verified')
    print('154 native programs, phase inventories and inverse digests checked')
    print('Ten policies, 17610 scalar decisions, 360 injected flips verified')
    print('Five continuing banks, 50913 scalar calls, 784 turns plus external source verified')
    print(file.name,file.stat().st_size,DIGEST)

if __name__=='__main__':main()
