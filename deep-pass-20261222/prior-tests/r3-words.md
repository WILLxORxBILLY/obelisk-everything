# r3-words: the 32 words, what is trusted, what changed

Agent-written, 2026-12-23. Proof claims are the files' own. I ran no collection program.

## Short answer

The built dictionary has 32 words. The trusted first slice, finite-1, is a proposal that covers about eight of them: `case`, `read`, `other`, `change`, `covers`, `force`, `prove`, `refute`. The overnight midnight compiler accepts the same eight. That match is my comparison; neither text cites the other. The newest change is to `force`: on the morning of Dec 21 its four answers got new names, Is, Isn't, Both, Neither. I found no Dec 22 or 23 text that redefines any of the 32.

## The 32 words

Definitions are the "Deterministic Operational Rule" column of `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, copied as written. The text in `rust/src/dictionary.rs` is worded differently. "Test" means: equal records must give equal answers. finite-1 is a list of allowed constructs, not of words, so the last column is my mapping.

| # | Word | Definition (copied) | Test / Force (my reading) | finite-1 |
|--:|---|---|---|---|
| 1 | `model` | Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts. | Frames the test: fixes which cases and laws count. | not named (file header) |
| 2 | `port` | Allocates metric-free boundary atom (`DecidableEq`) or ring direction `(u,v) ≠ (0,0)` on $\Gamma_0$. | None. Builds objects, not answers. | no |
| 3 | `line` | Checks `p ≠ q` (`[p,q] ≠ 0`, `sq > 0`, $\lambda_2 = -\lambda_1 \neq 0$); rejects 1-end idle collapse `p == q`. | None direct. Its refusal makes some actions undefined. | no |
| 4 | `case` | Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients. | The rows that covers and force range over. | yes |
| 5 | `word` | Parses `{+,-,i,I,X,Z,J,Y}` confluently into `(x, z, p) = i^p X^x Z^z` via `p' = (p+q+2⟨z,u⟩) mod 4`. | None direct. | no |
| 6 | `bit` | Constant leaf: `eval(bit(b), ρ) = b`. | Constant reading or target. | only a declared unit 1 |
| 7 | `read` | Aligned snapshot read: `eval(read(i), ρ) = ρ[i]`. | Supplies the record and target columns. | yes (supplied Boolean columns) |
| 8 | `compare` | Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles. | Source of pairing bits. Not enough alone to keep identity. | no |
| 9 | `other` | Pointwise disagreement `eval(φ,ρ) ⊕ eval(ψ,ρ)`; self-cancelling (`[b,[b,x]] = x`). | Free way to build an answer. | yes |
| 10 | `change` | Nonlinear crossing `eval(φ,ρ) ∧ eval(ψ,ρ)` (= 4-mark meridian rewiring failure `x && z`). | The paid step when XOR cannot answer. | yes |
| 11 | `branch` | Constant-folded `other(no, change(read(r), other(yes, no)))` (`yes == no ↦ yes`). | Shorthand over other and change. | no |
| 12 | `turn` | Endogenous transvection $T_a(x) = x \oplus B(a,x)a$ (unique nonidentity $B$-symmetry fixing $a^\perp$). | A step whose effect must survive the record. | no |
| 13 | `braid` | Effect-preserving passage $R(a,x) = (T_a(x), a)$ ($T_a T_x = T_{T_a x} T_a$; generates $Q_8$ on 3 places). | Same, on pairs. | no |
| 14 | `produce` | Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$ (`128 → 56 → 1`). | Same; can lose information (many inputs give zero). | no |
| 15 | `witness` | Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff `C` attaches to shared port $q$). | Geometry check, not a test verdict. | no |
| 16 | `compose` | Eliminates shared port $q$ via quadratic compilation (`p ≠ r`; escapes single-port Borel trap $\mathfrak{b}_q$). | Can be undefined; a record must keep that difference. | no |
| 17 | `compile` | Deterministic partition refinement to first-appearance minimal Nerode machine $F$ (`0` archival registers). | Test against all futures: coarsest sufficient record. | no |
| 18 | `enact` | Evaluates $L W R$ or swap `dual(x,z,p) = (z, x, (p+2⟨x,z⟩) mod 4)` across shared boundary ports. | None direct. | no |
| 19 | `covers` | Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$. | The test itself. | yes |
| 20 | `force` | Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses. | Force itself: the test on one fibre. | yes |
| 21 | `switch` | 3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`. | Force applied to 3-CNF satisfiability. | no |
| 22 | `perp` | Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$. | Lists the pairs the test cannot separate. | no |
| 23 | `cancel` | Enumerates even-weight subsets $D(W)$ (`\|S\|=2` collisions, `\|S\|=4` $\chi$); filters $B_S(p,q)=0$ per crossing. | Parity obstruction to an XOR-only decoder. | no |
| 24 | `derive` | Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$. | Test with a formula as the certificate. | no |
| 25 | `reuse` | Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$. | Test applied after a step: definedness and result. | no |
| 26 | `reversible` | Verifies two-sided congruence $E \subseteq W \subseteq F$: $W(x)=W(y) \iff W(f_a(x))=W(f_a(y))$. | Test in both directions. | no |
| 27 | `build` | Shared affine-bank recursion $\operatorname{Build}(k, V, T)$ charging `1` per new product $a \wedge b$ across all outputs. | Cost of passing the test. | no |
| 28 | `encode` | Computes exact width-$w$ cost $J_w(f)$ ($J_1(f) = c_\wedge(f)$, $E(s,w)=1 \iff s < J_w(f)$) with free final decoder. | Cost with a record of limited width. | no |
| 29 | `decide` | Uniform deterministic Turing/circuit decision within $t(\|x\|)$ across all lengths (`P`, `NP` verifier, `coNP`). | Uniform machine claim, outside one finite table. | no |
| 30 | `perp_inf` | Asymptotic eventual blindness $\exists N_q\;\forall n \ge N_q,\; q(x_n)=q(y_n)$ ($P = P^{\perp_\infty\perp_\infty}$, $P=NP \iff \exists m, E_m=0$). | Blindness of the test along a sequence. | no |
| 31 | `prove` | Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt. | Asks for the positive verdict. | yes (signed request) |
| 32 | `refute` | Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness. | Asks for the negative verdict. | yes (signed request) |

Cost notes. `change`, `branch` and `compose` carry paid cost 1 in the dictionary. All others carry 0.

One mismatch between the two sources: `DICTIONARY.md` names the refusal of `line` `NoIdleState`; `dictionary.rs` names it `IdleCollapse`.

## The finite-1 list, as written

`obl-complete-edition/Blueprint.md` line 308 (same line in `obl-implementation-edition`): "One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force."

It is a release proposal. The other profile, legacy-32, keeps the whole candidate grammar in an isolated reader. Results move into finite-1 only after per-command checks. `model` still opens the file in the existing reader.

## The midnight compiler subset (Dec 21, about 12:19 to 12:35 AM phone time)

- finite named cases
- binary and multivalued reading columns
- `other`, `change`
- `covers`, `force`
- `prove`, `refute`

It is a study compiler. General lowering of all 32 is named as still to be built. Two differences from finite-1: it allows multivalued columns, and its sentence does not mention a unit, records or named terms.

A third, smaller sign: a Dec 20 study, packaged Dec 23, says its new files use `model` plus these eight.

## Retired or disputed, newest first

| When | Term | What happened | Replaced by |
|---|---|---|---|
| Dec 21, 10:15 to 10:42 AM (phone) | `force` answer names (kept, renamed) | Infeasible, Forced false, Forced true, Free are given new names. Meanings unchanged | Neither, Isn't, Is, Both |
| Dec 21, after 1:24 AM (phone) | "contact" (never one of the 32) | Retired as an undefined starting term | The named operation: incidence, comparison, composition, occurrence |
| Dec 21, 1:18 to 1:24 AM | "permission", "permitted" (never among the 32) | Removed from the foundation. No 33rd word | Definedness, constructibility, Force, consequence, preservation, occurrence |
| Dec 21, 1:18 AM | `reuse` (kept) | Its `permission_mismatch` error is reread as lost definedness. The code string was not renamed, as far as I saw | Same word; reduces to `covers` |
| Dec 21, 12:35 AM | `other` (kept) | Claimed forced when a binary result survives fusion, under independent variation. Its status changes, not its definition | Same word |
| Dec 20, 23:12 UTC | all 32 | Renamed as a profile, "legacy-32": candidate, read in isolation | finite-1 is proposed as the trusted slice |
| Dec 18 to 20; spec packaged Dec 21 | `model` (disputed) | Billy: "Get 'model' the fuck out of here." Gemini turned that into 31 words. Never built | Gemini: nothing, every expression is a session. Codex: keeps it as file scope only |
| by Dec 20 | `recover` | Parser rejects it | `covers` and `force`; `derive` for building the decoder. It stays in the D7 mathematics |
| by Dec 20 | `state`, `keep`, `wire`, `seq`, `par`, `action`, `apply` | Rejected old v8 tokens | `line` and live bindings; `covers`, `compile`, `reversible`; shared ports; `turn`, `braid`, `produce`, `enact` |
| by Dec 20 | `allow` | Rejected | Shared fusion-boundary ports |
| by Dec 20 | `probe`, `assume`, `type`, `let`, `return`, `by`, `cert`, `least` | Rejected | `read`; `compare`; `port` and `case`; plain `=`; `enact` or `covers`; `prove`/`refute`; `compile`/`reversible` |
| by Dec 20 | Memory, Record, Register, WireTable; untyped ternary `S(a,b,x)`; fixed round numbers | Excluded by the dictionary | Survival in live state; an explicit port import; computed outputs |

On `model`, the newest text I found (Dec 21, 1:18 AM) still lists it: "Specifies the mathematical universe being considered."

## Does newer text change a definition?

- **Dec 22 and 23:** none found. A recovered account packaged Dec 22 restates `covers` as Force on every attained record. That agrees with the dictionary. The Dec 22 operational spine still lists an updated compiler as outstanding.
- **Dec 23 files with other short glosses** are Dec 20 studies. Some say "permitted" or "allowed action" for `model`, `enact` and `reuse`. That wording predates the removal of permission. The same applies to the Dec 20 plain-English list in `obl-complete-edition/lexicon.txt` (`reuse`: "agree about permission").
- **Dec 21 morning** renames the `force` answers. Is: every compatible case satisfies the question. Isn't: cases exist and none does. Both: some do, some do not. Neither: no case. The row-by-row match to the old names is mine; it follows from these meanings.
- **One name clash.** The midnight account calls the free answer "Undetermined". `DICTIONARY.md` uses `Undetermined` for a capped or open query, which is not the same as free.
- **Dec 21 overnight** changes the reading of `reuse`, not its rule.

## What the write-up is missing, in order

1. **The trusted slice and the midnight subset look like the same eight words.** The write-up names both and does not join them. Joined, they say: what is trusted is exactly the test (`case`, `read`, `covers`, `force`), the two operations of the small grammar (`other`, `change`), and the two verdict requests. That is D7 plus its outside judgement, brought inside. My reading.
2. **Known defects sit on specific words.** `covers`: two engines return different least collisions, (0,3) and (1,2). `witness`: it can report a shared port that is not there. `encode`: a negative export drops width and budget. `compose` and `reuse`: two names for one direction make the evaluator disagree with itself (Dec 21, release blocker, upstream unchanged). `covers` is inside the trusted slice, so the collision order must be fixed before release.
3. **The definitions have at least three wordings** (`DICTIONARY.md`, `dictionary.rs`, `lexicon.txt`), one error name differs, and `force` now has a second set of answer names not carried into any of them. There is no single frozen text. "Undetermined" needs one meaning.
4. **Permission language is still in the older word glosses and in one error string.** The removal has not been carried back.
5. **The list itself** is only pointed to (`reports/A-obl-000.md`), with no trusted or untrusted mark per word.

## What I could not check

- Whether any code enforces finite-1. I saw it only as a proposal.
- The Lean and Rust behaviour behind each rule. I ran nothing.
- Every Dec 22 and 23 file. I searched by keyword; a redefinition in other words could be missed.
- Phone times for Dec 21 carry no time zone in the source.
- The midnight compiler's source code.
