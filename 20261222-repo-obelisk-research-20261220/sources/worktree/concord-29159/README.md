# Obelisk · What a record must do

[32 words in order](Lexicon.md) · [Search the sessions and original specifications](index.html) · [29 answers in order](Chain.md) · [15 connected investigations](Tracks.md) · [Interpreter ledger](Runs.tsv)

## One calculation, three different minima

Take the two-port frame with B(A,B)=B(B,A)=1 and zero diagonal. Write each profile as xy with x=B(A,z), y=B(B,z). The letters supplied to the machine are the two turns T_A and T_B. They send xy to (x,y+x) and (x+y,y) over F₂. They act independently of the output. A decision must be returned initially and after every finite input word. The following permissions are a declared experiment. No admission law follows merely from B.

| Profile | Permitted output | After A | After B | Initial memory |
|---|---|---|---|---|
|00|a,b|00|00|1|
|01|b,c|01|11|1|
|10|a,c|11|10|2|
|11|a,b|10|01|3|

**Now.** Every two permission sets intersect. The three nonzero profiles have no common action. Thus one constant answer fails. Reading x permits b at 0 and a at 1. Two labels suffice. The whole permission vector costs exactly one paid change from x,y with affine operations free. Put p=xy. The columns are a=1+y+p, b=1+x+p, c=x+y. The first has odd parity on the square, which rules out an affine expression. The legal one-hot choice (x,1+x,0) costs zero changes. [Policy.obl](Policy.obl) checks both budgets.

**One turn available.** A preserves x. The same two labels remain sufficient for any number of A turns.

**Both turns, memory determined by current profile.** Equal labels must remain equal under either letter. A swaps 10 and 11. B swaps 01 and 11. They generate all permutations of the three nonzero profiles while fixing 00. Merging any two nonzero profiles forces every pair to merge. Merging 00 with one nonzero forces it to merge with all. Both violate common permission. Exactly four labels are required. This proof optimizes over every permitted choice of output. The compiler's four-class test for the fixed view x alone would not establish it.

**Both turns, memory determined by history.** Use the following sets of possible current profiles, with output and next memory.

| Memory | Possible profile | Output | A | B |
|---|---|---|---|---|
|1|00 or 01|b|1|3|
|2|00 or 10|a|3|2|
|3|00 or 11|a|2|1|

The initial assignment above and these transitions keep the actual profile in its set forever. On 00 a turn may change memory while leaving the profile fixed. [History.obl](History.obl) tests the six reachable pairs. [policy.py](policy.py) checks the table against the original permissions and both turns and exhausts all one- and two-state machines, allowing arbitrary deterministic initialization and updates. [Results](policy.log).

**Lower bound.** With two memory states at least two nonzero profiles start together. Every common continuation leaves them together. Their images range over all three pairs, whose unique common outputs are a, b and c. Two states cannot supply all three. Three suffice. Both three and four states take two fixed-width bits. This is a state-count distinction.

## The general law

Let X be the worlds, O the possible outputs, P(x) the allowed outputs, and T a family of total deterministic transitions chosen externally. A machine has initialization i, memory update δ and output g. It succeeds on all words iff there exist sets C_m satisfying

    x ∈ C_{i(x)}
    g(m) ∈ ⋂_{x∈C_m} P(x)
    T_a(C_m) ⊆ C_{δ(a,m)}    for every letter a.

Take C_m to consist of all worlds reachable together with m. Conversely induct on the input word. [Cover.lean](Cover.lean) proves both directions for arbitrary types, [without axioms](Cover.log). Consequently the minimum is the smallest cover by nonempty sets with a common output per set and with each image contained in some member. Choose the initial member and each containing successor once. Requiring memory to factor through the present world restricts this to partitions. A partial action with observable refusal additionally requires uniform enabledness in each set. Output-dependent dynamics would require indexing the transition by the selected output too.

With no transitions the minimal report size equals the chromatic number of the hypergraph whose forbidden sets have empty common permission. Each color class must avoid every forbidden set, and that condition supplies the decoder. With singleton permissions it reduces to ordinary recovery. With three possible outputs the first obstruction can already be a triple. [Hyperedge.obl](Hyperedge.obl) and [Permission.obl](Permission.obl) isolate the quantifier order. [Exact.lean](Exact.lean) proves the selection equivalence, using choice for arbitrary types.

