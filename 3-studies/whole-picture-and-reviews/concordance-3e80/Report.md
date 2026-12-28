# Obelisk · What survives the next act?

[Interactive concordance](index.html) · [This session](01a266e7.html) · [15 lineages and 20 stages](Threads.md) · [32 words and 20 complexity entries](Words.html) · [Native program ledger](Native.tsv)

**The common object is a question evaluated on a declared domain, with an explicit contract for what a later act may inspect.** The common mathematical error is to change that domain or that contract halfway through an inference. This accounts for the difference between a computed query and an authorized actor, the two meanings of a clock record, and the surprise in the last memory theorem.

## 1 · Which language?

The [mission](../../../ArkenOS/qntm-oblsk/obelisk/project/MISSION.md) requires repeatable decisions, outputs and traces. The [source grammar](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) starts with inputs, other and the paid extension change. Recovery is an external judgment. The [removal and amendment record](../../../ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md) places complexity at the metalevel and leaves execution and selection to actual laws. A port graph, a history, a physical carrier and an observer each require a declared interpretation.

The [32-word candidate](../fundamental-9d56c052/DICTIONARY.md) implements additional typed constructs. [Lexicon](Lexicon.md) records the live binary's signatures, value forms, costs, anchors, executable examples and actual complexity file declarations. [Rust](../fundamental-9d56c052/rust/src/engine.rs) decides what runs. [ForceDictionary](../fundamental-9d56c052/lean/ForceDictionary.lean) defines the candidate formal operations. The [product register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) sets its own admission criteria. The language [crosswalk](../language-crosswalk-29078/Language.md) separates the blueprint, v8 and this candidate. A local certificate is evidence for its precise proposition. No product status was changed.

| Role | Candidate vocabulary | What to check |
|---|---|---|
| Supply an interpretation | model, port, line, case, word | Which items, ordered valuations, two-ended lines or signed operators are supplied? A case is a possible valuation. It need not be a physically realized state. |
| Evaluate | bit, read, compare, other, change, branch | On aligned binary readings, other is XOR, change is AND, branch is no XOR guard·(yes XOR no). Comparison on a declared profile uses its bilinear form. |
| Transform | turn, braid, produce, witness, compose, compile, enact | Profile transvection, factor passage, productive map, operator test, line composition, quotient construction and signed enactment have different arguments and types. None grants a scheduler by itself. |
| Determine | covers, force, switch, perp, cancel, derive | Check attained fibres, switching constraints, hidden pairs, even cancellation witnesses and decoder construction. |
| Preserve and price | reuse, reversible, build, encode | Check permission and successor congruence, inverse compatibility, shared product count and panel width separately. |
| State the claim | decide, perp_inf, prove, refute | Inspect finite test scope, polarity, emitted statement and its actual kernel result. |

