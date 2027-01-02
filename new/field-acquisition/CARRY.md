# A closed sequence of norm reads and the price of one missing turn

[Offline experiment](carry.html) · [Schedules and corrections](carry.json) · [Native receipts](carry-native/receipts.json)

## Result and contract

Once [collision repair](THEOREM.md) has selected an ordered list of distinct nonzero rows, do we have to undo each comparison before moving on? For one fixed sensor, the following answers hold.

|Six-prime panel|Separate trips|Closed word, optimal|Norm observations in the protected run|Final trusted comparisons|
|---|---:|---:|---:|---:|
|Rational 313, b=2|36|20|10|4 clean, 5 active|
|Dyadic 2 over K, b=63|40|22|10 + 1 opening guard|4 clean, 5 active|

Counts in the two middle trip columns are sequential F18 slots, including restoration. A single active omission adds one corrective turn. Arbitrary dirty readings can also require one fresh run. The 22 bound concerns this specified panel. Choosing different code rows can alter the bound. The guard belongs to the omission protocol only.

We work over binary charge with the supplied alternating comparison
B((u,v),(x,y))=u·y+v·x. A turn T_g X=X+B(g,X)g is an involution and preserves B by expansion. The initial state is (0,s), with every n-bit s admitted. A fixed word uses any named actor. The only normal observation is b·y at a clean boundary x=0, with no change to the state. Require exact pointwise return. No free permutation, side observation, input-dependent actor or intermediate duplication. Fixed order means a cyclic route through the required masks beginning and ending at b. Move b first when present. The two historical routes also reorder other questions and put the output back in the original order. Trusted fault checks are additional access after the word. We distinguish this from an arithmetic norm interface.

These conditions follow the F18 implementation in [SYNTHESIS §7](SYNTHESIS.md). Supply of the charge space, actors, calibrated arithmetic interpretation, retention of answers and trusted controls are assumptions. The equations below derive consequences. They do not establish physical execution.

## 1. Uniform optimal closure with one additional prepared coordinate

Let k be the number of changes in the list a₀=b,…,aₖ=b, ignoring consecutive repeats. When at least one requested row differs from b, the minimum over orders is the size of the union of the panel and {b}. Otherwise k=0. Every change costs at least two turns. Indeed a single actor (u,v) acting between two clean boundaries is silent on all admitted states there. If u=0 its comparison vanishes, and if u≠0 every active case leaves a dual residual. Distinct linear questions differ on a singleton witness. This lower bound includes the final return because b would then be read correctly again. It applies also with a prepared subspace of smaller dimension.

**Construction.** Add one axis w to the prepared half, initially zero, and its dual. Require the extended sensor (b,1). Extend aᵢ by the same last coefficient. Write dᵢ=aᵢ+aᵢ₊₁ with last bit zero. For each edge apply

    T_(dᵢ,0) followed by T_(dᵢ,w).

The two comparisons agree since dᵢ·w=0. Both dual changes cancel. The new prepared bit toggles by dᵢ·s. It holds (aⱼ+b)·s at boundary j by telescoping. The sensor therefore gives aⱼ·s and the last bit returns to zero. This attains **2k**, for every order and every n. One requested mask equal to b needs just the direct read. An empty panel costs nothing. This construction uses one update direction. With no extra axis a fixed direction w would have to satisfy aⱼ·w=1 throughout any nontrivial such tour, since the prefix map is I+w(aⱼ+b)ᵀ and must be invertible. Conversely those equations suffice by the same pair construction. For the six singletons w must be 63 and the even row 27 violates the test. Thus a spare is sometimes necessary **within the one-direction class**.

**Payment.** [lift.py](lift.py) writes 2k actors in O(kn) elementary bit operations and space for explicit masks. Forming arbitrary actors costs O(kn) named binary sums, depth O(log(n+1)) per actor in parallel. Bit simulation of each turn takes O(n) Boolean gates and O(log(n+1)) depth. This gives O(kn) routing gates and O(k log(n+1)) sequential circuit depth, excluding sensor evaluation, recovery and demand selection. An ordinary parity circuit already answers m explicit questions with O(mn) gates in O(log(n+1)) depth in parallel. This is an access-constrained optimality result.

For the uniform dyadic implementation take b all ones, distinct odd data primes 3 or 5 mod 8 as in §7. Choose the first unused prime 3 mod 8 for w. Sieving up to the (n+1)st such prime suffices even for large input labels. This cutoff is O((n+1) log(n+2)) by the unconditional prime number theorem in a fixed progression. Doubling bounds and trial division also give polynomial bit time including comparison to the bank. Include the new label in M, the product of all labels, and recompute F=2+((−M) mod 8)M. Then F≡1 mod 8 and F≡2 at every data label. In K=ℚ(√F) the dyadic place splits and the inert data places kill their local obstructions by degree two. Thus Q=2 tests total parity, using the local-global input in [the ledger](SYNTHESIS-SOURCES.md). This changes the bank and potentially K. For the original six the extra label would be 43. The table uses **no** extra label.

