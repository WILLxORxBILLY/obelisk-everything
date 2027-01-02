"""Deterministic tests. No source or controller lookup beyond the raw transition data."""
from live import *
from ingress import clean,compact_load
from rail import circuit,toffoli
from terms import examples,lean,native
from carrier import lower,generators,optimal,apply,four_columns,compact_sensor
from itertools import permutations
import sys,subprocess
from pathlib import Path
def gates():
    print('formal path',path(),'words',library(),'reciprocal frontiers',feedback()[1])
    for name,w,fn in examples():
        for bank in 'EU':
            failures=[]
            for k in range(len(w)):
                wrong=0
                for b in product((0,1),repeat=3):
                    init=[i+1 for i in b]
                    good=[j+1 for j in fn(*b)]
                    assert replay_chart(bank,w,init)==good
                    assert replay_chart(bank,w[::-1],good)==init
                    try:wrong+=int(replay_chart(bank,w[:k]+w[k+1:],init)!=good)
                    except ValueError:wrong+=1
                failures.append(wrong)
            assert min(failures)>0
            print(bank,name,len(w),len(list(unfold(bank,w))),'formal deletions',len(failures),'least failures',min(failures))
        print(name,' '.join(('xyz'[a] if a>=0 else str(-1-a))+'xyz'[z] for a,z in w))
    for ch in [False,True]:print('Toffoli',ch,'bidirectional levels',toffoli(ch)[1])
    for mode in ('E','U'):
        rows=0
        for compiler in (compile_net,reciprocal):
            G=[('change',2,3),('other',4,1),('other',2,5),('change',3,3)]
            w=compiler(2,G,[4,5,6,7])
            for i,j in product([0,1],repeat=2):
                for m in range(16):
                    y=[(m>>k)&1 for k in range(4)]
                    init=[1,2,i+1,j+1]+[a+1 for a in y]+[1]*4
                    values=[i&j,1^(i&j),i^1^(i&j),j]
                    out=init[:4]+[1+(a^b) for a,b in zip(y,values)]+[1]*4
                    assert replay_chart(mode,w,init)==out and replay_chart(mode,w[::-1],out)==init
                    rows+=1
        print(mode,rows,'net cases on arbitrary destination bits')
    # Compare packed and ordinary evaluators from initialized scratch.
    assert packed(2,w,[12,10],4)==[tuple(sum(((a>>i)&1)<<r for r,a in enumerate(v)) for i in range(8))
       for v in zip(*(simulate(2,w,s) for s in product([0,1],repeat=2)))]
def network():
    trials=0
    for n in range(3,7):
        graphs=[[[((i+1)%n)]for i in range(n)], [list(range(1,n))]+[[0] for _ in range(n-1)]]
        for G in graphs:
            lanes=1<<n
            X=four_columns(range(lanes),n)
            for x,y,z in permutations(range(n),3):
                w=circuit(G,x,y,z)
                assert all(a<0 or t in G[a] for a,t in w)
                out=apply(X,w,lanes)
                wanted=four_columns([i^(((i>>x)&(i>>y)&1)<<z) for i in range(lanes)],n)
                assert out==wanted and apply(out,reversed(w),lanes)==X
                trials+=lanes
    print('Directed cycles and stars, arbitrary placements, spectator rows',trials)
def check():
    gates();network()
    lower();generators();optimal();compact_sensor()
    clean();compact_load()
    lean();native('E');native('U')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('keep assertions enabled')
    if sys.argv[1:]==['--emit']:check()
    else:
        f=Path(__file__).resolve()
        s=subprocess.check_output([sys.executable,'-B',str(f),'--emit'])
        assert s==(f.parent/'replay.log').read_bytes()
        print('PASS reciprocal gates, 1848 carrier actions in ranks two and four, native E/U and Lean')
