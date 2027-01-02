# Which material factor did the pulse reach?

Suppose an implementation can silently route an operation to a spare. The ordinary input, command record, receiver output and every later endpoint test can all agree. Here we add a physical control **on the candidate objects themselves**, between the hidden routing and its undoing. We do not assume that a sensor already knows which one changed.

**Result.** One invocation of a traceless operation, between two coherent arrays of original grade words, identifies the affected object or no action with zero error. It needs no known state of the objects. It tolerates an unknown continuous change of frame in the appropriate group. For 17 candidate objects the exact workspace price is **8, 10 or 16 qubits**, according as the unknown operation ranges over the real, quaternionic or unrestricted complex menu below. The lower bounds allow arbitrary joint isometric encoding of the full unknown input and arbitrary decoding, without a linearity or stabilizer restriction on the apparatus.

| Candidates | Real | Quaternionic | Complex |
|---:|---:|---:|---:|
| 1 versus idle | 4 | 5 | 8 |
| 17 versus idle | 8 | 10 | 16 |
| 63 versus idle | 10 | 11 | 16 |

These are workspace qubits, not the size of the reported site index. Seventeen candidates require only five classical output bits. [Actual interpreter replay](locator.obl) · [cost certificate](locator.py) · [the operator content](#4-a-lower-bound-for-all-reversible-encoders).

[Exact exchanged-body controls and OpenQASM fixtures](LOCATOR-CIRCUIT.md) · [Offline visualization](boundary.html)

## 1. Obelisk formulation

Use [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md), [the original dictionary and engine](NATIVE.md) and [the reconstructed cancellation cases](CONCORDANCE.md). The layer is acquisition with enactment. For the finite part take X to be idle followed by site/grade pairs. S initially contains the unchanged endpoint. T is idle or the site, with all directions at a site sharing the same answer. Equality is required for arbitrary incoming data, including an external reference. The added constructions are coherent controls on the physical tensor factors. Cost is the maximum dimension K of the extra quantum workspace through the invocation. All discarded registers of a reversible preprocessing count in K. The output meter after the invocation is free. We price each of the two control arrays separately as well.

Let H be N objects of dimension d=16 each, so L=dim H=d^N. Identify each candidate algebra by a **lab handle tied to that object**, independent of the routing being tested. A supplier can apply a unitary at one of them or nothing. The same one-shot encoder V from H into H ⊗ ℂ^K is used in every case, then the action occurs, then a decoder announces the site or idle. The supplier acts on its selected object alone, without seeing the workspace. There is no identifying command wire to the decoder. This formulation retains the whole unknown input during preparation. Erasing the data and preparing known local states changes the problem. A classical mixture of such actions is allowed. Coherent routing with a retained control is discussed below.

**Collision and repair.** For two objects let P exchange them. Acting on object 1 or applying P, acting on object 2 and undoing P yields exactly the same composite. Thus all tests outside these three events fail. A lab control attached to each physical object around the middle event does not move with P. The construction below separates them perfectly. If the controls are also rerouted by P the collision returns. This is the precise added physical distinction. An uninterrupted numerical trace cannot supply it.

The [linear positive-site receipt](https://github.com/WILLxORxBILLY/obelisk-everything/blob/76dbd9d73b7e1512726ed192987ba284b0ac640c/new/joint-acquisition-frontier/Positive-site-receipt.md) already gives four linear bits for a single positive difference and ten for 63 sites with a trusted tap. Here the input is an unknown quantum state, no grade difference is read directly, and the lower bound is against any reversible encoder. This also differs from the [one-sided handle test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/449a0c23de37cbd5979e0c835a08f78bddb29956/new/blueprint-contact35/BLIND.md) on equal classical grades.

## 2. Three menus from the same native polar table

Use [the calibrated Jₓ](calibration.py) from the original eight, normalized by tr(I)/16=1. A controlled word here means the coherent application of Jₓ, restored in reverse gate order. Every grade is a sum of two charged directions, each available up to scalar as the square of a positive pulse. Exact reversal cancels common section choices. The real and quaternionic menus use **skew-adjoint unitary** operations. Both include continuous orientations, not just the printed grades.

* **Real.** Real orthogonal skew matrices span the entire real skew space. Indeed the 120 Jₓ for q(x)=1 are trace orthogonal and have exactly the right count. Each squares to −I. This menu includes all real orthogonal conjugates of a single original Jₐ.
* **Quaternionic.** On the same complex 16-level carrier fix Θ=J₃₉ followed by complex conjugation, so Θ²=−I. This choice specifies an eight-dimensional quaternionic module. Admit skew-adjoint unitaries commuting with Θ. The grade basis consists of Jₓ when q(x)=1 and iJₓ otherwise, restricted to q(x)+B(39,x)=1. Commuting past J₃₉ accounts for the B term and complex conjugation changes the sign of i. There are 136 such directions. In a symplectic frame the complex span satisfies X^sharp=−X for the linear symplectic transpose X^sharp=Θ X† Θ⁻¹. Its dimension is d(d+1)/2 since multiplying by the symplectic form identifies it with symmetric matrices. Hence the checked directions span it.
* **Complex.** All traceless unitaries. The 255 nonzero Jₓ already span the complex traceless matrices. It suffices even to admit arbitrary complex conjugation by unitaries of a single original charged direction. Multiply each nonzero grade by a phase to make it skew. Its two eigenvalues ±i have equal multiplicity, so it is such a conjugate.

The supplied symmetry of the unknown action determines the menu. Fix the real structure or Θ at the physical handles. Unknown orientation inside its preserving group is harmless. An uncalibrated structure allowed to vary by arbitrary U(16) conjugation already admits all conjugates of J₁ and therefore costs the complex price. The tester itself may use complex controls. A quaternionic internal frame is an additional physical premise, unlike a conclusion from B alone. The relevant groups here act on **16** complex levels. [Bracket](BRACKET.md) compares a different intervention game on 32 levels.

## 3. Exact coherent readout

For a single site take the comparison probes in this order.

| Menu | Grades defining the columns B(a,x) | Nonzero outputs |
|---|---|---:|
| Real | 6, 9, 105, 151 | 15 |
| Quaternionic | 9, 105, 151, 6, 33 | 31 |
| Complex | 1, 2, 4, 8, 16, 32, 64, 128 | 255 |

For the real row the kernel is the totally singular span of the probes. For the quaternionic row the kernel is the span of 9,105,151, totally singular for the shifted q. Both statements follow by the hyperbolic pairs in calibration. Every nonzero code occurs. [The native program](locator.obl) proves the three covers, refutes each single deletion and tests a bare compensated exchange against one hot signed reading. The finite covers do not assume the quantum lower bound.

Write m for the row length. Assign to each site an injective linear image of its m-bit output inside k bits, disjoint from the other images except at zero. For N up to 2^m+1 use k=2m and the graphs (y,αy) and (0,y) over the binary field of size 2^m. To handle 63 sites in the first two rows use (y,αy) with the low m bits embedded in six for the second component. This costs k=m+6. One candidate needs just m. The replay tests every image and every collision, independently of the field argument.

For each of the k resulting bit positions take the product Pᵢ of the corresponding grade probes over all sites. At a site the XOR of probe masks suffices by bilinearity. Prepare k workspace qubits in plus. Apply the Pᵢ controlled on the corresponding bits in a fixed order. Invoke the supplier. Undo those controls exactly and apply k Hadamards. On branch b the action is conjugated by a grade product. A component Jₓ at site j acquires precisely the character

    (−1)^(b · code(j,x)).

Thus the final state for U=Σ cₓJₓ at j is

    Σₓ cₓ Jₓ⁽ʲ⁾ |ψ⟩ ⊗ |code(j,x)⟩ .

The zero code occurs only for idle. All terms at an active site have codes owned by that same site. No measurement of the data, basis alignment of the unknown rotation within its menu, or classical promise about which grade occurred is needed. In the finite grade case the data is exactly U|ψ⟩ and the register factors. For a general orientation the register can be entangled with the data. Reading only the site still gives the exact answer.

For **clean return**, copy the site to a separate register reversibly and run the circuit backwards with an inverse invocation. This restores the entire input state, with no direction record. For either skew menu U†=−U, so repeating the same stable operation suffices with a minus correction on the non-idle report. The procedure works blockwise for coherent site control preserved through both invocations. The report is then a coherent copy of that control in the site basis. Reading it need not leave a coherent superposition undisturbed. There is no claim of a pre-existing classical event in this case. Repeated calls for coherent return need stable lifts with the indicated square. A site-dependent scalar exp(iφ) would leave exp(2iφ) on that branch even after the minus correction. Uncalibrated scalars do not affect the single-call site probabilities.

A target that supplies only Rₐ=(I+Jₐ)/√2 rather than Jₐ needs two consecutive equal positives for this deterministic invocation. One cannot suffice against idle. For any input the real part of the overlap with the once-turned input is 1/√2. The workspace lower bounds here concern the single call to the combined action with no access inside it.

## 4. A lower bound for all reversible encoders

Let C=VH and let Eᵢ be the complex span of operators allowed at site i. Perfect identification for every input forces the subspaces

    C, E₁C, …, E_N C

to be mutually orthogonal. Indeed the POVM effect accepting a particular label is identity on every state with that label and zero on the others. Here EᵢC denotes the linear span, which is important for the dimension argument. In particular V†XV=0 for every X in Eᵢ, acting at that site. We show that each error space has dimension at least **15L, 31L or 255L**, respectively.

**Real.** At a fixed site write T_v=(⟨v|⊗I)V for a real unit vector v. It maps the full L-dimensional input to all remaining wires. Orthogonality gives

    T_v†T_w = T_w†T_v

for every real v,w, by testing the skew difference. Choose v maximizing rank over real directions. For any u in ker T_v and all w, T_w u belongs to im T_v. To see this, the pencil T_v+sT_w cannot have larger rank for any real s. In bases putting T_v in rank-normal form, the (r+1)-minors bordering its invertible r-block have linear coefficient equal to that block determinant times each lower-right entry of T_w. These entries vanish. But the displayed equation puts T_w u perpendicular to im T_v as well. Thus every T_w kills u, impossible for an isometry unless u=0.

Take a real orthonormal basis starting with v. For each other w, the image (|w⟩⟨v|−|v⟩⟨w|)C projects in coordinate w onto T_v H and vanishes in all the other non-v coordinates. These d−1 subspaces are independent, each of dimension L. This proves the first assertion even for complex encoders.

**Quaternionic.** Now v ranges over all complex vectors and

    T_v†T_w = T_{Θw}†T_{Θv}.

Indeed a matrix minus its symplectic transpose lies in the error span. Thus T_v and T_{Θv} have equal Gram operators, and T_v†T_{Θv}=0 because Θ²=−I. For a maximal-rank v, u in ker T_v is killed by T_{Θv} too. The same bordering-minor argument over real s proves that T_w u lies in im T_v, and the displayed relation again puts it in the perpendicular. Therefore T_v and T_{Θv} are injective with mutually orthogonal images.

Split the site as D=span(v,Θv) and D-perpendicular. For every map Y from D to its complement, Y−Y^sharp is allowed in the span. In each of the d−2 complementary coordinates this construction supplies the two independent images of T_v and T_{Θv}. Projection to the complement therefore gives 2(d−2)L dimensions. In the kernel of that projection the three traceless matrices supported on D provide another 3L. Indeed a sum of their actions vanishes only if each of the four row/column combinations of the three input vectors vanishes, by injectivity and orthogonality. The three coefficient matrices are linearly independent. Total dimension is at least (2d−1)L.

**Complex.** The compression of every local matrix equals its normalized trace times I, by removing the traceless part. Thus (Jₓ⁽ⁱ⁾ V)†(J_y⁽ⁱ⁾ V)=δₓᵧ I. This gives (d²−1)L. More strongly, on **any two sites** every nonidentity tensor grade has zero compression, since each product of two nonidentity grades is the inner product of two different site errors, up to sign. Therefore all d⁴ tensor grades give orthogonal copies of C. This costs K≥d⁴ whenever N≥2.

Summing dimensions in KL gives K≥1+N(2^m−1), plus the enhanced complex bound. Rounding log₂ K up proves all nine entries in the table. At N=2^m+1 the constructions even attain the unrounded bound in each menu. For the complex menu the exact price stays 16 qubits for every N from 2 through 257. The proof uses no tensor independence of the encoder, no orientation knowledge and no restriction to the allowed grade circuit in the lower bound. It does assume the post-encoder dimension and the single exposed invocation as specified.

## 5. Why the site index cannot always be read for free

An additional demand would be to keep the actual **post-operation** state U|ψ⟩ exactly while announcing the site. For the printed grade promise this works. It is impossible with one call over even the real continuous menu.

Purify the decoder. Exact delivery of the output channel for all inputs forces a product with an input-independent vector e_U by linearity. Take A=J₁ and B=J₂. The cross inner product before decoding is V†A†BV=0 since A†B is a signed charged direction at that site. Consequently e_A and e_B are orthogonal. But (A+B)/√2 is another real skew unitary because the pair is hot. By linearity it yields the two outputs tagged with orthogonal records. For any real unit input, the data vectors are orthogonal, so the reduced output is mixed with fidelity **1/2** to the prescribed pure state. This proves the conflict using only a single original quaternion plane. Masks 1 and 2 are silent against 39, so this very pair also works in the quaternionic menu. The complex case contains the real example.

This is the cost of distinguishing which action happened without silently declaring a direction record harmless. Nothing in the experiment reveals a substitute that also receives every material probe in place of the original, or a finer rearrangement internal to a fixed candidate algebra. See [the handle test](HANDLES.md) for a way to test the material probes themselves.

Run `python3 -B locator.py "$OBELISK_LANG"` and `lean Locator.lean`. The analytic rank proof above is separate from the checked integer and native verdicts.
