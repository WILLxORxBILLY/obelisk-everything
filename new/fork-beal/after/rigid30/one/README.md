# The rank-eleven hyperplane exception is impossible

[Report 29 projection](../../force29/Eleven.md) · [Reverse paths](../../force29/Spectral.md) · [Exact finite identities](phase.py)

## 1. Statement and input

On the six-label restriction, a rank 2k+1 prefix of k+1 products giving one sign, with **one coupled pair** in the rank-2k coarsening, cannot have **any active singleton**. This is an isolated-axis obstruction. It works with arbitrary masks, arbitrary affine corrections, and k=p+2 with p≥1. Report 29 handles two active singles, the inactive pair, and the case without a hyperplane error. Here is the missing exclusion. The proof uses both h values. The single h=0 section actually has a tight implementation.

Use the full corrected h=0 circuit from [Eleven §§1–2](../../force29/Eleven.md). In the remaining case its Boolean exponent on the full base must be

    β(S,Z) = Q(S) + F(Z) + u(S) [Z=d],

where S has 2p bits, Q is a nonsingular quadratic, u is nonconstant affine, Z has four bits, F is the indicator of Γ without zero, Γ={0,1,2,4,8,15}, and d≠0. The site at the triple supplies a point outside the exceptional hyperplane. Write ℓ for the binary colour from the coupled pair. At h=1 the required answer is Q+F for all S whenever ℓ(Z)=1, Z=0 or Z=d, and ℓ(d)=0. These are the only h=1 conditions needed. The six-gate conclusion takes p=3.

Use the normalized signed Walsh coefficients scaled by 2^(p+3). By a symplectic basis change, translation and affine output correction take Q=uv+Q₀, where Q₀ is the sum of the other p−1 products. Summing over v fixes u to the v frequency. An additive affine change of the answer shifts frequencies and overall sign and is included in the free correction. Thus the coefficient is the product of a quadratic sign from S and the following four-bit coefficients scaled by eight.

* On the odd half (v frequency zero) they come from F. They are all −1 modulo four. The magnitude-three indicator is quadratic. Indeed it is a nonsingular four-bit quadratic since it is the indicator of zero together with the five frequencies where the character sum on Γ is negative. Direct verification for these 16 inputs is included.
* On the even half they come from F+[Z=d]. After division by two their parity is affine nonconstant. Exactly two Z frequencies give magnitude four. The other magnitudes are zero or two. See the exhaustive table in [phase.log](phase.log).

In particular, on the odd half the sign residue modulo four (encode ±1 by one bit) has polar rank 2p−2. The radical has dimension five and projects onto the entire four-dimensional Z frequency space. On **any translate of this radical into the even half**, the number of coefficients of magnitude four must therefore equal **four out of 32**. We will only need that some even coefficient is two modulo four.

## 2. The two cosets of paths

Write m=p+3. Use the matrices R,M and output mask λ of [Spectral §1](../../force29/Spectral.md). A path uses x in the 2m-dimensional space of pair slots, with

    Rᵀx=f,   Mᵀx=λ+1+s,   x_a=00 for every skipped pair a in s.

Its contribution is 2^|s| times the sign of g(x)+c·x, g the sum of all pair products. Frequency and overall sign shifts are immaterial. Full paths s=0 alone determine parity. Since the odd spectrum is nonempty, Rᵀ on K=ker Mᵀ is injective (otherwise every nonempty fibre is even). Its image is the direction of the odd half, of dimension 2p+3. Hence M has rank three. Write L=im Mᵀ. All skipped masks lie in L, since λ+1 does.

A skipped mask s∈L shifts the affine full path space by a vector mapped to s by Mᵀ. Its frequency coset relative to the full paths defines a linear functional ψ on L. It is nonzero since some even-side coefficients are nonzero. For s in its kernel we can choose a unique translation t_s in ker Rᵀ, satisfying Mᵀt_s=s, by the bijection between K and the odd-half directions. These translations add. The permitted indicator I_s on the odd half tests whether the slots of x+t_s in s are zero. On the even half choose any fixed lift of a reference mask with ψ=1 and translate by the kernel masks. All path indicators refer to actual equations of the full h=0 polynomial. They never assume that missing input words were occupied.

