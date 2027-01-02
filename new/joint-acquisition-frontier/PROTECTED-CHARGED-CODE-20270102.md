# Protected-code realization of the charged turn bank, and exact common-sign obstruction

2027-01-02. **New cross-project reduction with exact finite checks; written mathematics, not a new native or physical execution.**

Sources: [B03a protected CSS permutation family](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Report.md), [Master II signed loading](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58d903227bb2f3ca65a8bb55fdc1fba4269ae465/new/master-unification/routed/LIFT.md), [Claude Turok Pauli converse](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ad5dc682a772105d2a1f0ea2e164fb81a417ccd/framework-20261223/checks/turok/joint-pauli/Pauli.lean). B03a's high-exponent formal implication depends on PK and HLL; the original square-root distance family is unconditional in its recorded Lean proof. The proof here uses only the exact phase-free logical GL action of the stated CSS code and a supplied logical Hadamard; does not assume the latter is fault-tolerant.

## 1. Actual original-eight map

The row masks are (22,41,73,134,97,146,148,104), with q(e_i)=1 and q(v+w)=q(v)+q(w)+B(v,w). A hyperbolic basis (e_i,f_i) in original bit masks is
```
(6,33), (9,18), (105,106), (151,255).
```
All eight are singular, B(e_i,f_j)=δ_ij and other pairings zero. Coordinates x_i=B(v,f_i), z_i=B(v,e_i) give q=x·z and B((x,z),(y,w))=x·w+y·z. Original single-bit ports:
```
1:(12,8)   2:(8,12)   3:(9,12)   4:(14,8)
5:(8,14)   6:(12,9)   7:(10,9)   8:(13,6)
```
These are decimal bit masks for four-bit x,z. Exact replay checks all 65,536 pairings and turns, rather than merely matching a cardinality. The 120 charged grades are precisely {(x,z):x·z=1}.

## 2. One additional logical operation generates the whole charged bank from physical permutations

Let a CSS code have k logical qubits and for every A∈GL(k,2) a physical coordinate permutation whose logical action is phase-free |u>↦|Au>. Its Pauli action is X^x↦X^{Ax}, Z^z↦Z^{A^{−T}z}. Given q(x,z)=1, construct A with first column x and remaining columns any basis of ker(zᵀ). Then Ae₁=x and A^{−T}e₁=z. Thus with one supplied encoded Hadamard H₁, every charged turn has an involutory lift using exactly one occurrence of H₁ and two physical permutations:
```
H_{x,z}=U_A H₁ U_A^†=(X^x+Z^z)/sqrt(2).
```
The terms anticommute because x·z=1. H²=I. A Pauli basis operator with grade (y,w) has commutation signs with X^x and Z^z given by x·w and y·z. If these agree, conjugation preserves its grade; otherwise conjugation adds (x,z). This is exactly original F18 transvection at grade level. The signs are actual algebraic Pauli signs under the stated representation, not independently observed physical signs.

There are 2^(k−1)(2^k−1) charged actors, all in this single GL orbit. The group action formula proves the all-size claim. Exact checker constructed transporters for all charged actors k=1–8 and checked all 30,720 charged-actor/grade conjugations at k=4. Without the extra logical gate, the GL permutation subgroup preserves the X and Z subspaces separately; a charged transvection does not (apply it to pure X with nonzero pairing to z). Hence pure GL permutations alone cannot generate the charged bank. "One" is an exact count of extra logical seed *types* under this access contract, not a gate-depth or universal-quantum-computation theorem.

## 3. Stronger: Master II's common sign cannot be obtained for free on this code

On the actual masks 1 and 7 (note grade mask 7 is NOT the seventh single-bit port), coordinates are a=(12,8), c=(13,8). Both use the same z. B(a,c)=0, and their grade turns commute. Write X_a=X^12, X_c=X^13, Z=Z^8, S=X_a X_c=X^1. Both X's anticommute with Z, commute with each other, and S commutes with all three. Thus
```
H_a H_c = (I+S)/2 + [(I−S)/2] X_a Z,
(H_a H_c)^2 = S.
```
The last equality uses (X_a Z)^2=−I. Their commutator as logical unitary is the nontrivial Pauli S, not scalar −I. They neither commute nor anticommute on all logical inputs. This is independently checked on all 16 computational basis states by integer numerator evaluation (four Hadamards contribute denominator 4).

On the S=−1 eigenspace they **do** anticommute exactly. On the S=+1 eigenspace they commute. Both preserve S, so the restricted sign is not an arbitrary convention once the sector is specified. However that sector has half the original Hilbert dimension, and it is not invariant under the whole original bank.

Indeed H_{x,z} preserves the S-eigenspaces iff z·(1,0,0,0)=0. If the dot product is 1 the conjugated grade of S differs from S; an operator not commuting with S cannot preserve both sectors, and specifically the grade image anticommutes or has a distinct Pauli restriction such that the same sector cannot be invariant. Explicitly H=(X+Z)/√2, X preserves S eigenspaces and Z exchanges them, so H sends every nonzero vector in one sector to equal-norm components in both sectors. Exactly (2^(k−1)−1)2^(k−1)=56 charged actors preserve S when k=4; two of the original eight (ports 6 and 7) fail. Exact checker confirms this count and both exclusions.

This is the missing connection between the #1 historical code result and the new Master II source/sign problem. A single supplied encoded H bridges the full charged grade algebra into a protected logical code, but the **same** canonical lift cannot simultaneously provide the demanded central sign and the full original eight. Either supply/transport a genuine reference or find another common lift. The already published Master II classical 304-case lift and minimum memory D=12 obey different access contracts; do not identify them with this physical code.

## 4. No free physical locality

For any stabilizer code of distance d, a physical unitary supported on fewer than d sites which preserves the code acts as scalar on its code space. Expand the unitary in the Pauli basis of its support: every term below distance is either scalar on the code (normalizer stabilizer) or has zero code sandwich (non-normalizer). Thus the sandwich is scalar; code preservation forces its modulus one. Hence any nontrivial logical Hadamard or charged lift as above requires support at least d.

In B03a's reported near-linear-distance family this means support at least n^(1−ε) for every nontrivial realized logical act under its hypotheses. The code size remains n; the full GL permutations may be nonlocal and cost must be counted. There is no claim of a local fault-tolerant Hadamard construction, a physical operation triggered by otherness, or novel generic Clifford algebra. A Pauli-string physical implementation of H_{x,z} is an algebraic possibility, not a proof of fault-tolerant locality or timing.

## 5. Next research

Use the B03a structural converse/flag action together with the actual masks and Master II clean recorder. Prove an encoded **source-bound signed** lift that preserves the full bank, counts the missing S sector and does not turn a logical phase into an unobserved physical event. Seek necessary and sufficient cost in extra protected logical qubits, code distance, gate support, and native paid loading. Compare v6 arbitrary CPTP-vs-Pauli single-cut and ten-cell network obstruction before declaring a jointly feasible physical substrate. Separately push the B03a/B03b/B03c unrestricted stabilizer size/distance converse; the new source bridge is not its solution. 

`protected-charged-code-check.js` reproduces all coordinates, transvections, exact transport constructive checks and the sector obstruction. No new Lean or device experiment.
