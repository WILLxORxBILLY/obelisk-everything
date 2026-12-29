# Seven states, perpetual visible motion and an operation that never appears

Consider a finite monoid of distinct binary future rows with reciprocal comparison, silent self-comparisons and a silent absorbing zero. Call a row recurrent here if some word sequence returns to it after at least one genuine state change. The question is whether an experiment can determine membership in yS for an unknown initial state, using the binary display and actual words, and restore that state exactly. Even adaptive protocols can fail.

## The seven-state example

Let S consist of 1,g,t,tg,e,eg,0 with g²=1, t²=e, te=e²=e and commutative multiplication. Zero absorbs. Equivalently nonzero words carry an exponent of t capped at two and a parity of g. Display

    λ(tⁱ gʲ) = j XOR [i=1],     λ(0)=0.

Every square has display zero. The future rows in the displayed order are

    1    0110010
    g    1001100
    t    1001010
    tg   0110100
    e    0101010
    eg   1010100
    0    0000000

Every nonzero state alternates forever under g, changing the display on every step. Every nonzero experiment is protected, since nonzero products never vanish. From y=t, the reachable rows are precisely the five nonunits. Thus the unique required multiplicative bit in the movement test is χ=[unit]. Indeed any multiplicative bit true at 1 and false at t must be true at g and false throughout tS.

This bit is already the XOR of the t and e readings. Its unique thin probe would have row Q₁+χ=1010010, absent from the table. It is even possible to acquire χ on a single system by applying t twice and comparing the two resulting displays. Doing this at a unit loses the ability to return to the original state.

Compare the two nonzero states g and t. Only 1 and g are units. Both possible starts display one before g and zero after g. They also agree on every unit's movement bit. Every cumulative word used on the start g in an exactly restoring protocol must be a unit, because leaving the units is irreversible. Hence at every stage both runs receive the same answer and take the same branch. They cannot return different decisions. This rules out even conditional undo with unlimited memory, including if zero is excluded among the possible starts. Every run avoiding nonunits may continue to change visibly without bound.

[Barrier.lean](Barrier.lean) proves the indistinguishability argument by maintaining the pair (g,t) or (1,tg) as long as the first run can still be restored. [Missing.obl](Missing.obl) checks the two old readings, the native construction of the missing operation and all seven answers of its new row.

## Sharpness under recurrence

Seven is minimal for this failure on the nonzero promise, assuming **every nonzero row is recurrent**, a nonzero source y with proper ideal of descendants I=yS, and y protected. No commutativity is needed.

Suppose there are at most six rows. Recurrence of 1 requires at least two units U. Recurrence of y requires at least two nonzero states in I in addition to zero. At most three units are possible. Three units would form a group of order three, acting trivially on at most two nonzero nonunits by right multiplication. Every unit is then a square, displaying zero. By reciprocity the units have identical future rows, impossible.

So U={1,g}. There can be at most one nonzero nonunit outside I. Such a state would not be recurrent, since no nonunit can return to a unit and no member of I can escape it. Thus all nonunits belong to I. There are two or three nonzero nonunits. First suppose right multiplication by g fixes all of them. In that event g and 1 have identical rows unless λ(g)=1. If λ(g)=1 then their unit-only records are nonconstant and distinguish all units from the fixed nonunits, which suffices. Now suppose there is one pair exchanged by g and at most one singleton. Right and left actions commute, so the unique right singleton w, if present, is left-fixed. If the left action were trivial on all nonunits, the right pair would have identical displays by reciprocity. For each nonunit a, every suffix z then gives λ(agz)=λ(za g)=λ(za)=λ(az) since za is a nonunit. This contradicts distinctness on the right pair. Thus the left action exchanges the same pair. A singleton w could reach only left-fixed states, namely w and zero, violating recurrence.

We are left with two nonunits exchanged by g. Failure requires identical unit readings at a unit and a nonunit, as the two unit readings can always be collected and restored. Translating by g as needed gives a nonunit z with the same readings as 1. Thus λ(z)=0 and λ(zg)=λ(g). If λ(g)=0 all rows are silent. Otherwise λ(zg)=1. Since y is z or zg and protected, zy≠0, hence z²≠0. Silence of squares forces z²=z. But then z is left identity on both nonzero nonunits and already agrees with 1 on U, giving identical rows. This proves minimality.

## If zero is among the possible starts

Five rows suffice when the unknown state may also be zero. Take 1,g,e,eg,0 with g²=1 and e²=e, commutative. Display one only at eg. The rows are 00010, 00100, 01010, 10100, 00000. All nonzero rows are recurrent by g, and e is protected. Again χ=[unit] is the required bit, now the XOR of all four nonzero rows, with Q₁+χ absent. The starts 1 and 0 agree on every unit reading, ruling out exact restoration. This smaller example does not give display changes under g at the units. Five is minimal since the unit class and the nonzero part of a proper recurrent source's descendants each need at least two rows, in addition to zero.
