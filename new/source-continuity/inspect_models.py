import struct,json,math
from pathlib import Path
import cadquery as cq
import fitz
assert __debug__
for v in json.loads(Path('cad/inspection.json').read_text()):
    k=v['model']
    part=cq.importers.importStep('cad/'+k+'.step').val().Solids()
    assert len(part)==v['solids'] and all(s.isValid() and s.Volume()>0 for s in part)
    assert abs(sum(s.Volume() for s in part)-v['volume'])<.0001*v['volume']
    b=Path('cad/'+k+'.glb').read_bytes()
    m,version,n,j,typ=struct.unpack('<4s3I4s',b[:20])
    assert m==b'glTF' and version==2 and n==len(b) and typ==b'JSON'
    s=json.loads(b[20:20+j])
    assert len(s['meshes'])==len(part) and len(s['nodes'])==len(part)+1
    assert sorted(a['mesh'] for a in s['nodes'] if 'mesh' in a)==list(range(len(part)))
    N=2 if k=='Return' else 4
    # Verify endpoint faces of each colored rail segment in the STEP export.
    for z in range(N):
        i=z
        nodes=[a for a in s['nodes'] if a.get('name','').startswith('rail'+'abcd'[z])]
        assert len(nodes)==3
        for h,node in enumerate(nodes):
            shift=2 if k=='Right' else 0
            l=2*shift+1-i if i in (shift,shift+1) else i
            solid=part[int(node['name'].split('_')[1])]
            for slot,t in [(i,42*h),(l,42*(h+1))]:
                center=(30*(slot-(N-1)/2),0,t)
                assert any(math.dist(f.Center().toTuple(),center)<.005 and abs(f.Area()-math.pi*2.55**2)<.01 for f in solid.Faces())
            i=l
    print(k,len(part),'valid STEP solids, volume, rail endpoints and GLB inventory OK')
with fitz.open('plates/Atlas.pdf') as doc:
    assert len(doc)==7
    for page in doc:
        assert len(page.get_text())>250
        assert all(page.rect.contains(fitz.Rect(*w[:4])) for w in page.get_text('words'))
    print('7 PDF plates, selectable text within bounds')
