# Does charge and otherness force the common double or a return?

[Explore the four devices](index.html) · [How far the double alone goes](Return.md) · [Kernel proofs](Probe.lean) · [Reproduction and receipts](Checks.md)

**Neither follows.** Two charges can be different without specifying an action. Even if every step changes the charge, the two laws remain independent. This holds with the very same two possible answers, with identical initial and one-step readings, and even when a double can be distinguished from idle in all four cases.

The [preceding study](../foundation/README.md) concluded with two open obligations. That count tacitly assumed that a static distinction guarantees a *detectable change after AA*. The distinction need not occur there. There are three conditions in the quaternion criterion, with the third logically constrained by the second as explained below.

## What is supplied

The [source record](../../axiom-backend/EVIDENCE.md) gives “it is just charge and otherness” and “the dualities emerge”. This study tests what follows when the former specifies the charges and their comparison. It adds no law of time evolution to that phrase. The [metric-free field conditions](../../../obelisk-v7/core/Obelisk/Primitives.lean) can remain identical in every example.

To **state** the previous question I give the observer more. A and B are stable instructions. There is a common initial preparation and an answer $d(w)$ for every finite word $w$ read from left to right, including idle $\epsilon$. A new trial from this preparation is available. Repreparing externally supplies no internal path back. The only internal moves are A and B.

The target concerns every later reading, including stopping immediately. Write $F(u)(t)=d(ut)$ and $u\sim v$ if $F(u)=F(v)$. The three tests are

| Symbol | Meaning |
|---|---|
| D | $pAA\sim pBB\sim pABAB$ for every preparation $p$. |
| R | $wAA\sim\epsilon$ for some word $w$, possibly empty. |
| L | $AA\not\sim\epsilon$. |

D is the ordered formulation in the preceding theorem. The independence examples also work if D includes $pBABA$. The precise transient counts in [Return.md](Return.md) use the displayed formulation.

The basic Obelisk test asks whether equal input records always give equal targets. Here the record is the static charge structure, comparison, starting condition and the promised interface. A rule for changing the charges is the variable to be determined. It cannot be read from this record. The proofs below exhibit different extensions of the same input. No persistence, cancellation, inverses, admissible lifts, lower bound on return frequency or symmetry cycling the three **effects** is used as a premise.

## A direct counterexample with only four charges

