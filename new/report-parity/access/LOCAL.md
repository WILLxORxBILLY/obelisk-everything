# Exactly what a closed list of participants can tell

Give a list of roles. Fill the roles with reached expressions. What can a calculation discover using just those expressions, their products and comparisons? Here the only replies are the original comparison bits. No role reveals its name, construction history, parity coordinates, or equality to some expression by inspection.

**The initial table of mutual comparisons is complete information for this task.** Even giving arbitrary memory, reuse, unrestricted sums and adaptive choices cannot extract more. In particular for **every** positive pair and **every** extra marking, a third participant can have either value while giving the same positive replies to both. This ambiguity lasts through every finite internal test.

## Exact scope

[Local.lean](Local.lean) uses the same form as [Orbit](../before/Orbit.lean). Split the roles between two experiments with the same labels for corresponding roles. `Match` means equality at every corresponding entry, including self-comparisons. Sums using corresponding lists of operands have matching comparisons by bilinearity (`compare`). The old `other`, total turn and positive production with zero on silence preserve this correspondence (`link`). See [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) and the [native checks](native/README.md).

A `Test` can choose arbitrary built expressions at each node according to every previous reply. Equal initial tables imply the same reply and hence the same next test, inductively to any finite depth (`identical`). Conversely one direct question witnesses any table difference (`exact_information`). The conclusion for never-ending comparison records follows at every finite prefix under identical reply-based choices. Offering unrestricted tests strengthens an impossibility result. The converse concerns available comparisons, without a guarantee of execution.

## All three roles can be different and mutually positive

Let $a,b$ be attainable with $B(a,b)=1$. Their product $a+b$ meets both. Suppose a marking $l$ always takes $l(a+b)$ on attainable points meeting both. For any $x$ meeting $a$ but missing $b$, the product $x+a$ meets both. Subtracting $l(a)$ gives $l(x)=l(b)$. Thus on the entire positive neighbourhood of $a$ we have
$$l(x)= B(x,a)l(b)+B(x,b)l(a).$$

Every reached $x$ missing $a$ has a common neighbour $u$ with $a$. Follow a path from $a$ to $x$. If the predecessor $p$ meets $a$, take $p$. Otherwise a common neighbour of $a,p$ either meets $x$ already or can be added to $p$ to meet $x$. For $x=a$ take $b$. Now both $u$ and $u+x$ meet $a$, so subtract to obtain the formula on $x$. Extending by the spanning seeds forces an old linear comparison everywhere. This contradicts extra status.

[Collision.lean](Collision.lean) proves this argument for an arbitrary connected spanning start. `Local.blind` concludes that there is a reached $x$ with $l(x)\ne l(a+b)$ such that the lists $(a,b,x)$ and $(a,b,a+b)$ agree on **every** internal test. Both lists are positive triangles. Their third entries have different global profiles because $l$ factors through profiles on reached points. One additional appropriate seed comparison therefore separates the two cases. Being told that the third entry had been obtained from the other two would also change the question.

For example take the [complete five-name start](native/WORD.md), and mark singletons one, pairs zero. With $a=A,b=B$ compare $C$ to $A+B$. No internal test on the three roles separates them. One contact with $D$ does. The formula in [the symmetry study](SYMMETRY.md) uses equality with $A+B$, which is precisely the information at issue.

## Minimum number of fixed references

Against one unknown $X$, all the input-dependent entries of the initial table are the comparisons with the fixed references. Thus any successful closed test gives a decoder from just that fixed list of replies. The converse holds with recorded replies. Even unlimited interactions cannot reduce the minimum number of **distinct fixed references** below the fixed-column bounds in [the earlier cost proof](../before/QUESTIONS.md) and [the attainable-actor proof](ACTORS.md). This counts the entire set available at the outset, including the initial target and final reader. An adaptive procedure drawing fresh actors from a larger supply counts a different resource.

It follows by those hand proofs that three fixed references never suffice to read an extra marking on the whole reached domain of a finite connected start. Four are sharp already on the five-name table. Start at A, apply `B X B X C X C X D X` and compare with C. This [verified word](native/WORD.md) uses only A through D as fixed profiles. It reads the singleton bit throughout all fifteen cases, without recording intermediate answers.

[Replay and proof limits](INDEX.md)
