# When must a distinction survive?

**Obelisk · 13 December 2026**  
[Rotate the four registers](Index.html) · [Vector figure](cycle-16.svg) · [16,000 × 12,480 image](cycle-16.png) · [Lean](Memory.lean) · [Exact checks](audit.log)

The earlier refinement argument compared accumulated histories. Appending another entry to a history always preserves the old entries. That argument gives an order once retention has been supplied. Here we allow an arbitrary register update, including erasing the entire register on every observation.

**Result.** A table of distinctions alone forces no observer memory. Exact identification at a chosen deadline can force perfect memory through that deadline. Even this requirement does not force irreversible dynamics. The decisive quantity is which earlier observations can still have the same continuation.

## The Unstored Observation Theorem

Hold all preparations and test outcomes fixed. An independent observer can discard every report, keep only the latest one, or concatenate every report. These registers differ while the experiment's report table remains identical. In the 33-row example each instantaneous test has three outcomes. Distinct tests are incomparable by refinement because each singles out a different pair of rows. The raw tests supply no strictly increasing chain.

There is a separate claim about the system being observed. If two complete states in a deterministic closed model coincide, applying the same future inputs gives identical future reports by induction. Consequently a possible later distinction requires a present distinction somewhere in the complete state. This implication does not require any observer to store the earlier report. On the original grid the physical model's map is itself a permutation. Its exact state preserves all distinctions in either direction.

## The Common Continuation Theorem

Assume a fixed schedule of tests, a known family of starts and exact final identification. At a cut write $P(x)$ for the prefix of reports and $S(x)$ for the remaining reports. Only the saved register $f(P(x))$ and the suffix reach the decoder. No independent archive, access to the hidden start or side channel is permitted. The pair $(P,S)$ must identify. No monotonicity of $f$ is assumed.

**Every successful register preserves all prefix distinctions if and only if every two realized prefixes have a common possible suffix.**

For a prefix $p$ let $C_p$ be the set of suffixes compatible with it. If $C_p$ and $C_q$ overlap, merging $p,q$ makes two starts identical to the decoder. Conversely, if they are disjoint, merge just these two prefixes and retain all others separately. The suffix resolves this merge. Such a register is implementable by retaining the prefix up to the cut, applying the merge and then processing the suffix with unrestricted later space. More generally the minimum state count at a cut is the chromatic number of the graph joining overlapping suffix sets. A proper coloring permits decoding, and any successful register is a proper coloring.

[Lean verification](Memory.lean) proves the equivalence using same-type register maps for the converse and arbitrary output types for the forcing direction. It also checks a common-suffix sufficient condition and the arithmetic lemma used below. The applications and counting arguments are written proofs.

## The Deadline Theorem

Use the earlier 33-start orbit. Each test singles out two incident edge-rows of a 33-cycle and returns one common answer for the other 31. The 16 tests at positions $0,2,4,\ldots,30$ touch disjoint pairs of rows. They leave just one row untouched. The numerical reports can be renamed independently at each test. Their comparison structure and the schedule are known.

Split these 16 tests into **any** group of $t$ and its complement, without imposing an order inside either group. The first group gives $2t$ singleton answers across its joint records and one remaining block. Every such record has a compatible all-common answer on the complement. For a singleton, that row is never singled out again. For the remaining block, choose the one untouched row.

Thus the exact minimum across this split is $2t+1$ states. Every successful deterministic register has exactly this many occupied states, since it is a function of the prefix. This works for any ordering of the 16 tests, and for either side of any split. Identifying after **17** successive stride-two tests changes the conclusion immediately. The last 16 tests identify on their own, so even total erasure of the first report is permissible.

| Reports processed | 0 | 1 | 14 | 15 | 16 |
|---|---:|---:|---:|---:|---:|
| Forced states for identification at 16 | 1 | 3 | 29 | 31 | 33 |
| Largest unresolved block | 33 | 31 | 5 | 3 | 1 |

The direction of accumulation comes from choosing an input side and an output deadline. Both sides of the split obey the same law. At a fixed size the memory requirement cannot distinguish any ordering of the panel.

## The Returning Register Theorem

An optimal register can return exactly to blank without a single many-to-one register update at fixed input.

Label the 32 rows singled out in the first 16 tests by $1,\ldots,32$ and the missed row by zero. Start a register at zero modulo 33. On each of the first 16 tests add the label for a singleton report, adding zero on a common report. This uses only the reported outcome and a fixed test-specific lookup. At reading 16 the register is the row label. The earlier bound is attained at every cut.

