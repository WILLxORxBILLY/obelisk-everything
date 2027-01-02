# Whole-turn alternative and exact interface test

The [time-stop route](INTERRUPT.md) uses a pure intermediate state. Here the hardware may expose only **whole** turns. What matters is which label superpositions one can feed to a turn from a clean start.

## Theorem 2. Four legal labels decide the question

Keep the protected service with whole Clifford data turns and affine controller. On the factory side allow fresh basis preparation, the wiring proved in Lemma 1, and a reusable port. Each available port map is a coherent permutation of its legal computational labels, with positive amplitudes, tensor a known input-independent Clifford on any attached data. Require every intermediate query to be supported on legal labels. No continuation outside the promise is assumed. A **square** is four distinct legal bit strings whose XOR is zero.

The following are equivalent under these assumptions.

1. Some available map sends a square to four labels with nonzero XOR.
2. Starting with stabilizer inputs one can prepare CCZ|+++⟩ exactly.
3. One can implement the full K service with stabilizer wiring and repetitions of the available port.
4. One can implement a clean Toffoli on arbitrary inputs.

When possible, a single port call suffices per CCZ, and **exactly one** per K on an already loaded all-affine chart with adaptive Clifford processing. This is a zero-versus-one resource theorem, with a separate initialization bill. On the narrow chart 20 calls suffice per measured-work K. No matching narrow lower bound of 20 is asserted.

**Proof.** Encode two uniform bits onto the square by an affine change of basis and constants. Its ordered outputs are affinely independent. Map them to (u,v,uv) by an affine invertible map extended on the remaining wires. This is possible because the three output differences are independent and the target differences also are. All other wires can be cleared. Apply H to the third wire. This proves 1→2. Clifford injection and the K construction give 2→4→3. Conversely K produces a CCZ state by the two-label witness in Lemma 2.

If every square stays a square, consider any pure stabilizer branch before a call. Its computational support is an affine space. Projection to the queried wires is affine as a set and contained in the promise. On any such flat the map preserves all parallelogram relations, so it is affine there (use the relation with a fixed origin and two displacements). Its injective affine restriction extends to an invertible affine map of the whole register, possibly different on different flats. The operation on this branch is therefore Clifford. Induct, refining discards into measured records. No successful pure branch can be the nonstabilizer CCZ. This also handles adaptive selection, return of scratch and entanglement with earlier work. ∎

This criterion concerns generation **from clean inputs**. A nonstabilizer resource hidden in a supplied arbitrary chart-loaded state cannot be assumed to replenish a factory.

## The original first turn already contains the gate on a compact coherent reference

Use grades y=u·1+v·2 with sign s. All four legal grades are 0,1,2,3. The zero is self-other and 3 is the positive birth of 1 and 2. The first actor has B(1,y)=v and η(1,y)=u. The **ordinary** signed update is

    (u,v,s) ↦ (u+v, v, s+uv).

One CX from v into the first output gives Toffoli, including an arbitrary target s. No controlled turn, hidden time stop or nonlinear decoder is used. For state production only, use plus, plus, zero, then the turn, CX and H on the sign. The reference-only circuit costs one signed call, three H and one CX, or the call plus 151 whole aperture turns. If coupled to the other ports, choose a disposable controller (2,0,0), which ends at (3,0,1), and known dummy data, or apply the inverse data action by seven positive aperture turns. All dummy outputs are independent of the queried label. Account for their preparation and reset. All eight actors admit this extraction on a compact signed port. For a charged a choose any b pairing to one. On y=ua+vb the bit added to s is uv+η(a,b)v.

This mechanism survives **arbitrary section changes** J_y ↦ (−1)^φ(y)J_y. The sign update adds φ(y)+φ(T_a y). On misses this vanishes, on hits it is one constant for the pair, removable by a linear correction after a basis calibration. Equivalently, the square of the signed turn toggles the sign on a hit. Thus no sign convention can erase this product on the compact port. The upper construction assumes that the **signed reference update itself** acts on a coherent register. Merely doing R₁ on data, or computing the label change in software, does not supply that update. A physical device providing this compact interface is already supplying a non-Clifford operation in another form.

### Four calls erase even unknown stable dynamical phases

