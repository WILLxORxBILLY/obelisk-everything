# G2-test-to-cost: sections 3.7 to 3.10 of THE-THREAD.md, version 3

Agent-written, 2026-12-23. I opened all 75 `ST-` records and each study file at the cited line, the other 94 records, and the source files of about 30 of them. The writer's script passes. No proof was rebuilt.

## Faults, worst first

**1. 3.9, "Who chooses, and when": the numbers do not fit (wrong mathematics).** The thread: 66 bits "when the question is known first", 84 after, 17 for the delay. 84 − 66 = 18. The sources (`BlindSpots62/Findings.md`:21-24, `Top-25.md`:765-776): 66 = the first-listed question of each study; 67 = one question per study fixed before encoding, worst choice; 84 = any question chosen after encoding, the reader sees only its readings; 25 = the reader has all readings. 17 = 84 − 67. Fix: "67 bits when each study's question is fixed before the record is made (66 for the first-listed questions), 84 when any question may come later and the reader sees only its own readings. The delay costs 17. With all readings pooled: 25. The rows assume independent cases and cannot be added."

**2. 3.7, "Fixed equals derivable by a finite formula" (a condition dropped).** Register F17 states it "Under the finite completeness assumptions": finite cases, finite list of questions, the constant available, the paid product allowed. On an endless record it fails (`pnp-resume-01a29159/orthogonality/README.md`:49: "ever true" has no finite support). That gap is where the P against NP form lives. Fix: add "for a finite list of questions on finitely many cases, with the constant and the paid step allowed. On an endless record the two come apart (3.10)."

**3. 3.7, "Squares test free", and the dual for one answer (not the best formulation).** The cited study (`foundations-01a289f0/README.md`, section 4) has the six-case obstruction itself, says "A search limited to four cases misses this obstruction entirely" and "Every finite size 2m ≥ 4 occurs". The thread credits six cases to "my check N11a". "For one answer the dual says only whether the price is zero" understates: the same rule gives the exact price as a least number of steps ("exactly the same minimum, including shared intermediate results"). Fix the heading: "Pairs test fixed. Cancelling sets of every even size test free; the square is the first." Last sentence: "For one answer the rule gives the price only as a search over choices of pairs."

**4. Missing in 3.7 to 3.10: what the record itself calls known mathematics.** `01a26848.md`:1089-1112 (12 December): the recovery test is an "Exact specialization" of Roth and Karp 1962; the double closure is the "Same construction" as a published one; "The underlying completeness equivalence is established mathematics." `forced-29078/Read.md`:11: "the standard residual-language construction". `frontier-second-pass/Audit.md`:2437: Myhill–Nerode and Brodsky–Pippenger. F01: "belongs to the critical-exponent literature". The thread has none of it. Add a line per result.

**5. 3.9, one model stated as a law (a condition dropped), five places.**
- [ST-B047-001] Source: one model, a decoder with a fixed exchange budget, "there are starts where". Fix: "In one model, with a limited decoder, there are starts where r possible times cost exactly r bits."
- [ST-B046-001] Source: 2^p starts, 2^q ≥ 4 exchanges, worst case, max(0, p−q). Fix: "the logarithm of starts over exchanges".
- [ST-B050-044] "three mild conditions". Source: a finite binary model, "dimensions 2 and every even dimension at least 6", and the third condition "is still a substantive restriction".
- [ST-B013-025] Source: "This is a conditional construction and a reduction"; unbounded arithmetic range.
- [ST-R003-035] and bridge 5: the 2^r law is for a binary detector under transvections on the full space.

**6. 3.10, "Two questions ... One:" (unclear).** Only one is given, and "that repair" is unexplained (`Obelisk-native` README:5-7). Give both or write "One question".

**7. 3.10, forms of P against NP (a condition dropped).** [ST-B003-002]: "some stage has E = 0" holds "For a supplied NP-complete language and exhausting P panels". "In the words of one study" introduces a paraphrase. The first form does not say that the opposite answers are answers to an NP question. The same file has a limit that the thread lacks: "There is no identical enumeration argument for P/poly."

**8. 3.10, [ST-R004-013] (unclear, condition dropped).** "half of s plus one, rounded up" reads two ways; the source is ⌈(s+1)/2⌉. The model: two coordinate spaces that meet at zero, one injective XOR–AND encoder.

**9. 3.10, status by date, 20 December (unclear).** The "claimed closure" is a reported proof that nine paid steps fail for the four-vertex case. The file: "It cannot certify that a circuit computing the target must satisfy those filters." A reader will take it for P against NP.

**10. 3.8, [ST-R003-043] "The second number has an exact form in entropy" (wider than the source).** F04 does not call its correction term that number. Mark the link **my reading**. Missing conditions: binary inputs, full support.

**Lower.**
- [ST-R027-006] "one normal form": the paper says the form "loses nothing", so this is the lower bound 9 for every circuit. The record has 14 and 15 as upper bound (`part-intro.tex`:70).
- [ST-R009-001]: one Gaussian model, η undefined, valid up to η = 2√2.
- [ST-B057-023]: nonzero inputs.
- [T-v6-17]: v6 uses Rényi-2, not the linear entropy.
- Unclear: "nested sets" (downward-closed sets), "matching size" (2^n), "grows as a power" (2^{3K}), "four-vertex cycles" (directed Hamiltonian cycles, 12 inputs).
- The binomial form lacks its exponent: between 2^C(k,2) and 3·2^C(k,2).
- Missing: the best bounds reached, n + Ω(√log n) and 5n/4 − O(log n); "No ω(n) lower bound is proved".

## What holds

Theorem and force; the label count and its colouring form; the odd-cycle bound; r − d; the OR/XOR study and (P,T); the failed square; the seven-state example; the triangle numbers; 15 against 26 bits; the quadratic family; the audit paragraph; the E_n quote; both SAT reductions; the status by date for 12, 13, 17, 18 and 21 December.

## Not checked

Nothing from the collection was run. The table [T-bridge-13] was read, not verified. About 60 non-study records were checked only against their printed quote.
