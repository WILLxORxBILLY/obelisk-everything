"""Inspect the delivered analytic, mesh and drawing objects. Pure Python."""
from pathlib import Path
from collections import Counter
import json,re,struct,sys,math
if not __debug__:raise SystemExit("Run with assertions enabled.")
root=Path(__file__).resolve().parent
d=Path(sys.argv[1])if len(sys.argv)>1 else root
plan=json.loads((d/'schedule.json').read_text())
src={i['id']:i for i in plan['components']}
assert len(src)==plan['solids']==97
step=(d/'Aperture.step').read_text()
assert step.startswith('ISO-10303-21;') and step.rstrip().endswith('END-ISO-10303-21;')
assert set(re.findall("NEXT_ASSEMBLY_USAGE_OCCURRENCE\\('\\d+','([^']+)'", "".join(step.split())))==set(src)
assert Counter(x['level']for x in src.values())==dict(enumerate([6,1,17,34,37,2]))
raw=(d/'Aperture.glb').read_bytes()
tag,version,length,s1,t1=struct.unpack_from('<4sIIII',raw)
assert (tag,version,length,t1)==(b'glTF',2,len(raw),0x4e4f534a)
g=json.loads(raw[20:20+s1])
s2,t2=struct.unpack_from('<II',raw,20+s1)
assert t2==0x004e4942 and s1+s2+28==length
assert len(g['nodes'])==len(g['meshes'])==166
assert set(g['scenes'][0]['nodes'])==set(range(166))
seen=set();labels=[];count=0
for node in g['nodes']:
    name=node['name']
    assert name not in seen
    seen.add(name)
    tag=node['extras'];k=tag['level']
    assert tag['rise_mm']==(0,26,51,74,98,125)[k]
    if name.startswith('decal_'):
        labels.append(tag['caption'])
    else:
        assert tag['role']==name and k==src[name]['level']
        x,y,z=src[name]['origin']
        assert all(abs(u-v)<1e-4 for u,v in zip((x,z,-y),[v*1e3 for v in node.get('translation',[0,0,0])]))
    for m in g['meshes'][node['mesh']]['primitives']:
        for i in [m['attributes']['POSITION'],m['indices']]:
            a=g['accessors'][i];view=g['bufferViews'][a['bufferView']]
            assert view.get('byteOffset',0)+view['byteLength']<=s2 and a['count']>0
            assert all(math.isfinite(x)for x in a.get('min',[])+a.get('max',[]))
        n=g['accessors'][m['indices']]['count']
        assert n%3==0
        count+=n//3
assert set(src)<=seen and len(labels)==69 and {'t0','t1','128','100','36','64','?'}<=set(labels)
assert (d/'Guide.pdf').read_bytes().count(b'/Type /Page\n')==3
assert struct.unpack_from('>II',(d/'studio.png').read_bytes(),16)==(2304,1728)
assert len((d/'exploded.jpg').read_bytes())>40000
gate=json.loads((root/'../../contact/gate.json').read_text())
assert [*plan['scripts'],-1,1]in gate['comps']
for i,script in enumerate(plan['scripts']):
    assert script==''.join(k[-1] for k in src if k.startswith('Call_'+'UV'[i]))
    trace=gate['trace'][script]
    assert [s[3] for s in trace]==[1,1,1,1,0,1,1,1,1] and trace[-1][-2:]==[128,1]
assert plan['grades']==[[36,64],[100,64],[100,36],[100,64],[36,64]]
print('CAD verification: 97 STEP component identifiers, 166 GLB nodes,',count,'triangles, 3 A3 sheets, 2 returns checked against Report 44.')
