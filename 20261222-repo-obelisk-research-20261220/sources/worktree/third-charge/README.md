# What two charges cannot undo

The [encounter model](../compulsory-memory/README.md) admits a perfect echo. Here we ask whether the echo survives a third participant. The conclusion is an arrow relative to the available operations. Reversible comparisons by themselves do not orient time.

## The Third Charge Theorem

Let X denote the state of the whole experiment. Compare an idle history with final state s and an encounter history with final state t, at the same stage. Let R be any reading of the third participant. Suppose
\[
 R(t)\ne R(s),\qquad R(Fv)=R(v)
\]
for every state v and every operation F now possible for the original pair. Then no sequence of those operations sends t to s. The reading is constant at each step. Even different allowed sequences on the two branches cannot make them meet. Adaptive choices do not change this argument.

For an ordinary product state (pair, witness), any operation on the first coordinate alone has the required property. In a changing environment compare the same external evolution in both branches. A known injective evolution preserves the difference. A later erasure by the third participant can remove it.

The distinction has to reside outside the pair's control. A change of a correlation alone need not suffice. For instance let Z be a fair bit and X equal Z. Flip X. The relation changes from equality to inequality, and the pair can undo that flip without touching Z. If a protected binary reading has probabilities differing by δ across the branches, every corrected distribution remains at total variation distance at least δ from the idle distribution by testing that one event.

## The Witness Count Theorem

We can derive when a third charge actually obtains a different record. Use the binary comparison model on a finite space V of even dimension d with nondegenerate alternating pairing B. Assume that the encounter changes a signal x into \(x+y\), where \(B(x,y)=1\). This is the action of the turn about y on x. The third charge z must be eligible in both histories, so
\[
 B(z,x)=B(z,x+y)=1.
\]
These are independent equations. There are \(2^{d-2}\) eligible z, including the label y. Distinct participants may carry equal labels.

Write \(L(z,u)\) for the third participant's local answer profile when it meets u. Assume partner sensitivity somewhere on legal inputs, and that simultaneous comparison-preserving relabelings preserve equality of profiles. This is the local sensitivity condition from [interaction without agreement](../interaction-without-agreement/README.md). We do not assume that the profile names the partner. Distinct profiles mean a separating internal test exists for the alternatives. Hidden state inequality alone would not certify that.

**For d at least six, at least \(2^{d-2}-1\) eligible witnesses must distinguish the histories.** Only z equal to y can fail. This is a count of alternative preparations, not an assertion that all witnesses are present or sampled uniformly.

**Proof.** Fix z. Its possible partners are \(P_z=\{u:B(z,u)=1\}\). The stabilizer of z acts transitively on them by ordered-pair transitivity, checked in [Encounter.lean](Encounter.lean). Hence the answer is nonconstant on each such set. Fix \(u\in P_z\). Decompose \(V=\langle z,u\rangle\oplus U\) using the orthogonal complement. Every partner has unique form
\[
 v=u+\alpha z+w,\quad w\in U,\quad \alpha=B(u,v).
\]
When \(w=0\), the possibilities are u and its mate \(u+z\). For each fixed α, all nonzero w form a single orbit under turns within U. Indeed the form on U is nondegenerate and any two nonzero vectors connect in at most two turns. Those turns fix z and u.

Suppose there is a profile collision between u and a nonmate v distinct from u. Then every nonmate at the same α collides with u. By transitivity this holds with any partner as base. Within that one family choose distinct nonzero \(w_1,w_2\). The two corresponding partners have mutual comparison \(B(w_1,w_2)\). In dimension \(\dim U\ge4\) this can be either zero or one, by choosing two vectors from different binary planes or partners from one plane. They are nonmates. Thus both kinds of nonmate pair collide everywhere. A third nonmate connects u to its mate, making the whole profile constant, a contradiction. Consequently only mates can collide. The signals \(x,x+y\) are mates relative to z exactly when \(y=z\).

**Attainment.** The symmetric rule \(L(z,u)=(z,\{u,u+z\})\) forgets exactly the mate choice. It is partner-sensitive for \(d\ge4\) and attains the bound. A reversible realization can retain u and write the class into an initialized register by an involutive controlled permutation. That extra realization is optional and requires a prepared register.

**The four-dimensional exception.** For d=4 the sharp minimum is one detecting witness out of four. For a fixed z, \(U\) has dimension two. Distinct nonzero w always hit one another. Label partners by \((\alpha,w)\) as above. Set \(k=\alpha+\mathbf1_{w\ne0}\) modulo two. There are two sets of four with fixed k. Direct substitution gives positive comparison between distinct nonmates exactly within one set. If all such pairs collide, each set is constant. If mates also collide the entire profile is constant. Thus either the three nonmate witnesses detect the signal change, or the mate witness does. Transfer between witnesses uses ordered-pair transitivity and the two nonmate orbits above.

