# A reversible encounter that leaves a record

[Lean](Witness.lean) · [Enumeration](witness.py) · [Full replay](witness.log) · [Earlier source histories](CURRENCY.md) · [Reversible memory bound](AUDIT.md)

## One operation used twice

Work in the alternating binary charge space with Tᵤ(x)=x+B(x,u)u. Fix a question q and an initial source y with B(y,q)=1. A model answering zero and the question itself stay fixed. A register w is available, initially q. This is a preparation condition, not a copying operation. The same input charge u acts twice. Each use has this fixed order:

    z ← Tᵤ(z)
    w ← T_z(w)
    w ← T_q(w)

Here z starts at y. The witness has no direct access to u, only the just-updated source and the question. No branch asks whether the distinction disappeared. For fixed q,u undo the three turns in reverse order, using z before undoing its change. Thus the operation is bijective. The two applications restore y exactly. The witness is outside the restored subsystem. If the entire accessible world were restored to an identical state on both histories, Obelisk.recovery_iff_constant_on_fibres would prohibit a readable difference between them.

## Single interval

Write F_z(w)=T_q(T_z(w)). On the first use let z=Tᵤ(y). Assume B(y,u)=1, hence B(z,y)=1. If B(z,q)=0, then F_z(q)=q and F_y(q)=y. If B(z,q)=1, then F_z(q)=z and F_y(z)=z+y, which pairs to zero with q. Thus

    B(w_final,q) = 1 + B(z,q).

The source-only reading is y in all cases. The histories with u=q and u=y+q have opposite interruption bits. By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), source-only recovery fails and the exact minimum extra alphabet has two symbols. The final binary comparison attains it (Witness.min, Witness.readout). This is a bound on readable labels, not a claim that a physical charge uses one bit. If the controller u is retained, its own comparison B(u,q) already answers the question on this domain. The witness works without retaining it.

## Persistence across the original two kinds of interval

| Control u | Source path | Witness path starting at q | Final B(w,q) |
|---|---|---|---|
| q | y → y+q → y | q → y+q → q | 0 |
| y+q | y → q → y | q → q → y | 1 |

For arbitrary starting w the first block is identity on w (Witness.idle). The second block acts by T_q T_y. With a=B(w,q) and b=B(w,y), the new comparison pair is (a+b,a) (Witness.rotate). An existing carrier with initial pair (0,1) therefore suffices for these two choices. It need not equal q. The class (0,0) is blind. The other three classes cycle

    (0,1) → (1,0) → (1,1) → (0,1).

For w initially q the charges are q → y → y+q → q. At interval boundaries only the number of interruptions modulo three matters, by Witness.cycle. The first interruption survives arbitrarily many clean intervals. On horizons of one or two intervals, positive B(w,q) means there was an interruption. Three interrupted intervals and three clean intervals give identical final records, violating the fibre condition for “ever interrupted” (Witness.third). The horizon-two implementation reaches the three reachable states required by Audit.lower. Its permutations are on the witness conditional on the interval type. This is not a solution for arbitrary horizons or uncalibrated time of readout.

The result is specific to the update law. Applying u twice to every charge trivially undoes every change. Reversibility alone does not produce a record. By Obelisk.recovery_iff_constant_on_fibres, two surjective witness transformations on an unrestricted unknown initial register have identical ranges and cannot report the event from the output alone (Witness.unprepared). One additional event bit would suffice and is necessary on that two-event domain if independent recording is allowed. The law above instead uses a known initial comparison class.

## Scope

The input is supplied twice and the result is read at an interval boundary. No clock or event flag enters the tick. The availability of a witness role, preparation, ordered coupling and the two applications are assumptions. The initial single-interval theorem allows any active control. The indefinite clean-interval guarantee and modulo-three counter use the two stated controls. An arbitrary new active control need not preserve the stored record.

Run bash check.sh here. The native checker enumerates all active source returns for initially positive (y,q), then tests both canonical controls for every initial witness in dimensions 2,4,6. The Lean proofs have no dimension bound.