A silent turn is a defined operation on a profile. It is not a claim that a physically idle one-ended line is a valid state. The [checker](../fundamental-9d56c052/rust/src/checker.rs#L575) rejects collapsed line endpoints. Neither Boolean case labels nor coordinates of the following diagrams assert physical existence.

## 2 · The force and continuation law

For admitted arguments X, an aligned record R and Boolean query q, put S(r,q) = {q(x) | x in X, R(x)=r}. This is the entire truth content of a force answer. Canonical witness indices are additional evidence.

| Support | Result | Reason |
|---|---|---|
| ∅ | infeasible | No such row |
| {0} | forced false | Every attained answer is zero |
| {1} | forced true | Every attained answer is one |
| {0,1} | free | A collision exists |

These are sets of answers. Free does not imply that one row is both true and false. The complement involution exchanges the two forced answers and fixes empty and full supports. Exchanging empty and full instead requires complementing the support as a subset. That distinction resolves the earlier four-status analogy.

For a tuple Q of k bits the exact record needed for all Boolean force queries of Q is its joint support in each fibre. Equal supports give equal answers by taking images. A tuple present only on one side is witnessed by its singleton predicate, which has a possible true answer on exactly one side. This uses access to those predicates, including any constants needed to form them. The [parallel proof](../concord-29078/Read.md) also accounts for the number of tests. Its argument applies to truth statuses. If a consumer inspects the least witness index, order can distinguish equal supports.

[Unify.obl](Unify.obl) computes disagreement, joint activity and either activity. [Sixteen supports](status.json) come from 80 calls of the native Force evaluator, repeated for equality. The supports {00,11} and {01,10} have identical marginal answers, both free. Their disagreements are respectively forced zero and one. Therefore a pair of marginal statuses cannot replace joint support. Likewise a tuple of endpoint readings cannot replace its correlations with permission or history without a proof.

For deterministic partial actions, include refusal as a distinguished answer. Define W(h) as the tuple of required observations on all admitted continuations, including the empty one and the first refused prefix. Equality of W is the coarsest sufficient continuation equivalence. Every sufficient record must refine it by the recovery criterion applied coordinatewise. Equal W gives equal present observations and equal permissions. On any allowed action a, the two successor rows agree by prefixing a to every suffix. Conversely a record passing those three checks predicts each continuation by induction. The claim concerns this declared observation family. For a nondeterministic system use a stated set of outcomes or a stronger contract and prove its own update rule.

This explains the one rejected replay. [Lines.obl](../gamma-compose-01a2913b/Lines.obl) asks compile to process a partial composition. The [evaluator](../fundamental-9d56c052/rust/src/engine.rs#L1516) requires total enabled transitions there. [Partial.obl](Partial.obl) keeps the four defined composition tests. [The refusal-aware version](../concord-29159/Partial.obl) uses reuse on a read that includes eligibility. The original compile assertions remain unverified. [Memory.obl](../concord-29078/Memory.obl) uses total turns and yields three classes with one allowed turn and four with two. The present joint observation is unchanged.

## 3 · The Common Core Theorem

Consider a connected active component with a nonempty legal memory set Mₓ at each profile. Suppose silent turns act identically and all positive paths between the same endpoints have the same update Pₓᵧ. This last hypothesis is the consequence used from the [full crossing argument](../port-holonomy-3e80/Proof.md) for common memories. Its path replacements also make sense with typed maps because each replacement has matching endpoints. The Lean factorization below assumes the composition identity explicitly. It does not take an arbitrary restricted crossing menu to imply that identity.

Concatenation gives Pᵧ𝓏 Pₓᵧ = Pₓ𝓏 in ordinary function order. In particular each positive return Pₓₓ is idempotent. Fix a reference r and let K be the fixed points of Pᵣᵣ. Set dₓ(m)=Pₓᵣ(m) in K and eₓ(k)=Pᵣₓ(k). Then

    dₓ eₓ = identity on K
    Pₓᵧ = eᵧ dₓ
    Pₓₓ = identity on Mₓ  iff  eₓ is onto Mₓ.

The first identity follows by composing through x on a fixed point. The second follows by composing through r. For the last, every image point is fixed and every fixed point is in the image. Conversely any such splittings supply the positive-path law by direct cancellation. [Split.lean](Split.lean) establishes all four implications without axioms. The reference is immaterial up to isomorphism because the maps between fixed-point sets are mutual inverses.

**A positive return can distinguish itself from inactivity exactly at the legal memory values outside the image of the common core.** For finite fibres their number is |Mₓ|−|K|. This counts values on which the return acts nontrivially, not necessarily distinguishable classical messages to an arbitrary receiver. A receiver must have the required read.

For the plane a,b,c=a+b, compare c with b a b. At x=c the elementary action is silent and the expansion returns positively. At x=a,b both paths are positive with matching endpoints. Fusion everywhere on legal inputs is therefore equivalent to Pcc being the identity. For equal finite fibres that fills the common core at every profile. This recovers the [uniform finite obstruction](../standing-cross-3e80/Fusion.lean). A countably infinite carrier permits a proper injective self-map. The [earlier infinite witness](../standing-cross-3e80/Sharp.lean) remains valid.

## 4 · The Four Reachable States Theorem

Relax just the requirement that every memory value be legal at every profile. Use the same Boolean coordinate throughout. The legal states on the nonzero component are (a,1), (a,0), (b,0), (c,0). A silent turn preserves memory. Any hit clears it. The old bit means fresh. It is the complement of the ever-fired mark from the initial state (a,1).

For coordinates x,y, actor u,v and fresh bit h, the complete evaluation is

    hit = other(change(x,v), change(y,u))
    x′  = other(x, change(hit,u))
    y′  = other(y, change(hit,v))
    h′  = change(h, other(unit,hit))
    legal = other(unit, change(h,y))

Here unit is explicitly supplied. [Circuit.obl](Circuit.obl) computes all nine ordered nonzero actor crossings from these gates. It checks the two output coordinates and memory, closure of the legal domain, fusion, and retained history. The output [discrepancy mask](Circuit.json) for c versus b a b is 000001 in the declared six-row order. Its sole witness is (c,1), which is illegal. The b b return changes the legal state (a,1). Neither crossing nor any elementary actor has been removed.

| From (a,1) | Final legal state | Positive history |
|---|---|---|
| Empty | (a,1) | 0 |
| b b | (a,0) | 1 |
| b | (c,0) | 1 |
| c | (b,0) | 1 |

Three distinct endpoint profiles require at least three states. A distinguishable return at one profile requires another state in that fibre. All four are reached from one initialization. This proves the exact minimum on the nonzero component when both endpoint and return distinction must be recoverable. Including an additional isolated zero profile as a required case costs another state. The construction does not force preparation of a fresh value, physical observation or a passage of time.

[Typed.lean](Typed.lean) checks the legal update, every crossing, legal fusion, the excluded witness, reachable states and injectivity directly using Obelisk.recovery_iff_constant_on_fibres. The first 18 lines reproduce the previous plane definitions and checks. [Domain.obl](Domain.obl) tests the eight choices of allowing an extra value at each site in this reset family. At volume four, placing the extra value at a or b allows history and fusion. Placing it at c breaks fusion. [Core](core-out.json) gives respective binary probe minima 1 beyond a known endpoint, 2 from scratch, and 1 beyond volume for the joint yes/no question in this family. The third probe tests whether an extra value is allowed at c.

This is the common point with distributed orientation. Location can be a reading. A cost that counts a uniform carrier, the sum of legal fibre sizes, or the maximum local dimension answers three distinct questions. A classical fibre count alone cannot establish a minimum coherent quantum dimension.

## 5 · Complexity and certificate concordance

[StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean#L346) puts one uniform DTM and polynomial bound before every input in ClassP. ClassNP quantifies a uniform verifier, a polynomial witness bound and accepting witnesses for yes instances. The local halting clause covers witnesses within that bound. An overlong-witness rejection can be prefixed for the usual all-pair convention. P/poly permits advice per length. A finite program passing decide examples gives no all-length proof. The [20-entry concordance](Lexicon.md) prints the actual Lean declaration index alongside the dictionary groupings. It does not claim a formal definition for every term in a grouped label.

On aligned explicit rows, one force query takes one scan at fixed comparison cost. Checking covers by all pairs takes at most quadratic comparisons. Exhaustive support enumeration for k bits can require 2^(2^k) supports. That output size says nothing by itself about deciding any single query. An explicitly tabulated partial transition system can be refined by repeatedly grouping states by current observations, enable bits and successor blocks. Every strict refinement increases block count and at most n−1 strict refinements occur. This gives a polynomial algorithm in the explicit table size. A succinct generator may represent exponentially many rows.

For unrestricted two-bit inputs, either activity is XOR plus one AND. Zero products give affine functions whose XOR over the square is zero, whereas AND and OR have odd weight. One product shared by both targets suffices. A free downstream decoder can read both original bits at width two with zero products. At width one, a nonconstant Boolean target forces the bit or its complement. Neither AND nor its complement is affine, so one product is necessary. This is a panel pricing result. It does not concern general P versus NP.

**Certificate correction.** The [parallel source](../concord-29078/Proof.obl) asks to refute width one at budget zero. The [Rust payload](../fundamental-9d56c052/rust/src/engine.rs#L2774) drops both parameters in the negative branch. The [writer](../fundamental-9d56c052/rust/src/lean_cert.rs#L812) emits a one-gate obstruction, false for AND. Its [independent zero-budget proof](../concord-29078/Budget.lean) checks the eight affine candidates. This study does not patch the external compiler. [Unify.obl](Unify.obl) avoids that faulty negative branch, checks positive width witnesses and a zero-budget build refutation. Its [unmodified certificate](Unify.lean) passed [23 Lean checks](Unify.cert.json) for 19 judgments. The emitted theorem count includes separate output and decoder obligations.

## 6 · Accounting and boundaries

At 05:50:30 Central on December 20, 2026 the [local scan](scan.log) covered 1,671 current and archived JSONL or Zstandard files, 35,284 public user and assistant appearances and 28,061 distinct text hashes. [Paths](Sessions.tsv) and [message digests](Turns.tsv) preserve duplicates. Live means a stored public message within the preceding 30 minutes. Continuations are grouped by full root UUID. Filenames are displayed with short IDs. A check caught four unrelated files sharing short prefixes and removed them from the live set.

At 05:56:51 Central the [refresh](fresh.log) reread the selected 20 segments of 15 lineages, checked the previous text hashes and included [45 later messages](delta.tsv). The [final totals](Updated.tsv) are 766 user-role records, 4,626 commentary records and [599 final answers](Finals.tsv). The main thread carries 758 messages and 87 answers. The pages include public text, corrections and interruptions where recorded. They exclude internal reasoning, tool payloads, binary attachments, inaccessible cloud material and later turns. Source extraction and indexing were comprehensive for these records. Semantic review was selective. The [thread map](Threads.md) supplies a comparison per lineage and 20 stages for this session. It does not assign theorem status to every historical sentence.

The [native ledger](Native.tsv) replays 136 selected files from the concurrent work and older studies. 135 passed with 9,938 judgments, including 14 sources evaluating without judgments. One partial-action compile request was rejected. [Evidence](Checks.jsonl) retains per-judgment outputs. The new six programs add 84 judgments and the supplementary Memory replay adds two. These are executions, not independent theorems. The general split theorem, typed instance and main certificate have separate Lean logs. Circuit is evaluated by the language and its mathematical update is checked independently in Typed.lean. No blanket equivalence proof between all emitted Rust and Lean code is claimed.

Run bash replay.sh in this folder for native experiments, receipts and interface checks. Add --lean to recheck the two Lean sources and regenerate the Unify certificate. All work is confined to this folder. No Lake builds. The reader contains private text and belongs on the local machine.
