# Can an encounter leave its own orientation?

[Lean proof](Orientation.lean) · [Native enumeration](orientation.py) · [Full replay](orientation.log) · [Two-pair limit](INTRINSIC.md)

## The distinction between a directed event and a directed initial state

If a relabelling g commutes with an injective update U, then g(Ux)=Ux iff g(x)=x. This is Orientation.stabilizer. Thus no deterministic, reversible, fully symmetry-respecting update chooses a distinguished participant from an exactly symmetric complete input. Including the interaction itself in the input matters. A directed action can leave its direction readable in a state that previously lacked such a readable direction.

For two positive pairs with positive aggregate comparison, one constituent of each pairs positively with the other aggregate and the other pairs silently. Thus a local orientation is already available. The earlier swap cannot record history anonymously since the same charge is picked again. In the comparison-only, span-preserving two-pair model, there is the stronger rank obstruction in INTRINSIC.md. The following construction uses a third existing participant. It is not a derivation of that participant's existence.

## Symmetric preparation

Take three unordered positive pairs A={a,b}, C={c,d}, E={e,f}. The pair grouping is accessible. Each sum y=a+b, q=c+d, r=e+f is its evaluator. The sums pair positively with one another. For a concrete family, all three cross tables have the form

    1 1
    1 0

in a consistent display order. Equivalently each pair has one constituent positive against both other sums and one silent against both, and the two silent constituents of any two pairs compare positively. The order is only for displaying the proof. All six participant permutations preserve the initial comparison table. The two roles inside a pair are distinguishable by their relationships already. No participant is named as a permanent witness. This is a restricted starting family, not an arbitrary unknown state.

In the native four-dimensional model one example is {1,2}, {4,2}, {8,2} with separate occurrences of the same value. An eight-dimensional realization with six independent charges is {1,2}, {4,18}, {8,66} using a second orthogonal plane added to the six-dimensional implementation. The cross tables are identical. Only relationships are used in the decoder.

## Operation

Let A be acted on in contact with C. E does not take part in the update. A control u is held for two uses. Each use applies exactly the following rule, with the current A as input.

    a' = T_u(a)         b' = T_u(b)         z = a'+b'
    g = (1+B(z,c))c + (1+B(z,d))d
    A_out = {T_g(a'), T_g(b')}

In words, add the members of C silent against z. No order is supplied for either pair. Each summand for v can also be written v+T_v(z)+z. The law preserves positivity and the second turn leaves z fixed since B(z,g)=0. Recompute g from the output sum and reverse both turns to invert the update. The law uses no signal reporting an interruption.

The choices u=q and u=y+q use the initial aggregates. During the two uses, y follows y → y+q → y or y → q → y respectively. Thus the A,C answers are 111 and 101. For the first path the successive secondary controls are d and c. Conjugation by T_q turns d into c so both actions cancel. For the second path they are 0 and c. The final A is {a+c,b+c}. All aggregate answers return exactly, including those against probes outside the triad. The update is an abstract bijection on the named roles for fixed control, descending to unordered pairs. A mechanism selecting or holding the control is not derived.

## Anonymous readout

On each pair choose either member v and compare it with the other two sums s,t. Report B(v,s)+B(v,t). This is independent of the member chosen because replacing it toggles both answers. It is independent of neighbour order as well. At the start every local bit is zero. After an uninterrupted interval every local bit is still zero. After an interruption only A reports one. Indeed B(c,q)=1 while B(c,r)=0, so the addition of c toggles only one of the two tests at A. The other two local bits are unchanged because y is restored.

For a positive event one can orient the entire triad. The unique split pair is A. Its cross table with C now reads [1,0;1,1], while the table with E is [0,0;0,1]. Thus among the two neighbours of A, C has three positive links to A and E has one. The direction of the original action is readable as A acted on in contact with C. In the clean case there is no information about which pair acted. No absolute names are recovered. The aggregate record alone cannot detect either the event or its direction.

By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), the aggregate-only reading merges opposite events for any fixed directed pair. The exact minimum repair is two labels (Intrinsic.erased_min). The XOR of the three local readings attains that bound. With the full comparison table, all seven targets (clean or one of six directed interruptions relative to the displayed participants) have disjoint fibres. The decision procedure above supplies a decoder. With only the three restored sums and fixed starting configuration, these seven targets share one fibre and require seven additional labels for this finer question, by the same theorem. If all participant indices are completely quotiented out, directions are roles within the observed configuration, not six absolute names.

The third participant contributes an unchanged reference relation. Any of the three can serve in that role. If the system has only the two interacting pairs, that resource is absent. A further application of the same interrupted block can erase the mark, since the secondary turn is involutive. The certificate is available after restoration, not guaranteed forever.

## Scope

Run bash check.sh here. Lean proves reversibility, invariance under swapping constituents, both endpoint formulas, the local split test, the interruption decoder for the displayed directed role and the symmetry obstruction. The permutation argument and the identification of the two neighbours by edge counts are given in prose and checked on both concrete realizations. The checker uses all 48 initial presentations, six directed choices, two paths and 48 final presentations per realization. The number of checks counts presentations, not independent experiments.
