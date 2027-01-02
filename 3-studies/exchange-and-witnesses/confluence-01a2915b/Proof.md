# What annihilates at a fusion boundary?

[Explore all 24 tables](index.html) · [Verification](Evidence.md) · [Lean](Probe.lean) · [The earlier obstruction](../active-01a2915b/Proof.md)

**Answer.** Opposite comparison readings do not force annihilation. F7 gives a sharp disproof. An additional two-output construction using only the existing turns, crossings and wiring gives exact cancellation on one output. With the same primitive language, even reversible devices agreeing on every isolated input can disagree on cancellation. The deciding issue is what identifies the two input orders and what remains recoverable on the other output.

## 1. Three meanings of zero

The [frozen primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) specify the interior field, boundary and admissible sites. They assign no amplitude to histories. [D2](../../../ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md), [F6](../../../ArkenOS/qntm-oblsk/obelisk/spec/F6/text.md) and [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) give an exact law on queries. For every admitted comparison w,

    other(p,q)(w) = p(w) XOR q(w).

Consequently p(w) ≠ q(w) forces other(p,q)(w)=1. Equality of the entire two profiles is necessary and sufficient for zero on the full query domain. Equal profiles self-cancel. Opposite replies leave a witness of their difference. This uses the actual definition of fusion. It introduces no law for combining two executions.

If the only data are two profiles of *future* responses [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md), then applying otherness to those responses yields zero at every continuation exactly when the histories have the same [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) state. An authorized continuation seeing the opposite readings disproves that equality. A comparison made earlier may cease to be readable. The quotient then identifies the histories but does not turn an occupied port into an empty one. Required trace ports still obey [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md).

Below, **silent output** means the actual F6 zero profile on a specified output. **Complete erasure** would mean the whole retained state matches the blank experiment. A reversible operation fixing the blank pair cannot send a different input to that same pair. The distinction between those claims is essential.

## 2. The residue is exactly the exchange actor

Use the [earlier mixed-port construction](../reference-01a2915b/Boundary.md). In the even subsets of six occurrences modulo complement, use the [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) overlap pairing. Choose m=14, n=15, p=16 and the transverse comparison w=24. Define

    r = m+n+p = 23,     t = w+n+p = 13,     s = t+r = 12.

Here + means only F7. The order of the columns below is m,n,p,w. [Residue.obl](Residue.obl) computes the profiles from the comparison table.

| Profile | Replies |
|---|---|
| 0 | 0000 |
| t | 1110 |
| s | 1111 |
| r | 0001 |

Thus t and s give opposite readings at w. Their fusion is r, which was invisible at the original three demands. One transverse comparison is necessary and sufficient to distinguish 0 from r in this pair of cases. The same bit distinguishes t from s. Even retaining t as a future actor suffices to distinguish 0 from r because B(t,r)=1.

Apply the actual [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) Tₐx=x+B(a,x)a. On the plane L={0,t,s,r}, the transformation J=Tᵣ exchanges t,s and fixes 0,r. **The residue of fusing the two profiles generates the operation that exchanges them.** It is mechanically active wherever such a test is admitted. On the binary alternative this agrees with the [frozen central word](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean). The identification of the two labels is supplied.

[F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) adds another important restriction on inference. The crossing C(x,y)=(Tₓy,x) cycles

    (t,s) → (r,t) → (s,r) → (t,s).

All three have the same ordered total transformation. The fixed w readings are respectively 01, 10, 11. Thus even the statement “the two factors give opposite readings” fails to descend to the ordered total. Keeping the port labels or declaring how the comparison travels is indispensable. F19 alone gives no rule that interchanging the two input slots leaves the first output unchanged.

## 3. Derive a merger by composing existing operations

Supply two ordered slots, a fixed actor r and access to the three external profiles K={0,t,s}. The internal set is N={r,t,s}, the three nonzero elements of L. The reversible identification

    E(x) = [Tᵣx,r]

exchanges 0 and r and fixes t and s. Use it on entry and exit. The true external blank is 0. This keeps an internal reference distinct from a silent external port. The three-symbol restriction and wiring are experimental choices.

With both slots in N apply in order

1. Cross by C.
2. Turn the first slot by J.
3. Cross again by C.
4. Exchange the two wires.

On internal u=E(x), v=E(y) the result is (d,T_d u), with d=J(Tᵤv). Decode both slots by E. Call the resulting two-output transformation U. [Fold.obl](Fold.obl) uses the actual turn constructor for every input. The reciprocal [Undo.obl](Undo.obl) turns the second slot between crossings instead. Both identities were checked even on all 16 pairs of L.

Each entry below gives both output slots. Rows select x and columns y.

| U | 0 | t | s |
|---|---|---|---|
| 0 | 00 | ts | st |
| t | tt | s0 | 0s |
| s | ss | 0t | t0 |

