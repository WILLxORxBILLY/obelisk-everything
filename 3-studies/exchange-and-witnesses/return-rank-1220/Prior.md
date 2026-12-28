# What changed since December 17?

[Earlier count proof, sections 1–2](</Users/will/.codex/visualizations/2026/12/17/01a28206-9d02-7413-a046-40832989c066/born/Proof.md>) · [Current proof](Result.md) · [December 12 grouping theorem](../forcing/grouping/README.md)

Session 01a28206, record 5986, already gave W(m,n)=(m−n)², the interference term 2ab, the fourth-power control and the connection to third-order interference. In that study, histories inside a bundle were identified by counts. Comparing the odds for a reference tag under a four-port crossing gave W(m+1,n)+W(m,n+1)=2W(m,n)+2. Recovery after two crossings forced W(2,2)=0. The new proof assumes one ordered zero directly. It uses pairwise sufficiency instead of the reference-tag experiment and derives order blindness. It does not establish the probability normalization or make the pairwise sufficiency requirement inevitable.

## Why order matters to the earlier recurrence

Lift just the earlier scalar recurrence to ordered words, F(w+)+F(w−)=2F(w)+2. Keep nonnegativity, equal units, invariance under global sign reversal and even every balanced zero. These alone no longer suffice.

Write s for net count. Let h be zero except below these four prefixes. On words starting +++ set h=s/6, on words starting ++− set h=−s/2. On the two sign-reversed prefixes define h by global sign reversal of the word. Take F=s²+h.

Within a prefix the two new values of s are s+1 and s−1, so h averages to its old value. At ++ the two child corrections are 1/2 and −1/2. At −− the same cancellation holds. Everywhere else above the prefixes both corrections vanish. Thus the lifted recurrence holds everywhere. The bound |h|≤|s|/2 preserves nonnegativity and exactly the balanced zeros. But F(++−)=1/2 and F(+−+)=1 despite identical counts. The new three-block test fails already on (+,+,−). Its required result for ++− is 4+0+0−3=1.

This counterexample concerns the count recurrence transplanted to words. It does not contradict the earlier proof on its actual domain. It isolates what the extension buys. The single-zero minimum in the new study is a minimum within a class of tests that specify one word value, with the three-block rule held fixed. It is not a minimum number of axioms or operations for the whole theory.
