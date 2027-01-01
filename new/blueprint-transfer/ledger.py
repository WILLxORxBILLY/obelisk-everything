"""Source operation, directed-leg and retained record accounting."""
from compile24 import *
from collections import Counter
from pathlib import Path
import re,itertools
def measures(source):
    rows=source.splitlines()
    body='\n'.join(z for z in rows if ' = ' in z and not z.startswith((' compare','prove','refute')))
    calls=Counter(re.findall(r'\b([a-z_]+)\(',body))
    m=calls.pop('enact')
    calls['inverses']=body.count('"inv"')
    calls['signs']=body.count('"sign"')
    calls['products']=m-calls['signs']-calls['inverses']+len(re.findall(r'enact\(\w+,\w+,\w+\)',body))
    calls['assignments']=body.count(' = ')
    return dict(sorted(calls.items()))
def legs():
    # Explicit, declared cut. Legs are not raw instruction counts.
    windows=[4]*14+[5]*2 + [6]*17+[7] + [6]
    # Seven on the last hit charges separate protected A access even if A is also selected.
    for n in range(3,8):
        legs=(1<<n)-1
        def sufficient(links,m):
            return all(not (m>>i&1) or m>>j&1 for i,j in links)
        cycle=[(i,(i+1)%n) for i in range(n)]
        assert all(sufficient(cycle,m)==(m in (0,legs)) for m in range(legs+1))
        for i in range(n):
            reduced=cycle[:i]+cycle[i+1:]
            assert sufficient(reduced,1<<i)
        # No directed family can exclude partial masks with a vertex having zero out-degree.
        # A bare cycle does NOT exclude omission or several complete contacts.
    print('Logical request windows',len(windows),'directed constraints',sum(windows),
          'bidirectional',sum(n-1 for n in windows),'independently counted inputs',sum(n-2 for n in windows))
    print('All proper nonempty masks excluded under directed cycles at sizes 3..7, every edge indispensable. Omission and repeat separately charged.')
    # Naive literal CLI boundary: 10 role-pair inputs, local code and optional letter
    # are inputs to a process given one request and returning one packet.
    print('CLI operand handoffs',9*12+9*11,'for 18 requests and 18 returned packets')
def main():
    legs()
    for t in 'EU':
        bodies=[complete(t,''.join(chr(65+int(a)) for a in u)) for u in PREF if len(u)==9]
        results=[measures(b) for b in bodies]
        assert all(r==results[0] for r in results)
        print(t,'whole source, bytes',min(map(len,bodies)),max(map(len,bodies)),results[0])
        for k in [0,1]:
            s=step(t,k)
            print(t,'pop' if k else 'push','template bytes',len(s),measures(s))
    m=Counter()
    for q in S:m[q['depth']]+=q['size']
    print('Nodes by depth',dict(sorted(m.items())))
    print('Quotient by depth',dict(sorted(Counter(q['depth'] for q in S).items())))
    print('Classes by grade',dict(sorted(Counter(q['g'] for q in S).items())))
    for mode in ['full','forward','back']:
        d={}
        emit_rom(lambda n,v:d.update({n:json.loads(v)}),mode!='back',mode!='forward')
        def flatten(v):
            if isinstance(v,list):return sum(map(flatten,v))
            return 1
        print(mode,'read-only integer leaves',sum(map(flatten,d.values())),{n:flatten(v)for n,v in d.items()})
    assert max(s['size'] for s in S)==28
    # Output fields, each independently fixed-width in this representation.
    widths=[3,4,8,1,1,8,1,6,8,1,6,8,1]
    print('Fields',len(widths),'fixed binary bits each event',sum(widths),'path',18*sum(widths))
if __name__=='__main__':main()