**General family.** Let n≥3, with n movable worlds and n outputs. World j forbids just output j. One fixed world permits outputs 1 and 2. Suppose the letters generate all permutations on the movable worlds. The three minima are 2, n and n+1 for static, history and current-world memory respectively. Two static outputs suffice. The partition argument above still applies. For any valid history machine choose a reachable memory with the largest number k of possible movable worlds. Then 1≤k<n. Every k-subset occurs as an image of that set under some word. Its successor memory contains that image and maximality forces equality on the movable worlds. Hence at least binomial(n,k)≥n memories. For equality use one set per movable world, adding the fixed world to each. Choose an allowed member of {1,2} in each. The four-profile example is n=3 after relabeling. This extension assumes a full permutation action. It makes no such assertion for arbitrary symplectic frames.

## From the original grammar to execution

[D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) gives input, recursive other, and paid change. Recovery is an external judgment. The [specification](../../../ArkenOS/qntm-oblsk/obelisk/spec/README.md) distinguishes the authored material from later dictionary candidates. The [32-word candidate](dict.json) adds model declarations, typed actions, observers and checks. Calling all 32 primitive constructors would change D7.

F1–F8 supply the universe, comparison and generated profiles. The profile 11 on the frame is a generated row. Its existence supplies neither a port with that name nor a scheduled encounter. F9–F14 require identifying which operations, program and equivalence are being considered. In F12 give (X,S,T,𝒜,C) explicitly. Here the four profiles are X, x,y are S, the requested output or permission relation specifies the task, and the permitted operations and cost vary as stated. A relation-valued task is an extension implemented by separate Boolean permissions. No new keyword was added.

F15–F17 ask what follows from a record R. For a question q collect {q(x) | R(x)=r}. The four supports are empty, {0}, {1}, {0,1}. They mean infeasible, forced false, forced true and free. Search failure is none of those. The ordered profiles 01 and 10 are different though both give free if their positions are forgotten. A legal choice requires one permission column forced true on the entire attained fibre. Pointwise existence allows a different choice for every hidden world.

A fixed q is recoverable iff no hidden pair disagrees on q. On finite jointly available Boolean inputs with one and controlled products, assign values on unattained records arbitrarily and expand the resulting decoder as a Boolean polynomial. This proves finite derivability. Orthogonality of invisible pairs differs from zero correlation, annihilation by even parity tests, and zero of the alternating pairing. [Orientation](Orientation.obl) and [Signs](Signs.obl) separate them. With a probability law, zero conditional Shannon entropy gives recovery on its support. The all-case version requires support of all relevant cases. The unweighted force test needs no law.

F18–F22 transport observations through time. [Conjugate](Conjugate.obl) tests the component form of T_a T_x = T_(T_a x) T_a on the frame. For exact outputs, equal answers to every future word give the coarsest reusable partition, since prefixing a letter preserves equality. [Profile](Profile.obl) gives p=xy and p after A equal to p+x. One product serves both. Their XOR recovers x. Three future classes suffice for p under A. [Both turns](../concord-29078/Memory.obl) require four for p. The choice problem above changes the target, so the correct object can instead be an overlapping cover.

## The uniform boundary

[StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean) fixes bit strings, deterministic machines and clocks. P requires one polynomial-time decider on all inputs. NP requires one polynomial-time verifier and a polynomial witness bound with acceptance iff some allowed witness accepts. The local halting quantifier covers bounded witnesses. Rejecting overlong witnesses first gives the usual version. coNP takes complements. A polynomial-time many-one reduction preserves yes and no by one map. A polynomial-time oracle reduction can use adaptive queries. NP-completeness under the former requires membership and hardness. P/poly allows a separate polynomial-size circuit for each length. [Twenty definition groups](../grounding-29199/definitions.md) and [formal anchors](../grounding-29199/formal.md).