Suppose each of the four zero-sign inputs additionally picks up any fixed scalar phase, with no other environment record. Use the same physical port each time, swapping its sign output into clean scratch. After each call undo the grade shear by CX. Cycle inputs through shifts 00,10,11,01 in Gray order, returning to 00. Each input sees every phase once, giving a common scalar. The four sign outputs are

    f=uv,  f+v,  f+u+v+1,  f+u.

Clear the last three by linear additions from f,u,v and a constant. Keep f. On the compact first-turn port this costs four calls plus eleven CX and five X including the grade corrections and shifts, excluding sign-register placement and any fixed section calibration. With a fixed physical sign wire, swapping out the first three outputs costs up to nine more CX. Use two H for the inputs and one H on f for a CCZ state. No measurement is needed for this echo. It works for an arbitrary violating square after affine normalization on the input and output, since the four images are independent. The no-square obstruction remains necessary for a guarantee over unknown phases, as the allowed zero-phase instance already fails. An escaping which-input record or time-varying phases defeat this argument.

## Theorem 3. Which reference encodings expose a square?

Use (y,s,r(y)) for any static redundancy r, with the original sign section, all 256 grades and both signs. Act by the eight physical updates, preserving the encoding on each output. Under Theorem 2 the port is sufficient **if and only if** some four distinct grade graph points (y,r(y)) have XOR zero. There need be no efficiently computable formula for r.

For necessity, on a square whose grade list repeats, the grades occur in equal pairs, so all grade and redundancy images cancel. The two sign increments for each pair cancel too. For sufficiency write the four grades as an affine translate of 0,u,v,u+v. If any earlier map destroys the square we are done. Otherwise test the final sign. For a word with sign increment F(y), its four-corner XOR is the polar form of F evaluated on u,v, independent of the translate. [faces.py](faces.py) obtains 28 independent polar forms from original-alphabet words of lengths one through three (7,12,9 new dimensions respectively). It checks the words directly and verifies separation on all 10,795 two-dimensional directions. Since a nonzero u∧v pairs with some form, a violation must occur by step three. The input to that one step is itself a preparable square. No query is required to *find* it given a known encoding table.

### Sharp redundancy threshold

To prevent activation, the auxiliary differences r(y)+r(y+h) for nonzero h must distinguish the 128 unordered pairs. Six extra bits fail by counting. With seven bits every difference row must be bijective on pairs. For any nonzero mask b on these seven bits, S_b=∑_y(−1)^(b·r(y)) satisfies S_b²=256, since all nonzero difference sums vanish. Fourier inversion at any output would give its multiplicity as

    (256 + 16 times a sum of 127 signs) / 128,

which is never integral. Eight bits suffice. In the field of 256 elements take r(y)=y³. Equality of differences at y,z implies h(y+z)(y+z+h)=0, identifying the same unordered pair. The executable test checks all rows in a polynomial basis. Thus **eight redundant bits are necessary and sufficient to prevent this cold-start extraction**. This is weaker than demanding globally affine updates, which needed 28 redundant reference bits.

### A single missing product in the published chart

The 37-bit reference stores y,s and all 28 pair products. Quotient its product register by a one-dimensional kernel spanned by a nonzero 28-bit mask k, retaining the other 27 independent coordinates. A grade square survives precisely when

    k_ij = u_i v_j + u_j v_i   for all i<j.

That is the four-corner difference of the product register. Each two-space determines exactly one nonzero alternating rank-two matrix with that image (factor through a basis of the two-space, whose determinant over F₂ is one). Hence **10,795 of 268,435,455** one-dimensional omissions permit activation. Every individual pair-bit deletion works. Dropping the direction e₀∧e₁ + e₂∧e₃ fails. In particular omit the y₀y₁ wire. All other pair bits vanish on the compact example and its outputs. A 36-wire signed device implementing that turn therefore gives the same one-call extraction. The fully loaded 37-wire device cannot do this on clean inputs.

**Physical warning.** Disconnecting a wire of the original implementation does not implement the smaller interface. X measurement and a corrective CZ can erase the product, but restoring it coherently on arbitrary raw inputs is itself the AND resource. The results specify the exact access boundary. They do not obtain magic by relabeling a Clifford circuit.