Call a gate i an odd-side unit when its unit mask is in L and ψ vanishes there, and an even-side unit when its unit is in L and ψ is one. On the odd half the modulo-four polar is obtained from g on K by removing just the pairs of odd-side units, as in Spectral §2. Each permitted unit contributes 2 modulo four, toggling the sign residue. The quadratic part of its permission indicator is its pair product.

There must be an even-side unit because without one all even coefficients would be divisible by four. There must also be an odd-side unit because the polar of g on a codimension-three space has rank at least 2m−6=2p. There are at most two odd-side units.

## 3. The modulo-eight obstruction

For an odd coefficient C the indicator of magnitude three is (C²−1)/8 modulo two. Factor out the sign of the full path, and let δ_i be the Boolean relative sign exponent of a unit skip, an affine function of x with linear part given by pairing t_i with x under the polar of g. Squaring the signed path sum gives this indicator as

    Σ_i I_i (1+δ_i) + Σ_{i<j} I_i I_j + Σ_{|s|=2} I_s.

The first two sums range over odd-side units. The last sum ranges over all allowed odd-side double skips. In fact writing the unsigned-relative sum as 1+2T+4U modulo eight gives T(T+1)/2+U modulo two. This identity removes the unknown signs of the double skips. The entire displayed expression has degree at most two on the full path space by §1, so every cubic term must cancel.

Suppose there is just one odd-side unit i. Project K off the i pair into the remaining symplectic space W of dimension 2p+4. Its image P has dimension at least 2p+1. Its polar rank is 2p−2 by §2. Thus equality holds in the rank lower bound 2 dim P−dim W, forcing dim P=2p+1 and P⊥ contained in P. In particular K contains the whole i pair independently. No allowed odd-side double skip involves i, since the other unit would then itself be an odd-side unit. Comparing the two i bits times any P coordinate in the displayed identity forces the W component of t_i into P⊥. This would put t_i in K, contradicting Mᵀt_i=e_i.

## 4. An actual input bit coincides with the use of a product

There are therefore two odd-side units i,j, say i earlier than j, and an even-side unit e. They form a basis of L. Only the corresponding three gates A,B,C ever feed later products. The other p gates are terminal with output coefficients one, since λ+1 is in L.

Let a_v be the coefficient of v in the free output correction. The column of R for v equals **the e column of M**. Indeed the v frequency is constant on the full paths, so that column is in the span of the three columns. Its pairing with any translation for skip s is ψ(s), exactly the e bit. Also a_v=1+λ_e since the v frequency at a full path is zero. These are identities of fixed circuit coefficients, so they persist on h=1.

Consequently C is independent of v. Everywhere else substitute v′=v+C, retaining the single output summand C from λ_e+a_v. The resulting circuit with C removed uses v′ in place of v. This change is an exact triangular identity on formal bits. Denote its output by D(v′). At h=0 its derivative in v′ is u, by the required β. Thus

    β = uv + (1+u) C + D(0)      at h=0.

The remaining circuit has just two products A,B feeding later gates, with all others terminal. Its degree is at most four. Indeed each terminal is a polynomial of degree two in raw variables and the two formal symbols A,B. Eliminate B and then A by substitution, reducing squares each time, raising degree by at most one per substitution. Since β has degree five, C must have degree four and hence be later than both A and B.

The p terminal products now have formal inputs consisting of raw variables, A,B and v′. Let H denote the formal terminal sum together with all remaining affine terms in those variables. In particular D(0) is H at v′=0 after substituting A,B. The derivative of H in v′ is affine in raw variables and A,B. At h=0 the gates A,B are independent modulo affine since otherwise C would have degree at most three. Thus this formal derivative is u plus at most a multiple of h, and has no A,B terms. On h=1 agreement for all v at Z=0 forces that multiple to vanish. So the full exponent is

    uv + (1+u) C + H|_{v′=0}

on both h slices. The nonsingular pair v′,u consumes two polar dimensions of H. In particular the formal polar of H restricted to fixed u and v′=0 has rank at most 2p−2, since the sum of p products has rank at most 2p. This rank accounting treats A,B as separate indeterminates until substitution.

## 5. Using the terminal rank at equality