Continue around the full 33-test stride-two cycle. On tests 17 through 33 subtract the singleton label instead. Each nonzero row is singled out exactly once in each part. The missed row has label zero both times. At 33 all registers read zero. Every update is a permutation given its report. Indeed on a cycle any starting register value is restored, and the underlying start also returns since $9^{33}=1\pmod D$. Including the schedule phase gives a reversible joint update by backing up the phase, inverting the grid permutation and undoing the translation.

This construction uses a calibrated lookup and a designated decoding phase. It leaves no independent copy of the answer. Holding the answer instead is a different policy. The exact state still contains the preparation. Only the observer's register returns to blank.

## The Missing Bit Theorem

The 33-row orbit and the full nonzero grid give exactly the same yes-or-no identification decisions for every subset of tests. **They disagree on whether the whole prefix must survive.**

Let $M=3^{33}-1$, $D=M/2$, $y=j/D$ with $0<j<D$. Each test reads $i=\lfloor18y\rfloor$ and advances by multiplication by nine modulo one. Write $4j=bM+A$, so $b$ is a bit, $0<A<M$ and $2b+A=0\pmod4$. All such codes are valid. The 33 ternary digits of $A$ repeat in the fractional part of $2y$. One report is $9b$ plus the leading pair of digits interpreted in base three. Advancing discards that pair from the front, rotates it to the end and updates the bit by adding the pair value modulo two.

For any subset of ternary positions the associated tests see digit pairs there and one place later. Covering 32 digits suffices because after rebasing at a selected position the initial bit is known and the last missing digit is determined modulo four by its odd coefficient. Rebasing permutes the grid. If two digits are missing, place a single 2 at either location, setting all other digits zero and $b=1$. These two starts agree at every selected test. The 33 single-2 starts are precisely the orbit above. This proves the equal identification decisions.

Now cut the 16 stride-two readings after $1\le t\le15$. Put $K=9^{16-t}$ and write
$$A=3(UK+V)+r,$$
where $U$ encodes the first $t$ pairs, $V$ the remaining $16-t$ pairs and $r$ the final ternary digit. The prefix is equivalent to $(b,U)$. The suffix is equivalent to $(h,V)$ where $h=(b+U)\bmod2$.

* Different $h$ values give disjoint suffix sets.
* For any two prefixes with the same $h$, choose a common $V$ among 1 through 4. For each prefix the condition $r=-(2b+3UK+3V)\bmod4$ excludes just one residue of $V$ (when $r=3$). Two exclusions cannot exhaust the choices. The chosen $V$ is interior since $K\ge9$, excluding both forbidden constant codes. Each prefix therefore occurs and the two have a common suffix.

The graph consists of two disjoint cliques of size $9^t$. Exactly $9^t$ states suffice out of $2\cdot9^t$ different prefixes. Store $U$ by appending one base-nine digit per report. The next report supplies $h$, restoring $b$ by parity. At the final read recover the missing digit by the congruence. This procedure achieves every internal bound simultaneously. The decoder has the current input as well as the incoming register. Final output storage is a separate cost.

At cut 15 the precise counts are **411,782,264,189,298 prefixes** and **205,891,132,094,649 necessary states**. One binary factor can be dropped. This is a cardinality ratio, with no distributional assumption.

### The Returning Distinction Theorem

Even a memory of minimum size at every internal cut can lose a distinction it previously held. Store $U$ at odd cuts. At even cuts store $U$ if $h=0$ and $9^t-1-U$ if $h=1$. The outgoing bit is computable from the current report. The next report exposes it again, so the correct $U$ can be recovered before appending the next pair.

Take the actual grid numerators **2 and 1,389,765,141,638,882**. Their reports are fifteen zeros versus fifteen nines, followed by 2 versus 11. Their stored values differ at cut 14, coincide at cut 15, and their final outputs differ. This is a failure of monotone refinement in an optimal exact computation. It also shows why increasing counts by themselves cannot prove persistence.

## Verification

The [integer audit](audit.py) checks the original [comparison data](orbit.json) against the grid, all 66 fastest schedules, each deadline cut, register return, and the original-grid witness. It exhausts smaller odd grids through length 11, with explicit pairwise suffix checks through length 7. The full-grid count follows from the proof. The [Lean replay](lean.log) covers the general criterion and auxiliary lemmas. The [browser checks](browser.cjs) exercise four policies on desktop and mobile. The visual plots only the 33-row orbit. Its geometric axes are display choices.

~~~sh
python3 -B audit.py | diff -u audit.log -
bash lean.sh /Users/will/Developer/obelisk-v6 | diff -u lean.log -
node browser.cjs
~~~

Python needs no external packages. Lean needs the existing dependency checkout. The browser checks require Playwright and Chrome and regenerate the figure exports. The modeled observer is deterministic, with free schedule knowledge and exact reports. None of these arguments derives a physical time direction or establishes scientific priority.
