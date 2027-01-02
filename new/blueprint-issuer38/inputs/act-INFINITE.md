# A history in which every distinction acts exactly once and has earlier parents

Remove finite rank. Keep F2, identify each nonzero profile with its entire native turn and make **every such act** a distinct member of the history. Strengthen the challenge further.

* Every act has two strictly earlier positive parents producing it.
* Every act serves exactly once as a parent.
* Every position is occupied, every profile occurs exactly once, and every act participates in a nontrivial exchange. The outputs really are the exchanges of their input pair.

There is a realization on the integers. It has no repeated map, no unused act, no source and no first. The earlier periodic examples do not prove this result because they rely on repeated actions.

## Construction

Use the finite-support binary vectors on countably many paired axes, with each axis meeting only its partner. This alternating form separates vectors. A nonzero x has infinitely many y with B(x,y)=1. Pick a dual of a set coordinate and vary an unused coordinate outside x. For each such y the third act is z=x+y, with three distinct nonzero acts. Each of the three is the positive product of the other two. In particular T_z(x)=y and T_x(y)=z.

Enumerate all nonzero finite vectors. Maintain a finite partial bijection between them and integer positions, a partial list of parent pairs for outputs, and the record of who has already been used as a parent. At each stage do the following.

1. Give the next vector x a vacant position if needed. Fill any missing positions in the next finite interval about zero with unused vectors.
2. If x lacks parents, choose y meeting x with both y and x+y still unassigned. Place y and x+y at fresh positions earlier than every assigned position. Make them parents of x.
3. If x has no child, choose a fresh such pair y and x+y again. Place y later than all assigned positions and x+y later still. Assign x,y as the parents of x+y.

Each choice avoids just finitely many vectors and their translates. The updates never revise prior positions or assignments. At the union all positions are filled, each act has exactly one producing pair, and each is used exactly once. Integer coordinates exhibit an order and can be erased after construction. Stage order is an enumeration in the proof. The first enumerated act has two earlier parents in the exhibited history. No causal execution is being inferred from that enumeration.

The extra single-use constraint applies to the selected explanations. Other mathematically possible positive products still exist as acts. No requirement makes *every possible pair* chronologically prior to its product. Such a requirement is inconsistent even in a single triangle, since it demands a before c and c before a. Identifying all possible comparisons with simultaneous precedence obligations cannot force an origin in a consistent model.

## What it costs

The example needs unbounded comparison rank. It also needs infinitely many distinct parent incidences crossing **each** integer cut. For L consecutive outputs after a cut, their 2L parents are distinct. At most L−1 are among earlier positions in this block. At least L+1 different parents are already on the other side. The argument does not charge physical storage or assume retained records. It counts actual incidences in this explanatory graph.

A fixed countable list of markers cannot be inferred from the finite eight-port model. This is a countermodel to a rank-free claim, and deliberately goes beyond a single finite F20 word.

## Finite verification boundary

[past.py](past.py) runs 32 construction stages within the available cube, using the movement answers of [actions.py](actions.py) to choose partners. [Earlier.obl](data/Earlier.obl) checks 43 assigned parent pairs, both directions of the exchange needed here and strict movement. [Partial order witness](data/past.json) has 97 distinct profiles at slots −58 through 38. All masks 1 through 32 already have parents and are used once. The endpoints and any unassigned obligations belong only to this finite construction stage. The theorem uses the infinite supply of fresh partners in the proof above. No computation on the cube alone produces an infinite history with distinct acts.