In the affine-free Boolean circuit model, one paid step appends u·v for two affine combinations of the current bank. All outputs must use the same ordered bank. For width w, minimize the cost of forming a panel Q of at most w bits with covers(Q,f). For one nonconstant Boolean target, a sufficient single bit equals f or its complement on the domain. Thus the width-one price equals multiplicative complexity. Width alone leaves decoder cost uncharged. Polynomially many such products on raw input bits expand to polynomial-size Boolean circuits by writing out the affine combinations. Uniform generation requires a separate argument.

The local theorem ClassP_ne_ClassNP_iff_orthogonal_sequence requires one NP language and one sequence of pairs disagreeing on it at every index while each fixed P question eventually agrees. Its cutoff may depend on the question. For an exhausting P panel and an NP-complete target, ClassP_eq_ClassNP_iff_panel_entropy_zero asks whether some finite stage has zero opposite-pair ambiguity. These are equivalent formulations. A finite prefix cannot meet the universal obligation. [Switch](Switch.obl) exposes witness existence as switch freedom. It supplies no efficient search procedure.

The [graph study](../pnp-transversal/README.md) states the lower bound m+n for simple graphs and equality for bipartite graphs, n counting active vertices. Its written proof and Lean sublemmas have different scopes. [The orbit study](../pnp-orbit/README.md) constrains an observer. A circuit for one decision remains free to use a different history. The missing implication is a proof that every short decider induces a forbidden object under the same input and cost rules. No result here settles P versus NP.

## What was checked

The [source reader](index.html) is a local snapshot of public text. Its [manifest](manifest.json) records 63 rollout files, including 20 segments for 15 primary threads and 43 child files. The [message index](Messages.tsv) records 6,173 messages through the per-file cuts, latest 2026-12-20 12:00:39 UTC. Open files can include completed work. The 599 primary and 47 child final answers include revisions. Only the primary files were incrementally refreshed. Private reasoning, binary attachments and raw tool streams are outside this text index. Keep the reader local.

[Passages](passages.tsv) locates 69,084 answer blocks by character offset. The topic rules matched 24,316 and left 44,768 unassigned. Matching is navigation. The hand-written translations cover the 29 answers of the decision thread and selected arguments from every primary thread. Many paragraphs still lack a typed translation and proof. No percentage of mathematical completeness follows from capture.

[Runs](Runs.tsv) records path, source hash, number of judgments, status, output digest or diagnostic, and whether the source was unchanged at reconciliation. 429 of 431 paths ran successfully including 117 without judgments. The 11 local programs passed 99 judgments. The 10,977 total includes repeated questions. Update passed on retry. The negative control reject.obl failed as intended. Lines.obl asked for total compilation of a partial transform. [Partial](Partial.obl) exposes enabledness and uses reuse. An accepted interpreter judgment and a checked Lean theorem have different scopes.

[Strict checks](strict.jsonl) cover 73 P versus NP programs. Constant zero covers constant one. It therefore cannot test equality. Instead [strict.py](strict.py) forces the XOR of actual and expected to zero on the full domain and independently executes the Boolean graph in Core. 135 batches matched 33,492 output bits. This checks supplied rows, without proving target provenance or optimality.

[Profile certificate](Profile.cert.lean) completed with [receipt](Profile.cert.json). [Orientation](Orientation.obl) passed at runtime. Its [generated theorem](Orientation.cert.lean#L152) changes the width-one budget-zero rejection into a budget-one rejection. [Lean rejected it](Orientation.err). Inspect the [payload](../fundamental-9d56c052/rust/src/engine.rs#L2774) and [emitter](../fundamental-9d56c052/rust/src/lean_cert.rs#L812). [Exact.lean](Exact.lean) checks the true budgets and the false export separately. [Log](Exact.log). A companion study also [repaired its own proof](../concord-29078/Read.md). No compiler edit was made. Additional certificate requests for Switch and Partial are outside these totals.

Reproduce the local interpreter tests with python3.12 -B replay.py local, the state search with python3.12 -B policy.py and the source-link test with node verify.cjs. The two standalone proofs use Lean 4.36.0 with -j1 -DwarningAsError=true. The [binary digest](compiler.sha256) pins the interpreter. No scheduler is involved.

Two source files changed after the initial run. Both revised versions passed [a separate recheck](Recheck.tsv).
