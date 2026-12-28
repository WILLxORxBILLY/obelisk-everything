# Who chooses the second encounter?

[Selection and two encounters](Emergence.lean) · [Circuit and retention](Retain.lean) · [Lean output](emergence.log)

A fresh mixed result identifies the complementary label. It leaves both original participants interchangeable. Two different overlapping encounters can determine an order of all three participants, even if each individual encounter is unordered. The original table permits the second encounter and leaves its selection open.

## Before an order exists

Use the four visible labels, XOR and the six strict writes from [the previous study](Permissions.md). Grant even adaptive finite circuits that branch on formulas with equality, idle, F, XOR, Boolean operations and quantification over labels. No named active constant or hidden coordinate is supplied. The controller here is a register. Changing it from outside would be another input.

Each row transposition commutes with every visible instruction under simultaneous renaming. This follows by checking the table. The earlier formula theorem carries the same fact through branches, so induction covers all such programs. An idle configuration stays idle. With only one active label t available, the exchange of the other two fixes the input and hence fixes the output. No wire can acquire either missing label.

Now present two distinct active labels x,y in the two ports with empty scratch. If the selected output label is the same when the presentations are exchanged, the only possible answers are idle or z = F(x,y). Indeed the row of z exchanges x,y. The output must be fixed by that row. This is Emergence.anonymous. Projecting a particular port is possible if physical port identity is available. Then the answer depends on the presentation. The result concerns selection by the specified deterministic operations. It places no prohibition on a relation allowing both successors.

## Where the order becomes recoverable

Consider the encounters {x,y}, {y,z}, where z = F(x,y). The results in chronological order are z,x. The corresponding order of participants is x,y,z, with y the common participant. For a fixed known preparation, their two writes identify all six ordered triples in any memory satisfying Arbitrary.Memory.

By Obelisk.recovery_iff_constant_on_fibres, it suffices to compare equal full endpoints. After subtracting the known initial visible total the final visible value is z XOR x = y. The two remaining candidates write z,x and x,z respectively. The order-persistence axiom separates them. This is Emergence.recoverTwo. It assumes that different orders are remembered, a property beyond the visible mixed table. Recoverability from the full record does not grant a physical observer the ability to inspect it.

In the quaternion register the following six writes implement this experiment. Wire order is left source y, left destination p, right scratch d, right source x. The letters in each instruction below are wire names from the original circuit, so wire x carries participant y and wire y carries participant x.

    dxy    rxy    rxd    dxy    dxy    dxy

The first write puts z on the visibly idle scratch. The next two append z and F(y,z)=x to the destination. Four total writes of z restore the scratch, including its arbitrary initial history bits. Both sources are unchanged. Retain.build verifies the full circuit for every preparation. The choice to reuse the left participant is in the wiring. Reversing the assignment of participants reverses which one is used twice.

## How long the order survives

Retain.common uses Obelisk.recovery_iff_constant_on_fibres and injectivity to show that each fixed common suffix preserves the six distinctions. There need not be one decoder for all unknown suffixes. Retain.noPermanent applies the same criterion when every trial can be continued back to its preparation, as in a finite reversible register. Those different continuations can erase all evidence of the starting trial from the final register alone.

For the particular third encounter {z,x}, append y. The quaternion register returns to its starting visible value. Starting with hidden value b it ends at b XOR 1 for one cyclic direction or b XOR 3 for the reverse. Naming the directions is a coordinate convention. Each endpoint represents three possible starting points. The third input depends on the trial, so this is not a common suffix. Retain.retained, necessary and enough apply Obelisk.recovery_iff_constant_on_fibres directly. Direction is recoverable, the full order is not, and any additional reading recovering it must distinguish three trials within each direction. The first result z, with three possible active values, suffices. Retaining it is an additional resource.

## Consequence for the previous question

The order in a trial and the order encoded in a law are different. By [Privilege.preparation](Privilege.lean), a prefix in one fixed reversible reusable machine cannot change the equality pattern of future histories. Even a perfectly stored encounter order cannot cause the machine to start privileging one pair in the [direct versus composed test](Privilege.md). Using the order to change which later writes are performed requires an explicit dependence of later routing on the record.

Run sh emergence.sh here. Lean 4.36.0 uses one job and warnings as errors. The existing v7 Recovery object is read-only.