For an attaining example take the even subsets of six marks modulo complementation, with mod-two intersection. This space has dimension four and the induced form is nondegenerate since only the empty and full sets pair silently with all even subsets. Nonzero labels have unique two-mark representatives. For fixed edge z report z and the mark shared with the incoming edge. The two sets of four just described are precisely the two possible shared marks, so equality of reports is invariant under all comparison symmetries. For signals 12 and 13, only 23 distinguishes them. The other three eligible witnesses 14, 15, 16 see the same shared mark. In dimension two there is only one eligible witness, and the two legal partners must differ by sensitivity.

[Explore both sharp examples](witness.html). Each column represents a separate experiment. In six dimensions the signals are binary integers 1 and 3 and the eligible witnesses have second bit one and first bit zero, counting from the low bit. The vertical coordinate is the binary fact of distinguishability.

## The Two Turn Reversal Theorem

Model a configuration by a vector in V. Let W be a linear subspace of controls now available. We grant every turn \(T_qv=v+B(v,q)q\) for \(q\in W\). This is an explicit control assumption. A mere generating list need not implement all such turns. Write \(W^\perp\) for all charges silent against W. A state is responsive if some available turn moves it.

In finite dimension,
\[
 s\longrightarrow t
 \iff s=t\quad\text{or}\quad
 \big(s,t\text{ responsive and } B(s,z)=B(t,z)\ \forall z\in W^\perp\big).
\]
Every possible transition uses at most two turns. Thus a protected comparison is a complete obstruction between responsive states. Nonresponsive states are isolated, including when W is degenerate.

**Proof.** Every allowed turn fixes all readings against \(W^\perp\). Involutivity prevents reaching a frozen point from a different state. Conversely agreement gives \(s+t\in(W^\perp)^\perp=W\). If \(B(s,t)=1\), turn about \(s+t\). Otherwise choose \(q\in W\) hitting both s and t. Their restricted functionals are nonzero and either coincide or are independent. Turn about q to reach \(s+q\), then about \(s+q+t\) to reach t. The latter axis is available and \(B(s+q,t)=1\). This is pointwise restoration for known states. It does not assert one universal decoder on unknown inputs. The necessity part needs neither finite dimension nor availability of all sums.

## The Direction of Recovery Theorem

With a fixed set of reversible controls every reachable path can be traversed backwards. Anything protected against those controls was protected before the encounter too. Therefore **a record that changed cannot have been protected against every operation that wrote it**. The write interaction must lie outside the later menu, or the control model must change.

An explicit minimal history illustrates the difference. Start with a pair carrying x,y and an independent third register r initialized at zero. Let \(B(x,y)=1\). The first operation turns x about y. The second adds the current signal to r. The third turns the signal back. Compare with a control experiment that only adds the unchanged x to r. The pair ends at x,y in both experiments, while r ends at \(x+y\) versus x. A fixed internal reference x on the witness side distinguishes these through \(B(r,x)\). Providing this reference is an extra resource. The full three-step word is its own inverse. Allowing the original cross-boundary coupling restores the whole initial state. The witness-count theorem above supplies a different readout model without assuming a copy of x in the reference slot.

For a succession of witnesses, let \(D_n\) be the number whose readings differ across two histories after n departures. If every departed reading remains protected and each new witness contributes \(d_i\in\{0,1\}\), then \(D_{n+1}=D_n+d_{n+1}\). This gives a monotone record count conditional on continued isolation. Multiple copies of the same bit do not create multiple independent bits of information. No entropy law follows from this counting identity.

If the initial witness states are uncorrelated with which history will occur, the forward experiment can create correlations. Its exact reverse begins with those coordinated records. The algebra permits that preparation as well. No preference for one boundary condition or ongoing separation is derived here. This resolves local irreversibility after propagation and refutes a compulsory universal arrow from charge and otherness alone.

## Verification

[Reversal.lean](Reversal.lean) proves the protected reading, frozen-state exclusion, two-turn construction and full criterion. The five earlier modules come from the encounter study. [Lean log](check.log). The witness-count theorem, examples and physical interpretation are written arguments. [Exact checks](verify.log) cover component sizes in dimensions four, six and eight, the exceptional reader on all 120 ordered encounters, and all 17,152 ordered state transitions over the 67 control subspaces in dimension four. Run `python3 verify.py` and `./check.sh /path/to/obelisk-v6` with the built checkout specified by the log. [Display tests](display.log) cover both examples and all stages.