With L the sum of extended label bit lengths, M and each prepared product D need at most L bits, F at most L+3. Schoolbook construction takes O(L²) bit operations once labels are supplied, with O(L²) per explicit D rebuild or O(n) small residue updates per dyadic response given reduced labels. A balanced product uses at most ceil(log₂(n+1)) multiplication levels. In the original bank M=1,181,895 and F=1,181,897 both use 21 bits. Q=313 needs 9 bits and h=1/157 uses 1 and 8 bits. Q=2 uses 2 bits and h=2/3 uses 2 and 2. Reuse fixed calibration. A rational response can be evaluated by reducing D modulo 313 and testing the residue against the 156 nonzero squares. A dyadic response tests D mod 8 for 3 or 5. The exact prepared h=2/(D+1) needs at most L+1 denominator bits. On integers through M the minimum adjacent gap is 2/(M(M+1)), so absolute error strictly below 1/(M(M+1)) suffices for unique recovery, 41 fractional bits here by truncation. This is a sufficient grid for the whole integer range. No analog conversion is required. See [the fold derivation](THEOREM.md). None of this decides polynomial prime synthesis for a sealed unchanged rational carrier.

## 2. No spare on the historical bank

For fixed n-bit directions w,z with b·w=1 and b·z=0, choose each vᵢ=w+tᵢz. A change with this direction is forced to add vᵢdᵢᵀ to the prefix matrix by differencing the two observed rows. Put

    rⱼ = Σ(i<j) tᵢ dᵢ
    Mⱼ = I + w(aⱼ+b)ᵀ + z rⱼᵀ.

Then bᵀMⱼ=aⱼᵀ. Require rₖ=0 for z≠0 and, at every j,

    (aⱼ·w)(1+rⱼ·z) + (aⱼ·z)(rⱼ·w) = 1.

The latter is det Mⱼ=1 by det(I+UVᵀ)=det(I+VᵀU) with two columns. These are linear equations in t. They are necessary and sufficient within this class. Indeed put uᵢ=Mᵢ⁻ᵀdᵢ. The determinant ratio for Mᵢ₊₁=(I+vᵢuᵢᵀ)Mᵢ is 1+uᵢ·vᵢ=1. The actors (uᵢ,0),(uᵢ,vᵢ) therefore implement exactly that update. Closure follows from Mₖ=I.

|b|Masks including return|w|z|t packed low edge first|Candidates tried|
|---:|---|---:|---:|---:|---:|
|2|2 1 4 8 16 32 27 45 14 48 2|19|60|290|309|
|63|63 1 2 4 8 16 32 27 14 45 48 63|19|45|244|301|

The two orders are supplied witnesses. [carry.py](carry.py) enumerates w,z in numeric order and solves each system with free variables zero. For supplied directions the naive bit cost is O((n+k)³+kn³) including recomputing all inverse solves. Trying all direction pairs can add a factor 4ⁿ. No uniform polynomial bound for this no-spare search is assumed. These two witnesses meet the global turn lower bound in §1, including outside the two-direction class.

## 3. Why a missing turn is a different error

Allow either one response flip or one skipped turn. All other actions, storage and final comparisons work. During a fault assume the scheduled slots still finish without disturbing the state. Let U be the suffix after the missing g. From B preservation, U T_g = T_(Ug) U. Since g acts involutively, the actual end is

    T_e (0,s) ,     e=Ug=(d,v′).

It equals (0,s) if d·s=0 and otherwise (d,s+v′). An inactive skip changes nothing even along the trajectory. Applying T_e again repairs every active skip. Any fixed invertible correction preserving all clean outputs cannot simultaneously return a different damaged state to the same original.

**The locator comes from the questions.** For edge i, the two possible effects have the same dual component dᵢ. To see this, the two actors commute and leave one another fixed. The remaining suffix after the pair maps the prepared half by Mᵢ₊₁⁻¹, hence transforms dual components by Mᵢ₊₁ᵀ by B preservation. Thus the dual component is Mᵢ₊₁ᵀuᵢ=dᵢ. The two effects differ by the transported (0,vᵢ), whose prepared part is Mᵢ₊₁⁻¹vᵢ=Mᵢ⁻¹vᵢ. Its dot with aᵢ is b·vᵢ=1.

For distinct edge differences, identify dᵢ from the final dual x, reserving zero for no active skip. The buffered sensor answer just before this edge is still correct. XOR it with one trusted comparison aᵢ·y on the final prepared half. The result is aᵢ·v′, separating the two possible actors. The correction lookup uses only the dual tag and this bit. The old ten answers already buffer every such pre-edge bit for b=2. For b=63 observe the opening b as well. An extra distinction here is necessary if the first pair can fail and no earlier information is retained. For u·s=1 the first-turn omission on s and second-turn omission on s+v give the **same** state (u,s+v) immediately after that pair. Every subsequent observation agrees. The two inputs are different. This excludes recovery even with unlimited final observations alone in this menu.

