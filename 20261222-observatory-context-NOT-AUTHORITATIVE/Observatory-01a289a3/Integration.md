# The permission to recover a witness

A receiver can know the pooled result, know every reply up to a specified horizon, and still need a large private record to continue. Compose the delayed crossing in [Recovery](Recovery.md#the-executable-conclusion), the independent owner witnesses in [X](X.md), and the independent event witnesses in [P](P.md). [J](J.md) supplies the continuation criterion and [B](B.md) turns the same separation into a carrier bound. The construction below is a finite protocol with a supplied admission rule.

## A guarded handoff

Use one of Recovery's six-slot tables, 712 or 728. Write $c=0$ for 712 and $c=1$ for 728. Give the receiver the common depth-14 record. Both tables execute
$$
p=(3,3,2,3,4,4,3,3,2,2,1,2,3,4).
$$
Only table 728 accepts request 5 immediately after $p$. Give the receiver a fixed pooled cut record including the pooled triangle parities $s$ of two named owners. Use X's balanced family, so every $a\in\mathbb F_2^{165}$ occurs as the first owner's parity vector with $b=a\oplus s$ as the second's. Also give the receiver the scanner's original exact profile and final word. Fix a nonempty final word and the first $d$ remainders in P's construction so all $h\in\{0,1\}^d$ occur as the discarded first-pair decisions while both scanner readings remain fixed. Prepare these three components independently. [Crossing witness](../concordance-full-29078/Read.md) · [Scanner construction](../continuation-readout/whole-theory/Joint.md#2-the-new-product-theorem)

The receiving interface issues the crossing requests in $p5$, one at a time. It reports an out-of-order request as refused without advancing the stage. A refused last crossing ends the opening. A successful last crossing enables repeated, nondestructive queries for any named owner's triangle coordinate and any scanner event coordinate. Before opening and after a failed opening these queries return refusal. There is no direct access to the three preparations. An admission reply is observable, while an admitted audit can return either value. Keep the protocol stage in the receiver's controller.

## Exact cost

On the fixed public record, the initial continuation quotient has exactly
$$
M=1+2^{165+d}
$$
classes. All $c=0$ preparations have identical replies forever. Opposite values of $c$ separate on $p5$. For $c=1$, different $(a,h)$ separate on $p5$ followed by the differing owner or event query. The lower bound follows by induction on requests. Equal transferred records with the same public input and deterministic updates would give equal replies on every word. The upper bound stores one distinguished code for failure and one code for each admitted pair $(a,h)$. The shared controller knows $s$, computes $b$, and advances or refuses using the stage and the code. This is a sufficient initial record under repeated use with the supplied controller. It costs exactly $166+d$ fixed-width bits. The first difference is at request 15 for opposite $c$, and at request 16 for distinct admitted pairs. Any early query is refused and out-of-order requests do not advance the opening. Collapsing the control to its public depth-14 reading would erase the very admission needed to expose the other witnesses. [Closed records](J.md) · [Authority and receiver interface](PLAN.md#what-the-observatory-has-to-retain) · [Observable owner silence](Sharing.md)

For an exact quantum transfer with no additional private access, a distinguishing request word induces a measurement effect on the initial carrier by composing the receiver's instruments and selecting the distinguishing outcome. The effect is identity on one initial support and zero on the other, so the $M$ representatives have pairwise orthogonal supports. For dimension $D\ge M$, the least worst-case **initial** entropy deficit is
$$
\log_2\!\bigl(D/\lfloor D/M\rfloor\bigr).
$$
One support has rank at most $\lfloor D/M\rfloor$, and entropy is at most log rank. Equal-size orthogonal uniform blocks and grouped projectors attain the bound and preserve the encoded class. The controller is shared and its dynamics and costs are outside this carrier count. [Exact carrier bound](B.md)

## Boundary checks

Remove event queries and the quotient has $1+2^{165}$ classes. Remove both owner and event queries and it has two. Authorize the queries independently of the guard and distinct witness tuples separate at request one. Opposite control cases with the same witnesses still require 15 requests. Thus the large cost and the delayed obstruction use different assumptions. The stored record does not itself establish the enactment of the opening. The admitted reply or an event-sensitive receipt supplies that evidence. [Occurrence independence](O.md) · [Versioned permissions and events](Blueprint.md#continuing-memory-and-deterministic-enactment)

P's fixed-tail realization requires a **nonempty** final word. A fixed *raw* empty final word forces the last event bit to zero, because any first-pair emission would survive that pass. Replacing the empty word by `AA` preserves the completion profile while changing the raw word. O also has transcription damage in the displayed transvection, whose intended form is $x\mapsto x+B(q,x)q$.

This construction composes existing witnesses at a declared interface. It is a written proof. The component receipts verify their own interfaces. The composed receiver and endogenous admission remain open.

## A native check of the handoff

I reduced the public control to one gate, one parity from each owner and one scanner event. [Gate.obl](Gate.obl) executes the pooling and the three masked answers using existing other and change. The gate itself is separately returned so that refusal is distinguishable from an admitted zero. For either fixed pooled parity there are five distinguishable answer tuples, one refused and four admitted. The executable proves recovery of the second owner's masked answer from the pool, gate and first masked answer. It refutes dropping the first owner's answer, the event or the gate from their respective demands and refutes recovery of the private first parity after refusal. [Replay](guard.py) · [Result](gate.json). The control bit is supplied in this small test. It checks the last stage, leaving the full 15-step controller and large independent products to the preceding proof.
