"""Construct local choices, then replay with no phase input. Python 3.12."""
from collections import Counter
from fractions import Fraction
import sys

if not __debug__:
    raise RuntimeError("Run with assertions")
F, V, H = 286, 8, 512
N = F + V
print("Python", sys.version.split()[0])


def compile_local(K, variant):
    # Every local key has a command and a new memory. The old rank is never read.
    choices = {}
    used = Counter()
    def add(component):
        a = [used[i] for i in range(N)]
        sequence = []
        for i in component:
            sequence.append((i,used[i]))
            used[i] += 1
        for (i,b),(j,c) in zip(sequence,sequence[1:]+sequence[:1]):
            if i == j:
                command = ((i+1)%F,F,0)  # silent at i
            elif i < F:
                command = (i,j,0)
            else:
                t = V*(b-a[i])+i-F
                nxt = (t+1)%(V*(used[i]-a[i]))
                s = (t//V)%256 ^ (nxt//V)%256
                if nxt == 0:
                    s ^= 256
                command = (j,i,s)
            assert (i,b) not in choices
            choices[i,b] = command,c
    for k,delta in ([(256,-1),(256,1)] if variant == "split" else [(K,0)]):
        flat = [k]*F
        flat[0] += delta
        flat[1] -= delta
        if variant == "merge":
            flat[0] -= 1
        names = [t%F for t in range(V*k)]
        counts = Counter(names)
        sequence = []
        for t,i in enumerate(names):
            length = (flat[i]-counts[i]+1 if t<F else 1)
            assert length>0
            sequence.extend([i]*length+[F+t%V])
        add(sequence)
    if variant == "merge":
        assert used[0] == K-1
        choices[0,K-1] = (1,F,0),0
    assert len(choices) == N*K
    return choices


def fire(i,b,command,slots):
    # F18 restricted to legal states. Use the off-diagonal pairing on the
    # representatives and the nine mutually orthogonal p directions.
    (f,v,d),c = command
    assert 0<=f<F<=v<N and 0<=d<H and 0<=c<slots
    active = (i!=f) ^ (i!=v)
    x = 1<<i
    if active:
        x ^= (1<<f) ^ (1<<v)
        b ^= d
    assert x.bit_count() == 1
    return (x.bit_length()-1,c),b


def run(K,variant):
    table = compile_local(K,variant)
    # All projected states, including a transient in the noninvertible control.
    states = {(i,c) for i in range(N) for c in range(K)}
    assert states == set(table)
    out = {x:fire(x[0],0,table[x],K)[0] for x in states}
    assert len(set(out.values())) == len(states)-(variant=="merge")
    if variant == "merge":
        assert states-set(out.values()) == {(0,K-1)}
        assert out[0,K-1] == (0,0)
        states.remove((0,K-1))
    print(variant, "slots", K, "projected nodes", len(table),
          "distinct images", len(set(out.values())))
    cycles=0
    while states:
        start = min(states)
        x,rank = start,0
        flat,sign = Counter(),Counter()
        n = 0
        for lap in range(2):
            while True:
                if not lap:
                    states.remove(x)
                i = x[0]
                if i < F:
                    flat[i] += 1
                else:
                    v = i-F
                    z = rank & 63
                    bits = v ^ (z&7) ^ (z>>3)
                    word = z | (bits<<6) | ((rank>>6)<<9)
                    assert (word ^ (word>>3) ^ (word>>6)) & 7 == v
                    assert 0<=word<4096
                    sign[word] += 1
                x,rank = fire(i,rank,table[x],K)
                n += 1
                if x == start:
                    break
            assert rank == (256 if lap==0 else 0)
        assert len(flat) == F and len(sign) == V*H
        print(" Start",start,"ticks",n,"flat histogram",sorted(Counter(flat.values()).items()),
              "signed histogram",sorted(Counter(sign.values()).items()))
        if variant == "split":
            assert flat[0] == 510+4*cycles and flat[1] == 514-4*cycles
            assert all(flat[i] == 512 for i in range(2,F))
        elif variant == "merge":
            assert flat[0] == 510 and all(flat[i] == 512 for i in range(1,F))
        else:
            assert set(flat.values()) == {2*K}
        if K==257:
            assert Counter(sign.values()) == {1:4080,2:16}
        else:
            assert set(sign.values()) == {1}
        early = Fraction(sign.total(),n)
        depth = Fraction(sum(flat[i] if i<269 else -flat[i] for i in flat),n)
        if variant in ("exact","split"):
            assert (early,depth,depth**2+early) == (Fraction(4,147),Fraction(6,7),Fraction(16,21))
        # Did any minus sign occur? Maximizing over the allowed pullbacks
        # means selecting eight whole records, then removing one early atom.
        # These expressions give explicit gains, without a maximization.
        if variant=="split":
            assert max(flat.values())-H == 2
        if variant=="extra":
            assert sign[0]-sign[1] == 1
        cycles += 1
    assert cycles == (2 if variant=="split" else 1)


run(256,"exact")
run(257,"extra")
run(512,"split")
run(256,"merge")
print("PASS")
