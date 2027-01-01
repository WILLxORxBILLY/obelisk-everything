# 31 · Exhaustive local synthesis with fresh stops

Run `python3 -B find.py` and compare [replay.log](replay.log). Python standard library only. The search engine receives input and goal positions. No schedule, hidden label, intermediate targets or answer table is passed to it. The three fixed schedules at the top of the file are checked independently by a literal enumeration of every stop tuple, along with the newly synthesized schedules.

## Contract and optima

The state is an n-bit line, positions numbered from zero with site zero the low bit. One draw picks a fresh j from 0 through w, w in {2,4}, and XORs `((1<<j)-1)<<left`. A subsequent conjunction of taps reads any specified sites of the resulting state and requires their prescribed values. Initial guards are zero. The same fixed sequence is used for all four inputs. For each input exactly one full history must satisfy every tap. Its final state equals the specified output with an arbitrary **common** fixed translation. Clean ancillary bits therefore have known terminal values. Every other history must be refused. This charges newly drawn stops, with no ceiling on taps. It is a conditional relation on histories. It grants no physical means to select the single good history.

| Task | Line | Initial | Output before translation | Translation used by compiler | Minimum draws | Taps on that implementation |
|---|---:|---|---|---:|---:|---:|
| SLIDE / MOVE | 6 | bits x,y at 1,4 | x,y at 1,3 | 56 | 3 | 7 |
| DOCK | 6 | x,y at 1,3 | x,y at 1,2 | 23 | 4 | 7 |
| CNOT / CN | 5 | x,y at 1,2 | x,x XOR y at 1,2 | 25 | 7 | 10 |
| DOCK | 5 | x,y at 1,3 | x,y at 1,2 | any | impossible | — |

Search allows every matching fixed translation, including a translation of the output data sites. The first minimum CNOT found has translation 29. The independently verified compiler CNOT uses 25 and has the same number of draws. Other initial or final coding, larger windows, adaptive control or retaining a private choice are different tasks. The sum of local optima need not be a global optimum. The full pitch-three forward controlled addition has 21 draws in this decomposition.

Each tuple in the replay is `(left,width,mask,value)`. The tap condition is bitwise `state & mask == value`. Known translations simply adjust these postvalues on every affected site. Any supplied fixed flip can be commuted to the end by changing subsequent tap values. A suffix menu is also a full-interval flip plus a fresh prefix with the complementary length. The search consequently covers these variants.

## Why the lower bound is exhaustive

For each physical line state, across the four tagged inputs together, retain exactly one of six statuses. These are absent, reached exactly once from one of four possible inputs, or reached at least twice. The last category includes both multiple histories for one input and histories starting from distinct inputs. Its future can never become a surviving singleton because equal states have exactly the same available fresh draws and taps. If such a state survives even once, either uniqueness or the required injective output fails. It cannot simply be discarded during search, since a later filter must actually reject it.

A draw translates this table by each of its w+1 prefix masks and adds the contributions using the six-valued truncated rule. An absent entry is the additive identity. Any two occupied entries combine to the last category. A tap deletes mismatches. By induction the table is exact for the specified contract. In the code a table is five disjoint bitsets indexed by state, one for each singleton tag and one for the last category. XOR by a site swaps the two halves of each corresponding bitset block.

If an input has no singleton left, every possible future is impossible for the contract, so that table is pruned. Between successive draws the complete conjunction of taps is equivalent to choosing no test, zero or one per site. A test on a currently uniform coordinate either leaves the table unchanged or destroys all solutions. Initial tests have the same redundancy or eliminate a required input. These facts justify the exact action generator. Revisiting the same table cannot yield a shorter completion. Breadth-first search thus certifies the shortest draw count by the first accepting table.

Before depths 3, 4 and 7 respectively the new-state counts are

~~~text
1 34 541
1 26 359 3336
1 20 189 1009 3479 7601 12379
~~~

On the five-site docking problem the full reachable search has 1, 10, 23, 16, 2, 0 new tables at successive depths. This is an obstruction at every length. The search itself can require up to six to the power of 2ⁿ tables. It is used only at constant n. A uniform large compiler can store or reproduce the three small schedules, whose behavior is independent of the size of the incoming circuit.

## Reversal

For each draw, reflection of the path reads the same tuple of stop lengths in reverse order. XOR by its prefix is self-inverse. The filter *before* every original draw becomes the filter *after* that reverse draw. Hence the final reverse filter verifies the original guard mask. The original last filter is satisfied at the specified entrance of the reverse program. Applying the terminal translation to all reverse observations allows clean logical input and produces the known translation at exit. Since the forward relation is a bijection on the four logical inputs and each accepted path is unique, this reversed conditioned path is also unique. The checker enumerates reverse stop tuples afresh without any supplied prior labels.

This proof concerns inverse conditioned histories. It gives no uncharged restoration of rejected population, observer memory, heat, issuer actions, or fresh randomness.
