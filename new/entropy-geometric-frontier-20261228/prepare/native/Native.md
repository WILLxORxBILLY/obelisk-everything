# Preparing one nonlinear coordinate with the existing operations

[Report 24](../README.md) · [Quartet.obl](Quartet.obl) · [Selector.obl](Selector.obl) · [Numerical replay](physical.py) · [Native evaluator](native.py)

## 1. A four-word obstruction in the actual packet

At any one of the eight active addresses, encode the chronological window with its first bit least significant, as in [Report 23](../../cycle/native/Native.md). Select the window code $142+8p+16q$ with **binary vector addition** (XOR) and $p,q$ independent bits. Thus $p$ complements window bit 3 and $q$ reads bit 4, numbered from zero. The [fixed 512-bit witness](../../cycle/winner.txt) gives the following entries.

| $p$ | $q$ | Window code | Phase $i$ | $s_{i+9}$ | $J_9(i)$ |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 142 | 158 | 1 | 0 |
| 1 | 0 | 134 | 313 | 1 | 0 |
| 0 | 1 | 158 | 491 | 1 | 0 |
| 1 | 1 | 150 | 132 | 0 | 1 |

Here $J_9(i)=s_i+s_{i+1}+s_{i+8}+s_{i+9}$ over the binary field. It is the first private difference in the native block of Report 23. Even for a different implementation of this trace in the same public chart, the tenth sign must be a fixed linear read of the prepared state by composition with the future turns.

The four public input profiles sum to zero, including hub and address offsets. With a common private start, every fixed word of [F18 turns](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) preserves this cancellation. So does any affine preparation. The two requested columns both break it. The witness is minimal for an even cancellation among distinct raw words because no two distinct profiles sum to zero. Even a fixed word of total productions on one live input followed by a single comparison cannot return $s_{i+9}$ here. It would have to succeed on the first three cases. Every successful test pulls back to an affine equation on that plane, so all tests would succeed on the fourth too. This uses the single-profile hypothesis of [Observer 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/067ad533b9bef1e9522622b94954fde547e5f9e3/new/observer-composition/REPORT-16.md).

[Quartet.obl](Quartet.obl) represents the **varying coordinates** as a comparison plane. The read named `ninth` is the supplied offset-nine column checked against the witness. The plane's `produce` followed by comparison recovers $J_9=pq$ on this section. The same production loses a required distinction for reuse. The controls check cancellation, determination, failure of a zero-product bank and success with one shared product. The plane certifies the restricted bit calculation. The original public star and the representation of its signals have different pairing matrices.

## 2. A three-turn expression for a silent target

Consider a profile $x$, fixed probes $a,c$ and a fixed target $d$. Write $p=B(a,x)$ and $q=B(c,x)$. Require $B(d,x)=0$ on the specified input domain. Supply permission to use $x$ as an actor and to reuse named expressions in several slots. Form
$$
 u=a+T_x(a),\qquad
 v=T_c(u)+T_{c+d}(u),\qquad
 y=x+v .
$$
Here addition is [F4 disagreement](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md). Symmetry gives $u=px$ and hence $B(d,u)=0$. The two remaining turns add to $B(c,u)d=pq d$. Thus
$$
 y=x+pq d .
$$
The expression uses no external branch or new operation. Its access assumptions matter. Turning by the variable $x$ is different from applying the fixed actor $a$ to $x$. A single live path with no surviving copy cannot be inferred from a diagram with fanout.

If $B(a,d)=B(c,d)=0$, the controls do not change, silence persists, and the same expression undoes the update. [Selector.obl](Selector.obl) uses three comparison pairs $(e,a),(f,c),(d,h)$ and $x=pe+qf+zd$. It checks all eight inputs, including a nonzero target. It equates the output bit to both $z+pq$ and the column obtained by selecting between $z$ and $z+q$ using $p$. The supplied Boolean control is used for this **comparison of results** only. The expression for the profile uses only `other` and `turn`. The script also checks that interchanging actor and target in the first turn fails. In [the replay](physical.py), an occupied listener falsifies the transfer identity, and a control that reads the changing target produces a collision.

This proves a conditional implementation for a Boolean product bank. If each affine operand is accessible by a probe, each blank silent coordinate has a listener, and the stage permits this expression reuse, the result of a paid product can be appended on that coordinate. A sum of previously stored bits is available by a sum of their listeners. Reverse the sequence to undo the writes once any required outputs are separately retained. Access to all these operands, storage and the transfer of final outputs are additional resources. Reversibility of the evaluated map on its stated domain does not make the intermediate uses of $x$ into a serial permutation on one profile.

## 3. Exact local price under a separate expression cost

With a single variable profile $x$, arbitrary fixed profiles, free F4 sums and reuse, charge one node for each distinct `turn` or total `produce` on two profile expressions. Demand a profile as output. There is no conversion of answer columns to profiles in this cost model. Let the inputs form a binary affine space of dimension at least three. For any injective map $x\mapsto x+K(x)$ with $K(x)$ in a fixed linear subspace silent against every input, **two charged nodes force $K$ to be affine**.

Indeed, until the first comparison every operand has the form $b+\epsilon x$ with $b$ fixed. The comparison of two such expressions is affine by bilinearity and $B(x,x)=0$. On each nonempty slice of this bit the first result again has that form. On this slice the second comparison is therefore affine too. Every nonempty cell after two tests contains at least two inputs. The final sum on each cell has to carry coefficient one on $x$, since coefficient zero would contradict injectivity. This reasoning also covers shorter programs by padding with unused nodes.

On one first-test slice, suppose the second comparison takes both values and changes the resulting displacement. For a turn, write the second result as $Y+gA$ for actor $A$, target $Y$ and bit $g=B(A,Y)$. For a production it is $g(A+Y)$. To influence the output it must occur with odd coefficient in that sum. The difference term $D$ between the two branches, respectively $A$ or $A+Y$, has zero coefficient on $x$ because both final coefficients are one. Hence $D$ is constant on this slice. It is a difference of two allowed displacements, so it is silent against every input. But $g=B(D,Y)$ in both cases. With $Y=b+\epsilon x$ this bit is constant, contradicting the split.

Consequently $K$ is constant on each first-test slice, hence affine in the first bit. For two independent invariant controls and a nonzero silent target, $K=pq d$ is nonlinear. The three nodes above are therefore optimal for this local reversible operation. The bound also holds on the clean target slice if at least three independent varying inputs remain, as they do in the raw nine-bit bank. It prices one operation on a profile. It does not add across a circuit without a separate direct-sum proof. The [Boolean tariff](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md) in `build` charges just **one shared product** for the same three answer columns. Neither tariff is an intrinsic command count for a single fixed F18 program.

## 4. Verification boundary

From this folder run `bash verify.sh` to check the quartet against the original word and packet, the local transfer, the negative controls, and the small affine cuts. For `bash verify.sh --full`, set `WORKDIR` following [the prepared evaluator instructions](../../native/README.md#reproducing-the-checks) and use Lean 4.36.0. The [native log](native.log) gives Python, Lean, evaluator and certificate identities. All 37 judgments pass as stated, every isolated reversal fails at its own index, and [the independent evaluator](independent.log) agrees without skips. The archival `certify` exits 2 on its missing `StandardComplexity` import. Lean checks scratch copies of the generated certificates with only the unused import removed, warnings fatal, no `sorry`, and reported dependencies contained in `propext`, `Classical.choice`, `Quot.sound`. The replay compares every read and all sixteen intermediate profiles of the silent transfer and forty additional values in the occupied case to direct calculations. The general two-node exclusion is a written argument. The native cases verify its local witnesses.
