# Seven through the Fork parity argument

[New Lean proof](Fano.lean) · [Axiom report](logs/Fano.log) · [Source audit](PROVENANCE.md#source-boundary)

The source for both results is `sources/SRC-3f4783c96067dcec-Beal-next-native-rate-notes.md` inside the [pinned passages ZIP](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip). G00342 gives the six congruences. G00340, lines 287–315, gives the actor table with one obscured entry. See also T03-B0131–0154 and [the strict-access assumptions](PROVENANCE.md#strict-access-is-a-different-cost).

## The matrix obstruction

Let $C$ be any finite binary matrix with nonzero rows, odd row count $n$ and $C^\top C=0$. Repetitions are allowed. The recovered argument counts seven multiplicities after choosing a basis. Here is a different proof that links the Fork and Beal results directly.

Append one zero row. The constant monomial now has even sum. The Gram diagonal and off-diagonal entries say exactly that all singleton and two-coordinate monomials have even sum. But the indicator of the zero word sums to one, so its expansion contains some odd monomial. Choose one of minimum degree. Its degree is at least three. By [the projected-cube theorem](Cube.lean), the augmented table realizes all assignments on those coordinates. Thus $n+1\ge8$.

If $n=7$, this projection is bijective. The augmented rows are distinct. The rank inequality applied to $C^\top C$ gives $2\operatorname{rank}(C)\le7$. The row span therefore has at most eight elements, and already contains eight. Removing the appended row leaves every nonzero point of a binary three-space exactly once. This is the Fano plane, with lines $x,y,x+y$ for distinct points $x,y$.

`Seven.cardBound` and `Seven.fano` prove these claims from the matrix assumptions. The general reduction from strict-access optimality to those assumptions remains outside this formalization.

## The obscured turn

The original state is $(O,W,M,N)=(Y,U,0,0)$. Every actor has $e=0$, so $N$ stays zero. A step adds $(a,c,d)$ to $(O,W,M)$ precisely when the comparison $a\cdot W+c\cdot O$ is one. All products and sums are binary. The visible parts of the last actor are $a=64,d=0$. Testing **all 128** choices for $c$ against the required endpoint on the fourteen basis inputs leaves **64 alone**. The screen preserves only the trailing digit. The value is a new deduction. Indeed, `Seven.lastForced` proves that just one input suffices. From $(Y,U)=(0,64)$ the first twenty turns give $(O,W,M)=(64,0,64)$. Restoring $O$ requires the last turn to fire. Restoring $W$ then forces the seven-bit vector $c=64$.

`Seven.strict` checks 21 turns and zero direct contacts. `Seven.endpoint` proves the map $(Y,U,0,0)\mapsto(Y,U,U,0)$ for all seven-bit $Y,U$ by additivity and kernel reduction on the basis. Reproduce with the [index setup](INDEX.md) after compiling Cube, using `lean -j2 -DwarningAsError=true Fano.lean`.

The independent Python check below distinguishes two meanings of acquisition. The visible history $O_0,\ldots,O_{17}$ already determines the original input. A single joint visible snapshot $(O_i,M_i)$ first determines it at **turn 21**. The table therefore works when the endpoint counts as a stage or visible history is retained. It fails a requirement of a strictly earlier simultaneous snapshot. The seven writing answers are uniform on 128 words for unrestricted uniform inputs, and on eight words when every comparison with $a\ne0$ is silent. This verifies a particular execution. It does not supply the general minimum-length proof.

Run the following block with Python 3.12 and assertions enabled. The observed output was `c [64] inputs 16384 quiet words 8`.

```python
first = [
  (1,15,0),(0,15,1),(1,0,0),(16,48,0),(0,48,16),(16,0,0),
  (2,0,0),(32,0,0),(0,63,2),(2,63,0),(64,64,0),(0,64,102),
  (4,63,0),(0,79,4),(4,112,0),(0,112,42),(8,112,0),(0,127,8),
  (8,15,0),(32,48,0)]
def apply(state, v):
    o,w,m = state
    a,c,d = v
    b = ((a&w).bit_count() + (c&o).bit_count()) % 2
    return (o ^ a*b, w ^ c*b, m ^ d*b), b

def run(y,u,actors):
    state = y,u,0
    for v in actors:
        state,_ = apply(state,v)
    return state

basis = [(1<<i,0) for i in range(7)] + [(0,1<<i) for i in range(7)]
tests = [(run(y,u,first),(y,u,u)) for y,u in basis]
solutions = [c for c in range(128) if
             all(apply(s,(64,c,0))[0] == t for s,t in tests)]
assert solutions == [64]

from collections import Counter
turns = first + [(64,solutions[0],0)]
assert len(turns)==21 and all(not (a and d) for a,_,d in turns)
quiet, writers = {}, Counter()
snapshots = [set() for _ in turns]
histories = set()
for y in range(128):
    for u in range(128):
        s, track, silent, word = (y,u,0), [y], True, 0
        for i,v in enumerate(turns):
            s,b = apply(s,v)
            snapshots[i].add((s[0],s[2]))
            if i < 17:
                track.append(s[0])
            if v[0] and b:
                silent = False
            if v[2]:
                word = 2*word + b
        histories.add(tuple(track))
        assert s == (y,u,u)
        writers[word] += 1
        if silent:
            assert y not in quiet
            quiet[y] = word
assert len(histories)==16384
assert [i+1 for i,X in enumerate(snapshots) if len(X)==16384]==[21]
assert len(writers)==128 and set(writers.values())=={128}
assert len(quiet)==128 and len(set(quiet.values()))==8
C = [c for a,c,d in turns if d]
assert C==[15,48,63,64,79,112,127]
for y in range(128):
    assert quiet[y]==sum(((y&c).bit_count()%2)<<(6-i) for i,c in enumerate(C))
    assert Counter(quiet.values())[quiet[y]] == 16
print('c',solutions,'inputs',sum(writers.values()),'quiet words',len(set(quiet.values())))
```
