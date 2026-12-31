"""Recheck current Blueprint tape, Origin trials and linked entropy settings."""
import sys,os
from pathlib import Path
sys.path.insert(0,str(Path("peer").resolve()))
import machine,native,Machine14
from lower import Grouped,Small
from instrument import turn,receipt,Q
tape=machine.Circuit().build().cmd
assert tape==Machine14.Circuit().build().cmd
assert Path("Group.obl").read_text().split('w3 =',1)[0].count('other(')==17
for name in ('Show','Substitute','Bypass'):
    raw=Path("peer",name+".obl").read_bytes()
    assert native.run(os.environ["B"],raw,{})==9
print("Origin 41. Actual, substitute and omitted turn, 27 independent judgment reversals.")
print("Blueprint 14. Old and current default instruction lists agree. 17 header sums.")
# Current entropy bridge output classes. The two lifted actors differ only in x.
for cls in [Machine14.Circuit,Grouped,Small]:
    m=cls().build()
    U,V,D,H=[g[1] for g in m.groups[1:]]
    for addr in (0,26,27):
        for bit in range(2):
            for actor in (81,83):
                sites=machine.bank(bit)
                z=[0]+[1<<i for i in range(8)]+sites+[actor,addr]+[0]*(m.high-74)
                x=z[:]
                code=receipt(addr,actor) if addr else 0
                b=bit if addr==26 else 0
                nxt=addr^b
                target=machine.bits(code,10)+[addr,b,nxt]+machine.bits(receipt(nxt,actor) if nxt else 0,10)
                assert Q(actor)==1 and code=={0:0,26:789,27:837}[addr]
                events=[]
                for k,(t,s,g) in enumerate(m.cmd,1):
                    old=x[t]
                    x[t]=turn(x[s],old) if g else old^x[s]
                    if 9<=t<=71 and old!=x[t]:events.append(t-8)
                    if k in (U,V,D):
                        n={U:10,V:13,D:23}[k]
                        assert x[74:97]==target[:n]+[0]*(23-n) and x[:74]==z[:74]
                assert x==z and events==([addr,addr,nxt,nxt,nxt,nxt,addr,addr] if addr else [])
    print(cls.__name__,"both actors, both installations, refusal and both destinations verified.")
