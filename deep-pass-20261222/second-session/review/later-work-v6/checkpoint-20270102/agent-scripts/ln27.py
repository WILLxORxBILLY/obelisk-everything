import json,re
B='scratch/lw/files/bca8a4fbb2a0d5e7eec65d1addcb1b2820b0ecb8/new/quaternionic-descent/'
S='new/quaternionic-descent'
R="report of a study";L="Lean file"
# file, start, end, kind, claim, speaker
recs=[
("README.md","The reference is a conditional construction.","different observable consequences.","status-or-limit","The 61,440-frame reference is conditional; it cannot show that a source implemented the junction law.",R),
("README.md","Starting at eight reciprocal profiles,","pairing the two nonsplit cells.","forced","By the report: from eight profiles production closes at 120; given otherness and a required real line algebra with prescribed commutations and individually implementable grade turns, the quadratic refinement and quaternions are forced.",R),
("README.md","This follows [the algorithm, §4.1]","stated at the right interface.","supplied","Cases, readings, target, operations and cost vary by service, so equality (F14) must be stated at the right interface.",R),
("README.md","The interpreter performs production, comparison,","They are not new primitive words.","supplied","Matrix algebras, cochains, preparations and laboratory controls are adjacent mathematics or supplied interfaces, not primitive words.",R),
("README.md","* **Occurrence** requires","supplied the same labels.","status-or-limit","Occurrence needs a binding of actual preparations, controls, conventions and paths; a simulator gives the same computed cycle.",R),
("README.md","The distinct minima above are conditional on their rows.","leaves no distinguishing external record.","status-or-limit","The minima are conditional; 61,440 counts labels, and a physical occurrence still needs calibrated read, bypass and cleanup.",R),
("README.md","The next joint test is operational.","cannot authenticate the original event.","open","A test on a detached simulator cannot authenticate the original event.",R),
("ARCHIVE.md","This ledger records source inspection","inspected as sources.","correction","Changed line: replaces the earlier wording that no fresh build of the v6 library is claimed; historical core targets were rebuilt, Analysis modules only inspected.",R),
("HANDOFF.md","The [historical target selection]","Mathlib Analysis layer.","status-or-limit","By the report the selected historical v6 targets built (257 Lake jobs); not a whole-library audit nor an Analysis build.",R),
("HANDOFF.md","The index lower bound in [COMMON]","full geometric gluing.","status-or-limit","The 61,440 lower bound depends on a cited subgroup classification; device occurrence and several optima are not established.",R),
("SESSION.md","No claim of reading every file,","unavailable source is made.","status-or-limit","The session does not claim to have read every file or unavailable source.",R),
("MATCHING.md","**Result.** Choose any current","on the real amplitude space.","result","On the pure flat real locus of the original plus-type bank, each assignment of the ten signs has exactly 60 rays, indexed by a parity-constrained bijection, with a closed inverse. Status: written proof plus finite replay.",R),
("MATCHING.md","This uses exact expectation signs on repeatable preparations,","need not give the sign of its mean.","status-or-limit","The result assumes exact expectation signs on repeatable preparations with the flat promise; one shot need not give the sign.",R),
("MATCHING.md","Their ten cases are constructive inputs,","observations.","supplied","The ten cancellation cases are constructive inputs, not recovered historical observations.",R),
("MATCHING.md","Track the current **unordered chart**","requiring 30 binary bits.","result","Tracking chart and flat sign state under arbitrary words from any valid launch needs 12,096 x 61,440 = 743,178,240 positions (30 bits), for exact deterministic future replies.",R),
("CONCORDANCE.md","The source lane's statement-level evaluator reports 4,687 passes.","no change to the compiler.","status-or-limit","By the report all 4,687 judgments were reproduced on the historical Rust interpreter with a dependency stand-in and stated adaptations.",R),
("COMMON.md","Require a nonempty finite E-set X","from each launch frame.","definition","Contract for the common reference: a finite set with the signed action E on it and the character kernel K acting freely.",R),
("COMMON.md","**Minimum 61,440 = 240 × 256 frames.**","fixed binary width, or log₂(61,440) ≈ 15.907 bits for a uniform launch.","result","Under that contract the minimum register is 61,440 frames; lower bound uses the published ATLAS maximal-subgroup list.",R),
("COMMON.md","**Classification input.**","These facts are not formalized here.","status-or-limit","The index bound relies on a published classification that is not formalized.",R),
("COMMON.md","These are **distinct preparations**,","perfect discrimination of all labels.","countermodel","The pure reference states are not orthogonal, so no finite number of copies reads all labels perfectly.",R),
("COMMON.md","A real pure state is determined **among all states**","with pure locus ℝP³.","result","A real pure state on the two-cell composite is fixed among all states by the 36 local products exactly when its quaternion 2x2 amplitude is invertible.",R),
("BALANCED.md","A device ignoring every pulse can write that final minus directly.","arbitrary quantum memory.","countermodel","A product sign alone can be faked by a device that ignores the pulses; a test at the source sockets is proposed.",R),
("BALANCED.md","**Occurrence implication.**","ξⱼ,ᵣ=Aⱼᵣ ξⱼ₋₁,ᵣ.","result","Under the isolation assumptions a perfect balanced score forces every reached slot to apply the intended pulse on every input without changing route.",R),
("BALANCED.md","A violation of (2) in the uniform experiment","with the named source absent.","status-or-limit","A violation forces command influence only under isolation; a device fed the command by another wire answers perfectly with the source absent.",R),
("BALANCED-CIRCUIT.md","All published readings here are **simulations**.","required physical separation.","status-or-limit","All published readings are simulations, not hardware data.",R),
("BYPASS.md","* Can a relative minus be **produced**","Four is minimal for universal opposite outputs with the same multiset of issued pulses.","result","A relative minus can be produced without a preinstalled signed pulse by a coherent switch of two orders of four positive pulses; four is minimal in this model. The coherent control is supplied.",R),
("BYPASS.md","Without a phase reference,","is unidentifiable.","forced","Without a phase reference the sign of an isolated letter cannot be identified.",R),
("BYPASS.md","Supply a trusted relative phase convention,","These assumptions are essential.","supplied","The two-port amplitude certificate needs a supplied phase convention, coherent bypass and unchanged measurement maps.",R),
("BYPASS.md","The comparison sign, the central element","live at four different interfaces.","definition","Four signs are kept apart: comparison sign, spin-lift central element, subsystem parity and historical source identity.",R),
("CIRCUIT.md","**An exact endpoint can hide individual pulses with zero process fidelity.**","a single final bit.","result","An exact endpoint can coexist with zero process fidelity of the slots; a five-qubit one-bit test bounds the loss.",R),
("CIRCUIT.md","Together these tests still cannot exclude","inside every admitted cut.","countermodel","A replacement implementing the same intervened process inside every cut passes both tests.",R),
("CIRCUIT.md","For a detached model in which","attains equality.","result","If the readout cannot depend on the fresh bit, success is at most 1/2, even with adaptive memory.",R),
("CIRCUIT.md","If some slot physically acts as identity","at least **7/30**.","result","A slot acting as identity on data forces F at most 1/2 and rejection at least 7/30 under the charged test.",R),
("CIRCUIT.md","Rejecting both says neither","independent source-bound evidence.","status-or-limit","Passing both nulls does not show every slot was correct or that the two sources are one object; independent source-bound evidence is needed.",R),
("CONTINUITY.md","A device can pass every uninterrupted word test","specific intermediate wire.","countermodel","Passing every uninterrupted word test is compatible with a completely mixed state on an intermediate wire.",R),
("CONTINUITY.md","Channels, Bell pairs, private randomness, clocks","supplied outside the language.","supplied","Channels, Bell pairs, randomness, clocks and occurrence of an intervention are supplied outside the language.",R),
("CONTINUITY.md","**Theorem.** For n≥2 the sharp comparison is","single terminal score to control the entire process tensor against the specified unitary sequence.","result","For n at least 2 slots with independent masked random interventions, F <= p <= F + kappa(1-F), sharp; n=1 gives p=F.",R),
("CONTINUITY.md","D ≤ min(1, √(16 n (1−F)))","√(16 n · 120(1−p)/119)).","result","With the orbit-uniform design the accessible trace distance under any reuse through those ports is bounded by the ensemble pass probability p; memory of the apparatus is not given to the user.",R),
("CONTINUITY.md","The tested carrier must actually be inside","literal identity of an unobserved material bearer.","countermodel","A realization may swap state onto fresh internal bearers with the identical process, so literal identity of an unobserved bearer cannot be tested.",R),
("ENACT.md","It uses 135 charged working roles,","No table is indexed by the input frame.","result","The 61,440-frame action is implemented by turns only: 135 roles, 180 hit turns per command, no frame-indexed table.",R),
("ENACT.md","In the signed label model","This extension is an extra law, checked separately.","supplied","The signed-label turn rule is an extra law beyond bare F18.",R),
("ENACT.md","This law is a supplied synchronization and isolation assumption.","independence of all other environmental records.","supplied","Coupling the amplitude on only the eight selected calls is a supplied synchronization and isolation assumption.",R),
("ENACT.md","The first word is invisible on **every** signed basis label,","cannot certify its phase.","countermodel","A word can be invisible on every signed label yet exchange the two scalar responses on amplitudes.",R),
("ENACT.md","For n≥2 writable roles, **bare F18","the alternating group on Qⁿ**.","result","For two or more writable roles, unrestricted-length bare turn schedules generate exactly the alternating group on the charged grades Q^n; no length bound.",R),
("ENACT.md","**Universality boundary.**","fixed input grades.","forced","No extra fixed signed roles make a grade depend on initial signs or compute a nonlinear sign bit; a phase test or sign-to-grade conversion changes the model.",R),
("ERASURE.md","* **17 arbitrary erasures","through a single grade.","result","In the 100-label 600-line hidden game with perfect play on surviving lines, 17 arbitrary line erasures are harmless for the labelled representation.",R),
("ERASURE.md","* **Through 54 erasures","We do not assert that 54 is a sharp threshold for retaining that factor.","result","Through 54 erasures there is an exact test for label forcing; the 16x16 matrix factor survives every such pattern (finite exhaustive replay plus proof).",R),
("FLAT.md","A flat pure state has equal absolute expectations","**61,440 real flat rays**.","result","A flat pure state has equal absolute expectation on every nonconstant symmetric grade unit; the signed bank has exactly 61,440 real flat rays.",R),
("FLAT.md","This is a statement about the specified algebras, signed products and states.","is implicit.","status-or-limit","No physical parity or choice of occurrence is implicit in the classification.",R),
("FLAT.md","Passing to the 63 signs selects four of those rays.","genuine extra data.","supplied","Recovering a real ray from quaternionic signs needs an extra orientation choice.",R),
("HIGHER.md","**No global scalar crossed associator works with the common translation rule.**","with arbitrary U(1) junctions,","result","Under the stated crossed model (same translation for label and signed return, class beta on G, zero class on E) no global scalar associator exists.",R),
("HIGHER.md","Dropping the exchange gives an explicit solution","gives a coherent solution for the full action.","result","Without the axis exchange there is an explicit solution; letting mixed phases depend on the reference gives a coherent solution for the full action.",R),
("HIGHER.md","These are statements about one specified scalar coherence problem.","an experimental phase reference.","status-or-limit","The obstruction concerns one scalar coherence problem; non-pointed categories are not excluded and no phase reference is supplied.",R),
("HIGHER.md","For the specific 61,440 labels in [COMMON]","suffices** for the mixed phase.","result","For a fixed-convention mixed scalar service no proper equivariant quotient of the 61,440 frames suffices (uses the classification of COMMON).",R),
("HIGHER.md","**a frame-independent Ω and compatible J exist exactly when","pairwise silent**.","result","On menus of canonical turns of independent charged actors, a frame-independent associator and junction exist exactly when actors are pairwise silent; dependent silent lists are not decided.",R),
("JUNCTION.md","**Three forward coherent queries suffice and are necessary**","access to a triple phase is required.","result","In the supplied moving pair model three forward coherent queries are necessary and sufficient to detect the beta class.",R),
("JUNCTION.md","This supply is a physical hypothesis.","does not imply it.","supplied","The junction phase oracle is a physical hypothesis; operator multiplication or printed bits do not imply it.",R),
("JUNCTION.md","Six independent devices reproducing exactly","distinguishes that factorization.","countermodel","Six independent devices with the same local maps are indistinguishable from one source under contact interventions.",R),
("JUNCTION.md","It still cannot tell a cochain implementation","inside that same domain.","countermodel","Even the bank-wide common-domain test cannot tell an implementation from a simulator inside that domain.",R),
("PORT.md","Perfect success forces V to put the complete input at S,","including ones never tested.","result","With a calibrated private port, eight positive rotations and a protected Bell reference, perfect success forces the whole input onto the port.",R),
("PORT.md","Even private interventions by **all 256 basis words J_x** admit this alternative.","admit this alternative.","countermodel","Intervening with all 256 basis words still allows a detached implementation passing every endpoint with port fidelity 1/256.",R),
("PORT.md","**Scope.** A hidden relabeling","independently accessible port.","status-or-limit","The missing premise is reduced to a calibrated, independently accessible port; hidden relabelings are not distinguished.",R),
("ROBUST.md","**Theorem.** If the loss is at most ε,","‖ΠVψ‖² ≥ 1−2304ε.","result","In the hidden game with loss at most epsilon, separated devices contain a 16-dimensional maximally entangled pair with squared fidelity at least 1-2304 epsilon.",R),
("ROBUST.md","The conclusion","x","result","x",R),
("ROBUST.md","The interval is sufficient.","curve are open.","open","The exact-minima noise interval is only sufficient; the intermediate-score curve is open.",R),
("Balanced.lean","theorem arbitraryLength","live d xs ↔ ∀ x ∈ xs, x = d := by","result","Lean statement: for the three-value phase filter, a history of any length stays live iff every entry equals the final one. File present, not rerun.",L),
("Junction.lean","theorem telescope (f : Pair)","delta f 3 3 3 3 := by","result","Lean statement: the triangle phase equals cross terms minus three associator values, for the finite model. Not rerun.",L),
("Continuity.lean","theorem stability (N a y : Nat)","119*(N-a) ≤ 120*(N-y) := by omega","result","Lean statement: integer form of the cut bound; Hilbert-space arguments are outside Lean.",L),
]
recs+=[
("CONTINUITY.md","Keep the fixed n-slot device, memory initialization","private memory.","status-or-limit","The reuse bound holds for the same fixed device, memory start and target schedule, with no access by the user to the apparatus's private memory.",R),
("ENACT.md","**Sharp leakage law.**","on the uniform input cube.","forced","In this common code every fixed-address implementation of a nonlinear Boolean output leaks at least one bit in the full hit log; the 13-turn program attains this.",R),
("ERASURE.md","The setting is perfect play on surviving incidences.","covered by the thresholds.","status-or-limit","The erasure thresholds assume perfect play on surviving incidences; noise or changed occurrence labels are not covered.",R),
]
recs=[r for r in recs if r[2]!="x"]
out=[];n=0
for f,s,e,k,c,sp in recs:
    t=open(B+f,encoding='utf-8').read()
    i=t.find(s)
    if i<0: print('NOSTART',f,s);continue
    j=t.find(e,i)
    if j<0: print('NOEND',f,e);continue
    q=t[i:j+len(e)]
    n+=1
    out.append(dict(id=f"LN-27-{n:03d}",quote=q,file=f"later/bca8a4fbb2/{S}/{f}",line=t[:i].count('\n')+1,date="not stated in the file",speaker=sp,claim=c,study=S,kind=k))
    print(n,f,k,len(q),c[:50])
open('scratch/lw/cards/LN-27.evidence.jsonl','w').write(''.join(json.dumps(r,ensure_ascii=False)+'\n' for r in out))