Write X for the 2p−2 coordinates of Q₀. Let H₁ denote H at u=1,v′=0. At h=0 after substitution we require

    H₁ = Q₀(X) + F(Z) + [Z=d].

The last two terms have degree three. In fact F=1+Σ_{a<b} Z_a Z_b+[Z=0], and the pair of indicators at zero and d is the indicator of a line. Its cubic volume spans the three-space of linear forms annihilating d. As a result the degree-four term of H at u=1,v′=0,h=0 vanishes after substitution. It vanishes at u=0 as well since the combined degree is at most four. Hence at u=0 the quartic of C is the volume of the Z variables.

If B does not use A, the leading forms of the four factors of A,B on u=h=0 must be a basis of the Z forms, by the quartic of C. Here and below equality of nonzero exterior volumes implies equality of the spans of their factors, by wedging with a further one-form. These factors have no X components, including at u=1. The X polar of H₁ is consequently nonsingular of rank 2p−2. Its mixed X terms with Z,A,B vanish by comparing the required coefficients after substitution, since 1,Z,A,B are independent. At fixed h the formal polar therefore has no remaining rank on Z,A,B. The substituted answer then has degree at most two in Z, impossible.

Otherwise arrange

    A=ab,     B=c(A+t)

with a,b,c,t affine in X,Z,u,h, independent of v. This is accomplished by swapping or XORing factors, carrying any linear correction forward. These operations preserve the counts and formal affine structure. The already proved identity of the v column is preserved since no affected factor uses v or C. The quartic in C must be the volume of a,b,c and a fourth affine form after removing u,h. Indeed C is quadratic in raw variables and A,B, with the only possible degree-four contributions B times a raw form and BA, the latter contributing abct. Thus a,b,c have independent linear parts in Z alone at fixed u,h.

Now restrict H₁ at h=0 to c=0. There B=0 and A still uses two independent Z directions. The X polar is again nonsingular. The only possible mixed terms of H₁ involving X, at fixed h, are linear forms in X times c and B. This follows by comparing coefficients linear in X on c=0, where 1,A and the remaining three affine coordinates of Z are independent. Changing h only changes the linear terms of a formal quadratic. Since X exhausts the available polar rank, the only quadratic term on the remaining formal variables Z,A,B can be a multiple of cB. For example, any direction with c and B coordinates both zero pairs to zero with X, and thus with everything by the rank equality. In particular no extra quadratic term involving A is possible.

After substitution cB=B. A mixed term L(X)B with nonzero linear L would give an uncancelled term L(X)ab on c=1 at h=0. Indeed on that slice B=ab+t, and t is affine. So there is no such term. To supply the required cubic at h=0 the remaining coefficient of B must be one. Its cubic volume abc therefore spans exactly the forms annihilating d. This holds for the linear parts of a,b,c at either value of h.

Finally take the difference of H₁ after substitution between h=0 and h=1. Raw affine terms, terms involving A and terms in c times a linear X form contribute expressions whose difference along d is constant. The same holds for B=c(ab+t), since the d-difference of B is c times the fixed d-coefficient of t. If its coefficient in H₁ changes with h, one must also account for a possible term hB. This term is ruled out by applying the formal polar rank to **all** variables including h. The mixed term between X and B has already vanished, so the formal B direction pairs to zero with X, hence with all variables. This also removes cB before substitution. Thus the double difference along h and d is constant.

That constant is zero on ℓ(Z)=1 because β and the h=1 answer must agree there, and ℓ(d)=0. Yet at Z=0 and Z=d the h-differences are respectively zero and one for u=1. This is the contradiction. No assignment was demanded on missing words.

## 6. Why the h=0 section alone cannot be rejected

For d=8 and ℓ(Z)=Z₁+Z₂+Z₃ take a=Z₁+Z₃, b=Z₂+Z₃, c=ℓ(Z), y=Z₄ and form

    A=(1+a)(1+b)
    B=c(A+y)
    C=y(A+B+c)
    β=Q₀+c+B+C+u(v+C).

