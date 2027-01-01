"""Assemble results.json from the check_*.json outputs plus the source pins and classifications.
Run after the checks: python3 make_results.py"""
import json, os
HERE = os.path.dirname(os.path.abspath(__file__))
def load(n):
    p = os.path.join(HERE, n)
    return json.load(open(p)) if os.path.exists(p) else None
PIN = "d92abba426b55635cc47e15e88d22c280556e9bf"
PKG = "4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-03-fermionic-multi-entropy"
def pin(path, lines): return f"{PIN}:{PKG}/{path}:{lines}"
REG = "2a6cc702743860bab1e08c3130c63f59349935b9:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md"
ex = load('check_witnesses_exact.json') or {}
sym = load('check_111_symbolic.json') or {}
comp = load('check_111_completeness.json') or {}
num = load('check_min1_numeric.json') or {}
lit = load('check_literature_formulas.json') or {}
xtr = load('check_extras.json') or {}
add = load('check_additivity.json') or {}
qub = load('check_qubit_controls.json') or {}
NONE_OBL = "none (no native .obl program exists for this candidate)"
R = {
 "_meta": dict(candidate="Dec 19 manuscript paper-03-fermionic-multi-entropy", pin=PIN, register_entries=f"{REG}:26-31",
               statuses="holds-proved (own written/symbolic proof) | holds-exact (exact finite check) | holds-numeric (floating-point evidence only) | false | misattributed",
               priority_labels="superseded | known | known kind | new as far as checked | not classified",
               note="Agreement between sessions is not evidence; only primary papers and our own derivations count."),
 "C007.nonvanishing": dict(
    claim="GM2 is not identically zero on pure fermionic Gaussian states (answer to Camargo-Nishida 2609.30754 Sec. 6).",
    status="holds-exact", priority="known; the 'open question resolved' framing is superseded",
    priority_detail=["Liu-Zhang-Ohyama-Kusuki-Ryu arXiv:2410.08284 v1 2024-10-10 (PRB 112,125160): same quantity (kappa = G - avg S2 = (1/2)(S^R_22 - I_2)), Majorana correlator method, nonzero for free-fermion ground states (Chern insulators; 1+1d free fermion, kappa=(c/4)ln2).",
                     "Harper-Mollabashi-Takayanagi-Tasuki arXiv:2506.10396 2025-06-12 Eqs.(93)-(100): exact two-site critical Ising value; at r=1 spin=fermion, GM2=0.0512220242 (our contraction of their correlators agrees).",
                     "Iizuka-Nishida arXiv:2502.07995 2025-02 Eq.(27): GM2(W)=log(5 sqrt5/9)=(1/2)log(125/81); W is a one-particle Slater determinant."],
    evidence=dict(written_proof="manuscript (witness + determinant); ours: W is Gaussian (one-particle Slater), exact value", our_check=["check_witnesses_exact.log", "check_literature_formulas.log"],
                  lean_reported=pin("lean/Probe.lean", "534-546, 729-742"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "22"), pin("main.tex", "36"), pin("main.tex", "52-59")]),
 "C007.determinant_formula": dict(
    claim="Thm 1: Z = 2^{-2(MA+MB)} det[[I-P_A G, -P_B G],[-P_B G, I+P_A G]] and the Schur-complement ratio.",
    status="holds-numeric (rel. err <= 4e-15 vs direct contraction, 10 min=1 partitions, both sectors, complex states); no general written proof in source",
    priority="known kind (specific closed form new as far as checked)",
    priority_detail=["Liu et al. arXiv:2410.08284 App. C: Majorana covariance-matrix method for exactly this quantity via the (2,2) Renyi reflected entropy.",
                     "Berthiere-Parez arXiv:2307.11009 Eqs.(21)-(23) (U(1) states): equal to direct contraction to 6e-15 here.",
                     "Our Majorana canonical-purification route equals direct contraction to 1e-8 (paired states)."],
    numeric=(num.get('T1') if num else None),
    evidence=dict(written_proof="manuscript: sketch (Pfaffian expansion + spin-structure argument, main.tex 99-116); none complete", our_check=["check_min1_numeric.log (T1)", "check_literature_formulas.log (a,d)"],
                  lean_reported="instantiated only on witnesses: " + pin("lean/Probe.lean", "534-546, 729-742, 981-991") + "; identity det(fromBlocks 1 (-G_BB-K) (-G_BB+K^T) 1) = det(1+Y^T Y): " + pin("lean/GeneralBounds.lean", "41-45"),
                  native_obl=NONE_OBL),
    pins=[pin("main.tex", "40-50")]),
 "C007.party_reordering": dict(
    claim="Sec 3.1: Z is invariant under the 6 party orderings (Koszul phases vanish) for definite-parity states.",
    status="holds-proved (own one-line proof: on a fixed-parity sector the block-swap sign (-1)^{P_A P_B} = i^{P_A} i^{P_B} i^{-(P_C xor p)} is a product of local phases, so every local-unitary invariant is unchanged, any n); exact numerics",
    priority="known kind (parity-superselection bookkeeping)", controls=["parity-mixing state: swap changes Z by 6.6%", "interleaved JW order (spin contraction): Z differs by up to 109%"],
    evidence=dict(written_proof="manuscript F2 computation; ours: local-phase identity (check_extras E2)", our_check=["check_extras.log", "check_min1_numeric.log (K)"],
                  lean_reported=pin("lean/Probe.lean", "83-98"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "89-95")]),
 "C008.closed_form_111": dict(
    claim="Thm 3: Z = (1+a^4+b^4+c^4+4 eps abc)/8, E_X=(1+x^2)/2 on (1,1,1).",
    status="holds-proved (symbolic, arbitrary phases, both sectors, two independent routes: realignment Tr[(R^dag R)^2] and Pauli correlation matrix Z=(1/16)Tr[(T^T T)^2])",
    priority="new as far as checked (face restriction (sum p^2)^2 appears in Iizuka-Nishida 2502.07995 App. A; every parity-definite 3-mode state is Gaussian: standard)",
    symbolic=sym, evidence=dict(written_proof="ours (check_111_symbolic)", our_check=["check_111_symbolic.log"],
                                lean_reported="p-form only, as a definition: " + pin("lean/Probe.lean", "1050-1054"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "61-67"), pin("main.tex", "129")]),
 "C008.bounds_111": dict(
    claim="Thm 3: 0 <= GM2 <= (1/2)log(125/81) on (1,1,1); max exactly at the face centres p=perm(1/3,1/3,1/3,0).",
    status="holds-proved (own proof by critical-point stratification; interior and face candidate sets certified by exact real roots of resultants; manuscript's two certificates also verified as identities)",
    priority="new as far as checked (fermionic/parity-sector statement); upper bound numerically holds for ALL 3-qubit states (max 0.21693229 at W), lower bound needs parity (qubit min -0.137133)",
    critical=dict(interior=comp.get('interior'), face=comp.get('face'), ub_certificate=comp.get('ub_cert'), lb_certificate=comp.get('lb_cert')),
    qubit_control=qub,
    evidence=dict(written_proof="manuscript (SOS/ordered-chart certificates, main.tex 129-133); ours (critical points, different method)", our_check=["check_111_symbolic.log", "check_111_completeness.log", "check_qubit_controls.log"],
                  lean_reported=pin("lean/Probe.lean", "1056-1096, 1209-1260 (ordered chart only)") + "; " + pin("lean/GeneralBounds.lean", "950-962"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "67"), pin("main.tex", "129-133")]),
 "C008.zero_locus_111": dict(
    claim="GM2=0 iff fully separable, biseparable, or the equal-weight dimer.",
    status="holds-proved (F=1 only on the 6 edges and the centre; centre is a strict local minimum of GM2)",
    priority="'if' known (biseparable: Iizuka-Nishida 2025; dimer = H(x)3 GHZ is a stabilizer state: GM2=0 for stabilizer states, CIN 2612.15680 Sec.10 citing 2502.07995 and 2601.16258); 'only if' new as far as checked",
    dimer=xtr.get('E1'), evidence=dict(written_proof="ours", our_check=["check_111_completeness.log", "check_extras.log"], lean_reported=pin("lean/Probe.lean", "1098-1207"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "67")]),
 "C008.purities_do_not_decode": dict(
    claim="GM2 cannot be decoded from (E_A,E_B,E_C) on (1,1,1).",
    status="holds-exact (manuscript pair: same purities, Z differs; own cross-sector pair W vs even twin (1/2,1/6,1/6,1/6): Z=1/9 vs 4/27); least twin in a 498-case bank and one-bit repair sign(eps abc)",
    priority="known kind (GKS 2206.09723 Eq.(23) isospectral W vs generalized-GHZ pair; that partner mixes parities); within-fermionic-Gaussian pair and the one-bit repair new as far as checked",
    covers=xtr.get('E4'), collision=ex.get('collision_manuscript'), collision_own=ex.get('collision_own'),
    evidence=dict(written_proof="ours (closed form: Z depends on purities and one sign bit)", our_check=["check_witnesses_exact.log", "check_extras.log"],
                  lean_reported=pin("lean/Probe.lean", "1303-1317 (via Obelisk.recovery_iff_constant_on_fibres)"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "67")]),
 "C008.W_attains_max": dict(
    claim="Thm 2(b): the one-particle W state attains the (1,1,1) maximum ratio 81/125.",
    status="holds-exact (value) + holds-proved (maximality, via C008.bounds_111)", priority="value known (Iizuka-Nishida 2025 Eq.(27); GKS 2022 Z2=1/9); maximality within fermionic (1,1,1) new as far as checked",
    evidence=dict(written_proof="ours", our_check=["check_witnesses_exact.log"], lean_reported=f"{PIN}:{PKG}/lean/NonGaussianWitness.lean:84-99", native_obl=NONE_OBL),
    pins=[pin("main.tex", "56")]),
 "C008.min1_bounds": dict(
    claim="Thm 4: 0 <= GM2 <= (1/2)log(125/81) for every partition with min(M_A,M_B,M_C)=1.",
    status="holds-numeric (Haar sampling and adversarial L-BFGS-B over SO(2M) in both sectors on 10 partitions, no violation); not independently proven here",
    priority="new as far as checked",
    numeric=dict(sampling=num.get('T4_sampling'), adversarial=num.get('T4_adversarial')),
    gaps=["state-to-normal-form bridge (local rotations to (a,b,s1,s2)) is prose, not Lean", "Lean reduction lemmas assume invertible square roots and (S - iJ); singular boundary needs a limit argument not in source"],
    evidence=dict(written_proof="manuscript: two-paragraph sketch (main.tex 135)", our_check=["check_min1_numeric.log (T4)"],
                  lean_reported="; ".join([pin("lean/GeneralBounds.lean", "375-383, 950-962"), pin("lean/MinOneReduction.lean", "64-72, 112-120, 170+"), pin("lean/GeneralDimensionReduction.lean", "242-262")]), native_obl=NONE_OBL),
    pins=[pin("main.tex", "70-76"), pin("main.tex", "135")]),
 "C009.bogoliubov_and_slater_witnesses": dict(
    claim="Thm 2(a),(b): Bogoliubov witness Z=1/9, E=5/9; 2-fermion Slater Z=121/729, E=(65,41,41)/81, ratio 88209/109265.",
    status="holds-exact (both routes)", priority="Bogoliubov state is a local image of W: value known; Slater example new as far as checked (elementary)",
    values={k: v for k, v in ex.items() if k.startswith('Bog') or k.startswith('2-fermion')},
    evidence=dict(written_proof="arithmetic", our_check=["check_witnesses_exact.log"], lean_reported=pin("lean/Probe.lean", "534-546, 729-742"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "55-56")]),
 "C009.all_partitions_both_sectors": dict(
    claim="Thm 2(c): GM2>0 realised for every (M_A,M_B,M_C)>=(1,1,1) in both parity sectors (vacuum padding).",
    status="holds-proved (factorisation of contraction and purities over a vacuum factor; exact on min=1 paddings of W and Bog)",
    priority="known kind (immediate)", caveat="Lean covers only the even sector and states values of determinant expressions, so it is conditional on Thm 1",
    evidence=dict(written_proof="one line (factorisation)", our_check=["check_witnesses_exact.log"], lean_reported=pin("lean/Probe.lean", "981-991"), native_obl=NONE_OBL),
    pins=[pin("main.tex", "57")]),
 "C009.nonGaussian_witness": dict(
    claim="Thm 5(a): (2|00,0,0>+|01,1,0>+|10,0,1>-|11,1,1>)/sqrt7 on (2,1,1): Z=1/7, E=(19,29,29)/49, ratio 16807/15979>1, GM2<0, hence non-Gaussian.",
    status="holds-exact (values); non-Gaussianity holds directly (Majorana covariance singular values 0.515, not 1); the 'witness' implication relies on Thm 4 at (2,1,1) (numeric support)",
    priority="new as far as checked (elementary); same logic as CIN Sec.10 ('nonzero GM2 excludes bosonic Gaussian') in sign form",
    numeric=num.get('nonGaussian_witness'),
    evidence=dict(written_proof="arithmetic + Thm 4", our_check=["check_witnesses_exact.log", "check_min1_numeric.log (NG)"], lean_reported=f"{PIN}:{PKG}/lean/NonGaussianWitness.lean:134-150", native_obl=NONE_OBL),
    pins=[pin("main.tex", "81")]),
 "C009.GM3_sign_and_nondecoding": dict(
    claim="Thm 5(b): GM3 takes -(1/6)log2 (dimer) and (1/12)log(2187/196) (W-type) on (1,1,1) Gaussian states; GM3 not decodable from GM2.",
    status="holds-exact (9-replica brute force: Z3(W)=14/6561, Z3(dimer)=1/256, Z3(Bell)=1/64)",
    priority="known (values: Iizuka-Nishida 2502.07995 Eqs.(27),(32): GM3(W) and GM_n(GHZ); dimer = H(x)3 GHZ); non-decoding pair Bell vs dimer elementary",
    evidence=dict(written_proof="arithmetic", our_check=["check_witnesses_exact.log"], lean_reported=f"{PIN}:{PKG}/lean/ObeliskFibreObstructions.lean:198-261", native_obl=NONE_OBL),
    pins=[pin("main.tex", "82")]),
 "side.sec33_formula": dict(claim="Gam_AA=Gam_BB=0 => ratio = prod (1+s^4)/(1+s^2)", status="holds-numeric (<=3e-15)",
    note="GeneralBounds.lean calls 9/11 a sharp per-factor bound; the sharp minimum is 2 sqrt2 - 2 = 0.8284",
    pins=[pin("main.tex", "118-122"), pin("lean/GeneralBounds.lean", "147-160")]),
 "side.citations": dict(status="misattributed",
    items=["refs.bib lines 1-8: arXiv:2609.30754 is 'Genuine Multi-Entropy of Fully Symmetric Gaussian States' by Hugo A. Camargo and Mitsuhiro Nishida (v1 2026-09-25, v2 2026-10-12), not 'Fermionic multi-entropy' by 'Masamichi' Nishida",
           "main.tex 22, 36: bosonic GM2=0 for all pure bosonic Gaussian states is already proved in 2609.30754 Sec.4 (Sept 2026); 2612.15680 generalises it",
           "main.tex 36: 2612.15680 Sec.10 says an analogous fermionic determinant exists and merging must be re-examined (JW strings); it does not pose the vanishing question"],
    pins=[pin("refs.bib", "1-8"), pin("main.tex", "22"), pin("main.tex", "36")]),
 "side.additivity": dict(claim="(not a manuscript claim) GM2 additive under graded tensor products", status="holds-numeric on min=1 products (W or Bog with a two-mode pair on (2,2,1),(2,1,2),(1,2,2); random factors): defect <= 7e-16",
    open="products of two three-party factors (partition >= (2,2,2)) belong to the other lane; arXiv:2611.34715v2 (Tasuki, 2026-12-14) announces a graded contraction that 'restores additivity'",
    data=add),
 "side.literature_recomputed": dict(berthiere_parez=lit.get('BP'), harper=lit.get('Harper'), ising_ED=lit.get('ED'), purification_route=lit.get('purification_route')),
}
json.dump(R, open(os.path.join(HERE, 'results.json'), 'w'), indent=1, default=str)
print("wrote results.json with", len(R) - 1, "claim entries")
