# Blueprint 17 · Lean checks on an installed echo

Run `bash verify.sh` here using Lean 4.36.0 and Bash. The script builds seven modules from source with warnings as errors, prints 35 theorem dependency lines and compares them with [axioms.txt](axioms.txt). The imports use Lean core. Proofs use kernel reduction and elementary reasoning. No external arithmetic oracle, postulate about actual wiring, or assumed selector is introduced.

## 1 · A three-turn echo and its repeated use

[Echo](Echo.lean) uses a row for each through-going signal. If the input is $m(z)=B(z,y)$, the update $m'(z)=m(z)+m(v)B(z,v)$ is the comparison with $T_vy$. This representation works even for the zero input. `involutive` and `restored` prove single-turn and echo reversal with unchanged actors. `hit_formula` derives the actual three effective flags. Write $a=B(v,x), b=B(v,y), c=B(x,y)$. Those flags are $b,c+ab,b+a(c+ab)$. In `echo_delta` and `aggregate` the raw XOR at reader $z$ is split into the correction and the desired measurement. The four summands after evaluation on $z$ are the readings of

$$
(n\bmod 2)B(x,y)x,\qquad B(Lx,y)x,\qquad B(x,y)Lx,\qquad
Y(x,y)=\sum_v B(v,x) B(v,y)v.
$$

The lists may have repeats in these identities. The first and final actions of each echo are by one and the same column. A through-going signal joined from different paths need not satisfy the identity.

[Reuse](Reuse.lean) proves the calibrated diagonal, cyclic symmetry and repeated use, conditional on a calibrated dual map $D$ with $B(Df,v)=[f=v]$ for the **actual** distinct frame entries. In a separated full frame $L=FF^t B$ this is $D=L^{-1}$, since $D^tB=BD$ and $F^t B D F=I$. In particular precomposing a reply's row with $D$ supplies the row of the inverse-transported reply. `through_bit` evaluates this transformation on every column of the frame. `repeated` gives $Y(x,DY(x,y))=Y(x,y)$ at every probe. In aggregate coordinates $X=Lx$, $W=Ly$ this is $X*(X*W)=X*W$. This proof derives reuse for a bound implementation. It does not use a supplied cubic table or assume associativity.

## 2 · Proving what the two pilots can detect

[Pilots](Pilots.lean) treats the all-hit middle actor $t$. The choices $y=t$ and $B(t,h)=1$ cover all three stages. `exposes` identifies the first column's row after the first two turns of the first pilot. `sameEnds` uses a dual probe on the second pilot's last displacement to distinguish that column from any other calibrated column or a blank. This actor $t$ need not be positive. `oneFailsBank` proves that **any** middle actor hit by some resident prevents a single echo from activating all three stages throughout the bank. If the middle actor is zero, its own turn is silent. This is a lower bound on broadcast launches requiring complete stage coverage.

[Positive](Positive.lean) replaces the middle actor by a common positive frame column $p$. The pilots are now $t,Dp$. The condition $B(f,Dp)=[f=p]$ gives $B(f,p)B(f,Dp)=0$. Outer changes always occur on the first pilot and middle changes on the second. `firstProbe` and `positiveEnds` derive the first column's profile and the terminal dual check.

[Guard](Guard.lean) proves two complementary statements.

* `orderFree` assumes a fixed roster and a first-displacement list drawn from that roster, no longer than the roster itself. Equality of the summed rows under every separating probe implies a permutation. Every mathematical dual sees odd multiplicity, hence every element occurs. Length rules out duplication or a missing first response. The proof uses the dual to infer coverage from equality. No list of actor labels need be released.
* `guardLane` tests the second pilot's change across its middle stage with the all-hit probe $t$, and the first pilot's terminal displacement at $Df$ for the local first column $f$. It accepts exactly an enabled middle stage and a matching terminal column. The model fixes the middle step as either enabled on both pilots or stuttering on both, and restricts the terminal actor to a calibrated column or an absent turn. The assignment must remain fixed through later calls if the pilot evidence is to apply to them.

The permutation and lane checks together apply only if the measured displacements come from the same through-going rows that supply the sum. An equal copy with the same answers remains indistinguishable. Nothing here turns a column value into a reference to a unique physical occurrence.

## 3 · Finite checks and scope

[Twins](Twins.lean) evaluates independent natural-number bit-mask fixtures. It checks the two graph counts in ranks six and eight, dual probes and pilot calibration on these banks and the plane, raw and corrected test outputs, and concrete diagonal, reuse and restoration instances. `mapRows` XORs the indicated matrix columns. The concrete verification uses $D_6=(32,16,8,52,10,9)$ and $D_8=B_8$. The positive-pilot triples $(p,t,Dp)$ in ranks two, six and eight are $(1,3,2),(16,15,10),(16,255,97)$.

[Scalar](Scalar.lean) checks the closed defect formula studied in the [adversarial replay](../adversary/query.py). For a three-subset $A$ and its complement form the even parts $u=x_A+\operatorname{parity}(x_A)1_A$ and $v$ on the complement. Evaluate $z^t(uv^t+vu^t)y$. On all twenty choices of $A$, exactly one of the two projected tests fires, in each of the reference and positive panels. Every single first argument misses some choice. In particular $A=11,52$ miss all six individual axis launches in the stated ambient chart. These checks assume the defect formula. The identification of the twenty forms with these labels and reduction of their defects to that formula belong to the independent adversarial calculation.

These results cover specific operational and finite claims. They neither certify the entire interpreter, the correspondence of every emitted line with the abstract interface, the general converse from reuse to a Boolean frame, nor physical occurrence or progress beyond a given call.
