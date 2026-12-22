# What a difference remembers

[Research supplement](Read.html#more) · [The finished source](input/Endpoints/ThirdLate.lean) · [New recovery theorems](input/Endpoints/Order.lean) · [Kernel replay](logs/Endpoints/kernel.log)

Here is a precise reading of “otherness and charge.” Take charges to be labels in a set S. All probes are available and otherness means inequality. These are modeling choices. If probes are lost, or some unequal charges answer alike, the conclusions can change.

## The record has two ends

Write Rₐ(t) = [a ≠ t]. For distinct a and b, the complete record of where the two readings disagree is

    Δ(a,b) = { t ∈ S | Rₐ(t) ≠ Rᵦ(t) } = {a,b}.

At an endpoint, one charge says yes and one says no. Everywhere else both say yes. In particular Δ(a,b) and Δ(b,a) are identical. This works for an infinite set. If a = b, the record is empty.

**When can that difference itself be a charge?** The yes-set of a charge z is S with exactly z removed. So Δ(a,b) is a complete original reading precisely when S has three elements and z is the third. Even a weaker requirement works. Suppose one unordered pair of distinct charges singles out a charge unchanged by every relabeling that preserves the pair. The swap of the two inputs excludes both inputs. If there were a second outsider, exchanging the outsiders would move the answer. Exactly one outsider is necessary and sufficient.

At three labels, the complete readings are 011, 101 and 110. Comparing any two different rows gives the remaining row. Comparing a row to itself gives 000. Thus closing the readings under XOR produces silence as a fourth **reading**. This argument does not postulate a fourth original charge. The theorem also does not assert that inequality alone forces three charges.

If we additionally have a deterministic binary operation f commuting with all renamings, one observed f(a,b) = f(b,a) on a distinct pair forces a fixed diagonal and the third label everywhere off the diagonal. Therefore f(x,f(x,y)) = y. This is a separate law from XOR. On the diagonal the operation returns x while the reading comparison gives silence. See the originating [rule, represented and all_four proofs](input/Endpoints/ThirdLate.lean).

## The exact cost of restoring the arrow

In this follow-up I applied the Obelisk criterion to the complete difference record together with a backup label B. Exact recovery means some decoder returns the original ordered input on every realized record. The criterion says that every pair of inputs with the same recorded data must have the same target. Here the target is the ordered input itself.

| Permitted inputs | Exact requirement | Witness or obstruction |
|---|---|---|
| Distinct charges only | B(a,b) must differ from B(b,a) on every distinct pair. | A fixed ordering gives one bit [a < b]. A single label fails whenever a distinct pair exists. |
| Distinct charges with an invariant backup | Impossible as soon as two charges exist. | Swapping the labels preserves every invariant backup value and reverses the ordered pair. This assumes the backup alphabet is fixed under relabeling. |
| All ordered pairs, including repeats | A suitable encoder exists exactly when S injects into the backup alphabet. | On (a,a) the record is always empty, so all such inputs need different labels. Retaining the first endpoint attains the bound. |

**Why the increase is sharp.** On eight charges, 56 ordered changes produce 28 different two-element records. Choose one direction on each pair. That single orientation bit recovers all 56 inputs. Now add the eight unchanged cases. They all give the same silence. Three backup bits become necessary, and saving the first label suffices. This is a count of bits for exact fixed-width recovery. It does not measure energy or time. The separate [seven-time experiment](Read.html#timeset) also has eight inputs but uses a different record.

The [Lean addition](input/Endpoints/Order.lean) proves the general equivalence for distinct inputs, the one-bit construction with a linear order, the impossibility with an invariant encoder and the injection equivalence for unrestricted inputs. It imports the final Third.lean under the name ThirdLate and calls Obelisk.recovery_iff_constant_on_fibres. The [axiom report](logs/Endpoints/Order.log) contains only the usual three Lean dependencies.

## Why a physical scale still needs evidence

The same test can disprove a proposed decoder. In the [stress example](input/Stress/Stress.lean), keep the low-rank reading and energy at radius one. With the chosen normalization, b = 0 and b = 4 both yield (0,8). The energy slopes at that radius are 0 and −12. No function of the retained pair can give the slope on both models. The derivative calculation and failure of recovery are formalized. Relating that derivative to pressure and gravitational coupling uses the additional matter and geometry model supplied in the [source package](sessions/Obelisk-Stress.zip).

In a separate argument on completed binary comparison spaces, invariance under relabeling and idle extension together with a sequential cost bound give a proposed relative price per copy c rank(F−I) after taking a limit over copies. The written proof is in Price.md inside that package. The coefficient c can be zero. Even a positive c carries no specified physical unit. These distinctions matter if one asks the theory to predict an absolute scale.
