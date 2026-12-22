"""Full eight-dimensional model with separate memory and response cells."""
from itertools import permutations
from search import meter_search

def verify_meter(V,span,axis,pair,record):
    writer,counts=meter_search()
    assert writer==((1,1),(2,0),(4,1),(1,0),(2,1),(4,0),(7,1),(5,1),(6,0),(1,1))
    print('Meter search frontiers from both ends:',counts)
    print('Shortest single-register writer with lifts q or q+d:',writer)
    d,e,u,v=16,32,64,128
    def B(x,y):
        return pair(x&15,y&15)^int(bool((x&d) and (y&e)))^int(bool((x&e) and (y&d)))^int(bool((x&u) and (y&v)))^int(bool((x&v) and (y&u)))
    def run(y,tape):
        for q in tape:
            if B(q,y): y ^= q
        return y
    count=0
    for frame in permutations(V[1:],3):
        H=span(frame)
        if len(H)!=8:continue
        lifted=[axis(frame,q)^(d if c else 0) for q,c in writer]
        undo=[q&15 for q in reversed(lifted)]
        local={record(frame,h) for h in H}
        for x in V:
            p=int(record(frame,x) not in local)
            y=run(x,lifted)
            assert B(e,y)==p and B(d,y)==0
            restored=run(y,undo)
            assert restored==x^(p*d)
            for flip in (0,1):
                # This is a matched intervention on the memory, not a turn.
                z=restored^(flip*d)
                assert record(frame,z&15)==record(frame,x)
                for coupled in (False,True):
                    t=run(z,(e,e^u) if coupled else (e,e))
                    assert B(v,t)==((p^flip) if coupled else 0)
                    assert (t&15)==x and B(e,t)==(p^flip)
                    count+=1
    assert count==161280
    print('Write, restore, intervene, then read response: all 161,280 trials passed.')
