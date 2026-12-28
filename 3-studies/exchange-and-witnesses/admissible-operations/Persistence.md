# Can otherness survive without a preservation axiom?

**Yes under a composition law and genuine dependence on both inputs.** In the completed model, there is also a way to decide the issue from one experimental bit. Neither route gets dynamics from a static table alone.

## What is being assumed

Keep the [binary completion](README.md) with nondegenerate alternating comparison B. Write q ▷ x for a deterministic active charge produced by a controller q and active target x. Require independence of names under every comparison automorphism. This is a rule on charges with no preferred axes or additional memory. We do not assume injectivity, linearity, preservation of comparisons or even that both inputs matter.

There are at most nine rules. By [confinement](../Otherness-Propagation/README.md), the output belongs to the span of its inputs. Indeed every mathematical shear along a direction silent to both inputs fixes them, hence fixes their output. The common kernel argument in the [previous proof](README.md) gives the span claim. Thus q ▷ q = q. On distinct inputs the answer is controller C, target T or sum A. There is one choice p for positive pairs and one choice s for silent pairs.

Here is why those choices are uniform, including in infinite dimension. First align the controller by the transitivity argument in the previous proof. With q fixed, any two distinct candidate targets u,v of the same type can be interchanged by the shear along u+v if they pair positively. Otherwise choose w with B(q,w)=0 and B(u,w)=B(v,w)=1. These equations are consistent because the only possible nontrivial dependence among the distinct active inputs is q=u+v, which gives 0=1+1. Nondegeneracy transfers these dependencies exactly to the rows. Use the two shears along u+w and w+v. Both fix q. They carry u to w and w to v. Thus no hidden choice of pair remains.

## Route 1 · An interaction can itself be transported

Consider the proposed requirement

    q ▷ (x ▷ y) = (q ▷ x) ▷ (q ▷ y).

It says that changing the result agrees with changing both participants and then interacting. This is left self-distributivity. It is an additional physical or compositional claim if q is actually applied. Independence of names only covers changes already known to be symmetries. Treating execution as a renaming would beg the question.

**Theorem.** Under this requirement the only rules are always return the controller, always return the target, or exchange. Hence if changing each input can affect the answer with the other fixed, the exchange is forced.

**Proof.** Take B(q,x)=1 and a nonzero z silent to both. Use y=z and y=q+z as two tests. Encode q,x,z by 1,2,4 with addition by XOR. Each entry below lists the left and right outputs.

| s | p | y = 4 | y = 5 |
|---|---|---|---|
| C | C | 1,1 | 1,1 |
| C | T | 2,1 | 1,1 |
| C | A | 3,2 | 6,2 |
| T | C | 4,4 | 1,5 |
| T | T | 4,4 | 5,5 |
| T | A | 4,4 | 6,6 |
| A | C | 1,4 | 1,5 |
| A | T | 6,5 | 4,6 |
| A | A | 7,6 | 6,7 |

Only three rows pass both. Alternatively, for y=5 alone, agreement at any output other than q or y forces exchange. If there is no z, the positive plane exhausts the space, so the three positive-pair choices already give exactly those three rules.

Both projections obey the law. The remaining rule is

    F_q(x) = x + B(x,q)q.

When expanding B(F_q(x),F_q(y)), the two cross terms cancel and the term containing B(q,q) vanishes. Thus every comparison survives. Linearity and preservation then give F_q(F_x(y)) = F_{F_q(x)}(F_q(y)), proving sufficiency. Repeating F_q restores x. This recovers the [moving reference result](../charge-identity/README.md) along arbitrary common sequences. A fixed external probe can still change its reading.

The exchange and self-distributive structure have established prior art in [Navas and Nelson, On symplectic quandles, §§2–3](https://arxiv.org/pdf/math/0703727) with the argument order reversed. The calculation here asks which anonymous rules survive before bijectivity is assumed. No novelty claim is made.

## Route 2 · One bit after two interactions

Take four active charges q,x,y,t with all six mutual comparisons positive. Use x on y, then q on the result. Leave t untouched. Read

    B(t, q ▷ (x ▷ y)).

**A zero is equivalent to the exchange rule on the entire space** under the starting assumptions. No self-distributivity hypothesis is needed here.

* If p is C or T, both steps select inputs and the answer is positive.
* Thus a zero forces p=A. Now x+y is silent to q and t. It differs from q because t distinguishes them.
* On the second step the possible outputs q, x+y, q+x+y read 1, 0, 1 respectively. Only s=T survives.

Conversely the exchange yields zero. One interaction with one final reading cannot identify this rule in the nine-rule class, even if the entire output is read, since it visits only one pair type. This proves minimal depth for a single sequential trial from fixed inputs. A positive reading rejects exchange but leaves eight possibilities.

The four charges exist in every dimension at least four. Choose two mutually orthogonal positive planes with bases (a,b) and (c,d). Use a,b,a+b+c,a+b+d respectively. In the binary plane there are only three active charges. For distinct q,x use the third t=q+x. A zero on B(t,q ▷ x) singles out exchange in one interaction.

## Why the premises matter

* The static table permits either projection. Even imposing dependence on both entries and reversibility allows s=A,p=T. This flips every distinct silent target by adding q. The first test gives 6 versus 5. For q=1 use 4,10 in the paired basis (1,2),(4,8). Their positive comparison becomes zero on 5,10.
* Without independence of names, permit the ordinary turn only at controllers 1 and 2 and identity elsewhere. The four-charge trial with 1,2,7,11 still passes. This even preserves comparisons, yet the menu is different. To break preservation too, replace the rule at controller 4 by the silent flip above with axis 4. The pair 1,10 goes to 5,10 and loses its positive comparison.
* If active inputs may always return zero, the constant zero rule passes the single reading. Active closure matters.
* The test is a prediction. No independent experimental bit was supplied. Computing the bit using the assumed exchange would be circular evidence for selecting it.

[Lean checks](Probe.lean) prove the nine-case table classification and the one-bit decision on the specified representative, using only Lean Std. The reduction to nine rules and the general-dimensional arguments are written proofs. Run `bash verify-probe.sh` for the [verification log](probe.log).
