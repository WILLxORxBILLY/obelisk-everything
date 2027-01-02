# Core XLVII — The same charged word is a complete affine translator and a complete phase character

## Central reduction
Core XLV established every 14-bit returned phase character with at most four actual charged doubled-comparison acts. The **same word family**, on a second native affine charge sector, gives every 14-bit translation, at the same bound. Charge conservation is not an obstacle to translating the whole payload: one fixed complementary reference and one charge-compensating coordinate in the actual 16-dimensional comparison carrier suffice. This is a concrete phase/translation duality from the binary quadratic rule, rather than a proposed analogy with Fourier transforms.

## 1. No extra charge law
In either chart identify dual and primal profiles by the nondegenerate alternating contact pairing. Use z,v,D of XLV with v=B_R^{-1}z, q(v)=0. Choose a neutral w with B_R(v,w)=1. Actual choices: for z=15, w=1; for z=63, w=80. These are labels in the **doubled** comparison carrier (1,0) and (80,0); neutrality here means Q_R(w)=0, not neutrality of the corresponding original eight-bit signed grade. No claim is made that the neutral state is physically available automatically.

The plane span(v,w) is hyperbolic. Let P_R={x∈D:B_R(w,x)=0}, a 14-space canonically isomorphic to D/span(v) after the chosen w. Define

    Enc_R(x)=w+x+Q_R(x)v.

Every code grade satisfies B_R(v,Enc_R(x))=1 and Q_R(Enc_R(x))=0. Conversely every grade with these two conditions has this form uniquely. In particular all 16,384 payloads have **exactly the same global neutral charge**. The fixed w coefficient is the complementary reference, the remaining v coefficient is the forced charge compensation. The payload has no need to preserve its own Q(x) while changing. This is the explicit affine code, not a supplied lookup table.

## 2. Translation is the same quadratic return word
The full primal action of a group element s from XLV, obtained by the pairing identification from its dual formula, is

    P_s^R(y)=y+B_R(v,y)s+[B_R(s,y)+Q_R(s)B_R(v,y)]v.

Replacing s by s+v does not change this action. On Enc_R(x), choose its unique representative s∈P_R. Then B_R(v,y)=1 and B_R(s,y)=B_R(s,x), so

    P_s^R Enc_R(x) = w+(x+s)+[Q_R(x)+B_R(s,x)+Q_R(s)]v
                  = Enc_R(x+s).

Thus the phase-control group D/span(v) is a regular deterministic translation group of the entire affine neutral sector. There is no auxiliary tape or learned translation table. The previous exact two-pair compiler applies unchanged, so every translation needs at most four admitted paired comparison acts. The same issued native word translates the same quotient label in each chart, with chart-specific charge compensation derived by its own Q. This is a single algebraic action with two distinct representations.

On the returned dual sector u·v=0 it remains u→u+(u·s)z. Under the explicit coherent label lift and X-odd reference it supplies the phase character (-1)^(u·s). On the affine sector it supplies a literal translation x→x+s. Both logical sectors have 2^14 labels. Returning expression vs affine translation is the geometric switch, not a free choice of a different algebra.

## 3. Exact shared calibration obstruction
A common neutral partner w whose pairing functional agrees on D in E and U must satisfy z·w=1, Q_E(w)=Q_U(w)=0, and ℓ_E(w)+ℓ_U(w)∈span(z). Exact census:
- z=15: **zero** partners even before imposing neutrality. The natural w=1 yields ℓ_E(w)=5632, ℓ_U(w)=58880. Thus a chart-independent linear complementary section cannot be obtained that way.
- z=63: 2,048 candidates satisfy the pairing agreement, 1,024 are neutral in both charts. The actual w=80 has ℓ_E(w)=ℓ_U(w)=62720. This reuses the historical quaternionic label 80 in the doubled reference geometry and gives a common payload section. Charge compensation Q_E(x) vs Q_U(x) may still differ, so one must not falsely infer a common raw encoding for all labels.

This reverses a simplistic preference for the bigger metric-preserving program: the 63 repair gives fewer isometric phase controls but permits a genuinely common complementary coordinate, while the 15 repair does not. The choice matters for physical chart concordance, not just query count.

## 4. Exact Fourier interface consequence and remaining physical bridge
With the explicitly supplied coherent label spaces, the affine translation representation and the returned X-odd character representation are the regular group and its character form. A unitary intertwiner satisfying U X_s U†=Z_s for every labeled s is, up to diagonal phases in the character basis and the specified identification of labels, the normalized binary Walsh transform. Indeed each row must be a simultaneous eigenvector of all translations with its prescribed character; each such eigenspace is one-dimensional and has constant magnitude 1/√(2^14). Conversely Walsh does intertwine. This uniqueness is a consequence of the actual derived action, not an assumption of Euclidean or Hilbert space as a primitive. The Hilbert representation is explicitly supplied in this consequence.

It follows in that coherent label model that no monomial converter (permutation plus per-label phases) can interchange these representations. Any exact intertwiner has every matrix entry of equal nonzero magnitude; if realized by layers with each basis label splitting to at most two per layer, at least 14 such layers are necessary by support growth. An independently supplied addressable single-bit Hadamard on each of the 14 coordinates attains that depth/size bound in the corresponding serial one-coordinate model, but this is not a claim of native midpoint realization. A product of translations and phase labels alone cannot supply the coherent mixing. This identifies the remaining physical converter target precisely, rather than invoking generic quantum universality.

The affine translation construction also gives an orthogonal known-ray preparation menu for the conditional storage witness XLVI, provided those charge-compensated states are actually installed and addressable. The physical entropy source, stationary detector and independent memory assumptions remain explicit.

## Exact replay
`node core47-affine-duality.js`: counts the shared partner conditions; enumerates all 16,384 code states per chart per repair; verifies exact charge, complement parity and translations for every payload and each D generator (983,040 exact generator/profile checks). All assertions pass. No new Rust/Lean, experimentally enacted source, derived physical Hilbert law or general novelty claim.

Sources: XLVI `a1bfbcbbf2cdbf12c4d88bdfd6e37f47d085b76e`; XLV `1ef5128c87b49d44492f471f860f378e31902cfe`; XLIV `ea28d53b1f6708408ad719690013f7bf5ff2cdbe`; Core XVI native quaternionic reference as pinned in XLIII; independent anchor b84c4eef7eb3814eacf2364d138c9019d543bf6c.
