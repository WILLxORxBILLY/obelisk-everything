# How rounds may be spread over time (written argument, not in Lean)

Setting: sign rule "every word squares to -1", so S = iH with H Hermitian. Write d = half of (S A - A S). The run gives the terms A, d A, d d A, ...
A time rule gives round n the weight a_n(t): U_t = sum of a_n(t) d^n. It must work for every system, also when all couplings are scaled by a rational number.

Conditions:
1. Nothing happens when nothing is there: a_0 = 1. And U_0 changes nothing.
2. No moment is special: moving for s and then for t is moving for s + t. U_t depends on t continuously.
3. Products survive: moving A and B and then combining them is combining them and then moving. (Compare step 44: the rule *turn by q* is carried to the rule *turn by the relabelled q*.)

Claim: with two or more pairs, a_n(t) = (c t)^n / n! for one number c. With one pair, more rules survive.

Argument:
- Scale the couplings by u. Then d becomes u d. On a system with a nonzero energy gap, condition 2 for all rational u says a(t + s; x) = a(t; x) a(s; x), where a(t; x) = sum of a_n(t) x^n. With continuity, a(t; x) = exp(t g(x)), g(x) = c1 x + c2 x^2 + ...
- Take three energy levels with gaps p > 0 and q > 0 in a row, and the tables E_12, E_23, E_13 = E_12 E_23. They are carried by d with factors ip/2, iq/2 and i(p + q)/2. Condition 3 gives g(i u (p + q)/2) = g(i u p/2) + g(i u q/2) for all rational u. So ck ((p + q)^k - p^k - q^k) = 0 for each k. For k = 2 or more the bracket is positive, so ck = 0.
- Three levels in a row need more than one pair. One pair has two levels, so only gaps p, 0 and -p occur, and every odd g survives.

Numerical check (timerule.py): among g up to x^6, one free number is left with two pairs, three with one pair.
Earlier work: `3-studies/otherness/earlier/Obeliskal-Theory/notes/proofs.md` line 311 shows that a differentiable one-parameter group that keeps products has a generator K, and says "A choice of clock and units has entered the calculation."
