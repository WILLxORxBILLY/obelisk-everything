#!/usr/bin/env python3
"""Exhaustive checks for the midnight link theorem (framework session, Jan 1, 2027). Standard library only.
Model: the sovereign runtime of the Dec 20-21 midnight foundation (conversation/main.md, Dec 21 00:40 UTC, sections IV-VIII;
house-29203/network/sovereign/Runtime.md, Admission.obl). Cases X: the 16 Boolean functions f on two bits. Questions Q: the
value at each input 00, 01, 10, 11. An expression holds a nonempty support U (its open cases). A private answer profile is a
word in {free, 0, 1}^4; its support is every f agreeing with it where it is forced (81 profiles).
Force (F16) on U: Infeasible, Forced0, Forced1, Free. K(U) = questions forced on U.
A send s->r on q (Admission.obl: allowed, shared, forced, accepts): the sender forces q to v; the receiver accepts iff some case
of its support answers v; the receiver restricts to q = v; the sender is unchanged (Runtime.md)."""
import itertools, sys
X = list(range(16))                          # f as a 4-bit table: bit i = f(input i), inputs 00,01,10,11
Q = range(4)
ask = lambda q, f: (f >> q) & 1
def support(prof): return frozenset(f for f in X if all(p is None or ask(q, f) == p for q, p in enumerate(prof)))
PROFILES = [p for p in itertools.product([None, 0, 1], repeat=4)]
assert len(PROFILES) == 81
def force(U, q):
    vals = {ask(q, f) for f in U}
    return 'Infeasible' if not vals else ('Free' if len(vals) == 2 else ('Forced%d' % vals.pop()))
def K(U): return frozenset(q for q in Q if force(U, q).startswith('Forced'))
def val(U, q): return next(iter({ask(q, f) for f in U}))
def accepts(R, q, v): return any(ask(q, f) == v for f in R)
def restrict(R, q, v): return frozenset(f for f in R if ask(q, f) == v)
def moves(A, B, productive=False):
    """committable sends in the joint state (A, B); each is (direction, q, v)"""
    out = []
    for d, (S, R) in (('AB', (A, B)), ('BA', (B, A))):
        for q in K(S):
            v = val(S, q)
            if accepts(R, q, v) and (not productive or q not in K(R)):
                out.append((d, q, v))
    return out
def apply(A, B, m):
    d, q, v = m
    return (A, restrict(B, q, v)) if d == 'AB' else (restrict(A, q, v), B)
def terminals(A, B, productive=True, memo=None):
    """every end state of a maximal run of committable sends (productive only by default), over every order"""
    if memo is None: memo = {}
    key = (A, B)
    if key in memo: return memo[key]
    ms = [m for m in moves(A, B) if apply(A, B, m) != (A, B)] if productive else moves(A, B)
    res = frozenset([(A, B)]) if not ms else frozenset().union(*(terminals(*apply(A, B, m), productive, memo) for m in ms))
    memo[key] = res
    return res
