"""Construct a second SSA fixture. Native other and force verify conversion and measured-word syndromes."""
import json,itertools as it,subprocess
from pathlib import Path
from functools import reduce
from operator import xor
from record import legal,word
cols=[1,2,3,5,6,7,4]
def parity(it):return reduce(xor,it,0)
def fano(m):return sum(((m&col).bit_count()%2)<<i for i,col in enumerate(cols))
def syndrome(w):return (w.bit_count()%2)*8+parity(col for i,col in enumerate(cols) if w>>i&1)
def repair(w):
    s=syndrome(w)
    if s>8:w^=1<<cols.index(s-8)
    return w if w in legal else None
def replay():
    src=Path('Lift.obl').read_text().split('read unit')[0].splitlines()
    vals=json.loads(subprocess.check_output(['obelisk-lang','run','Lift.obl']))['payload']['result']['values']
    first=src[:4]
    # Keep only the DD turns before the next native word.
    names=[l.split()[0] for l in src[4:] if ' = compare(' in l][:40]
    first+=src[4:next(i for i,l in enumerate(src) if l.startswith(names[-1]+' = '))+1]
    checks=['read unit = [1]']
    def plus(a,b):
        v='a'+str(len(first))
        first.append(f'{v} = other({a},{b})')
        return v
    def check(a,v):
        k='r'+str(len(checks))
        checks.extend([f'read {k} = [{a}]',f'prove force(unit,1,{k},{v})'])
    for j in range(8):
        x,y,t,d,r=names[5*j:5*j+5]
        assert [vals[k] for k in (x,y,t)]==list(map(int,f'{j:03b}'))
        n=plus(t,d)
        for pending in [1,0]:
            v=vals[x]*vals[y]
            m=v+2*(v if pending else vals[d])+4*pending
            b=n if pending else d
            c=plus(n,b)
            bits=[n,b,c,plus(n,pending),plus(b,pending),plus(c,pending),pending]
            accum=0
            for i,a in enumerate(bits):
                check(plus(0,a),fano(m)>>i&1)
                accum=plus(accum,a)
                check(accum,(fano(m)&((2<<i)-1)).bit_count()%2)
        check(plus(c,r),0)
    for w in range(128):
        for bit in range(4):
            a=0
            for i,col in enumerate(cols):
                if bit==3 or col>>bit&1:a=plus(a,w>>i&1)
            check(a,syndrome(w)>>bit&1)
    checks.append('refute force(unit,1,r1,1)')
    p=Path('Syndrome.obl')
    p.write_text('\n'.join(first+checks)+'\n')
    got=json.loads(subprocess.check_output(['obelisk-lang','run',p]))['payload']['result']
    assert got['all_satisfied'] and len(got['judgments'])==len(checks)//2
    return len(got['judgments'])
def main():
    assert all(fano(m)==word(m&1,m>>1&1,m>>2&1) for m in range(8))
    assert all((a^b).bit_count()==4 for a,b in it.combinations(legal,2))
    assert all(syndrome(w)==0 for w in legal)
    cuts=[{w for w in legal if w>>i&1} for i in range(7)]
    triples=[c if len(c)==3 else legal-c for c in cuts]
    assert all(len(c)==3 for c in triples)
    assert all(sum(a in c and b in c for c in triples)==1 for a,b in it.combinations(legal,2))
    for w in legal:
        assert repair(w)==w
        for i in range(7):
            assert repair(w^(1<<i))==w
            for j in range(i):
                assert repair(w^(1<<i)^(1<<j)) is None
    def tap(w):return sum(((w&((2<<i)-1)).bit_count()%2)<<i for i in range(7))
    ambiguous=[]
    for k in range(8):
        best=7
        for cuts in it.combinations(range(7),k):
            mask=sum(1<<i for i in cuts)
            best=min(best,max(sum(tap(w)&mask==tap(v)&mask for v in legal) for w in legal))
        ambiguous.append(best)
    for i in range(7):
        mask=(1<<i)^(1<<(i+1) if i<6 else 0)
        assert tap(mask)==(1<<i)
    # One portable case of 3 faults masquerading as a 1-bit error.
    assert repair(0b1101)==45
    print(json.dumps(dict(native_judgments=replay(),corrected_flips=49,rejected_doubles=147,
        legal=sorted(legal),small_sides=[sorted(v) for v in triples],min_max_fiber=ambiguous),indent=2))
if __name__=='__main__':main()
