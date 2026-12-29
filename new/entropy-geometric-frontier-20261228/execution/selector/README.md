# Eight bits of local memory force the raw ratio

[Independent replay](check.py) · [Exact counts](check.log) · [F18 restrictions](../../sweep/rank/README.md) · [Terminal question](../../sweep/README.md#one-recoverable-question-forces-the-ratio)

This is a conditional selection theorem. The [packet](../../intrinsic/packet/README.md) supplies the names and the signed words. We grant the reversible exchanges of the [preceding study](../../sweep/README.md#the-records-and-the-allowed-experiment). The [D7 selector requirement](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) by itself does not require an invertible update, full exploration or a smallest memory.

## Local decisions and a sharp bound

There are 286 flat records and eight curved profiles. Each has 512 extended ranks. At a flat the rank is erased in the raw report. At a curve the rank determines the complete signed word together with the profile.

Give the selector a common independent bank of $K$ memory values over **every** record. All combinations of record, rank and memory are possible starts. Both the choice of a single permitted F18 actor and the updated memory are functions of the visible record and the present memory alone. They never inspect the rank. There is no external phase input. Require reversibility of the combined deterministic update. Count the pre-command state at every tick, including silent ones.

**Exploration requirement.** From every start, eventually see every raw word. In fact it suffices that one run sees all 4,096 signed words and that no flat start stays on the flat side forever. These requirements only concern reachability, with no prescribed multiplicities.

**Theorem.** The least $K$ is 256. At this minimum every admissible selector has exactly the desired raw frequencies from every start. After erasing the flat rank, each flat word occurs 512 times and each sign word once in the least full return of 150,528 ticks. In particular no recoverable terminal word can increase the yes frequency of the one-bit question. This conclusion uses neither sign fairness nor a weight inequality.

**Proof.** In the [single-turn normal form](../../sweep/rank/README.md#normal-form-when-all-completions-communicate) the update is
$$
(x,u)\longmapsto (g(x),u\oplus s(x)),\qquad x=(i,b),
$$
where $i$ is the record, $b$ the memory and $u$ the rank. The shift is zero on silent ticks. The connected menu of the preceding study suffices. Under full raw exploration connectivity also follows from one run visiting all ranks of one curve and the record paths to all other vertices. Two distinct inputs to the same $g$-image would both map their whole rank fibres onto its fibre. Thus combined reversibility is equivalent to $g$ being a permutation.

Fix a cycle $J$ of $g$ and put $\delta_J=\bigoplus_{x\in J}s(x)$. A full lap adds $\delta_J$ to any rank. The least return takes $t_J=1$ lap if the shift is zero and $t_J=2$ otherwise. For a curve $v$, let $n_v$ count the slots of $v$ lying in $J$. At most $t_J n_v$ different words of $v$ can appear along any run on $J$. The exploring run therefore needs
$$
512\le t_J n_v\le 2n_v\le 2K
$$
at every curve. If $K=256$, it occupies **every** slot of every curve and takes two laps. Any other projected cycle would be confined to flats, violating the no-stall condition. Hence the exploring cycle contains all $294\cdot256$ projected states. Every flat occurs twice per slot, and each of the 512 visits at a curve must give a different word. All other starts differ by a rotation and a constant rank XOR, so the result holds for them too. The usual allowed terminal question then counts eight whole records minus one signed word, always $8\cdot512-1$ yes ticks. This proves the theorem once existence is shown.

## A selector built entirely from local choices

Use the [312-dimensional comparison](../../sweep/README.md#why-a-single-turn-restricts-the-hidden-state). A command $(f,v,s)$ is the fixed turn by $r_f+r_v+\sum_j s_j p_j$. It exchanges flat $f$ and curve $v$ with rank shift $s$. It is silent at other records. We grant the finite menu needed below. We count one turn per tick and allow a simultaneous deterministic update to the selector register. No limit is imposed on the size of the combinational decision table.

The following recipe compiles a cycle into a table of the form
$$
(i,b)\longmapsto ((f,v,s),b').
$$
Its integer $j$ is used only to construct the table. At execution the selector reads $(i,b)$ alone. Each finite output bit can equivalently be expressed by XOR of indicators of disjoint input rows. Each indicator is a product of supplied bits or their complements. This gives a construction using the [D7 operations](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) given the input bank and constant one.

1. Set $k=256$ and list $8k$ curve entries in order $v_j=286+(j\bmod8)$. Immediately before entry $j$ put a block of flat $f_j=j\bmod286$. If $f$ is used in $m_f$ blocks, give its first block length $k-m_f+1$ and every later block length one. Each record now occurs exactly $k$ times. Label successive occurrences of each record separately with slots $0,\ldots,k-1$.
2. At each labeled occurrence store the slot of the next occurrence in the cyclic list as $b'$. Within a flat block command a swap on a different flat, so the state stays put while the slot changes. On exiting a flat use the exchange with the following curve with shift zero.
3. On leaving curve $v_j$ use the exchange with the next flat and shift $z_j\oplus z_{j+1}$ where $z_j=\lfloor j/8\rfloor\bmod256$. Subscripts wrap cyclically. In the last such exchange only, also XOR 256 into the shift.

Every local key occurs once, so the table is total, deterministic and reversibly advances the projected state. Starting with rank zero, the curve ranks in lap one are $z_j$. Each curve receives all 256 low bytes. Lap two gives their high-bit complements. A constant initial XOR preserves this enumeration. This constructs the claimed minimum and verifies that the chosen actor menu connects the extended states.

Even the current slot is recoverable on the orbit from a finite history of visible records. For instance, the first block of flat 0 has length 249. All its other blocks have length one. The cyclic visible sequence therefore has no nonidentity rotational symmetry. One projected lap of past records determines the rotation and the slot. This is a statement about information already present in a running trace. The implementation uses the eight-bit register and an initial value.

## Exactly what the minimum buys

Assume full exploration from every start. Every projected cycle then needs at least 256 slots per curve. Thus there are at most $\lfloor K/256\rfloor$ projected cycles. For $256\le K<512$ there is only one. This forces all **visible** frequencies equal for that entire range. Exact signed-word frequencies would also require $512\mid t_J K$, so $K=256$ is the only exact solution in the range.

More generally, in any exact cycle let $\lambda$ be its number of visits per signed word. The number of ticks at every visible record is then $512\lambda$. Thus its number of projected slots at each record is $512\lambda/t_J$, a multiple of 256. Summing cycles proves $256\mid K$. Conversely disjoint copies of the constructed controller attain the target at every positive multiple of 256. Full exploration is possible at **every** $K\ge256$ by the same recipe with $k=K$. When $K>256$ the low byte zero repeats. If $256\nmid K$, the frequencies cannot be exact. For larger multiples of 256 change just $z_{2048}$ from zero to one in the construction and compute both neighboring shifts by the same recipe. The low bytes at the first profile still cover all possibilities, but zero occurs less often than one. Thus only the minimum forces exactness among all controllers with full exploration.

| Control | Flat visits per return | Signed-word visits per return | What fails |
|---|---|---|---|
| $K=256$ | 512 each | 1 each | Nothing |
| $K=257$ | 514 each | 4,080 once and 16 twice | Sign equality |
| $K=512$ split | 510 and 514 at two flats, 512 elsewhere | 1 each | Flat equality |
| $K=256$ with a merge | 510 at one flat, 512 elsewhere | 1 each | Reversibility and flat equality |

* **One extra slot.** The same recipe at $k=257$ visits each profile 514 times. In the zero-start orbit excluding sign word 1 instead of the all-plus word gains one yes tick. This is a counterexample to the one-sided test even with visible equality.
* **Fair signs and a failed test.** Take two projected cycles at $K=512$. Allocate 256 slots of each curve to each. In the first cycle give aligned flat 0 only 255 slots and aligned flat 1 a total of 257. Reverse these in the second cycle. All other flats split equally. Change the two first block lengths accordingly and use disjoint slot ranges at each record. Everything remains reversible. Every start still visits every sign word exactly once per return. The two shifts in aligned counts cancel in the depth and the crossing survives. Exchanging the overweight flat with a curve other than the all-plus profile gains two yes ticks. The extra slot bank is a concrete resource here, with no random choice of start.
* **One irreversible step.** Omit a single slot of flat 0 in the minimum construction and direct the extra local input into the cycle by a silent command. This is a total selector with every start eventually covering every raw word. Every recurrent visit count is unchanged except that flat 0 loses two ticks. Individual F18 turns remain reversible. The full update has a collision.

Run **python3 -I check.py** from this directory. The [log](check.log) records the finite checks. The code compiles the local table, audits its image, then follows only its current inputs, applying the F18 comparison on each step. It reconstructs the original twelve sign bits and checks multiplicities, return shifts, cycle decomposition and the crossing controls. The all-start claims use the rotation and constant-XOR proof above. This is a construction and finite check, with no claim of a physical packet selector.