Here C is the point indicator at d and c+B=F+[Z=d]. This is exactly p+3 products. [Hyper.obl](Hyper.obl) implements the four-product core on all 64 assignments and tests why leaving the same answer at h=1 fails. The control intentionally does not claim a successful prefix on the actual promise. [Direct checks](phase.py) also test all four-bit spectra and the modulo-eight identity. [Lean](Hyper.lean) verifies supporting Boolean identities and the final constant-difference obstruction. The general mask, rank and spectral proof is written mathematics.

## 7. With no active singleton the error is constant in S

The same calculation eliminates **all nonconstant errors**, even without a singleton exclusion. Use [Eleven §2](../../force29/Eleven.md) with arbitrary J. If its affine complementary frequency support is nonempty of codimension j, the displayed inverse average there forces the j-dimensional perpendicular R to be isotropic. Indeed compare the ratios for r, r′ and r+r′ at one point outside J. The complement of J is precisely the set where every ratio agrees, since there and only there the average equals the required sign. Nonsingularity makes these j independent affine constraints. By extending an isotropic basis to a symplectic one and translating, write

    Q = u·v + Q₀,     J = {u ≠ 0},

with u and v each of length j. A vanished complementary spectrum means J is everything. Codimension zero means J is empty.

For j≥1 the proof of §§1–3 generalizes directly. The odd frequencies have zero v-frequency, hence codimension j. Their phase rank is 2p−2j and the magnitude-three indicator is quadratic. Every nonzero v-frequency coset has some coefficient of magnitude two. Full paths give dim K=2p+4−j, rank M=2+j. The shift map ψ now takes values in the j-dimensional frequency quotient. Each of its 2^j−1 nonzero values needs a different unit skip to supply a coefficient equal to two modulo four. At least two unit masks lie in its kernel. With none, the phase rank is at least 2p+2−2j. With just one, projecting off it into dimension 2p+4 gives dimension at least 2p+2−j and polar rank 2p−2j, so again equality and exactly the impossible cubic of §3. Hence

    2 + j ≥ 2 + (2^j − 1).

This forces j=1, already excluded by §§4–5. Consequently the error on the missing d slice is either absent or present for **every** S. Both alternatives occur on an isolated line.

## 8. Exact positive controls and the next obstruction

In the same coordinates as §6 put h=1+ℓ(x), where x and the second label range independently over Γ, Z is their XOR, ℓ has mask seven, and d=8. For a three-product decoder with an error on every S at h=0,Z=d, take

    I=(1+a)(1+b),   J=hy,   K=c(I+y+J),   answer=c+K+J.

At c=1 this gives c+c(I+y). At c=0 the promised h=1 is possible only at 0,d where the answer should be y. On the other c=0 inputs with h=0 the answer is zero. For a decoder with no such error use Lᵢ for parity against the integer mask i on the five bits Z,h and take

    I=L₁ L₈,   J=L₇ L₂₆,   K=(I+L₄)(J+L₂₈),   answer=K+L₁₁.

Each has raw rank five. Appending p singleton products gives rank 2p+5 and p+3 products, including rank eleven and six products at p=3. [Pair.obl](Pair.obl) and [phase.py](phase.py) test the two decoders on all 36 actual pairs and compare both completions on all 32 binary words. Their off-promise disagreement has no force on the actual labels.

The isolated sign is necessary and insufficient for the bank. [The terminal obstruction](Terminal.md) eliminates the entire no-error alternative at p=3 with **arbitrary** seventh-product masks, including the case where the seventh product uses only free operands.

## 9. Replay and scope

From this directory use Lean 4.36 and the same Rust executable as Report 29.

    lean -DwarningAsError=true Hyper.lean | diff -u lean.log -
    python3 -IB phase.py "$BIN" | diff -u phase.log -

The native replay checks twelve judgments and their twelve reversed polarities across the two files. Each file uses explicit readings of a finite instance. Pair uses only parities of the raw labels and constants as decoder inputs. A separately supplied target column is used in the judgments. Hyper is a section example only. The Lean file also verifies the actual-support decoder formulas relative to the point correction and the exceptional triple calculation. These are supporting verifications. The general proofs are written. The [main rank-eleven proof](../Eleven.md) uses the hyperplane exclusion and a choice of anchor to handle both constant-error alternatives. It does not require the additional fixed-crossing theorem.