Take the actual [guarded comparison](../../../obelisk-v7/core/ObeliskV6/Bridges/RefinementTable.lean#L59) on $0,X,Z,C$, where $C=X+Z$ and addition is XOR. The neutral charge compares negatively to everything. The other three compare positively exactly when distinct. All four comparison rows are different, so answering all static probes identifies the current charge. This is a stronger example than merely postulating one other pair.

Begin at C. A presents X and B presents Z. Denote the current charge by $x$ and the presented one by $q$. Use the following two possible local rules.

| Encounter | Rule 1 | Rule 2 |
|---|---|---|
| Current charge zero | Take $q$ | Take $q$ |
| Same active charge | Go to zero | Go to zero |
| Different active charge | Take the third active charge | Take $q$ |

Both rules use only the comparison table and the two participants. Each changes the current charge on every step. Both respect **every** permutation that preserves the comparison. All four charges are reached. No additional memory or hidden readings are used.

* Rule 1 is translation by $q$. It gives $AA=BB=ABAB=$ idle at every charge. Both laws hold. L fails despite the presence of active otherness and actual change on every move.
* Under rule 2 the first move leaves C. Every subsequent charge belongs to $\{0,X,Z\}$. Thus no nonempty history ever restores C. Starting at C, AA and BB end at zero while ABAB ends at Z. Both laws fail.

[Lean verification for every history and renaming](Probe.lean#L57) · [Exhaustive check](audit_cases.log)

There is little freedom hidden here. Among uniform deterministic rules of the form $T(x,q)$ for an active $q$, the six renamings leave 16 rules. At $(0,q)$ and $(q,q)$ the stabilizer of $q$ allows only 0 or $q$. On distinct active inputs it fixes all four outputs. Requiring every step to change the state leaves exactly three rules. The remaining rule sends distinct active inputs to zero and also fails both tests at C.

## Independent variation even with a detectable double

The following construction is a witness family. Its extra coordinates are **granted to the rival devices**. No claim that the primitive creates them is needed. Every device has the same state space $(x,y,s,h)\in\{0,1\}^4$, initial state 0000 and output rule. Use XOR throughout. Each move toggles its own visible coordinate. The possible implementations are

$$
 A:(x,y,s,h)\mapsto(x+1,y,s+x,H(h)),\qquad
 B:(x,y,s,h)\mapsto(x,y+1,s+y+kx,H(h)).
$$

There are two independent choices of local operation. B can read $x$ or leave that connection absent, giving $k=1$ or $0$. Both moves either toggle $h$ or write 1 to it. These are executable Boolean formulas. No test for a loop, prior history, commutativity or future equality occurs in them. The index of the device is never supplied to the observer.

**One common readout.** Answer with the first of any two distinct charges when $x=y=0$ and $s=h$, and the second otherwise. For the table call the first answer 1. The first three answers, at idle, A and B, are 1, 0, 0 for every device.

| B reads $x$ | Update of $h$ | Answer after AA | Answer after ABAB | D | R | L | Distinct futures |
|---|---|---:|---:|---|---|---|---:|
| No | Write 1 | 1 | 0 | No | No | Yes | 9 |
| No | Toggle | 0 | 1 | No | Yes | Yes | 8 |
| Yes | Write 1 | 1 | 1 | Yes | No | Yes | 9 |
| Yes | Toggle | 0 | 0 | Yes | Yes | Yes | 8 |

[Formal two-charge theorem](Probe.lean#L212) · [Native results](binary.log) · [Raw inputs and outputs](receipts)

**Why it works.** AA and BB change $s$ by 1 and leave $x,y$ unchanged. ABAB changes $s$ by $k$ and leaves $x,y$ unchanged. Both updates of $h$ give the same result after two steps as after four. For $k=1$ all three terminal states coincide on every preparation, so every later reading agrees. For $k=0$ even the immediate readings disagree from the start.

When $h$ toggles, AAAA restores the entire state. L is already visible after AA. When $h$ is overwritten, every nonempty history has $h=1$. To match the idle reading, such a history must end at $(0,0,1,1)$. Two more A moves then give answer 0 while AA from idle gives 1. No possible nonempty word restores the initial future. Here L requires a later observation. In general $\neg R$ implies L, since otherwise the empty $w$ witnesses R.

**Exact minimum repair for these four rivals.** The target is the pair of truth values $(D,R)$. The starting record and even all projected $(x,y)$ trajectories agree. Every successful refinement must separate four outcomes by [the recovery criterion](../../../obelisk-v7/core/Obelisk/Recovery.lean). Two binary answers suffice. D holds precisely when the answers to AA and ABAB match. R holds precisely when the AA answer differs from idle. This decoder is unchanged by swapping the answer names. Testing these properties after establishing the collision adds information. It does not derive either law from the original record.

## What stronger meanings of charge change

* **A unique other.** If every unequal element is the unique other of a given element, the inhabited carrier with a distinction has exactly two elements. Its exchange squares to the identity by [OneOther.twice](../../../obelisk-v7/core/Obelisk/Readings/OneOther.lean). If this charge is the entire state and both moves must choose its other, both moves are the same exchange. D and R then hold trivially and L fails. Using an exchange as the whole update is an extra premise. The theorem on any two answers above distinguishes a two-valued *output* from a two-state *device*.
* **Exact conservation.** Put three distinct active charges on three sites. Swap sites 1 and 2 for A and 2 and 3 for B. All charges, their sum and identities persist. AA and BB restore the configuration. ABAB is a nonidentity three-cycle. Hence conservation and finite reversible updates need not give D. For a counterexample to R even with invertible charge-preserving moves, put a finite nonempty pattern on the infinite square lattice and translate it one site east or north. Read positions against fixed probes. No positive word brings the finite support home. The moves preserve the total and the alternating comparison summed over sites when both arguments translate. Inverse translations are unavailable as positive words. A finite state bound plus an injective A would instead give a return by periodicity.
* **The static comparison is also the commutator.** This identification is already extra. In the [guarded quadratic refinement construction](../../../obelisk-v7/core/ObeliskV6/Bridges/RefinementTable.lean#L69), $q(C)=q(X)+q(Z)+1$. The same pairing allows all four pairs of input values. Only $(1,1)$ equalizes the three squares. [Lean](Probe.lean#L151). The other three yield dihedral lifts. Choosing a particular refinement from the start would prejudge D.
* **The previous disagreement theorem.** [That result](../../return-from-otherness/README.md) imposes stable outer changes and a triangle identity for second changes. It concerns a different observable and restores words repeated twice, making the double invisible there. Neither law was imposed here. The [previous port proof](../foundation/Models.lean) also exhibits different wirings of the same ternary exchange.

## What cannot be certified from finitely many arbitrary trials

Without a structural promise, even unlimited *finite* agreement with a returning device cannot prove D or R. Fix a trial length limit $N\ge2$. Use the fourth device as the baseline for each of these two modifications.

1. To destroy D while retaining R, flip the good reading exactly on lengths congruent to $N+1$ modulo $4(N+2)$. A prefix of length $N-1$ makes the AA and ABAB comparisons disagree. A string of $4(N+2)$ A moves is a return because both the original state and length residue are restored.
2. To destroy both, replace the answer by a constant beyond $N$ and choose the threshold to fall just after a multiple $M\ge N$ of four. Use the opposite of idle beyond $M$. At the prefix $A^{M-2}$ the AA reading is idle and ABAB has crossed the threshold. After every positive word, appending $A^M$ fails to match its reading from idle.

The second construction may take $M=N$ if $N$ is divisible by four. For any finite adaptive protocol use the maximum length it actually asks on the unmodified device. By contrast, [the nine-comparison theorem](Return.md) assumes D explicitly and then decides R exactly.

**Conclusion.** Otherness allows distinctions. Identifying which operations implement their composition, whether the initial future is attainable again, and where a double is detectable requires information about the experiment. The result is a logical separation under the stated meanings, with no proposed replacement axiom silently identified with the original one.
