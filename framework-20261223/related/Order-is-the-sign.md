# Step 47, the order sign and the order of firing are one thing

Agent-written, Dec 26, 2026. I asked Billy whether to link step 47 to the order sign. He said: search deeply and follow the math. This is the answer.

*Note on saving, Dec 26:* Billy approved the five changes at the end, and they are made in `CHAIN.md` and `FRAMEWORK.md`; the supplied list in `README.md` follows them. So "Two corrections" describes step 47 as it was. Since this was sent, `CHAIN.md` step 59 has taken up the other session's section 15b. The checks are saved as `checks/OrderIsTheSign.lean`, `checks/OrderScan.py` and `checks/obl/09_order_is_direction.obl`.

**Answer: yes, link them. The math goes further than I proposed.** Three open items in `CHAIN.md` are one item:
1. whether order leaves a trace (steps 26a to 26e);
2. one orientation bit per crossing (step 47);
3. the order in which positive pairs fire (left open after step 55).

**The one item is a record of which actor fired first.** In one cell it costs one bit, and that is the least possible.

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case on the sizes named. **[Mine]** = my reading.

---

## 1. Step 47's bit is a direction between two others

At a target x, step 47 leaves the pair a and a + x. These two are themselves other to each other, and their sum is x. [Lean: `step47_pair_is_an_other_pair`]

So "which of the two acts on x" and "which way the pair points" are the same bit, for every crossing. No sign is needed to see this.

## 2. When a trace settles that bit

A trace of turns leaves a net move: where each item ends up.

**The net move gives a direction at every crossing exactly when it leaves no item where it was.**

- *If no item stays:* the move splits the comparison into two halves, s(u, v) and s(v, u), that join to B(u, v). At every crossing the two halves differ, so the pair points one way. [Lean: `half_of_B`, `gives_step47_bit`]
- *If some item y stays:* the turn by y respects the move, and it swaps an other pair. Then nothing read from the move can direct that pair. [Lean: `fixed_item_loses_direction`]
- I also checked all 6 moves on one cell and all 720 on two cells. [Scan]

**One turn is never enough,** because it leaves its own actor in place. [Lean] A turn done twice leaves everything in place, which is step 26e. **In one cell, two different turns are enough.** In general it takes as many turns as there are independent items: two for each cell. [Lean for "fewer never do": `silent_to_all_stays`; Scan]

## 3. The sign says "other, and fired earlier"

Let each independent actor fire once. Between two of these actors, the half reads:

> **s(b, a) = 1 exactly when b is other to a, and a fired earlier.**

[Lean, any trace: `reads_other_and_earlier`; Scan: all 20,160 ordered frames on two cells]

Then keep a running count of s when words are multiplied. The words obey the sign law: swapping two of them leaves exactly B. [Lean: `half_makes_signed_words`] So the order sign needs no new primitive. It is the comparison, cut into "before" and "after".

The net move and "who fired first in each other pair" are the same information. [Scan: every set of four independent actors on two cells] Order between silent actors leaves nothing, which is step 24.

## 4. Which record is least (one cell)

| Record | Possible records | Crossings settled |
|---|---:|---:|
| nothing | 1 | 0 of 3 |
| one marked item | 3 | 2 of 3 |
| the pair, with no order | 3 | 2 of 3 |
| **which of two turns came first** | **2** | **3 of 3** |
| the pair, each one named | 6 | 3 of 3 |

[Scan; the order row also in `.obl`, 48 judgments]

This is the only one-bit record in the table, and it settles everything.

---

## What the record already had

- **Dec 21 conversation.** For one pair, the two orders give different moves, and `compare` reads which. "No separately stored direction bit is necessary." (`conversation/main.md:3411`)
- **`frame-query-01a290db`.** On one pair, "The product P is one of the two three-cycles on the nonzero charges. The bit χ names which." A record misses that bit exactly when some turn fixes the record.

Both cover one pair. New here: every size, the exact condition, and the link to the sign, to step 47 and to firing order. The mathematics itself is known. The half is close to what is called a Wall form (see arXiv:1607.02590; I read only a search summary). I claim no priority.

## Two corrections

- **Step 47 and the supplied list** say that no record of profiles supplies the bit. That is too strong. A marked item m tells a from a + x by plain comparison, at every target other to m. [Lean: `mark_tells_pair_apart`] It fails at targets silent to m. [Lean: `silent_mark_does_not`] Two named marks per cell settle every crossing. [Scan, one and two cells]
- **What always remains is a rule, not a hidden bit.** The record tells the two actors apart. A rule must still say which one to use, "the earlier" or "the later". Every rule has such a partner. [Lean: `partner_rule`] That belongs to the criterion, which the list already names.

This also settles C12. The Dec 20 statement (a direction bit is needed) holds when no order is kept. The Dec 21 withdrawal holds once two different turns have fired in a known order.

## What it means for the bare frame

- With decision 3 (no priority), nothing says who fires first. So the bare frame still has no direction. Step 26e stands.
- So the open question after step 55, the order of firing, is the same question as the sign. Answer one and both are answered. [Mine]
- The other session's section 15b adds a witness item W and a trace item t. In that world, the items alone settle 56 of the 60 crossings. [Scan] The last 4 all act on u + v, and one bit settles them: which of the first two items is called first. That step rests on 15b's own reading, which `CHAIN.md` has not adopted.

## Limits

- The Lean theorems take the map "item to displacement" as reversible. In a finite frame that is the same as "no item stays".
- The words that section 3 builds obey the sign law. That physical words are these words is still a reading, not a theorem.
- "Least" is shown for one cell. For two cells I showed only that four turns are needed.
- `obelisk-lang` ran against the stand-in core. These 48 judgments use `compare` and `turn`, which the stand-in supplies.

## Changes I would make

1. Step 47: its bit is a direction between a and a + x. The order of firing supplies it. So does a marked item, at targets other to it.
2. New step 26f: sections 2 and 3 above.
3. The supplied list: replace the two items (order trace, orientation bit) by one, "a record of which actor fired first".
4. After step 55: the open order question is this same item.
5. C12: the settlement above.