def main():
    out = []
    P = [support(p) for p in PROFILES]
    # 1. the midnight section VIII table, by the existing transfer rule and requiring a new answer
    for productive, name in ((False, 'existing transfer rule'), (True, 'requiring a new answer')):
        c = {'neither': 0, 'A->B only': 0, 'B->A only': 0, 'both': 0}
        for A in P:
            for B in P:
                ms = moves(A, B, productive)
                ab = any(m[0] == 'AB' for m in ms); ba = any(m[0] == 'BA' for m in ms)
                c['both' if ab and ba else 'A->B only' if ab else 'B->A only' if ba else 'neither'] += 1
        out.append(f'1. over all 6,561 ordered pairs, {name}: ' + ', '.join(f'{k} {v}' for k, v in c.items()))
    # 2. direction theorem: productive A->B sends are exactly K(A)\\K(B); unique direction iff strict containment
    bad = 0
    for A in P:
        for B in P:
            prodAB = {m[1] for m in moves(A, B, True) if m[0] == 'AB'}
            if prodAB != set(K(A) - K(B)): bad += 1
            ab = bool(prodAB); ba = bool({m[1] for m in moves(A, B, True) if m[0] == 'BA'})
            if (ab != ba) != (K(A) < K(B) or K(B) < K(A)): bad += 1
    out.append(f'2. productive sends = K(sender) minus K(receiver), and one direction only iff strict containment: {bad} exceptions in 6,561 pairs')
    # 3. refusal: never when the two supports share a case; a refused send means both force q oppositely
    ref_agree = ref_other = 0; agree = 0
    for A in P:
        for B in P:
            common = bool(A & B); agree += common
            for d, (S, R) in (('AB', (A, B)), ('BA', (B, A))):
                for q in K(S):
                    v = val(S, q)
                    if not accepts(R, q, v):
                        if common: ref_agree += 1
                        if not (q in K(R) and val(R, q) != v): ref_other += 1
    out.append(f'3. {agree} of 6,561 pairs share a case; refusals there: {ref_agree}; refusals not of the form "both force q oppositely": {ref_other}')
    # 4. the shared link's end is forced when the supports share a case; the act is not
    memo = {}; conf = multi = nonconf = 0; disagree_pairs = 0; examples = []
    for A in P:
        for B in P:
            T = terminals(A, B, True, memo)
            first = [m for m in moves(A, B, True)]
            if A & B:
                conf += (len(T) == 1); multi += (len(T) == 1 and len(first) >= 2)
            else:
                disagree_pairs += 1
                if len(T) > 1:
                    nonconf += 1
                    if len(examples) < 1: examples.append((A, B, T))
    out.append(f'4. pairs sharing a case whose every maximal productive run ends in one state: {conf} of {agree}; of these, with two or more productive first sends: {multi}')
    out.append(f'   pairs with no common case: {disagree_pairs}; of these, where the order of sends changes the end state: {nonconf}')
    # 5. the end state when the supports share a case: both force the same questions, and they are the least fixed point
    bad = 0
    for A in P:
        for B in P:
            if not (A & B): continue
            (Ae, Be), = terminals(A, B, True, memo)
            if K(Ae) != K(Be): bad += 1
            # least fixed point from the common world: apply every available send (redundant too) until nothing changes
            x0 = min(A & B); C = set(); changed = True; a, b = A, B
            while changed:
                changed = False
                for d, q, v in moves(a, b):
                    if (d, q) not in C:
                        C.add((d, q)); a, b = apply(a, b, (d, q, v)); changed = True
            if (a, b) != (Ae, Be): bad += 1
    out.append(f'5. at the forced end both expressions force the same questions, and the end equals the least-fixed-point closure: {bad} exceptions')
    # 6. backreaction: a received answer changes which later sends are productive; direction can turn round
    flips = 0
    for A in P:
        for B in P:
            if not (A & B): continue
            for m in moves(A, B, True):
                a, b = apply(A, B, m)
                before = {x[0] for x in moves(A, B, True)}; after = {x[0] for x in moves(a, b, True)}
                if m[0] == 'AB' and before == {'AB'} and 'BA' in after: flips += 1; break
    out.append(f'6. pairs sharing a case where only A can give a new answer, and one such answer makes B able to give one back: {flips}')
    # 7. recursive causal game, intervention by omission (Runtime.md: "The intervention view omits each attempted event"):
    #    forbid one send for ever and play to the end; is the forced end changed?
    nec = red = 0
    for A in P:
        for B in P:
            if not (A & B): continue
            (Ae, Be), = terminals(A, B, True, memo)
            cands = set((d, q) for d, (S_, R_) in (('AB', (Ae, Be)), ('BA', (Be, Ae))) for q in K(S_))
            for (d0, q0) in cands:
                a, b = A, B; changed = True
                while changed:
                    changed = False
                    for m in moves(a, b, True):
                        if (m[0], m[1]) == (d0, q0): continue
                        a, b = apply(a, b, m); changed = True; break
                if (a, b) != (Ae, Be): nec += 1
                else: red += 1
    out.append(f'7. intervention: of the sends committable at the forced end (over all agreeing pairs), forbidding one changes the end for {nec} and not for {red}')
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