Opposite inputs silence the first output. Equal live inputs silence the second. The second output distinguishes ts from st after first-output cancellation. The whole device is bijective. F15 recovery needs one bit in that opposite pair and two binary probes for arbitrary inputs if only the first output was kept, since each first-output fibre has three members. Two comparisons against t,s on the second output attain that bound.

### Where the ternary law comes from

No coefficients were used to compute the table. Now name r,t,s on N by 0,1,2. For each x, Tₓ fixes x and swaps the other two. For equal x,y, the value −x−y equals x modulo three. For unequal x,y it is the remaining symbol, since 0+1+2 vanishes modulo three. Therefore Tₓy has description −x−y on N. In this notation J negates, and E transports the names to the external labels 0,t,s. The constructed table becomes

    U(x,y) = (x+y, x−y) modulo three,    U²(x,y)=(Jx,Jy).

This is a deduction about a particular composition. Its first output is a derived operation distinct from F7, which still has t+t=0 and t+s=r. In this new table t+t=s and t+s=0. Three equal live inputs return to zero under repeated merging, so unbounded integer multiplicity is not represented.

### Remove the sign convention from the derivation

Consider any fixed word made from the crossings, fixed Tᵣ turns on either slot, and wire exchanges, with no intermediate exit from N. In the derived coordinates all generators are invertible linear maps over the three-element field. The same holds for every word. More generally, fixed turns by other nonzero actors are affine and blank preservation removes the net translation. Require each isolated live input to reach both outputs. In the resulting two-by-two matrix all four entries are nonzero, hence each is 1 or −1. Independently applying the available J on input and output wires normalizes the first row and column to 1. Invertibility forces the last entry to be −1. This derives the subtraction pattern up to port labeling. Which physical output is silent for a named pair still depends on those labels.

[Exhaustive word closure](native/check.log) finds 48 distinct transformations for the stated four generators. Eight mix both isolated inputs into both outputs. All eight reduce to that same table. Exactly one transformation has the calibrated axes below. The four-operation route above is shortest in this generator menu, excluding chart changes. The broader primitive language also permits words outside this restricted class.

## 4. A matched falsification inside the same language

Before U, apply the reversible transformation

    K₀(x,y) = (x,T_[Tᵣx,x] y).

The actor [Tᵣx,x] is zero when x=0, and r when x is t or s. It can be recomputed from the unchanged x. No arbitrary Boolean gate, phase, external selector or input history is required. [Rival.obl](Rival.obl) computes all nine substitutions. This construction uses a generated actor, an operation excluded from the preceding restricted fixed-word argument. Define V=U after K₀. Both devices are bijections and agree whenever either input is blank.

| Input | U | V |
|---|---|---|
| 00 | 00 | 00 |
| t0 | tt | tt |
| s0 | ss | ss |
| 0t | ts | ts |
| 0s | st | st |
| ts | 0s | s0 |
| st | 0t | t0 |
| tt | s0 | 0s |
| ss | t0 | 0t |

Both respect simultaneous J exchange. Each uses the same first merger M on its two outputs, in the pattern (M(x,y),M(x,Jy)). Yet V records arrival order on the first output and fails regrouping. It routes the zero to the other slot. This refutes inevitability even with common calibration, exchange covariance and complete two-port reversibility. The stronger claim of complete erasure already fails for every reversible device.

## 5. The exact operational condition

For a carrier with blank e and involution J fixing e, let U be injective with

    U(x,e)=(x,x),       U(e,x)=(x,Jx).                         (A)

These are measured isolated-input requirements. The primitives alone do not supply them. Write M for the first output. Any J-fixed q gives U(q,e)=U(e,q). Injectivity forces q=e. In particular the entire four-symbol plane cannot obey (A), because J fixes r as well. The constructed word stays invertible on that fourth symbol while failing the calibration there.

Suppose the first output respects simultaneous exchange and is unchanged on reversing an opposite pair. Then

    J M(x,Jx) = M(Jx,x) = M(x,Jx).

The only possible value is e. This proof requires neither a finite carrier nor associativity. The [kernel theorem](Probe.lean) is PairPorts.dark. If a further retained output or hidden record distinguishes the two singly excited inputs, (A) must be tested on the complete device or the argument no longer applies.

### A stronger finite theorem

Let the carrier be finite. Assume a bijection U satisfying (A), an associative first operation M and covariance M(Jx,Jy)=J M(x,y). No assumption on the joint second output is needed beyond (A). Then M is an abelian group of odd order with J as inversion.

**Proof.** Calibration gives an identity, hence M defines a finite monoid. Exactly |K| ordered pairs have first output e, since U is bijective. In a finite monoid, ab=e makes a,b mutually inverse. Indeed left multiplication by a is onto and therefore one-to-one, whence ba=e. So each a can occur in at most one such pair. Counting forces an inverse for every element. The monoid is a group.

