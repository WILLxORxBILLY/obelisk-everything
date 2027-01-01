# Signed restoration from the two endpoint banks

[Audit log](audit.log) · [Exact per-route traces](traces.jsonl) · [Rust verifier](gate.rs) · [Driver](replay.py)

## Reproduce

Run `python3 -B audit/replay.py` from the study directory with Python assertions enabled and `rustc` in PATH. The driver compiles with `rustc --edition=2021 -C overflow-checks=yes -O` in a temporary directory. It needs only the Rust and Python standard libraries. The checked build used Rust 1.90.0. A successful run exits 0 after comparing both outputs byte for byte. Use `--write` only to regenerate them.

The only Rust inputs are the family name, E/U tag, admitted seed and installation addresses from [the 270 paths](../pins/all-seeds-shortest-replay.json) and [the fixed set](../pins/simultaneous-axis-replay.json). The program reconstructs target choice, ordering, preparation, all comparisons, signed products, ranks, and reversals. Python checks the completed output against the [joint receipts](../pins/nine-role-gate-results-20270101.json) and the listed final banks. This is an independent verifier. The native compiler and original interpreter execute separately.

The verifier computes the mutable comparison graph by elementary row and column addition. For every attempted turn it independently polarizes the grade quadratic form, checks the full nine-by-nine Gram matrix and recomputes the ranks of the matrix, the grade bank, and its nine-dimensional lift. A refused turn leaves all three states fixed. The operational conventions match `engine.rs` (`DictWord::Turn`, `DictWord::Compare` and `to_coord`) and `dictionary.rs` (`SignedWordVal`) in the language archive.

## Four cells for the complete chart

The 12 edges in [the verifier](gate.rs) are the undirected comparison edges of the E roster. Use the quadratic form

$$
q(x)=\sum_i x_i+\sum_{\{i,j\}\text{ edge}} x_i x_j,\qquad B(x,y)=q(x+y)+q(x)+q(y).
$$

Define four pairs $(p_i,r_i)$ by $(6,33),(9,18),(105,106),(151,255)$. All eight vectors are singular, and their only nonzero pairings occur within each pair. They are a basis by the nonsingularity of this pairing. For grade $v$, set $x_i=B(v,r_i)$ and $z_i=B(v,p_i)$. Then $v=\sum_i(x_i p_i+z_i r_i)$ and $q(v)=x\cdot z$. The real native word with cells $I,X,Z,J$ has bits $(x,z)$ and explicit central sign $s$. Its right product rule is

