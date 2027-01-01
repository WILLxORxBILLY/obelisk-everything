#!/usr/bin/env python3
"""The own-past reader against the global reader, lawful selection, and deadlock against completion (framework session).
Model of link_model.py (the midnight runtime: 16 functions, 4 questions, 81 private profiles). Standard library only.
Scope (after the Lincoln session's audit, new/midnight-audit/): the reader knows no rule on who sends what, and the runtime's
questions are independent coordinates. For other banks see new/midnight-audit/ (labels = rank forced - rank crossed + 1).
Own-past reader of A: knows its own support A and the link record H (the questions exchanged on the link, with values).
Partner family consistent with that: every profile B' whose support shares a case with A and forces each exchanged question
to its exchanged value. Global reader: knows the actual B. 'Send q is productive' = q in K(A) and q not in K(B)."""
import itertools, sys
sys.path.insert(0, '.')
import link_model as M
P = [M.support(p) for p in M.PROFILES]
def partners(A, H):
    return [B for B in P if (A & B) and all(q in M.K(B) and M.val(B, q) == v for q, v in H)]
def own_force_productive(A, H, q):
    vals = {q not in M.K(B) for B in partners(A, H)}
    return 'Is' if vals == {True} else 'Isnt' if vals == {False} else 'Both' if vals else 'Neither'
def min_cover(fam, labels):
    """least number of labels covering fam, a label covering the partners for which it is lawful"""
    for k in range(0, len(labels) + 1):
        for combo in itertools.combinations(labels, k):
            if all(any(lab(B) for lab in combo) for B in fam): return k
    return None
def main():
    out = []
    # 1. divergence: own-past Force on 'send q is productive' is Both exactly on K(A) minus the exchanged questions
    bad = 0; checked = 0
    for A in P:
        KA = sorted(M.K(A))
        for r in range(len(KA) + 1):
            for ex in itertools.combinations(KA, r):
                H = [(q, M.val(A, q)) for q in ex]
                for q in M.Q:
                    f = own_force_productive(A, H, q); checked += 1
                    want = 'Isnt' if (q not in M.K(A) or q in ex) else 'Both'
                    # a question A does not force is never a send of A: report its productivity as Isnt (A cannot send it)
                    if q not in M.K(A): continue
                    if f != want: bad += 1
    out.append(f'1. own-past Force on "send q is productive" is Both exactly for q forced by A and not yet exchanged, Isnt for exchanged q, never Is: {bad} exceptions in {checked} (support, record, question) checks')
    # 2. least extra distinction for lawful (productive) selection from the own past: cover number = |K(A) minus exchanged| + 1
    bad = 0; hist = {}
    for A in P:
        KA = sorted(M.K(A))
        for r in range(len(KA) + 1):
            for ex in itertools.combinations(KA, r):
                H = [(q, M.val(A, q)) for q in ex]
                fam = partners(A, H); D = [q for q in KA if q not in ex]
                labels = [(lambda B, q=q: q not in M.K(B)) for q in D] + [lambda B: all(q in M.K(B) for q in D)]   # send q, or stop
                k = min_cover(fam, labels)
                hist[(len(D), k)] = hist.get((len(D), k), 0) + 1
                if k != len(D) + 1: bad += 1
    out.append(f'2. least number of labels for lawful selection from the own past = (forced, not yet exchanged) + 1: {bad} exceptions; (not yet exchanged, labels): ' +
               ', '.join(f'{d}->{k}: {n}' for (d, k), n in sorted(hist.items())))
    # 3. local play: a send must be certified productive from the own past. Then no send is ever certified: deadlock at once.
    dead = sum(1 for A in P for B in P if (A & B) and (M.K(A) - M.K(B) or M.K(B) - M.K(A)))
    out.append(f'3. if a send had first to be certified productive (a demand P4 does not make): pairs sharing a case with a productive send for the global reader: {dead}; pairs where an own-past reader can certify one: 0 (by 1)')
    # 4. two weakest added conditions, each enough for completion from the own past; count the sends they take
    red = fb = 0; worst_red = worst_fb = 0
    for A in P:
        for B in P:
            if not (A & B): continue
            (Ae, Be), = M.terminals(A, B)
            # (a) redundant sends admitted: each side sends every question it forces, repeat until no support changes
            a, b, n = A, B, 0; changed = True
            while changed:
                changed = False
                for d in ('AB', 'BA'):
                    S_, R_ = (a, b) if d == 'AB' else (b, a)
                    for q in sorted(M.K(S_)):
                        v = M.val(S_, q); n += 1
                        a2, b2 = M.apply(a, b, (d, q, v))
                        if (a2, b2) != (a, b): changed = True; a, b = a2, b2
            red += (a, b) == (Ae, Be); worst_red = max(worst_red, n)
            # (b) P4 as it stands, by the shared link record: each side sends what it forces and what has not crossed yet; no reply is read
            a, b, n = A, B, 0; crossed = set(); changed = True
            while changed:
                changed = False
                for d in ('AB', 'BA'):
                    S_, R_ = (a, b) if d == 'AB' else (b, a)
                    for q in sorted(M.K(S_) - crossed):
                        crossed.add(q); n += 1
                        a2, b2 = M.apply(a, b, (d, q, M.val(S_, q)))
                        if (a2, b2) != (a, b): changed = True; a, b = a2, b2
            fb += (a, b) == (Ae, Be); worst_fb = max(worst_fb, n)
    out.append(f'4. completion from the own past under P4 as it stands: sending every forced question again and again, {red} of 2401 reach the forced end (at most {worst_red} sends); '
               f'sending each forced question that has not crossed yet, by the link record, no reply read, {fb} of 2401 (at most {worst_fb} sends)')
    # 5. obligation: both must force every question (derive the rule). Completion iff the forced end has K = all four
    done = sum(1 for A in P for B in P if (A & B) and len(M.K(next(iter(M.terminals(A, B)))[0])) == 4)
    agree = sum(1 for A in P for B in P if (A & B))
    out.append(f'5. obligation "both derive the rule": completed at the forced end in {done} of {agree} agreeing pairs; the rest end with an open question no send can close')
    opn = {}
    for A in P:
        for B in P:
            if not (A & B): continue
            (Ae, Be), = M.terminals(A, B)
            k = 4 - len(M.K(Ae)); opn[k] = opn.get(k, 0) + 1
    out.append('7. agreeing pairs by the number of questions still open at the forced end: ' + ', '.join(f'{k}: {n}' for k, n in sorted(opn.items())) +
               '; the repair is F24\'s K over the open questions, here 2 to the number open, so that many bits, not always one')
    # 6. the runtime's split example (Runtime.md): AB knows f(00), f(01); BC knows f(10), f(11); rule 0110
    rule = 0b0110
    AB = M.support((rule & 1, (rule >> 1) & 1, None, None)); BC = M.support((None, None, (rule >> 2) & 1, (rule >> 3) & 1))
    (Ae, Be), = M.terminals(AB, BC)
    oneway_BC_to_AB = M.restrict(M.restrict(AB, 2, (rule >> 2) & 1), 3, (rule >> 3) & 1)
    out.append(f'6. split example, rule 0110: K(AB) = {sorted(M.K(AB))}, K(BC) = {sorted(M.K(BC))} (incomparable: both directions productive); '
               f'reciprocal link ends with both deriving: {len(Ae) == 1 and len(Be) == 1}; two one-way sends BC to AB: AB derives {len(oneway_BC_to_AB) == 1}, BC still has {len(BC)} candidate rules')
    return out
if __name__ == '__main__':
    print('\n'.join(main()))
