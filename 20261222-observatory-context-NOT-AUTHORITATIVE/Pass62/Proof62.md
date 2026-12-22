# What does it cost to keep the next answer available?

This calculation uses every session study. The selection rule is fixed. Take the **first refuted covers judgment** in each new study, in source order. These are 62 different demands on 62 finite domains. The rule makes the result reproducible. Choosing a different judgment can change the price. The construction is a test of how records compose, not an estimate of the total information in Obelisk.

## 1. One demand

Let $R_i$ be study i's retained record and $Q_i$ its demanded answer. For each occupied record $r$ form the answer set
$$
A_i(r)=\{Q_i(x)\mid R_i(x)=r\},\qquad k_i=\max_r |A_i(r)|.
$$
The minimum number of supplementary labels is exactly $k_i$. Within any one fibre, distinct answers require distinct supplements. Conversely number the different answers separately inside each fibre, reusing label numbers across different records. The original record and the number select the answer. A fixed-width register therefore costs $\lceil\log_2 k_i\rceil$ bits. Neither the number of cases nor the number of global answer values gives this quantity in general.

The [original evaluator](../fundamental-9d56c052/rust/src/dictionary.rs#L1044) reports the first collision and the worst number of distinct answers. I independently regrouped the evaluator’s output columns and checked both counts. The first collision can occur outside a worst fibre. The [selected cases](composed/worst.json) give one representative per answer inside a worst fibre for each study. Native replay checked that the added bits recover the answer, that they are determined by the old record and answer, and that every proposed bit has a deletion witness. Dropping bits from one particular code alone would not prove optimality. The counting argument supplies that necessity.

Across the 62 selected demands, 60 need two labels, [the wave readings](#read/S24) need three, and [the recursive translation](#read/S26) needs sixteen. The first exceptional record has the same current value of six ninths and next readings of one, nine and five ninths. The second has sixteen values $7+16j$ for $0\le j<16$ above a single literal profile. These distinctions survive the compilation. A single witness pair for each would understate its full price.

## 2. The order of questions changes the answer

There are at least three meaningful ways to share a memory across these studies. Keep the original record available in each experiment. Fix worst fibres to obtain matching lower bounds. An answer in a named study carries its own type.

|Handoff contract|Minimum labels|Minimum fixed bits|
|---|---:|---:|
|One study chosen before encoding, with its identity known to the reader|$\max_i k_i=16$|4|
|One study chosen before encoding, with identification required in the answer and no free study tag|$\sum_i k_i=139$|8|
|All 62 preparations independent and any one study requested after encoding|$\prod_i k_i=3\cdot 2^{64}$|66|

The first uses a common set of code numbers. The second uses disjoint ranges of numbers. For the second contract the untagged input record supplies no information about the chosen study. The receiver can have the same public vector of per-study records in all trials. If private record types already tell it which study is active, use the first contract instead. [RequestOrder.obl](composed/RequestOrder.obl) implements the disjoint family and checks that forgetting the caller leaves 139 possibilities, knowing the caller leaves at most 16, and retaining the slot alone leaves as many as 62 named answers.

The third contract is different even though only one question need actually be asked. Pick a representative for each answer in each selected worst fibre. Every tuple of representatives is a possible preparation by independence. Two tuples with different answer vectors differ on at least one named query, so one label cannot serve both. A mixed-radix index attains the product bound. Here the 60 two-label coordinates, the three-way choice and the sixteen-way choice give $2^{60}\cdot3\cdot16$. Since $2^{65}<3\cdot2^{64}<2^{66}$ the exact cost is 66 bits. The [48-case joint expression](composed/Joint.obl) checks the two exceptional factors on their actual outputs. The 60 other factors enter by the product proof. The full product was not enumerated.

**Removing independence.** Restrict the allowed joint preparations to a relation S. At a public vector r the exact count becomes the number of distinct answer vectors attained in S above r. This follows by the same separating-coordinate argument. It can be strictly smaller. Two binary studies with the same hidden bit have only two joint answer vectors. If a receiver can distinguish only their XOR and they always agree, even that bit disappears. Empirical overlap among research histories is therefore not a basis for multiplying session costs.

## 3. Coupling the cases through shared comparisons

To test another interface, take the specific pair returned by the evaluator for each of the 62 failures. Use $x_i=0,1$ for its first and second representative. These bits select alternatives in a designed experiment. They are not a proposed universal meaning for the different studies. The [interface record](composed/interfaces.json) binds each bit to a program digest, native receipt, judgment, two case positions, a common record and the two incompatible answers.

Join the studies in manifest order. The only available reading on a link is
$$ e_i=x_i\oplus x_{i+1},\qquad x_{62}=x_0. $$
A global flip preserves every link. Conversely, if two assignments agree on all links, their difference is equal at adjacent sites and therefore constant around the ring. There are exactly two assignments above any attainable link vector. The XOR of all links vanishes, giving one consistency check. One absolute answer anywhere fixes the orientation and therefore all named answers. On a path from 0 to j the intermediate values cancel in pairs and
$$ x_j=x_0\oplus\bigoplus_{i=0}^{j-1} e_i. $$

Remove any one link and the ring remains connected. Hence the reference still suffices. Remove any two distinct links and two components remain. Flipping the component without the reference is invisible. The same proof works for any undirected graph. With c components, the link map has exactly $2^c$ preimages on each attainable vector. Each component needs one reference to recover named values. If an extra question only asks for the XOR over a set U, a component flip changes the answer precisely when it meets U in an odd number of sites. That parity test gives the **exact requirement for that question**. An unaffiliated component can be ignored if its contribution always cancels.

[Ring.obl](composed/Ring.obl) computes each link and both reconstruction directions. Its 185 supplied cases include zero, the global flip, every unit vector, complements and prefix masks. The recurrences are linear over the binary field. Equality on every unit vector implies equality on arbitrary sums, so here the basis test extends beyond the enumerated cases. [The host calculation](compose.py) independently checks the coefficient identities for all 62 single-link erasures and all 62 destinations, a total of 3,844. The link graph and independent orientation choices were supplied for the experiment.

## 4. Make permission occur inside the computation

The preceding edition's final handoff supplied a gate bit. The [new program](composed/Contact.obl) starts with the archived six-slot comparison tables 712 and 728, crossed with three independent bits for two named owners and a scanner event. It lifts the original short-word calculations to all sixteen cases. Both controllers execute the common prefix
     
    3 3 2 3 4 4 3 3 2 2 1 2 3 4

The next request 5 succeeds in only one. This result becomes the guard for the three private answers. Let the pooled public answer be $s=a\oplus b$. For either fixed s, failure yields one observable state. Success reveals a and the independent event h, giving four observable states because $b=s\oplus a$. Thus the minimum at the handoff is five states. A refusal and an admitted all-zero report have to be distinguished. The evaluator checks that the guard cannot simply be dropped and that the masked second answer follows from the first, the guard and the pool. The [earlier proof](#read/Integration) extends the count to the larger independent families.

This closes the finite step from a specific request history to the handoff permission. It leaves explicit who chose the request sequence, who constructed the cases, and which actions are enabled after admission.

## 5. Apply the same test to the archive

In the 13 [recorded forks](composed/forks.json), the parent prefix at the branch point is the observation. The next public body is the target, represented by its captured digest. One prefix has four observed continuations, RECOVERY itself and the PLAN, ENT ORTH and later same-title complexity branches. A flag indicating only that a branch was taken misses the difference between the three children. Worst-case width is exactly two bits on this finite menu. The [fork expression](composed/Forks.obl) checks both single-bit failures and the two-bit recovery. The code numbers refer to the observed alternatives, with no claim of predicting a future human turn.

This is why the Observatory keeps reusable answer classes and occurrence records together. A computation can merge some cases for one purpose and still need the earlier records when a different user calls a different operation.
