# When must recovery leave a record?

## The Clean Reading Theorem

For any retained state x and binary reading b(x), the map (x,r) ↦ (x,r XOR b(x)) is its own inverse. With a blank r it recovers the reading. With r=b(x) it returns r to blank. No outside coordinate is needed. For an internal encounter take x to include the two charges and b their comparison. If only positive comparisons are legal, use a varying reading of the encounter registers instead. The argument requires the reading to be implementable. It exhibits a possible reversible law and makes no claim that every physical model permits it.

In the earlier echo model, add a local bit h to the two participants (a,r),(b,s). Starting with r=s=0, perform the simultaneous additions r←r+b and s←s+a, then h←h XOR B(a,r), then repeat the simultaneous additions. The result is (a,0),(b,0) and h XOR B(a,b). The interaction was two-way and the temporary records were cleared. The whole three-step sequence is an involution. For an actual history bit determined by r, one may instead copy B(a,r) to h before undoing the encounter. Then h retains that history. Erasing h too requires accounting for which histories are still possible.

## The Conditional Export Theorem

On a finite set X of allowed preparations fix the complete desired controlled output f(x). Include the controller, clock, branch choices and all retained records. Let each input be compatible with the same r initial outside states. For an injective global process with distinguishable product coordinates, the smallest outside output alphabet has size

    r × max_y |{x : f(x)=y}|.

Fix y. Every pair consisting of a preimage and an outside preparation must give a different outside answer. Conversely enumerate those pairs within each fiber, reusing indices for different y. This is an injection on the promised domain. On an equal finite ambient state space it extends to a permutation by matching unused inputs to unused outputs. This construction assumes unrestricted reversible maps. A system with extra conservation laws can require more.

When r=1 a constant outside answer is possible exactly when f is injective. For r>1 an injective f permits leaving the outside unchanged. The count is conditional on y. Joint knowledge of y and the outside index can recover the input. The outside index alone need not identify it across different y. For correlated starting conditions count only allowed pairs in each fiber. Existing outside copies can already account for the differences.

A physical record beyond control requires a specified cut and distinguishable outside alternatives. If the outside was fixed and the final controlled states coincide, injectivity forces different outside states. With a protected outside reading no later controlled operation alone can merge those histories. No claim is made that accessible degrees of freedom must become inaccessible. Equality of quantum marginals would be weaker than equality of complete classical coordinates. For example (|00⟩ ± |11⟩)/√2 are orthogonal with identical reduced states on both sides.

## The Reset Lifetime Theorem

Let U be a fixed permutation of a bit and N reservoir states. Each round supplies an arbitrary bit, demands a zero at the output, and carries the reservoir forward. All persistent auxiliary devices belong in the reservoir or must return to the same fixed state. Let S_n contain the starting reservoir states that work for every n-bit input sequence. S_0 is the whole reservoir. Under U both inputs from S_(n+1) must land in {0} × S_n. Injectivity gives

    2 |S_(n+1)| ≤ |S_n|,     |S_n| ≤ floor(N / 2^n).

This is a preparation count, not a probability unless the starting state is sampled uniformly. It assumes unrestricted fresh inputs. Repeatedly clearing the same computable copy violates that independence assumption.

Sharpness holds simultaneously at every n. Number reservoir states from 0 to N−1 with N positive. Map (b,e) to quotient and remainder of 2e+b upon division by N. The integer ranges bijectively over 0 through 2N−1. As long as no output one occurs, the state after j steps is 2^j e plus the integer encoded by the j incoming bits. The worst case is all ones. Thus success for all n steps is equivalent to 2^n(e+1) ≤ N. Exactly floor(N / 2^n) states qualify. No external step counter is needed.

## The Directional Preparation Theorem

For N=512 the optimal permutation shifts nine bits left and appends the input. Its inverse shifts right and prepends the input. For 0 ≤ n ≤ 9 the forward device needs n initial leading zeros, the backward device n trailing zeros. Each accepts 2^(9−n) preparations, and exactly 2^max(9−2n,0) work in both directions. Beyond nine neither can guarantee reset. The two experiments each demand zero outputs with arbitrary inputs. Reversing a particular successful trajectory instead supplies its zero outputs in reverse order and recovers the original bits.

A preparation with zeros at one end and a one at the other selects a direction for this task. A closed permutation over all states does not select that preparation. No global thermodynamic arrow follows.

## Reproduction

Run ./check.sh /path/to/built/obelisk-v6 and python3 verify.py. Recovery.lean verifies clean reading and echo, the constant-outside implication, fixed-output capacity and attainability as an injection, binary history capacity, and the recursive lifetime bound. Fiber assembly, the optimal permutation and directional counts are proved above on paper. The Python checks exhaust every permutation for N=1 through 4 and test the construction through N=1024. Open reset.html locally for a vector view. test.cjs uses Playwright and macOS Chrome to check both layouts and render reset.png.
