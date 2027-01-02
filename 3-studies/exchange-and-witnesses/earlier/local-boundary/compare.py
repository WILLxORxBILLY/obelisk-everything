"""Post hoc regression plus an independent Pauli check on exterior additions."""
from frontier import *

def regression():
    old=json.loads(Path('prior.json').read_text())
    now=json.loads(Path('local.json').read_text())
    assert sorted(sum(1<<(i-1) for i in l) for l in now['minimal'])==sorted(old['minima'])
    g=old['perm'];neg=old['negative']
    assert sorted(g)==list(range(64)) and not g[0] and 0 not in neg
    for a,b,c in json.loads(Path('lines.json').read_text()):
        assert g[a]^g[b]==g[c]
        assert (phase(g[a],g[b])+2*sum(x in neg for x in (a,b,c)))%4==0
    print('All 85 masks agree with the earlier census. Prior signed zero block verified.')

def outside(entry):
    M=list(map(tuple,entry['lines']));n=entry['n'];U=universe(n)
    missing=entry['devices'][0];S=M[1:]
    g=next(l['labels'] for l in entry['groups'] if l['k']==missing['k'])
    neg=set(missing['minus'])
    # Differences between sign assignments preserving S are the kernel of its incidence.
    flips=list(kernel(map(line_mask,S),4**n))
    report=boundary(S,n,U)
    blocked=set()
    for t in set(U)-set(S):
        a,b,c=t
        p=(phase(g[a],g[b])+2*len(neg.intersection(t)))%4
        if p%2 or (p and not any(parity(f&line_mask(t)) for f in flips)):blocked.add(t)
    assert blocked==set(report['commute']+report['sign'])
    print(n,'cells after deleting #1, available',report['unselected'],'fatal commuting tests',len(report['commute']),'fatal sign tests',len(report['sign']),'Pauli cross-check passed')
    return report
if __name__=='__main__':
    assert __debug__
    regression()
    Path('outside.json').write_text(json.dumps([outside(e) for e in json.loads(Path('devices.json').read_text())])+'\n')
