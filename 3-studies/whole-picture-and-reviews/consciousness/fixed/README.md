# Does genuine interaction eliminate every shared fixed reading?

[Lean](Fixed.lean) · [Exhaustive checks](test.py) · [Log](check.log) · [Prior parity experiment](../odd/README.md)

**No.** The [interaction criterion](../../interaction-without-agreement/README.md) asks whether each argument sometimes changes the local output with the other held fixed on legal inputs. Here the two participants apply the same law with their own charge first. We retain the simulator's third reference r. Essential dependence is tested at fixed r. This is a marked experiment. Its symmetry transforms r together with the charges.

A shared fixed reading means a nonzero two-bit pattern left in place by each available move. A conserved quantity means a function whose value survives the moves. These are different conditions. They are also distinct from a fact each participant can decode separately.

## A symmetry that protects a sum

Take a positive pair x,y and prepare r=x+y. Both read 1 against r. Let u=L(r,x,y) and v=L(r,y,x) be distinct output charges. Require equivariance of L under simultaneous turns of the three inputs. The turn about r fixes r and interchanges x and y. Thus v is the turn about r applied to u. Since v differs from u, this gives

    v=u+r,    u+v=r,    B(u,r)=B(v,r)=1.

Every such law preserves this preparation condition. Any sequence of them does too if the reference stays fixed and each output pair remains legal. This proves 11 is fixed for any induced dynamics on readings alone. For a law with additional state this argument only covers the specified preparation and symmetry. Distinct outputs are essential. Fusion to one charge escapes the proof.

## A counterexample inside the six linear moves

Keep the pair when the two readings agree and swap it when they differ. The decision is their XOR. At fixed reference B on a live plane with A,B,Z=A+B, the first outputs for (A,B) and (A,Z) are B and A. For (B,A) and (Z,A) they are A and Z. Thus both inputs are essential, even though each branch is individually just routing. The sum is conserved. The reading 11 stays fixed under either branch. Repetition restores the entire pair in two steps because the decision is invariant under swapping. This is a nonconstant even selector with no odd two-step output coefficient.

## Both moves can produce new charges

Allow the same reference to act as an operand. In both laws, when the readings agree return (x+r,y+r). When they differ, one law keeps the pair and the other swaps it. Both commute with simultaneous comparison-preserving changes of names. The addition preserves the pairing because the cross terms cancel. Reading against r is unchanged by addition of r. Each law is an involution and each preserves x+y. Their reading maps are identity and swap, although their charge maps now extend beyond the six linear moves.

Choose independent paired bases A,B and d,e with cross pairings zero. Fix r=d. From (A,B) both laws issue (A+d,B+d). Replacing B by B+e changes the first output to A or B+e. Replacing A by A+d with B fixed changes it to A. The same argument applies to the second output by symmetry. Thus each law independently has both inputs essential. This example uses dimension at least four.

## Where the implication holds

For two distinct invertible binary linear moves on the original ordered pair, each permutes the three nonzero readings. Only identity and one transposition can share a nonzero fixed point. The three unordered exceptions are identity paired with left-only, right-only, or swap. The first two leave one participant untouched throughout. The last never produces a third charge.

Hence if both outputs depend on both inputs under the selected rule and some realized output is x+y, there is no shared nonzero fixed reading in this menu. By the previous enumeration, every nonconstant even selector then produces an odd two-round coefficient. The earlier L,F menu assigns different roles to the slots. It is outside the equal-role hypothesis of the sum argument. There is no contradiction.

Lean checks the fixed-reading classification, conditional routing and the sum argument. The other two laws have written proofs and exhaustive checks over the six-bit system. Run ./check.sh with a built v6 checkout as optional argument.
