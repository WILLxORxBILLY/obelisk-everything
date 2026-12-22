# Three arbitrary frames

The [matrix argument](../Loop/README.md) uses frames in which two overlaps are positive multiples of the identity. The seven results in [Frames.lean](Frames.lean) remove this coordinate restriction.

Write the three directed overlaps as $A^\dagger B=aU$, $B^\dagger C=bV$, $C^\dagger A=cW$, with $A,B,C$ isometries and $U,V,W$ unitary. Changing the second frame by $P$ and the third by $Q$ changes the three unitaries to $UP,P^\dagger VQ,Q^\dagger W$. Choose $P=U^\dagger$, $Q=(UV)^\dagger$. The normalized list is $I,I,UVW$. Right multiplication by $U$ and $UV$ reverses the operation.

`normalize` proves the equivalence at each carrier dimension. `normalized_iff` joins the three column families into one rectangular factor and splits that factor in the reverse direction. `frames_iff` characterizes existence. `frames_min` gives the least common dimension for the original three overlaps by taking $H=UVW$.

From the edition root run

    bash checks/Coordinates/run.sh

The [replay](replay.log) checks all 25 named statements in Phase, Rank, Carrier and Frames and submits each object to the Lean kernel above the outside imports. The module named Carrier here and the one in the [deletion package](../block/README.md) have separate build directories, names of declarations, digests and logs.