Covariance makes J an automorphism. The map x↦x⁻¹Jx is injective. Equality for x,y implies yx⁻¹=J(yx⁻¹), forcing y=x by the fixed-point argument. Finiteness makes this map onto. J takes each value of the map to its inverse, so J is inversion everywhere. Inversion is an automorphism only when every pair commutes. Every nonidentity element is now paired with a different inverse, giving odd order. Conversely every finite abelian group of odd order supplies (x+y,x−y) with (A) and J inversion. Doubling has trivial kernel and is invertible, giving a unique inverse for the two-output map.

In particular no full nontrivial binary profile space admits all those requirements. On three symbols the first law is forced by associativity and calibration alone, since the group has order three and inversion exchanges its two nonidentity elements. Requiring reuse of M on the other arm selects the full displayed table.

An alternative unlimited-carrier implication uses commutativity, associativity, the same merger on both outputs, J covariance, and attainment of every (e,p). If M(a,b)=e and M(a,Jb)=p, then M(p,Jp) regroups to M(M(a,b),J M(a,b))=e. [PairPorts.recombine](Probe.lean) formalizes this version. Neither version assumes additive histories.

## 6. The exact bridge to the active three-defect test

**Change of carrier.** The [previous no-go result](../active-01a2915b/Proof.md) tracked one definite pair of bits and a shared workspace. Here there are four simultaneous profile registers, one for each possible (x,y). All four persist through the circuit. There is no probability reading. A nonzero register is occupied. This experiment checks support of the two labels. It cannot be substituted silently for a probability measurement or a model in which only one label pair exists.

Let G be the inverse of any calibrated bijection U on K². Begin with p in register 00 and blank elsewhere. In the order 00,10,01,11 the previous three-defect sequence gives

| Cut | Registers |
|---|---|
| Seed | p,0,0,0 |
| G on x | a,b,0,0 where (a,b)=G(p,0) |
| U on y | a,b,a,b by (A) |
| Square XOR | a,b,b,a |
| G on x | G(a,b) followed by G(b,a) |

The survivor x returns to zero support iff both final second entries vanish. By (A), G(a,b) has second entry zero precisely when a=b. This proves the test on any carrier, formalized as PairPorts.triple.

On K={0,t,s}, the five isolated inputs use exactly the blank and all four outputs with both positions occupied. The four remaining inputs tt,ts,st,ss must biject onto t0,s0,0t,0s. We therefore obtain **three equivalent tests**.

1. M(t,s)=M(s,t). The only repeated first value among the four available outputs is 0.
2. Both orders of the opposite pair silence the first output.
3. Both nonzero seed experiments return x to zero and have a nonzero y=1 component. This is because both diagonal inputs tt,ss must supply t0,s0 in some order.

The equivalence does not assume associativity, arithmetic, sign covariance or the same merger on the second output. Two choices for each of the two residual matchings give exactly four passing tables out of 24. These are abstract reversible completions. Only U and V need explicit implementations for the counterexample.

| Seed t, final registers | 00 | 10 | 01 | 11 |
|---|---|---|---|---|
| U | s | 0 | s | 0 |
| V | 0 | s | 0 | t |

For seed s, exchange t and s in both rows. Each whole circuit is reversible. The nonzero outputs of U have equal profiles. No real-valued amplitudes, Born weights or continuum have been obtained.

### Minimum comparison cost

If only isolated-input tests are permitted, all 24 tables give the same record. The target is the cancellation property above. In a menu that tests the second-output occupancy for tt and ss, both tests are necessary and sufficient. With either test omitted, interchange the untested diagonal output of a passing table with one opposite output. The tested result is unchanged but the property fails. Under simultaneous J covariance one test suffices, since the two replies agree. U and V give the lower bound. These are exact costs for this menu. An unrestricted question asking the target directly would be another formulation.

With literal F7 on the plane the attempted paired record is (x+y,x+Jy). Adding r to both inputs preserves it. Conversely any collision has simultaneous difference fixed by J, hence difference 0 or r. The full plane has eight record fibres of size two. One transverse bit B(s,x) repairs all of them. The [native computations](native/check.log) verify both costs and the [kernel](Probe.lean) checks the latter repair.

## 7. Foundational conclusion

F7 determines fusion on profiles. For the actual opposite pair it leaves the exchange actor. A different, explicitly composed port device produces a silent first output and retains the distinguishing information on its partner. The three-defect support test for this device is precisely a test of order independence at the first output, within the calibrated three-symbol regime.

The next irreducible implication is whether the admitted wiring itself enforces the closed three-symbol carrier, the isolated-input responses and a first reading independent of exchanging the two arrival slots. If the comparison model allows the generated actor in section 4, reversibility and single-input behavior cannot decide it. Testing the two equal pairs does. Requiring equality of the two complete output pairs under slot exchange would instead conflict with injectivity. No external time, metric or geometry of a visualization enters these deductions.
