# What can be handed to another investigator?

PLAN ends at a stricter question than reproducing an answer. Can a participant reopen an expression, perform the next permitted act, and let a second participant carry on independently? RECOVERY supplies the precise test. If an erasure identifies two preparations, every request we promise to support must agree on both. Here is a new calculation using the actual finite expression evaluator. It distinguishes ownership from the joint answer, even after every output has become certain.

## One owner

An unknown two-input Boolean function is a four-bit table. There are 16 possible tables. An owner who has made consistent coordinate observations has a partial table with entries unknown, zero or one. The associated expression starts with all possibilities. A positive observation intersects the surviving set with the corresponding column. A negative observation first takes its XOR with the unit column. In the installed dialect these operations are change and other. Force checks what every survivor answers on a requested column.

Every partial table occurs. With r known positions its set of completions has size 2^(4−r). Free choices on the other positions prove that only the r known readings are forced. Hence there are exactly 3⁴ = 81 nonempty records for coordinate queries. Two different partial tables disagree on at least one response, including the response that the value remains free.

[An executable partial expression](cases/1uuu.obl) · [The same observation repeated](cases/repeat.obl) · [A completed parity table](cases/0110.obl) · [Its derived formula](cases/0110-derived.obl)

A repeated observation preserves the possible tables and changes the source and receipt. If the interface includes the ability to ask how many times an observation occurred, the 81-state reduction is already false. Repeating the same observation arbitrarily often requires infinitely many records for exact counts. The unbounded part can be trace alone, with no growth in knowledge of the function.

## Two owners

Keep two named owners with independent partial tables. Compare three experiments. The first asks only for their common possibilities, including an empty result on conflict. The second requires that each coordinate can be queried separately of either owner. The third permits only offers from a named owner about already determined values and records silence. The second and third separate the same pairs because the pattern of offers and silences recovers the partial table.

For d coordinates there are 9^d ordered preparations. Seven pairs per coordinate are consistent since only opposite known values conflict. There are 7^d compatible preparations and 9^d−7^d conflicting ones. A common nonempty answer with r known positions has 3^r preimages. Each known value can be held by the first, the second or both. Unknown positions force both to be ignorant. Summing over answers gives
     
    Σ C(d,r) 2^r 3^r = 7^d.

The first experiment needs 3^d+1 states for positive d. The other two need all 9^d states, or 7^d on compatible inputs alone. Sufficiency follows by storing both partial tables. Necessity follows by querying a differing coordinate of the differing owner. On the compatible domain, if the pooled answer is given free, the exact additional worst-case fixed-length storage for owner recovery is the ceiling of d log₂3 bits. A complete pooled table has 3^d preimages, and numbering the preimages separately inside each fiber attains the bound.

At d = 4 the 6,561 preparations give 2,401 compatible pairs and 4,160 conflicts. Each of the sixteen fully determined answers hides 81 possible ownership patterns. The extra register on compatible inputs needs seven bits. The owner problem becomes largest exactly where the answer itself has no residual uncertainty.

The existing room rejects conflicts transactionally. Collapsing every conflict to one empty outcome here is a deliberate change of experiment. A refused exchange that leaves both owners able to continue must retain their earlier states. Likewise the theorem about offers assumes silence is visible, the request is authorized and the sender reports every forced value. Without those assumptions failure to receive a value does not establish ignorance.

## What was executed

[Reproduction script](witness.py) · [Expression receipts](evidence.json) · [Native repair input and result](native.json)

I replayed 81 expressions in the pinned Rust evaluator and derived and reevaluated all 16 complete functions. No new native rule was introduced. Python enumerated their ordered pairs and measured intersections of native survivor sets. The native Core array limit rejected a single 6,561-row repair request. I reduced that check to the nine possibilities at one coordinate. With only the two named owner projections on the probe menu, Core finds that both are necessary. One owner alone cannot distinguish the other being ignorant from the other agreeing. The product proof above and exhaustive host enumeration establish the four-coordinate result. This is a mixed implementation. The host enumeration is still an outstanding translation if the entire proof process must itself run as an expression.
