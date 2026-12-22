# Compulsory memory at the end of an encounter

An encounter can leave a detectable distinction with no separately specified history bit. It can also be undone completely. We distinguish a record at the output, preservation across separated evolution and a permanent record of an entire closed history.

## The Compulsory Memory Theorem

Use the [two-input interaction criterion](../interaction-without-agreement/README.md) in the binary model. Let V be a binary vector space with a nondegenerate alternating comparison B, and consider all ordered pairs with \(B(x,y)=1\). The proof needs no dimension cutoff. The clean state of a participant carrying x is \(u(x)\), with u injective. Include a distinct neutral state \(u(0)\). The clean states and the encounter outputs are in the same state space D. On a legal pair the two participants finish in
\[
 (L(x,y),L(y,x)).
\]
Use the same deterministic rule with the participant itself first. Both arguments are essential on legal inputs. Holding either one fixed, varying the other changes the local result somewhere. This rules out a swap and a pair of independent updates. This condition refers to the output at the chosen cut. It says nothing about later persistence.

We require comparison symmetry **across the clean and encountered preparations**. For \(T_qx=x+B(x,q)q\) assume
\[
 L(x,y)=u(z)\quad\Longrightarrow\quad
 L(T_qx,T_qy)=u(T_qz).
\]
This follows if the common state representation is equivariant. Symmetry of the comparison table or of output-output equalities alone does not assert it. It allows overlap between the preparations, even complete overlap in the fusion case.

Then the set of encountered output pairs and the set of clean legal pairs are disjoint. In particular the encounter cannot restore both original operational states. The stronger classification is

* **Fusion.** For every legal pair, \(L(x,y)=u(x+y)=L(y,x)\). Both participants look individually clean but coincide. A clean legal pair is always distinct.
* **Separate local records.** No individual encountered output equals any clean state. If even one input pair gives different states to the two participants, this case is forced. Injective joint retention guarantees it, since interchanging the inputs would otherwise yield the identical ordered output.

**Proof.** Suppose some \(L(x,y)=u(z)\). A turn fixing both inputs must fix z, by injectivity and symmetry. For arbitrary t set
\[
 q=t+B(x,t)y+B(y,t)x.
\]
This q compares silently with both x and y, so \(B(z,q)=0\). Expanding for all t and using nondegeneracy gives
\[
 z=B(z,y)x+B(z,x)y.
\]
Only \(0,x,y,x+y\) are possible.

The turns act transitively on ordered legal pairs. To see this, move x to a desired a in at most two turns via a common positive neighbor, moving y with it to v. Such a neighbor exists because the two nonzero linear functionals coincide or are independent. A positive pair s,t is interchanged by the turn about \(s+t\). Now \(B(a,v)=B(a,b)=1\). If v hits b, the turn about \(v+b\) fixes a and sends v to b. Otherwise turn about a first, making \(v+a\) hit b, and finish as before.

Consequently the same one of the four formulas holds throughout the legal pairs. Zero, first projection and second projection each lose at least one essential dependency. Only fusion remains. If no clean equality existed in the first place, every local output is outside the clean range. This proves both claims.

## The Internal Readout Theorem

For an operational interpretation, take D to be the vector of answers to available internal tests, with a fixed calibration across both preparations. Then inequality means some allowed experiment can distinguish those two particular possibilities. To use one universal decoder one also needs access to the appropriate joint information.

In a finite model with nondestructive access to those test answers or repeatable preparations, each distinct pair of reachable profiles has a separating test. Collect one for each pair, read that finite list and classify the resulting profile. In the separate case each participant can now answer whether its state is clean. In fusion, joint access suffices by comparing the two resulting labels, since their comparison falls from one to zero. Equivalently for both cases classify whether the joint record lies in the clean legal set. No actual input label need be remembered. The test presupposes the promise that the alternatives were a clean positive pair and one such encounter. Other initial states or unrelated processes could mimic the output.

If D denotes hidden hardware states, the proof only separates hardware states. If the tests disturb each other, or comparisons are unavailable after departure, set disjointness alone supplies no single-shot decoder. The theorem does not grant a free external reference, a physical copy, or quantum state discrimination.

## The Separation Theorem

Apply the same injective local evolutions f and g to each of the alternatives. Distinct joint states stay distinct. Disjoint local ranges also stay disjoint under the respective matched maps. Thus separated reversible processing cannot erase the record relative to the identically processed clean control. Reading it later requires available questions that still separate the evolved states, for example by reversing known local evolutions before reading.

A useful stronger consequence is obtained when each local evolution permutes the clean set onto itself. No such evolution can turn an individually nonclean state into any clean state, even if the two elapsed times are unknown. This follows immediately by applying its inverse to the clean set. For the fusion branch the joint conclusion without matched times requires preservation of the clean legal pair set.

## The Echo Theorem

A symmetric, genuinely two-way reversible encounter can occur and later leave no record at all. Let the participants hold \((x,r)\) and \((y,s)\), initially with \(r=s=0\). Apply
\[
 E((x,r),(y,s))=((x,r+y),(y,s+x)).
\]
Each local output depends on both inputs. Exchanging roles exchanges outputs. All simultaneous linear comparison symmetries commute with E. The original visible charges x and y remain fixed. Immediately after one pulse both participants can answer whether it occurred, using \(B(x,r)\) and \(B(y,s)\). These answers change from zero to one on every legal input.

But \(E^2=I\) on the entire state space. Two applications return all registers, with no need for an erasure operation. Compare two equal-duration branches, idle twice versus coupled twice. With no other record the end states agree. Every subsequent experiment started in that same state has identical answers. An observer who made and retained an intermediate copy is an additional carrier in this accounting. The example can run by repeated application of one fixed map, with no choice of which step to undo.

The [interactive comparison](encounter.html) inserts local updates \(r\gets r+x,\ s\gets s+y\) and then their inverses between pulses. The three coordinates are the two local readings and \(B(r,s)\). The third reading is a joint comparison available on reunion. The first pulse creates a record. Local changes preserve its distinguishability against the matched idle branch. A second meeting removes it. The cube describes answer patterns, not physical space.

## The Direct Route Corollary

In the [internal history problem](../internal-history/README.md), suppose the two routes produce the same visible C. If the AB route alone places an initially clean legal pair through one qualifying encounter, the direct C route leaves that pair clean and both routes then use matched injective local processing, the pair distinguishes the routes under the readout conditions above. If C also couples the pair, or AB later undoes its encounter, the conclusion does not follow. No claim is made that the visible XOR law alone installs this apparatus.

## Verification

[Encounter.lean](Encounter.lean) checks ordered-pair transitivity, the four possibilities, forced fusion given any clean overlap, joint exclusion, individual exclusion under role sensitivity, preservation of pair inequality and the echo equations. Four supporting modules were copied from the identity study. [Compilation log](check.log). The finite test selection argument, clean-set preservation and route application are written deductions. Run `./check.sh /path/to/obelisk-v6` with a built checkout matching the log. [Display tests](display.log) checked both branches at all five stages at two viewport widths.

These are conditional results in a binary model with a common comparison symmetry. They do not derive the interaction law, the operational cut, or irreversible history from bare charge and otherness.
