# If histories themselves are the probes

[Formal result](Triple.lean) · [Two smallest examples](Plane.obl) · [Classification](Laws.md) · [Independent search](Algebras.py)

## Test the identification directly

[F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) turns a history h into the query Qₕ(t) = v(ht). Here v is one binary view and ht means run h followed by t. [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) asks about the converse. It explicitly allows considering encodings of probes. I am testing a particularly strong version in which there is **no separate encoding**. Every probe is a word in the same actions. The very same word has the two roles of history and probe.

Take all finite words including the empty word ε. Assume the comparison D(h,t)=v(ht) is reciprocal and self-silent, as required by F2 if the identification is made. Thus v(ht)=v(th) and v(hh)=0. Assume some comparison is positive. Ask for F4 closure **as histories**. For any h,k there is an actual word in this language whose entire row equals Qₕ XOR Qₖ. This is realizability, without claiming the word has already been run. Total words, one view, use of the same word in both roles and full closure are all hypotheses of this test. None is a new requirement on the register.

There are two consequences that point in different directions.

## Repetition forces a distinction

For every h with v(h)=1 choose k with Qₖ = Qₕ + Qε. Existence follows by closure. Then

| Number of consecutive uses of each word, starting from ε | h | k |
|---|---|---|
| One | 1 | 1 |
| Two | 0 | 0 |
| Three | b | 1−b |

Here b may be either bit. The distinction on the third use is forced. Also v(hk)=1, so these are genuinely different words in meaning. This is a comparison of the two **repetition experiments**. Other probes can distinguish h from k earlier.

**Proof.** The defining equation is v(kt)=v(ht)+v(t) for every t. A cyclic rotation of a word leaves its view unchanged, by reciprocity at that cut. In bits,

    v(kkk) = v(hkk) + v(kk) = v(khk)
           = v(hhk) + v(hk)
           = v(khh) + v(kh)
           = v(hhh) + v(hh) + v(hh) + v(h)
           = v(hhh) + v(h).

The first and second rows follow by taking t empty and using self-silence. Only the indicated mate needs to be realizable to prove the identity. [Lean](Triple.lean) also proves that swapping h for any representative with its same future row cannot change this three-use answer. No finite bound or memory model is involved.

Thus the hypothetical self-representation would contain a way to tell apart the two members of every pair Qₕ, Qₕ+Qε with v(h)=1 by a common instruction, namely repeat whichever one is supplied three times. [The classification](Laws.md) proves that the underlying comparison space with the origin fixed cannot decide which member gives 1. That decision is real additional information about composition.

## Completion forces an absorbing silent future

Closure includes Qₕ + Qₕ. Some word z must therefore satisfy v(zt)=0 for every t. By reciprocity, **v(pzt)=0 for every p and t**. Every occurrence of z anywhere silences this view forever. The word cannot be empty because a positive comparison exists. This is a claim about the specified view. Other physical variables and other views could remain active.

Consequently:

* If every word can be undone from its endpoint, full closure is impossible. After z one could otherwise return to the origin and get a positive answer. In particular total F18 turns alone cannot implement this full identification. The same argument works without reciprocity for a zero row reached directly from the origin.
* If a single run is required to visit **all** these query meanings, it must hit the silent one. Every positive answer must precede the first such visit. A run cannot realize everything and continue to give positive answers arbitrarily late in this same view.
* Never issuing z remains an option in some realizations. Representing all words is much weaker than performing all of them. The result does not exclude another formulation involving a proper subset of probes, partial operations, an external encoding, or tests of a record different from the history itself.

## The nonlinear limit

One cannot also identify every F9 product with a row on that same completed domain. Take histories a,b with D(a,b)=1 and a word c for the sum of their rows. Symmetry gives D(t,c)=D(t,a)+D(t,b) for **every** t. Yet the pointwise product of rows a and b is zero on a and b and one on c. No history has this row. This obstruction uses just the positive triangle. It is compatible with [the earlier majority construction](../occurrence/Majority.md), which uses a different probe domain and observation.

## What this resolves

Even if the entire linear query grammar is already representable by histories, comparison alone leaves their composition underdetermined. Also the proposed identification creates a route to permanent silence, so it cannot serve as a general argument for indefinite positive enactment. Neither conclusion rests on denying a first witnessed event.
