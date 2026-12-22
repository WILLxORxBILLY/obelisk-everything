# Closed exchange networks without a clock

## What is being tested

Grant binary alternating comparisons and the positive exchange a→b, changing b to a+b. That arrow names the actor and changed participant. It need not name a time direction. The exchange is an involution, so draw it as an unoriented edge joining two complete configurations. Consider finite nonempty rings through the prepared edge 0→1 of [Branch](Branch.md). A ring can be checked as simultaneous constraints. The list order used in a certificate is a traversal for checking the constraints.

At a shared configuration require the two incident exchanges to have the form x→y and y→z, in either order, with three distinct participants forming a positive triangle. The joint shares y. In one traversal the joint is a fresh handoff, since undoing x→y closes y–z. Traversing it the other way is equally admissible here. This triangle convention, the exchange law, preparation and closure are hypotheses. Bare charge and otherness do not mandate a nonempty ring.

## A trap in erasing time

Freeze the previously constructed 160 forward occurrences and forget the directions of their handoff links. Repeatedly removing vertices of degree below two leaves exactly the original 24 after ten rounds. That result depends on which occurrences were admitted before erasing the arrows.

Allow the triangle test in either direction from the outset. Here is a second ring, written in a traversal starting at the same configuration as the original.

    0→1  1→2  2→4  6→2  0→6  6→1
    1→7  2→1  0→2  2→6  6→3  1→6

The third exchange is the rejected alternative to 2→3. It lasts at most eight exchanges including itself under the original handoff rule. Now the joint between 2→4 and 6→2 shares 2, and the triangle is valid. The ring returns the comparison graph after 12 exchanges. Four laps return all charges as formal sums of the eight initial variables. The original ring takes 24 and three laps respectively. All graph configurations within each single lap are distinct. The exact formal return lengths are therefore 48 and 72. Independent initial charges realize these periods. Special dependent assignments need not have the same charge periods.

Directly by Obelisk.recovery_iff_constant_on_fibres the charges at the common fork cannot recover which third target the two completions use. A supplementary observation works on this pair exactly when it separates the completions. One bit indicating whether the third exchange shares its target at the following joint suffices. That is information about the completion, unavailable from the shared prefix alone.

## One local condition propagates globally

Require each exchange's changed participant to be shared with at least one of its two neighbors. This is invariant under reversing the traversal. Mark a joint true if the exchange on the left shares its target and false if the exchange on the right shares its target. Exactly one does. An exchange between a true and then a false joint shares its actor on both sides. Its target is uncovered. Forbidding precisely that pattern on a periodic binary sequence forces every sign equal. Conversely constant signs cover each target exactly once. Hence each participant is shared once and a consistent traversal emerges. The alternate ring has joint signs ++-- repeated three times.

Read in the consistent direction, every joint is now a forward handoff. The anchor exchange could be entered from either configuration. From the opposite configuration only 38 pointed states occur and the seventh successor layer is empty. From the original configuration the closed 160-state census and iterative sink removal leave the 24-state ring, with a unique surviving successor everywhere. Any ring must survive every removal. The checked traversal visits each survivor once. This proves uniqueness through the prepared edge up to traversal convention, starting point and repetition, under the stated hypotheses.

The ring supplies no clock, choice procedure or obligation to exist. Coverage is an extra condition on neighboring exchanges, not ordinary comparison positivity. In particular the unsupported target 4 still participates in positive triangles on both sides of 2→4. A stronger foundation would need an independent reason that being compared is insufficient and the changed participant must itself be shared.

[Lean checks](Support.lean) include the periodic sign proof, finite certificates using native_decide, and direct recovery statements. Run bash verify-support.sh. [Search](support_probe.py) reproduces the competing loop and formal charge returns.
