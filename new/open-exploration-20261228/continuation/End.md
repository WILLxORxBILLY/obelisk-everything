# When the distinction exists, a permanent stop is reachable

[Lean](End.lean) · [Smallest joint example](Fork.obl) · [Earlier conditional result](../generation/Local.md)

## The question and the premise

The [December question preserved in the archive](../../../3-studies/otherness/gamma-logic-01a2913b/Turns.md#L393) asks whether recursive otherness can force continuation without stipulating another available input or an obligation to continue. The [earlier prefix argument](../occurrence/README.md) leaves all permitted continuations fixed and varies which finite acts have occurred. Here we give the proposed implication a stronger test. **Even if a history is forbidden to end while a genuine change is possible, can knowing that indefinite activity is possible force indefinite activity?**

Use the [history-as-probe model](../origin/Triple.md). S consists of the distinct future rows of actual words, with the empty word 1. The same words are available from each row. Product is in execution order, Qₓ(t)=λ(xt), λ(xy)=λ(yx), λ(xx)=0. No XOR closure or finiteness assumption is needed. A word is one possible step. It counts only if it changes the future row.

* A row is **live** if some sequence of genuine changes from it is infinite. Write L(x)=1 in that case.
* A **dead** row has no such sequence. It may still change finitely many times.
* A **terminal** row cannot change even once. A maximal changing history is infinite or ends at a terminal row.

These definitions concern possible histories. Maximality is an additional test of the conclusion. The [original amendment](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) and [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) do not require it. We do not count an idle loop as activity. The corresponding statements about infinite paths and finite maximal paths also hold counting individual letters, by expanding words and deleting unchanged letters. Equality of rows is preserved by all later letters.

## The dichotomy

**If any row is dead, there is a single actual word 0 with x0=0x=0 for every x.** All its future answers are silent. Consequently every live row has both an infinite changing future and a finite maximal one. After any finite portion of any infinite changing run the *same* word can still end it.

**Proof.** If no terminal row existed, at each row there would be a changing successor. Repeated choice would witness an infinite changing path from every row, contrary to the dead row. This is an existence proof, with no choice of a designated actual path. Take a terminal row z. Then zt=z for every t, and λ(z)=λ(zz)=0. For all x,t we have

    λ(xzt)=λ(ztx)=λ(z)=0.

Thus xz and z give the same answer on every suffix. They are the same row. This proves absorption and also uniqueness. Conversely an absorbing row is terminal. From a live x the word 0 changes x since a terminal state cannot be live. The same holds at every position of an infinite changing run. □

The implication strengthens the earlier [zero from XOR closure](../origin/Triple.lean). Here a single place where activity is impossible suffices. In the infinite case we use ordinary classical choice for successive witnesses, as recorded by Lean. In a finite table a successor can simply be chosen in each row.

For any x there are just three possibilities under maximality.

| L(x) | Does any dead row exist? | Indefinite change from x |
|---|---|---|
| 0 | Yes | Impossible |
| 1 | Yes | Both outcomes occur |
| 1 | No | Every maximal changing history is infinite |

The last line has **no internal contrast** between live and dead rows. In particular nonconstant L and inevitable infinite change are incompatible. This does not say a next step is optional *under maximality*. A live state is nonterminal, so that convention already requires another change. It still permits a last change.

In the sense of [F16 force](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md), even a record containing the **entire finite past**, the exact continuation table, L itself and all derived facts at the cut cannot force indefinite activity from a live cut when L is nonconstant. Two maximal histories have the same supplied data there. More generally no finite prefix of an infinite run can certify that it will continue forever. Recording an actual future outcome or banning finite completions would change the compatible cases.

## One exact reading destroys what it diagnoses

Call c a direct reporter if one fixed word satisfies λ(xc)=L(x) on every row of the same system. It is included among the words used to define L. The following is stronger than the dichotomy.

**The first use of c takes every state to a dead state. The second takes every state to 0. From any live state both changes are genuine.**

First, the dead rows form a two-sided ideal. If xy is live, x is live by first reaching xy, omitting this step if unchanged. Also y is live. Follow the same continuation from y. If one of its changes disappeared, left multiplication by x would leave it unchanged in the original run too.

Now L(c)=λ(cc)=0 by self-silence. Therefore xc and cx are always dead. For every suffix t,

    λ(cct)=λ(ctc)=L(ct)=0.

So c² is the zero row. In fact dc=cd=0 for any dead d, by evaluating λ(dct)=L(td) and λ(cdt)=L(dt). Starting live, xc has display one and cannot be zero. Thus x → xc → 0 really is a two-change maximal history. Even reversing the interpretation of the displayed bit cannot evade this proof for a nonconstant live bit. The absorbing zero already displays zero after every word, so zero must mean dead.

This concerns a **single final displayed bit**. It does not apply to comparing displays before and after a reversible operation, computing on a response table, using a different measurement channel or reading a separately furnished status signal.

## Four rows realize the strongest fork

Use binary polynomials modulo c²=0 with all four elements actual, u=1+c and λ the c coefficient. The multiplication and possible activity are

| x | x·u | x·c | λ(x) | L(x) |
|---|---|---|---|---|
| 1 | u | c | 0 | 1 |
| u | 1 | c | 1 | 1 |
| c | c | 0 | 1 | 0 |
| 0 | 0 | 0 | 0 | 0 |

The two columns of readings λ(x), λ(xc) separate all four rows. The comparison is reciprocal and alternating with λ(1·c)=1. Repeating u alternates the first two rows forever. The last two cannot reach the first two. Thus L is computed **after** including the very actions that use it. The reporter c reads L directly. The operation u is the native [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) by c because

    xu = x + L(x)c,       λ(xu)+λ(x)=L(x).

This second method reads L by a change of answer. Repeating u restores the state exactly.

Grant an actual positive start 1 → u and an actual reversible interrogation u → 1 → u. The answer was one. Continue by u forever, or execute c twice, reaching terminal zero. Both paths use only the original two commands. The first comparison, the successful diagnosis, the complete table and every meeting through the cut are identical. Zero need not be a supplied letter.

Four rows are necessary with a direct reporter and at least one live state. Two distinct live rows lie along any infinite changing path. The dead reporter has λ(c)=L(1)=1 since live states are reachable from 1. It differs from terminal zero. [Fork.obl](Fork.obl) checks the native reversible turn and the failure of the common record to determine the future. Its products by c and its completion labels are supplied from this proof. [End.lean](End.lean) checks the general dichotomy and the two changes after a direct read.
