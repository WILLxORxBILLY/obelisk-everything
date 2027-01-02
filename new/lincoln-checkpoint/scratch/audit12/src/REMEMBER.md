# Does the law forget its start? An answer without an order

Agent-written, Dec 28, 2026. Not audited yet.

**The question.** Shares along a run depend on the order (`depth/DEPTH.md`, D3, D6). So "does it forget?" had no single answer. F13 gives two ways to read an item that need no order: "a query's profile is its meaning; its derivation is its trace". So ask it twice.

**Premises.** The law "every positive pair performs", each ordered pair once. Results are kept as new items (decision 2). An item is how it was made (F13, F14). A finite start. "Finished" means: all the items that a complete run ever makes (the same in every order: `ByDepth.lean`).

## By how things were made: nothing is forgotten
**M1.** The start is always there to be read: it is the items that nothing made. Every made item names its two makers. [By definition: results are kept]

## By meaning: everything is forgotten but the reach
**M2.** If something is other to x, then x, [[x,y],y], [[[[x,y],y],y],y], ... are endlessly many different items with the meaning of x. [Lean, any size: `no_end`] This is F13's own example: "[[a,b],b] // same profile as a". So in the finished world every reached meaning that has something other to it is there endlessly often, whatever the start's amounts were. Two starts that reach the same meanings end in worlds that match item for item by meaning, so every comparison matches too.
Exception: an item silent to everything is never used and never made. Its amount stays. [Lean: `silent_stays`]

**M3. They can meet long before the end.** Take two starts that reach the same meanings, each with something other to it. Then there are finitely many acts from each after which both hold exactly the same amounts of every meaning. [Written proof] In a finite number of acts every reached meaning is present. From then on, the meaning with the fewest items can always be made once more: if it has k items, at most k of the pairs that make it are used, and at least 2k² such pairs are there. So each start can be brought to exactly K of every meaning, for every K from some point on.
Smallest example: {x, y} after three acts and {x, x, y} after two acts both hold 2 x, 1 y and 2 of x + y. [Lean: `they_meet`, `both_allowed`] (144 random pairs of starts: all met, within 11 acts.)
So by decision 4 ("Selection reads the present state only"), read as the meanings and their amounts, nothing that selects can tell the two starts apart from then on. [My reading]

## What holds the start meanwhile
**M4. The balance.** At every moment, in every order, for every meaning w:

    items present that mean w + pairs waiting that would make w = the start's amount of w + all the positive pairs that would make w

[Lean, any size, any acts, each once: `balance`. 23,940 checks in random orders]
So present and waiting together give the start's amounts exactly, at every moment. What is present, by meaning alone, does not. In the example of M3 the two starts differ only in what is waiting: 3 pairs against 4 that would make x.

**So.** Run as the algorithm (F15, F16):
| What is kept | The start's amounts |
|---|---|
| how each thing was made | determined |
| amounts of each meaning present, and amounts waiting | determined, at every moment |
| amounts of each meaning present | free, once every meaning is there |
| the finished world, by meaning | free; only the reach is determined |

**Consequence (my reading).** "Each pair once" needs to know what has been done. That is more than the meanings present. So a law that does each pair once, and a selection that reads only the meanings present, do not fit together, unless doing a pair again makes nothing new (F14, "Same construction").

**Also for audit:** `depth/DEPTH.md`, D6: any positive shares on the reached meanings are the limit of some complete run.

**Limits.** The law is a premise (`CHAIN.md` step 79). "Finished" is never reached: the law has no last step. "Free" is about the start's amounts, given the reach.

**Earlier work.** "The process never forgets its start" and "forgets its start beyond one qubit" (`MEASURE-FROM-THE-PROCESS.md`) are about shares in rounds. That reach is the closure of the start: the same note, and `CHAIN.md` step 56. Not found: M2 to M4.
