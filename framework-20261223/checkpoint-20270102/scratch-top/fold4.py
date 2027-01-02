import re
p='FRAMEWORK.md'; s=open(p).read()
old="- `DRIVE:GAMMA` = `GAMMA-FROM-RETENTION-TO-SELECTION.md`, Dec 23 18:56"
new="""- `DRIVE:ROUTING` = `ROUTING-AND-RELATIONAL-QUOTIENT.md`, Dec 23 20:52.
- `DRIVE:MULTICUT` = `MULTI-CUT-COMPLEXITY-AND-ADMISSION.md`, Dec 23 20:24.
- `DRIVE:RECURSIVE` = `RECURSIVE-MEMORY-AND-OBSERVATION.md`, Dec 23 19:52.
- `DRIVE:OVERLAP` = `OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md`, Dec 23 19:30.
- `DRIVE:FIVE` = `FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md`, Dec 23 19:23.
""" + old
assert s.count(old)==1; s=s.replace(old,new)
s=s.replace("None is in the repo yet. Newest first:","None is in the repo yet; every primary source they cite is. Newest first:")
s=s.replace("The four Dec 23 afternoon files are the newest material in the whole record.","The nine Dec 23 afternoon and evening files are the newest material in the whole record. The last five (19:23 to 20:52) recover older primary studies, Dec 17 to 20, that the overnight work rested on.")
E='3-studies/exchange-and-witnesses/'
add={
2: f"""**The turn is classified, its firing is not** (`{E}admissible-operations/README.md`; `DRIVE:MULTICUT` §4). Require no new witness outside span(q,x) and preservation of positive comparisons. Then "For each q there is exactly one bit e(q) such that" "F_q(x) = x + e(q) B(x,q) q." The bit e(q) is free: "the idle rule remains admissible without motion" (`DRIVE:MULTICUT` §4). Plain words: the algebra fixes what a turn is; it does not make it happen.

""",
6: """**Drive, Dec 23 evening.**
- **A complete prediction record can miss every event.** For the pair scanner, "Even on any given full original R, every event sequence of length d occurs". Costs: "With R(w) available, first d event bits need 2^d tags"; reconstructing R(w) from R(C^d w) needs 3^d; R(w) and events need 6^d (`DRIVE:RECURSIVE` §1; source `continuation-readout/whole-theory`).
- **Indivisible readings from an injective rule.** Under Rule 90, "no single stochastic divider can transport the middle observation to the end on these preparations." "The underlying rule is injective on finite support by Laurent polynomial multiplication; the loss is observational." (`DRIVE:RECURSIVE` §3; source `3-studies/memory-and-records/endogenous-285a9/Bridges.md`).
- **Learning a record costs differently from storing it.** A fixed run needs binomial(d, ⌊d/2⌋) preparations; an adaptive design needs "≤d+floor(d²/4)" (`DRIVE:RECURSIVE` §4).
- **Scalar prediction versus physical memory.** "Reading L₀ suffices for every future probability exactly when L₀ = V." (`3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/session-synthesis/Synthesis.md`). An exact physical memory must keep the operator algebra: "For A=⊕ M_dj, the stated unassisted memory dimension is Σd_j, not dim V." (`DRIVE:ROUTING` §5).
- **A restored endpoint is weaker than a return.** The old 414-write exchange "restored labels but left borrowed history affected in 153 visible starts"; the 1,610-word construction restores all hidden states (`DRIVE:ROUTING` §1).
- **Full next-menu recording forces exponential state.** "Unrestricted branching then requires 2^(n−1) states for fixed first result at length n. A finite reversible system cannot supply this under unbounded branching" (`DRIVE:ROUTING` §2).

""",
7: f"""**Drive, Dec 23 evening.**
- **Completed crossings do not give intermediate order** (`{E}overlap-order-01a2915b/Proof.md`): "The universal implication fails." "Table 13 requires an extra bit for either fixed order. Table 21 permits both." The chain price is exact: $N_{{records}}=d^kq^{{n-2k}}$, $M_{{max}}=\\mu^k$, $w=\\lceil\\log_2\\mu^k\\rceil$, so "extra memory exactly multiplicative across isolated seams" (`DRIVE:OVERLAP` §2, §8).
- **One good local reading is not compositional correctness.** "For heterogeneous laws the reading is BᵢAⱼ, not the conjunction of their individual good properties." (`DRIVE:OVERLAP` §3).
- **Reciprocal passage needs two sectors** (`{E}reciprocity-01a290db/Report.md`): "all asymmetric transfers can be realized exactly when **each of two classes contains an admitted contact**." Of 4,096 permission masks, 3,969 are complete (`DRIVE:OVERLAP` §4).
- **Formation versus recurrence.** "Formation permits every connected graph in the stated model." Two local conditions force the four-cycle $O(y,h)\\to D(y,h')\\to O(y,h')\\to D(y,h)\\to O(y,h)$; "Exact recurrence is not an automatic clock or ability to stop" (`DRIVE:FIVE` §2).

""",
9: """**Drive, Dec 23 evening.**
- **What one AND costs depends on the model.** "hit(x,y,z)=x XOR z XOR (x XOR y)(y XOR z)"; "uv=hit(u,0,v) XOR u XOR v." "A single trace, endpoint, observed rank and shared circuit cannot be priced interchangeably." (`DRIVE:MULTICUT` §1; source `3-studies/computation/multi-cut-complexity/`).
- **Disjoint cubics.** "J1=J2=2m, J3=2m−1 for m≥2", with the decoder uncharged (`DRIVE:MULTICUT` §1).
- **HC4 and HC5.** HC4 quartic rank 30 against a cap of 28; "The target HC5's corresponding quartic contraction rank is *14*, so the HC4 rank test does not generalize by increasing size." S4 gives "a scalar 31-gate lower bound by the usual AND degree model" (`DRIVE:MULTICUT` §2–3).
- **Order costs work, not time.** For mixed pairs a decreasing potential $P=\\sum w_i m_i$ gives exact maxima "3,15,54,174,537" for 2–6 pairs; "No elapsed time assumption" (`DRIVE:FIVE` §3).
- **Reciprocal passage circuit.** "≥11 shared ANDs"; "This is finite multiplicative complexity. It is not a general lower bound on runtime or circuit depth." (`DRIVE:OVERLAP` §4).

""",
10: """**Drive, Dec 23 evening.** "at p=.01 about .080793 bits" of conditional report entropy, while the domain-level opposite-pair score "is one regardless of the selected weights". A deterministic oscillator gives "unbounded state distinctions in a deterministic run whose seed-conditioned entropy is zero." (`DRIVE:RECURSIVE` §2; source `3-studies/whole-picture-and-reviews/audit-observation-29159/README.md`). Plain words: state count, entropy and orthogonality are three different numbers.

""",
12: """**Drive, Dec 23 evening.**
- **A quantum-versus-Pauli dimension gap.** Eight signed commuting-row constraints on 25 involutions give "d_unitary=64, d_central=d_Pauli=128" (`DRIVE:ROUTING` §4; source `3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/finite-gap/Proof.md`).
- **A Bell-sector cycle from one current rule.** "Reversibility forces g depend only on u; two constant rules give Klein four, two conditional rules cyclic four." "This is a measurable sector cycle, not a global complex scalar or a promise of whole-system recurrence." (`DRIVE:OVERLAP` §6).
- **The cone, again.** "Invariant quadratic form unique up to scale does not imply unique invariant norm." The binary stage menu "does NOT generate every rational projective transformation"; "2I+X has determinant 3." (`DRIVE:OVERLAP` §5).

""",
13: """**Drive, Dec 23 evening.** Compiler cautions preserved in the sources: "The earlier evaluator passed a zero-budget request whose generated certificate wrongly attempted a one-gate impossibility. Lean rejected it" (`DRIVE:OVERLAP` §7).

""",
}
for n,txt in add.items():
    m=re.search(r'^## %d\. '%n, s, re.M); i=m.end()
    j=s.find('**6. Open.**', i)
    if j==-1 or j> s.find('\n## ', i): j=s.find('**2 to 6.**', i)
    s=s[:j]+txt+s[j:]
open(p,'w').write(s)
