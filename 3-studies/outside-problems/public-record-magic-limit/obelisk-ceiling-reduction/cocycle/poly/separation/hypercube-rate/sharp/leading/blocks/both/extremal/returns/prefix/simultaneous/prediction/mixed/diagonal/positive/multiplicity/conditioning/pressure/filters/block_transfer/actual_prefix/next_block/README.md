# Endpoint cancellation after the actual prefix

The unrestricted 1/e ceiling remains open. At the actual r=3 prefix K^12, a signing has zero cancellation between surviving incoming contributions on the first and third of the next four extensions. Thus a pointwise strictly positive cancellation claim for every signing, every odd r and every step fails.

The parent study defines the signed Pauli transfer and shows that its M-step gain at K^(Mr) has the same leading scale as the norm. Here the record contains the entire integer coefficient array at each incoming step. Given the array, a signing and a selected extension, let p_v and n_v be the sums of positive and absolute negative surviving contributions at output endpoint v. Define
  S = sum_v (p_v-n_v)^2,
  U = sum_v (p_v+n_v)^2,
  C = sum_v p_v n_v.
Then the exact identity U-S=4C holds. In particular S/U=1-4C/U when U>0. The sums are taken after dropping pairs of anticommuting left/right extensions using the Jordan transfer. U counts the absolute values of the surviving terms at each step. It is recomputed from the signed incoming array each time, and is not a count of all unsigned words since the beginning.

## Exact calculation

verify.py propagates all 32 three-direction signings, starting at identity, through the actual prefix K^12 and the four further steps ending at K^16. It compares the starting and final squared coefficient norms with the exact matrix traces Tr(K^24)/16 and Tr(K^32)/16. Every step is integer arithmetic.

The unsigned-to-signed ratios U/S for steps 12→13, 13→14, 14→15, 15→16 are:

| Signing | First | Second | Third | Fourth |
|---|---:|---:|---:|---:|
| 0 | 1.0755980 | 1.0378803 | 1.0789376 | 1.0297321 |
| 1 | 1.1404192 | 1.1652352 | 1.1440979 | 1.1669700 |
| 10 | 1.0000000 | 1.2072761 | 1.0000000 | 1.2072889 |

Equality U=S is verified with integers. It does not imply a large-dimensional counterexample, and no optimum-signing assertion is made for case 10.

![Per-step cancellation at the actual prefix](overview.png)

Representatives 1 and 10 have equal fourth moments, 5760, but have different first-step U/S. Local analyze detects the collision, local recovery and core finite both return minimum one supplied probe. The probe is an abstract target-class record on the 32-case menu, with no claim about physical measurement cost. Results and digest replay are in native.txt and native/.

## Lean and scope

Probe.lean states proofs of the endpoint identity, its aggregate version, nonnegativity, the resulting fraction identity and the abstract recovery collision. The single-file Lean check was still running at the time of this report, so these declarations are not yet certified. The transfer-to-Pauli interpretation and the matrix agreement are checked separately in Python, not proved in Lean. See lean.txt for the check output when it completes. No Lake build or native_decide is used.

## 1. What the record forced

For the full incoming signed amplitude array and the given signing, the entire signed next step and C are determined. Positive and negative paths cancel independently at each output endpoint, and U-S=4C exactly.

## 2. What it did not force

The fourth moment alone has the explicit 1 versus 10 collision at the actual K^12 prefix. A positive per-step lower bound on C/U for every signing and dimension fails, since case 10 has C=0 at two steps.

## 3. Exact minimum repair

One supplied target-class probe is necessary and sufficient on the 32-case recovery menu. No minimum number of physical Pauli queries is established.

## 4. Next foundational reduction

For each maximizing signing in growing odd r, estimate the product over the M steps of 1-4C_t/U_t, together with the unsigned gains U_t/||a_t||². The finite example shows that an argument must permit zero cancellation on individual steps. Show the product gives the required signed gain after accounting for the unsigned factors, or build a family with a persistent excess. No asymptotic bound on that product is proved here.