$$
(x,z,s)(x',z',s')=(x+x',z+z',s+s'+z\cdot x').
$$

Every grade pair is checked. Commutation gives $B$ and squaring gives $q$. The five H grades square positively. Four cells are minimal for a faithful complete grade frame in this dictionary. Each cell gives at most two binary commutator coordinates, so rank eight requires four. This lower bound concerns the complete original and moving bank. It does not price the smaller gate transcript, ancillary workspace, access or an independent physical reference.

At a hit the signed target multiplies its actor on the right. Undo multiplies by the inverse actor on the right. The grouped squares in the gate multiply to $+I$. After branch ABC the signed target is its own initial value times $-I$. After CBA it is unchanged. Compute the central quotient of the two actual target versions and multiply by its inverse before undoing the preparation and installation. The quotient sign is exactly the XOR of the two explicit sign fields since the endpoints agree in grade. The simulator also runs a second bank that omits this correction.

The target comparison applies to supplied signed representatives and the declared update rule. Replacing one use of a representative by its negative flips the relative word sign with every grade and hit unchanged. Rust exercises all eight single substitutions on each route. A stable reorientation used twice cancels. A guarantee about an uninstrumented source cannot follow from the grade data.

## Theorem. The final sign discrepancy is determined by the endpoint banks

Assume the ordered initial and installed grade banks, a positive-turn installation, stable signed actors, and undo by the inverse of each actual installation operation. Corrections in this section are local central multiplications on a single named signed register. We count nontrivial sign changes. Reading, routing and the work of executing an identity instruction are separate. No change of convention for the restored signed bank is allowed.

Write the matrix $L$ with one row $(v,q(v)+1)$ per slot. A positive hit adds the actor row to the target row since $q(a+b)+1=q(a)+q(b)$ at $B(a,b)=1$. The initial eight independent roots have $q=1$ and the singular ninth seed has $q=0$, so $L_0$ is invertible. Every elementary step preserves this property. If $L_1$ is the installed bank then the binary installation matrix is uniquely determined,

$$
M=L_1 L_0^{-1}.
$$

Take two signed banks with the same grade bank. Write $d_j$ for the sign discrepancy at slot $j$. Both a right product with the actor and a right product with its inverse update $d_j\leftarrow d_j+d_i$ on a hit $i\to j$, because the extra signs are central and self-inverse. The unsigned hit choices agree in both branches. A refusal keeps $d$ unchanged. Thus undo transfers a single unrepaired negative discrepancy at test target $t$ to

$$
d_{\rm end}=M^{-1} e_t=L_0 L_1^{-1}e_t.
$$

A preliminary H hit on that same target, and its undo, leave the incoming discrepancy vector $e_t$ fixed. The expression therefore applies equally to those prepared layouts. Importantly, it depends only on the two ordered grade banks and target, even if a different installation path reaches the same bank. The proof only compares two versions of a given path. It does not assert path independence of the installed signed operators themselves.

The exact price of waiting until after undo is $\operatorname{wt}(d_{\rm end})$ local corrections. Each affected slot needs a change and correcting each once suffices. Prompt correction requires exactly one on ABC and zero on CBA. Invertibility ensures that uncorrected sign data cannot simply disappear. If the negative result is exported and later restoration must still distinguish the branches, the delivered branch information must itself be charged. An alternative operation that can change many signed slots at once would require a different resource law.

Rust computes all nine columns independently from endpoint grades by inversion of the basis map on $2^9$ subsets. It checks every column against the actual reversed turn sequence and checks the two complete signed banks after each event. The subset table is only a small verification instrument. Ordinary binary elimination suffices for larger invertible lifts.

## Exact frontier at a fixed installed bank

The following counts are for the 270 negative routes only. Positive routes require zero nontrivial sign changes. The ten fixed demonstrations are counted separately. An H-only preparation may change the chosen non-H target with the five installed H actors held fixed, followed by the exact reverse after the test. Only the target is writable during this intervening stage. Alternative target choices are sensitivity tests. The main replay always uses the requested target.

| Target policy for late repair | One slot | Two | Three | Four | Total nontrivial sign changes |
|---|---:|---:|---:|---:|---:|
| Pinned |127|117|24|2|441|
| Minimum grade writes, optimize target |190|71|8|1|360|
| Also allow one preparation and inverse |230|40|0|0|310|
| Prompt repair on pinned target |270|0|0|0|270|

Every non-H slot of every supplied final bank has hit weight two or four. Four distinct initial successes before the refusal require initial five-hit pattern $10100$ in the chosen order. Each successful hit toggles the remaining four entries. Hence precisely weight two works directly. A weight-four slot becomes weight two in one H hit, making it usable for two extra round-trip writes. At least one hit and its undo are required for such a target. Any longer H-only preparation on the same target still fixes $e_t$ in the discrepancy calculation. Thus the two target menus exhaust the grade-write versus late-sign frontier under this contract.

Reassigning the target at minimum grade cost reduces late repair on 66 layouts. A further 43 layouts benefit from two more writes each. Of these, 37 save one sign change, five save two and one saves three. No assumptions about relative tariffs or input distributions enter those numbers. For example U seed 240 has the sole direct target in slot 1 and would leave discrepancies in slots 0, 1, 4 and 8 (mask 275). Preparing slot 2 with H36 changes grade 11 to 47 and leaves only slot 2 needing late repair. U seed 231 also has a four-slot direct defect with the pinned choice (mask 387). There slot 4 works directly and requires only one correction. The [log](audit.log) records the exact joint histogram. All ten fixed negative cases already require only one late sign change.

## Detecting stale comparisons

On the 540 routes the original Port-to-Port environment differs from the live matrix on **4,338 of 13,296 attempts**, with at least one disagreement on every route. Restricting the comparison to the nine test attempts leaves 478 affected routes. A static lookup would return a false hit at the attempted E on 270 routes. The fixed U seed 67 is a useful negative control. Original-port hits agree at every requested address for both branches, including installation and reverse, despite active target changes.

Freezing the correct installed graph immediately before the test always fails at the second request. The first A must hit and toggles the B edge to the target because $B(A,B)=1$. The frozen read still reports zero. This two-request test is shortest if both readers start from the same correct matrix. The first request cannot separate them. Likewise omitting the refused operation entirely preserves grade endpoint and signed product. An authenticated assertion that the request occurred needs evidence beyond the resulting bank.

## Trace format

[traces.jsonl](traces.jsonl) has one line per labeled execution, ordered by input family and path, then mode 0 for ABC and 1 for CBA. All addresses and event indices are zero based. The fields `kind`, `tag` and `seed` select the installation. `initial` and `final` are the complete grade arrays. `target` and `slots` give target and actor addresses. `prep` is a grade or null. `order` gives A through E in grade values. Each `events` entry is an array of actor address, target address, actual hit, old target grade, returned target grade and live graph rank. `sign` is one for the negative relative word. `counts` covers the test only. `write_counts` counts all successful grade writes at each slot. `stale_events` lists original-port errors and `static_test` lists the nine raw static reads.

`target_signs` gives the returned signed target field at each event before any separate correction, including after the refused attempt. The last successful test output is therefore the raw returned sign. Subsequent writes use prompt repair. `late_mask` gives the final discrepancy bits if prompt repair is omitted. `best_target` is a minimizing address among targets at minimum grade writes for the negative branch. `best_weight` gives its late sign cost on the indicated branch. The full trace is verification data and does not contribute an unpriced input to the gate.