The chosen b=63 order swaps 14 and 45 because the original order repeated d=62. Project x using the following four row masks in order, low bit first.

|b|Rows|Active effects|Clean or silent tag|
|---:|---|---:|---:|
|2|6, 8, 18, 32|20|0|
|63|2, 4, 9, 33|22|0|

The projections separate zero and all edge differences, checked directly in [check_carry.py](check_carry.py). Five binary outputs in the worst case are sharp for a diagnostic tag that must itself name every effect including zero, since 21 and 23 exceed 16. This does not bound protocols with uncharged side information. The tag uses four fixed dual comparisons and one adaptive prepared comparison combined with a stored bit. These are privileged F8 comparisons, outside the normal one-sensor menu. Selecting the comparison and the repair actor is a trusted control step. The F11 bit implementation explicitly multiplexes their coefficients.

For the uniform spare construction, the two effects are simply (dᵢ,0) and (dᵢ,w) because every pair's actors are mutually orthogonal to every other pair's actors. The final spare bit gives the split directly. Repeated differences are harmless for state correction and replay. For h distinct nonzero differences, [lift.py](lift.py) builds at most ⌈log₂(1+h(h+1)/2)⌉ dual checks. Take the nonzero differences among the h+1 candidates including zero. To eliminate at least half, set one row bit at a time in increasing order to make a majority of the differences whose highest bit is that position yield one. Later bits cannot change those values. Retain only the zeros and repeat. Prebucketed vectors give O(nh² log(h+1)) elementary bit work by evaluating each dot once per round, plus deterministic deduplication by binary trie. The reference Python uses sets and scans every bucket separately, adding O(nh² log(h+1)) bucket membership tests. With distinct edges the slot is known as well. When the spare is toggled by the error, complement all subsequent answers.

**Two output contracts.** If x=0 use ordinary distance-three decoding on the ten data answers, ignoring any guard. If x≠0 and dirty readings are unspecified, discard them, repair and replay cleanly once. This takes at most 41 or 45 scheduled turn slots and 20 or 21 sensor calls in total, dropping the guard on replay. If the sensor always reports the parity of the prepared half, no replay is needed. For an active omission the difference immediately after the missing turn is g. Transport it through each subsequent prefix of U and XOR the sensor projection of that difference into the corresponding recorded answer. This gives the precomputed ten-bit patch in [carry.json](carry.json). The price is 21 or 23 scheduled slots with 10 or 11 observations in this stronger model. For k edges, direct precomputation takes O(k²n) bit operations and the actor and patch tables require O(kn+k²) bits. A scan suffices for lookup. This proof does not cover a simultaneous flip and skip or an unreliable monitor.

## 4. Evidence and boundaries

The historical six are 3,5,11,13,19,29. The ten masks in decoder order are 1,2,4,8,16,32,27,45,14,48. With input 1 and rational turn number 2 omitted, the final state is (3,18). Blindly decoding the ten prepared parities gives 18 on word 784. The dyadic counterpart skips turn 3 and gives 5 on word 837. There are 192 and 320 such wrong radius-one decodes respectively. A correct returned-bit code cannot by itself certify state return.

* [Source ledger](SOURCES.md) and [arithmetic dependencies](SYNTHESIS-SOURCES.md) at f88caeb1bd747154b01dd6283d546aa955b09ee8 give the original F4, F8, F9, F11 and F18 definitions and imported results. The distance-three decoder uses the classical [Hamming construction](https://doi.org/10.1002/j.1538-7305.1950.tb00463.x). The closed schedules, linear feasibility test, effect transport and specific diagnostic tables are derivations here. No literature priority claim.
* [carry_native.py](carry_native.py) emits actual nested turn and compare expressions on all 64 states per panel. The separate Repair programs expand the turns, skip enables, checks, correction and answer patch into other/change gates. Their explicit fault inputs simulate omission and never feed the controller directly. Their 1,344 and 1,472 cases include 64 clean cases each. The four programs have 221 judgments and four flipped-claim rejections. See [receipts](carry-native/receipts.json) for bytes and depths. Gate depths include the simulated fault trajectory in Repair. Carry depths are Boolean depth after compare. This is finite replay with the [documented stand-in](README.md), without a primitive norm instruction.
* [check_carry.py](check_carry.py) imports no compiler. It executes packed 12-bit states and evaluates integer products by modular square membership or residue mod 8. It checks all 2,688 omissions, 1,344 active, both clean panels, the 704 clean or one-flip words and the indistinguishable input pair. [lift.py](lift.py) separately tests 3,619 ordered panels on three data axes. The enumeration is verification work outside the uniform synthesis cost.
* [Carry.lean](Carry.lean) checks the abstract omission and inverse identity under transport, dual cancellation, split and XOR patch components without axioms or placeholders. The matrix argument, number theory and exhaustive artifacts are outside these component proofs. Run [reproduce.sh](reproduce.sh) with VISUALS=1 as in [README](README.md) for all checks including the offline experiment.
