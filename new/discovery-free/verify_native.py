from check import whole
from cut import *
from discover import Core,dump,native
import struct,present
def main(f):
    g=readnet(f);Y=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
    v=evalnet(g,8192,[pack(x>>i&1 for x in range(8192)) for i in range(13)])
    w=functools.reduce(int.__or__,(v[r]^(v[5+i-48] if 48<=i<58 else 0) for i,r in enumerate(g['roots'])))
    partner=[v[j] for op,a,b in g['nodes'] if op=='change' for j in (a,b)]
    info=interface(g)[-1]
    dump('status.json',dict(**verify_all(g,Y),**info,sufficient=sum(w&~u==0 for u in partner)))
    whole(Y,g)
    present.base=[pack(Y[(x%1024)*8+x//1024]>>j&1 for x in range(8192)) for j in range(64)]
    with tempfile.TemporaryDirectory() as d:
        sub=Path(d)/'simplify';sub.mkdir()
        (sub/'rebase.json').write_text(json.dumps(swap(g)))
        sys.argv=[sys.argv[0],d];present.main()
def repair():
    e=readnet('freedom/small.json')
    probes=[[v for p in e['pins'] for v in (0,(x>>(p-5))&1)] for x in e['exceptions']]
    c=[j//2 for j in range(12)];d=[j%2 for j in range(12)]
    masks=[pack(r) for r in probes]
    maxima=sorted({m for m in masks if not any(m!=t and m&~t==0 for t in masks)})
    ix=[masks.index(m) for m in maxima]
    core=Core();ans=core('repair',records=c,targets=d,probes=[probes[i] for i in ix])['repair'];core.close()
    winners=[[i,j] for i,j in itertools.combinations(range(len(masks)),2) if masks[i]|masks[j]==pack(d)]
    assert ans['minimum']==2 and len(winners)==e['cases'][-1]['ways']
    dump('repair.json',dict(reduced=ans,indices=ix,all=winners))
    s=H+'read role = '+str(c)+'\nread demand = '+str(d)+'\n'
    for j,probe in enumerate(probes):
        s+=f'read key{j} = {probe}\nrefute covers([role,key{j}],demand)\n'
    a,b=[e['exceptions'].index(k) for k in e['cases'][-1]['omitted']]
    s+=f'prove covers([role,key{a},key{b}],demand)\n'
    for j in range(3):s+=f'read bit{j} = {[(t>>j)&1 for t in c]}\n'
    s+=f'prove derive([bit0,bit1,bit2,key{a},key{b}],demand)\n'
    native('Repair',s)
if __name__=='__main__':
    repair();main(sys.argv[1])
