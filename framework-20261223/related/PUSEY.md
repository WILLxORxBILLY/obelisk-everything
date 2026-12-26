# Pusey's work and Obelisk

Agent-written, Dec 26, 2026, by a nested research session (Opus 5.6, xhigh effort) that the framework session started at Billy's request. Saved here verbatim from the report it sent back. Its Lean file is `checks/SignSquare.lean`, rechecked by the framework session (exit 0; `one_identity` uses no axioms; `no_values` uses `propext` and `Quot.sound`). Its Python checks and citations have not been rechecked. No repository file was changed by that session.

**Second pass (Dec 26), sent later by the same session at Billy's request, not rechecked here except as noted.**
- *Correction.* `FRAMEWORK.md` section 2 lists "that bare comparison forces the signed lift" as open, but a later section closes it with `arbitrary_lifts_anticommute`, given the frame. The toy theory shows the frame is needed: without it the answer is no.
- *The sign is one global bit.* If the trace that order leaves is additive and looks the same after every turn, it is either nothing (Spekkens' toy theory) or exactly B (qubit words). Lean, every size, per that session.
- *Two cells force i.* From two cells on, if every turn acts on the signed words, the centre must contain i with i² = −1 (Lean, no axioms, per that session). `noPreferred_forces_q8` (step 28) is a one-cell fact. On two cells all 16 central-sign choices pass "no preferred axis", and none is kept by all turns.
- *Which menus are classical.* With the sign on, B alone decides which menus of words have a classical table: silence must be transitive, after setting aside words silent to the whole menu (Kirby–Love's criterion). Lean for the "no table" direction, every size; both directions checked on all 32,767 two-cell menus.
- *Real or knowledge.* Obelisk's cover law fits the question (that session's reading): real = partition, knowledge = overlapping cover. PBR says independent cells break every overlap.
- *Memory.* The count of futures is the same with the sign on or off. Hidden memory is not: at most 2n bits with it off, at least about n²/2 with it on.

Its deeper report is saved as `Pusey-deeper.md` in this folder. A third pass, on what a turn done twice leaves, is saved as `Pusey-third.md`. The algorithm's answer to its closing question is `Forced-twice.md`. `Order-is-the-sign.md` then joins the sign, step 47 and the order of firing. `What-firing-makes.md` and `From-one-witness.md` follow the firing rule on: what it can ever make, and where the complex numbers come from. `Physics-items.md` shows that the four physics items are not separate items. `Two-witnesses.md` shows what a start with two pairs forces, and finds this report's square there as the whole set of facts. `Ties.md` sorts the facts that witnesses can share, and finds the kept item and the disclosed trace among them. `What-is-left.md` shows that when every fact is held, at most one witness is left. `One-act-one-fact.md` shows what one act does to the facts held. `Question-and-answer.md` shows that such a change is a question, and its answer an order. `Who-asks.md` shows that what is known cannot pick the question, and what happens when the asker is counted in. `Rigour-pass.md` says which claims in these reports are now proved for every size, which were corrected, and which are still open. `Rigour-second-round.md` settles those, and shows that the odds between the forced points need only whole-number counts (step 78). `Two-copies.md` shows that two copies of one witness, asked only word questions, force the ball, and that the light-cone form is a share (step 80). Its Lean file `Deeper.lean` is saved as `checks/SignBit.lean`, and its scan scripts are merged into `checks/SignBitScan.py`.

**Short answer.** The two meet at one exact place: the sign. Obelisk's comparison B, without signs, is the same structure as Spekkens' toy theory in the notation Pusey wrote for it in 2011. That theory is fully classical underneath. Obelisk's signed words are the qubit stabilizer theory, and Pusey and coauthors showed in 2022 that no classical model of a certain kind ("noncontextual") exists for it. What separates the two is step 26, the sign law. From the sign law alone I derived one line, (A₁A₂)(B₁B₂) = −(A₁B₂)(B₁A₂). It gives the Mermin–Peres square, the two-copy case of the Pusey–Barrett–Rudolph (PBR) theorem, and an anomalous weak value of the kind Pusey studied. So the main contact is the same mathematics, not an analogy. Two constraints on Obelisk matter most. First, no fixed hidden table can answer all two-cell signed words. Second, B alone does not force the sign, because the toy theory has the same B and no sign. The second answers a question that `FRAMEWORK.md` lists as open. Nothing I found contradicts a checked step. Obelisk treats the state as neither real nor mere knowledge: it is a class of histories with the same future answers.

**Labels.**
- **[Source]**: a paper or repository file says it.
- **[Checked]**: I checked it myself; the method is at the end.
- **[Mine]**: my own reading.

---

## Part 1. Pusey's work

Three terms:
- **Hidden state (λ):** the assumed real condition of a system. A preparation gives a spread of λ. The λ then sets the chances of each answer.
- **Noncontextual:** if two procedures cannot be told apart by any test, the model must treat them as the same underneath.
- **Stabilizer theory:** the part of quantum theory built from Pauli words, their sharp states, and the gates that turn words into words.

### 1.1 The PBR theorem (2012)

- **Claim.** If a quantum state is only information about λ, and separately prepared systems have separate λ, then some predictions contradict quantum theory. So two different pure states never share a λ. [Source: Pusey, Barrett, Rudolph 2012]
- **Objects.** The spreads μ₀(λ) and μ₁(λ) of two states, and one joint measurement in which every outcome is impossible for one of the preparations.
- **Assumed.** (1) An isolated system has a real state λ. (2) Answers depend only on λ. (3) Preparation independence: systems prepared separately have independent λ.
- **Derived.** The spreads do not overlap. A version with noise is also proved.
- **Status.** The mathematics is widely accepted. The meaning is disputed, mostly over assumption 3:
  - Lewis, Jennings, Barrett and Rudolph (2012) built models with overlap by dropping it. They conclude that extra assumptions are always needed.
  - Emerson, Serbin, Sutherland and Veitch (2013) say it hides an assumption of local causality.
  - Mansfield (2016) shows that the argument fails under weaker independence, and recovers an approximate version.
  - Hall (2011) and Schlosshauer and Fine (2012) weaken or restate the assumption.
  - Colbeck and Renner (2012) reach a similar conclusion from free choice of settings.
  - Barrett, Cavalcanti, Lal and Maroney (2014) limit the overlap for one system, with no independence assumption.
  - Cabbolet (2023) claims the theorem is void. Hofer-Szabó (2024) answers that it stands. Cabbolet replied in 2024.
- **Newest.** I read only the abstracts of these three:
  - Gao (2026) claims to remove preparation independence.
  - Saha, Ray, Manna and Leifer (Dec 21, 2026) claim a theorem with no extra assumptions in large dimensions.
  - Ormrod (Oct 2026) argues that PBR assumes a theory built from states first. A theory built from dynamics first can keep the state as knowledge.

### 1.2 The square (background, not Pusey's result)

Kochen and Specker showed that quantum answers cannot all be fixed in advance, independently of what else is measured. Mermin and Peres (1990) gave the short version: nine two-qubit Pauli words in a 3 × 3 square. Each row and column can be measured together. The six product signs cannot all be met by nine fixed values. Status: accepted.

Pusey uses the square as the case where the toy theory and qubits part ways (2011).

### 1.3 Generalized contextuality

- **Base.** Spekkens (2005) extended "noncontextual" to preparations, transformations and unsharp measurements. In 2008 he argued that this kind of contextuality and unavoidable negative probabilities are the same thing.
- **Simplest case.** Pusey (2018) took four preparations and two yes/no measurements. Eight inequalities are exactly the condition for a preparation-noncontextual model. The proof uses a link to the CHSH Bell test, and it does not need perfectly matched preparations.
- **Experiment.** Mazurek, Pusey, Kunjwal, Resch and Spekkens (2016) removed two idealizations and ruled out noncontextual models with photons, with high confidence.
- **Missing measurements.** Pusey, del Rio and Meyer (2019 preprint) designed tests that still work if some measurements are unknown.
- **Structure theorem.** Schmid, Selby, Pusey and Spekkens (2024): under stated assumptions, including that local tests identify joint states, a noncontextual model is very rigid. It has at most as many hidden states as the dimension of the theory.
- **Advantage.** Most papers on contextual advantage are by others. A close one is Yīng, Schmid and Spekkens (2025), who turn the PBR setup into a task with a proved quantum advantage.
- **Status.** The theorems are accepted. Whether noncontextuality is the right meaning of "classical" is a choice of principle. Spekkens (2019) defends it from Leibniz: do not claim a real difference that no test can show.

### 1.4 Stabilizer theory, signs, negativity and magic

- **Toy theory in stabilizer form (Pusey 2011/2012).** Each toy system has four hidden states, and you may know only half of the full answer. Pusey showed that its states, moves and measurements follow the same rules as qubit stabilizers. The counts of states and moves are equal. "The key difference is that whilst for qubits XZ = −iY, in the toy theory XZ = Y." In the toy theory, the rule about which words may be known together "is added 'by hand'".
- **Uniqueness (Schmid, Du, Selby, Pusey 2022).**
  - In odd dimensions there is exactly one noncontextual model of stabilizer theory: Gross's discrete Wigner function, which is the toy theory.
  - In every even dimension, qubits included, there is none.
- **Magic.** Stabilizer circuits are easy to simulate. Universal quantum computing needs extra "magic" states.
  - Howard, Wallman, Veitch and Emerson (2014) tied magic to contextuality in odd prime dimensions. The 2022 paper proves the generalized version: contextuality is necessary for universality in this model.
  - It is not sufficient. Qubit stabilizer theory is contextual and still easy to simulate. The 2022 paper says so directly.
  - Raussendorf and coauthors (2017, 2020) treat the harder qubit case.
- **Status.** Accepted. Sufficiency for mixed states and general channels is open.

### 1.5 Anomalous weak values (Pusey 2014)

- **Claim.** A weak value is the average of a very gentle measurement between a chosen start and a chosen end. It can fall outside the normal range. Pusey proved that such a value, under stated conditions, rules out a noncontextual model.
- **Assumed.** Noncontextual measurements, fixed answers for sharp tests, and exact control of how much the gentle measurement disturbs.
- **Disputed part.** Ferrie and Combes (2014) gave a classical coin model with similar numbers. Aharonov and Rohrlich replied that it is not a true analogue. Kunjwal, Lostaglio and Pusey (2019) clarified this: if any one of Pusey's conditions is dropped, a classical model can copy the anomaly.
- **Relative.** Pusey and Leifer (2015): "logical" before-and-after paradoxes are also proofs of contextuality.

### 1.6 Causal structure

- **Henson, Lal and Pusey (2014)** put quantum and more general systems in place of hidden common causes. One result: no probabilistic theory gives perfect three-way agreement from pairwise common causes only.
- **Khanna, Ansanelli, Pusey and Wolfe (2024)** sorted causal structures with up to four observed variables. All but three were settled.
- **Khanna, Pusey and Colbeck (2025 preprint)** settled the last open structure with up to six nodes: it has a quantum gap.
- **Khanna, Pusey and Colbeck (Sept 2026, preliminary draft)** show "spurious" quantum correlations. They look quantum in one causal structure and are classical in another.
- **Leifer and Pusey (2017):** under their assumptions, a time-symmetric account of what is real must allow influence from the future.

### 1.7 Other recent work

- **Walleghem, Barbosa, Pusey and Weigert (2026)** built a stronger Frauchiger–Renner paradox from the three-qubit GHZ–Mermin argument. If observers can themselves be treated as quantum systems, recorded outcomes cannot all be absolute facts that also fit the usual quantum predictions. Their proposed rule: "Unperformed experiments have no results, and unknown results have no values."
- **A conjecture that failed.** Pusey's 2013 "stronger Peres conjecture" on steering was refuted by Moroder, Gittsovich, Huber and Gühne (2014).

---

## Part 2. How Obelisk relates

### 2.1 One line gives four results

Take two cells. On each cell take two words that are other: A₁, B₁ and A₂, B₂. Words on different cells are silent. Step 26 says that swapping two other words gives a minus sign. Then:

(A₁A₂)(B₁B₂) = A₁B₁A₂B₂ = −A₁B₁B₂A₂ = **−(A₁B₂)(B₁A₂)**

[Checked: Lean, for any signed words with two such pairs. It uses no matrices, no rule for squares and no choice of central sign.]

With A = Z and B = X, both sides are ±YY. Four results follow.

**1. The square.** Suppose each word has a fixed value, values multiply for silent words, and a minus sign flips the value. Then both sides have the value v(A₁)v(A₂)v(B₁)v(B₂). But one side is minus the other. Contradiction. [Checked: Lean]

**2. PBR for two copies.** Obelisk's `DistinctionFrame` has four directions: is, isn't, both, neither. In its standard frame these are |0>, |1>, |+>, |−>. PBR's first example uses |0> and |+>, which are "is" and "both". Prepare two cells, each as "is" or "both", and measure YY first:
- If YY = +1, then ZZ·XX = −1. So ZZ = −1, which rules out is–is, or XX = −1, which rules out both–both.
- If YY = −1, then ZX·XZ = −1. That rules out one of the two mixed preparations.

Every outcome rules out one preparation, so no λ can fit all four. With independent cells, "is" and "both" share no λ. [Checked: exact probabilities]

**3. A before-and-after paradox.** Start in is–is and end in both–both. If measured alone, ZX is surely +1, XZ is surely +1, and YY is surely −1. But YY = ZX·XZ. [Checked]

**4. An anomalous weak value.** With the same start and end, the test "ZX = −1 and XZ = −1" has weak value −1/2. [Checked] By Pusey (2014), when his measurement conditions hold, this rules out a noncontextual model.

**This is known mathematics.** Karanjai, Wallman and Bartlett (2018) showed that the PBR states and YY form the Mermin–Peres square. Ipek (Nov 2026) used this to prove PBR for all pure stabilizer states. Waegell and Tollaksen (2015) derived the ±1/2 weak values from the square. What I add is that step 26 alone supplies the line, for any central sign.

**Obelisk already has the square.** The v6 core has `MagicSquare.lean`, `GHZ.lean`, `LagrangianSquare.lean` and `SquareCocycle.lean`. They state that the square sits in the real two-cell words, that classical players win 8 of 9 questions, and that the defect survives every re-signing (`gauge_invariant`). I read these files or their headers, and the v6 notes on GHZ. They credit the prior work. I did not rebuild them.

**In Obelisk's own Force language.** Treat the nine words as unknown bits and the six lines as constraints. There are 0 worlds, so Force answers "neither" for every word. Drop any one line and there are 16 worlds. [Checked]

### 2.2 B without the sign is the toy theory

This is the most useful contact.

- Pusey's toy "check vectors" are Obelisk's labels, and his "commute" rule is B = 0. [Source for his side; the match is Mine]
- His paper shows that toy moves reach every map that preserves this rule. That is Obelisk's turn group on labels (step 22).
- I built it for two cells with 16 hidden points. All 15 turns act as plain shuffles of the hidden points, and word products carry no sign. [Checked]
- Obelisk's four distinctions fit too: is = {1,2}, isn't = {3,4}, both = {1,3}, neither = {2,4}. The two swaps S₁ and S₂ act as they should, and on the hidden points they commute. [Checked]

**What follows.** `FRAMEWORK.md` section 2 lists as open "That bare comparison forces the signed lift". The answer is no, if "bare comparison" means the labels, B and the turns on labels. The toy theory has all of those and no sign. [Mine, from Pusey's paper and my check]

This does not break Obelisk's derivations of the sign. It shows what they add:
- Step 8 gets the sign by comparing a reply with its own input (the operation D). Its source file already warns: "Treating S and NS themselves as anticommuting permutations would give a false proof."
- `arbitrary_lifts_anticommute` assumes that the four distinctions are directions in a two-dimensional linear space and that the swaps are linear maps.

Each of these is a real premise beyond B. I would add it to the "supplied" list in `CHAIN.md`.

### 2.3 One cell: the turn itself

On labels, a turn done twice does nothing. On signed words it does something: Z → Y → −Z → −Y → Z. The core's `signed_turn_classified` states this: twice gives the minus sign, and four times gives the start.

That minus sign is enough to rule out a noncontextual model of one cell:
1. The structure theorem allows at most four hidden states. Label them by the answers x and z. The Y answer must then be y = c·x·z, with c fixed at +1 or −1.
2. The turn by Z sends x to y and y to −x. It keeps z.
3. After the turn, the rule for y requires x = −x. That is impossible.

[Checked for all four states and both values of c] This matches Schmid et al. (2022) and Lillystone, Wallman and Emerson (2019). The latter also show that for one qubit the problem can be confined to the transformations. So in Obelisk it lives in the fired turns, not in the words.

**Central sign (step 28).** The dihedral or quaternion choice does not matter for the square. I tested all 16 choices on two cells, and none allows fixed values. [Checked] One caution: the 2022 proof uses the condition that local tests identify joint states, and the core's real words fail that condition. For real words, use the square instead.

### 2.4 Is the state real, or knowledge?

Obelisk says: "The memory class is the quantum state." It is "the class of histories with the same future answers". [Source: `FRAMEWORK.md` section 6, quoting `Obelisk-Foundations.pdf`] That is a statement about predictions. It says nothing about a λ, so it is **neither**. PBR does not apply until someone adds a λ.

If someone does, Obelisk's recovery test is the right tool. Let R be λ and let Q be "which state was prepared":
- **State is real** means Q is constant on the fibres of R: λ tells you the state.
- **State is knowledge** means some fibre holds two states.

This is the definition PBR use, following Harrigan and Spekkens (2010), up to cases of probability zero. So PBR reads: *with independent cells, the state is recoverable from any λ that reproduces quantum theory.* The definition is the same object as steps 10 and 19. The theorem is extra, because Obelisk has no rule about λ or about independent preparation. [Mine]

Two older notes in the collection already treat PBR with care: `light-inquiry/histories/12.md` and the v5 `seat-11-report.md`. The second says PBR does not apply to v5's cone. That is a different object from the signed words here.

### 2.5 Noncontextuality and step 19

Spekkens' rule: if no test separates two procedures, the model gives them the same λ-spread. Let R be "all test results" and Q be "the λ-spread". The rule says Q is constant on R's fibres. That is exactly the recovery condition.

- **Same object:** the condition itself.
- **Different role:** in Obelisk, step 19 is a theorem about any Q and R. For Spekkens the condition is a demand on models. Contextuality is the finding that no Q meets it once probabilities must also be positive and mix correctly.
- **Where they could conflict:** Obelisk merges histories with the same future. As bookkeeping, that is safe. If it is read as "the same underneath, in a classical λ", it fails for signed words. [Mine]

### 2.6 Cost, magic and free turns

Obelisk charges for AND and gives XOR free. Quantum computing charges for non-stabilizer gates and gives stabilizer gates free.

- **A real link.** An XOR becomes a free quantum gate. An AND can be made with four T gates (Jones 2012; Gidney 2017). Meuli et al. (2019) bound the T count of a Boolean function by four times its AND count. So for a Boolean function run on qubits, Obelisk's cost bounds the magic from above.
- **Turns are free.** A turn by a fixed actor is a stabilizer gate. [Checked: all 15 on two cells] It is also linear on labels, so it needs no AND.
- **Switched turns are paid.** If another qubit decides whether the turn fires, the gate is no longer a stabilizer gate. [Checked in two cases] If an ordinary recorded bit decides, the circuit stays easy to simulate.
- **Contextuality is not cost.** The square uses no AND and no magic. So AND count does not measure contextuality for qubits.
- **Roundness is magic.** `axiom-return-1220/Result.md` says that signed words alone allow only the diamond |x| + |z| ≤ 1. Those are the mixtures of the real one-qubit stabilizer states. Its first new direction, (2,1), has x = 4/5 and z = 3/5. The sum is 7/5, which is outside the diamond, so it is a magic state. [Mine, by arithmetic] In Obelisk, magic enters when more histories are pooled per stage, or when a constant is substituted.

### 2.7 The firing gap

Steps 46 to 48 say that no rule built from B can choose the actor. The square says that no table can fix the answers. Both have the form "no consistent choice exists", but the reasons differ:
- **Firing gap:** symmetry. Every option looks alike. One added mark or bit ends it.
- **Square:** signs around a closed loop. Adding more fixed data never helps. The answer must depend on what is measured with it.

One cell is the first kind: 8 value tables exist, and no turn leaves one unchanged. Two cells are the second kind: no table exists. [Checked] Okay, Roberts, Bartlett and Raussendorf (2017) also separate parity proofs from symmetry proofs.

Pusey's results do not say which turn fires. They limit how the gap can be filled: a supplied rule cannot also be a fixed answer table for all two-cell words. This is an analogy with one real constraint. [Mine]

### 2.8 Memory

Karanjai et al. (2018) proved that contextuality costs memory. Any classical simulation that tracks a state for n qubits of stabilizer theory needs a number of bits that grows as n². Without contextuality, linear growth is possible.

Obelisk counts memory as the number of different futures. For pure stabilizer states that is 6, 60 and 1,080 for one, two and three cells. The logarithm grows as n²/2 + 3n/2. Their lower bound also starts with n²/2. So on these states Obelisk's count has the best possible leading growth, even against simulators with hidden randomness. [Mine, by arithmetic from their Theorem 3]

### 2.9 Causal structure and records

- **Games.** The core's CHSH and GHZ files are quantum gaps in Bell-type causal structures. They are the same objects as in that literature.
- **Shared ports.** A port shared by several agents resembles a common cause. That is an analogy until ports are given a causal graph. If all sharing is pairwise, Henson, Lal and Pusey forbid perfect three-way agreement in any theory.
- **Records.** Step 35 pools two records. Walleghem et al. show that pooling can fail when observers are themselves quantum systems. Obelisk's records are ordinary fixed tables, so the chain is safe. It would need a new rule before it could cover observers inside the theory.

---

## The questions, answered

**Does any Pusey result constrain Obelisk?** Yes.
1. **No fixed hidden table for two or more cells of signed words.** Any completion must let answers depend on what is measured together. I found no step in the chain that relies on such a table.
2. **B alone cannot give quantum behaviour.** Every label-only step also holds in a classical toy world. "Every dimension reduces to one comparison B" (`README.md`) is safe for labels. For signed words it needs the sign premise.
3. **"Same future" cannot be read as "same underneath"** in a classical λ model of signed words.
4. **If a λ is added and cells are independent,** the state must be recoverable from λ.

**What could Obelisk offer?**
- Machine-checked statements. The square, GHZ and the six-line result are already in Lean. A Lean proof of the 2022 even-dimension theorem would be a natural next item. I did not search for an existing one.
- One test, "constant on fibres", that states real versus knowledge, noncontextuality and memory in the same form.
- A clear split between two kinds of "no choice": symmetry and signs.
- Exact memory counts to set beside the simulation bounds.

**What must Obelisk borrow?**
- The hidden-state framework: λ, spreads and response rules.
- The noise-tolerant inequalities. Obelisk's results here are exact and assume no noise.
- Preparation independence as a named, optional premise.
- Causal graphs for ports.

**What is open?**
- *Obelisk:* `contextual_iff_sign`, planned in the v6 research notes, is not built. Check Okay et al. (2017) first, because it seems to cover much of it. The least premise that turns B into signed words is not known. What fires is still supplied.
- *Pusey's side:* whether PBR can lose preparation independence in a way that others accept; whether contextuality is sufficient for quantum computing with mixed states; whether the Henson–Lal–Pusey condition finds every structure with no quantum gap; and whether a weaker form of noncontextuality could model all of quantum theory.

## Points of contact

| Point | Pusey side | Obelisk side | Verdict |
|---|---|---|---|
| Labels without sign | Toy theory in stabilizer form (2011) | B, turns on labels (steps 3, 22) | **Same object** |
| Signed words | Qubit stabilizer theory | Steps 25, 26 | **Same object** |
| Square | Used in 2011; built on by others | Step 26; `MagicSquare.lean` | **Same object**; derivable |
| PBR, two copies | \|0> and \|+> | "is" and "both" | **Same object** if λ and independence are added |
| Weak value −1/2 | Pusey 2014 | Same identity | **Same object**; needs his conditions |
| Signed turn, one cell | Even-dimension theorem (2022) | `signed_turn_classified` | **Same object** |
| Real or knowledge | State recoverable from λ | Steps 10, 19 | Same definition; Obelisk takes **neither** side |
| Noncontextuality | A demand on models | Step 19, a theorem | Same condition, different role |
| "Same future" merge | Fails as a classical λ | Steps 10, 20 | **Conflict only if** read as "same underneath" |
| Magic | Non-stabilizer gates | AND count | Partial: an upper bound, not equality |
| Firing gap | No fixed values | Steps 46–48 | Analogy, one constraint |
| Memory | n² bound (Karanjai et al.) | Count of futures | Same quantity, same leading growth |
| Causal structure | Causal graphs | Ports, games | Games same; ports analogy |

---

## What I checked, and how

- **Lean 4.15.0, my own file** (`checks/SignSquare.lean`): `one_identity` uses no axioms. `no_values` uses `propext` and `Quot.sound`. No `sorry`.
- **Python, exact enumeration:** two cells have 15 commuting triples. At most 12 can be satisfied, and 0 full assignments exist. With no signs there are 32. Also the 16 central-sign choices, the Force worlds, and the 16-point toy model.
- **Python, matrices:** the PBR probabilities, the weak values, the order of the turn, and the stabilizer tests.

**Not checked.** I did not rebuild the v6 core. The framework's README reports a full build.

**How much I read.** Main pages or full text: PBR; Pusey 2011 and 2014; Schmid et al. 2022; Walleghem et al.; Karanjai et al.; Ipek; Waegell and Tollaksen. The other papers: abstract only. I make no claim that any point here is new.

## References

**By Pusey**
- Pusey, Barrett, Rudolph, Nature Phys. 8, 475 (2012), arXiv:1111.3328
- Pusey, Found. Phys. 42, 688 (2012), arXiv:1103.5037
- Pusey, Phys. Rev. A 88, 032313 (2013), arXiv:1305.1767
- Pusey, Phys. Rev. Lett. 113, 200401 (2014), arXiv:1409.1535
- Henson, Lal, Pusey, New J. Phys. 16, 113043 (2014), arXiv:1405.2572
- Pusey, Leifer, EPTCS 195, 295 (2015), arXiv:1506.07850
- Mazurek, Pusey, Kunjwal, Resch, Spekkens, Nat. Commun. 7, 11780 (2016), arXiv:1505.06244
- Leifer, Pusey, Proc. R. Soc. A 473, 20160607 (2017), arXiv:1607.07871
- Pusey, Phys. Rev. A 98, 022112 (2018), arXiv:1506.04178
- Kunjwal, Lostaglio, Pusey, Phys. Rev. A 100, 042116 (2019), arXiv:1812.06940
- Pusey, del Rio, Meyer (2019), arXiv:1904.08699
- Schmid, Du, Selby, Pusey, Phys. Rev. Lett. 129, 120403 (2022), arXiv:2101.06263
- Schmid, Selby, Pusey, Spekkens, Quantum 8, 1283 (2024), arXiv:2005.07161
- Khanna, Ansanelli, Pusey, Wolfe, Phys. Rev. Research 6, 023038 (2024), arXiv:2308.02380
- Khanna, Pusey, Colbeck (2025), arXiv:2512.04058; (2026), arXiv:2609.04157
- Walleghem, Barbosa, Pusey, Weigert, Quantum 10, 2116 (2026), arXiv:2409.05491

**By others**
- Kochen, Specker, Indiana Univ. Math. J. 17, 59 (1968). Mermin, Phys. Rev. Lett. 65, 3373 (1990). Peres, Phys. Lett. A 151, 107 (1990)
- Spekkens: quant-ph/0406166 (2005); quant-ph/0401052 (2007, toy theory); 0710.5549 (2008); 1909.04628 (2019)
- Harrigan, Spekkens, 0706.2661 (2010)
- PBR responses: Hall 1111.6304 (2011); Colbeck, Renner 1111.6597 (2012); Lewis et al. 1201.6554 (2012); Schlosshauer, Fine 1203.4779 (2012); Emerson et al. 1312.1345 (2013); Barrett et al. 1310.8302 (2014); Mansfield 1412.0669 (2016); Cabbolet, Found. Phys. 53, 64 (2023) and 2510.17878 (2024); Hofer-Szabó 2405.06526 (2024); Gao 2601.17662 (2026); Ormrod 2610.37948 (2026); Saha et al. 2612.34376 (2026). Review: Leifer 1409.1570 (2014)
- Stabilizers and magic: Howard et al. 1401.4174 (2014); Raussendorf et al. 1511.08506 (2017) and 1905.05374 (2020); Okay et al. 1701.01888 (2017); Karanjai et al. 1802.07744 (2018); Lillystone et al. 1802.06121 (2019); Yīng et al. 2512.04173 (2025); Ipek 2611.21123 (2026)
- Cost: Jones 1212.5069 (2012); Gidney 1709.06648 (2017); Meuli et al. 1908.01609 (2019)
- Weak values: Ferrie, Combes 1403.2362 (2014); Aharonov, Rohrlich 1410.0381 (2014); Waegell, Tollaksen 1505.00098 (2015)
- Steering: Moroder et al. 1405.0262 (2014)
