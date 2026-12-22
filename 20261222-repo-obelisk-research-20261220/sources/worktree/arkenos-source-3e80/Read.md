# When constant one costs no changes

Source: [ArkenOS transcript](/Users/will/Downloads/arkenos%20.obl.pdf), especially pp. 4, 10, 19–20, 35–36, 40–47 and 51. The [F17 register](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F17/text.md) already specifies finite joint access with constants and records the exception for probes that vanish together. This note concerns exact shared cost. It does not amend F22.

## The Zero-Row Theorem

Let P be a nonempty bank of jointly available Boolean probes on a finite case domain. Let T be a finite list of required Boolean outputs. Charge one per shared binary AND. Permit unlimited XOR, reuse and fanout. Count only AND gates. Write C₀ for minimum cost with no free one and C₁ with a free one. Let ∞ denote impossibility.

Append a single test case ★ where every probe and every requested output is zero, keeping all actual cases unchanged. Use a superscript + for the resulting tables. Then

    C₀(P,T) = C₁(P⁺,T⁺).

The extra row is a constraint on synthesis. It grants no runtime probe, new participant or distinguishable marker. If an existing all-zero input has a required one, the duplicate inputs now expose the conflict. If every target is zero there already, adding the row is redundant.

**Proof.** A strict circuit already vanishes on ★. In the other direction for every wire f store the centered wire f' = f XOR f(★). Its offset is a compile-time bit. Inputs remain unchanged and constants center to zero. Centering commutes with XOR. For a product, with a = f(★) and b = g(★),

    (fg)' = f'g' XOR a·g' XOR b·f'.

Each of the last two terms is either a copy or zero, chosen at compile time. Only f'g' requires a change. Retain this result for all consumers. Required outputs already have zero offset, so this recovers them all. Zero itself can be formed as other(p,p). This proves both inequalities, including the impossible case.

[Center.lean](Center.lean) formalizes the elimination direction for arbitrary banks via inductive free expressions and successive shared gates. Its premise on the input bank holds by taking the same bank when inputs vanish at ★. [Lean log](center.log). The easy extension direction is the zero-preservation induction also checked in [Strict.lean](../compose-audit-3e80/Strict.lean).

## A sharp separation

Supply n≥1 bit probes on every nonzero n-bit vector. Require the constant-one answer. The affine budget is zero. Appending ★ makes the requested table OR of n bits. The strict budget is exactly n−1. An OR fold uses x XOR y XOR xy at each join. The top monomial in OR has degree n because OR = 1 XOR ∏(1 XOR xᵢ) in Boolean algebra. A shared circuit with m products has degree at most m+1. To see this, write its output as an affine form in inputs and gate outputs. Substitute product gates in reverse order, reducing repeated variables by idempotence before each substitution. Each monomial contains the next gate symbol at most once. Replacing it by a product of two affine forms increases degree by at most one. This proves the lower bound even with sharing.

[Restricted.obl](Restricted.obl) and [Origin.obl](Origin.obl) test n=3. The latter tests both sides of the two-change threshold. The runtime and the mathematical degree argument are separate evidence.

## Composition

Apply the test to the whole jointly requested output list. Separately optimizing components need not preserve optimal shared cost. The transformation preserves truth tables on the supplied cases. It can change the derivation tree and intermediate values. For execution contracts exposing those values, include each observation that must survive and check successor permissions separately. The transcript distinguishes response, profile and derivation on pp. 46–47, then rolls back the proposed memory sections on p. 51. A synthetic proof row is no new native state.

## Certificate audit

Both runtime checks passed. Origin.cert.json covers the exhaustive rejection of one gate and the successful two-gate output. Restricted.lean failed strict Lean due to the unused argument x of a constant function. RestrictedFixed.lean changes only that binder to _x. It passes under the same flags. The original failure is in compiler-original.log. No compiler files were edited. The general centering theorem was separately checked in Lean 4.36.0. Use bash check.sh to replay.
