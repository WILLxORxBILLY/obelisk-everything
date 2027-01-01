"""Single fixed generator classification by its pairing on the attained span."""
import sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from verify import *
families={}
for p in range(256):
    key=sum(pair(p,g)<<j for j,g in enumerate([128]+axes[:4]))
    h,w,t,l,d,rounds=contacts(p)
    assert labels(zip(F,l))==rounds[-1]
    assert all(h[i]==(0 if not P[i] or P[i][-1]=='E' else pair(p,G[i])*(G[i]^p)) for i in ids)
    if key in families:
        prev=families[key]['probes'][0]
        assert all(y==(x^(prev^p if x else 0)) for x,y in zip(families[key]['h'],h))
        assert rounds[-1]==families[key]['end']
    else:families[key]=dict(probes=[],h=h,end=rounds[-1],sizes=[len(set(z))for z in rounds],W=len(set(zip(F,w))))
    families[key]['probes'].append(p)
assert len(families)==32 and all(len(v['probes'])==8 for v in families.values())
print('class counts on all 256 probes',sorted(Counter(len(set(v['end']))for v in families.values() for p in v['probes']).items()))
print('maximum',[(k,v['probes'])for k,v in families.items() if v['sizes'][-1]==123])
print('L exact for every probe')
save('profiles.json',families)
