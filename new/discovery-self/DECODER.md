# Which readout survives finite reversible reuse?

[General Lean proof](Decoder.lean) · [Axiom log](Decoder.log) · [Source premises](REUSE.md) · [F21][F21] · [F22][F22]

## The interface being tested

V is the separating generated profile space, over two elements, of finite rank r. Every generated profile is available as an argument, including zero and sums. Histories accumulate x by the original fusion x ← x+a. This uses the algebra as its own input alphabet. It supplies a mathematical action, with no claim that all arguments physically arrive.

Ask for the accumulated query's comparison B(x,a) on the very argument a being fused. Only a single bit c is displayed. Allow **any** fixed Boolean decoding g(c,d) of the previous and next displayed bits. The decoder does not see a or hidden state. The device may have any hidden memory. All histories must work, starting at zero. The simultaneous query-and-fusion requirement and the two-sample interface are explicit hypotheses. Which of the 16 decoders is forced?

## Rigidity

Only four decoders work even irreversibly. For a positive pair p,q start at profile p. Commands 0 and q give different answers, so they reach different displayed bits. Their profiles p and p+q both compare positively with q and silently with 0. Thus each row of g must admit both values. Each row is identity or negation in its second argument. The four choices are next, negated next, XOR, and equality.

**If even the zero command is onto, only XOR and equality survive.** For either next-only rule every state following zero would have the same displayed bit. Surjectivity then makes every state display that bit, contradicting positivity. A reversible command on a finite state set is onto, also on the reachable subset closed under that command. If comparison of an observation with itself is silent, g(c,c)=0, only XOR survives. Equivalently this follows if zero input preserves the display. [Lean](Decoder.lean) proves the decoder classification for an arbitrary implementation, with no limit on hidden state.

## The forced machine

With the silent reversible decoder the next record is forced to be

    L_a(x,c) = (x+a, c + B(x,a)).

The bit can start with either convention. Choose zero. Each command is its own inverse. The detector bit comes from the comparison between the adjacent profiles themselves because B(x,x+a)=B(x,a). No nonlinear gate is needed for a fixed command in linear coordinates. Variable inputs have a different price.

Two successive commands a,b have the effect of one command a+b plus a display flip B(a,b). The three commands a,b,a+b return to the same profile while flipping the display exactly when the pair is positive. Thus the extra bit **cannot be a function of the current profile**, even with an arbitrary encoding. Every profile is reachable with both bits. Different bits are separated immediately, and equal bits with different profiles are separated by some next argument. The minimal reusable record therefore has exactly 2^(r+1) states, or r+1 bits. This is a lower bound on any implementation, attained by L. The equality decoder also needs both bits, since zero toggles its display.

A positive pair already yields the obstruction on the original four profiles. A and B compare positively, and A+B is a third available argument. Omitting some generated arguments can remove the obstruction. The conclusion concerns the alphabet, not merely the dimension.

## A literal realization for F22

Starting from (0,0), take the one-command history [x] for any generated fusion profile x. For every one-command continuation [a] the **actual final display** is B(x,a). The choice of representation x as a generated argument matters. For arbitrary histories h, the last display can have an offset. The difference between consecutive displays always returns the comparison. Neither identity asserts that every possible history literally displays its next comparison, or that an external scheduler must enact the history.

Here is an additional intrinsic identity. Write s(h) for the XOR of the arguments, and v(h) for the final bit. Then v(h) is the parity of the comparisons of every pair of positions in h. Consequently

    v(ht) + v(h) + v(t) = B(s(h),s(t)).

This is invariant under permutations of the argument occurrences. An individual trace is ordered, and its intermediate displays still depend on the order. No canonical ordering of inputs was chosen.

## Replay

From this directory with the [pinned build](../force-discovery/build.sh), run `LEAN_PATH="$build" lean Decoder.lean | diff -u Decoder.log -`. Lean 4.15.0, exit 0. The printed theorems use propext only, no sorry. Lean checks the general interface implication, loop, literal one-command realization and state separation. Counting, reachability and the all-word expansion are the accompanying mathematical arguments.

[F21]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md
[F22]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md
