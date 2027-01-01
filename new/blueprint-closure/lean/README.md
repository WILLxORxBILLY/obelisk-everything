# Blueprint 21 · Formally checked bank laws

Run in this directory with Lean 4.36.0. No external packages are required.

~~~sh
set -eo pipefail
lean Bank.lean | diff -u axioms.txt -
~~~

[Bank.lean](Bank.lean) imports only Init. [The checker output](axioms.txt) lists all 49 theorem dependencies. They use at most Lean's standard propositional extensionality and quotient soundness. Even the counting argument removes one witnessed element at a time without classical choice.

## Where to find each claim

| Result | Checked statement |
|---|---|
| `left`, `right`, `associative`, `compile` | An arbitrary finite binary mask gives a bilinear crossing term. Concatenation of words compiles to associative packet multiplication. |
| `undo`, `reverseUndo` | An inverse packet cancels on both sides. A word followed by its reversed letters cancels for an off-diagonal mask and unchanged signs. No access to a lost word is inferred. |
| `normal`, `answerOfPackets` | The sign exponent equals the XOR of per-token signs and inversion contributions. This computes relative sign when ordinary actions match in the same sorting convention. |
| `signedLease`, `basisTest`, `independent` | A relative sign is invariant over an arbitrary allowed set of signing shifts exactly when every such shift evaluates to zero on the combined row. For independently variable signs this is equality of occurrence parities at every token. The proof also works for an infinite token type with finite words. |
| `balanced`, `replacement` | Stable UV versus VU cancels a common per-token sign. Giving U a second epoch permits an invisible flip on only its second occurrence. |
| `jointSurj`, `sharedSurj`, `silentRule`, `exchange`, `noLocalFactor` | All four ordinary packets occur. With one shared negative exchange all eight signed packets occur. With a silent exchange fixed local signs determine the literal value from two bits. The order witness separates the shared and silent cases. |
| `publicCost`, `phaseCost`, `paidRepair` | Every fixed-width exact decoder needs at least two bits for the ordinary pair, three for the shared anchored pair. The word `(VU VU)^z U^a V^b` realizes the desired parity pair and the extra correction when available. This is conditional on authority to enact the letters. |
| `rankLower`, `rankUpper` | If every binary pattern on d requested rows has an allowed witness, any fixed-width exact transcript needs at least d bits. If the requested rows are given as XORs of those rows on the allowed shifts, d evaluations suffice. These are certificates of independence and spanning. The theorem does not supply a measurement port for any row. |
| `sameSite`, `swapCorrespondence`, `reduceSwaps`, `reduced` | After clearing the common denominator the two coefficients of a reversed same-site pair change by the same sign. With the indicated mask, equal token parities cancel the common signs. What remains is the cross-site sign XOR the evaluation of orientation signs on the within-site inversion endpoints. Repetitions of an endpoint count modulo two. |

## Scope

The input is a finite word of given contact tokens, for example a role and its true epoch. The code makes no claim that tokens with the same name have the same source. Interpret a token as an involutory operation only when its two signed parents have the stated charge relations. To use the crossing formula, each inter-site cross matrix must be constant. The variable `gt` supplies a sorting order and `consistent` checks the crossing mask pair by pair. The type also permits formal masks outside the contact interpretation. The coefficient proof uses the expansion on the independent scalar and XY terms after applying X² = Y² = 1 and XY = −YX algebraically.

All bit costs apply to precisely the fields decoded, conditional on an installed chart and access to the declared observations. Identification of token parity with the ordinary action of two independent contacts uses their distinct transpositions. Literal sign is a formal distinction until an authorized anchored comparison exists. The proofs supply no clock, physical residents, literal control, reference, probability or geometry.
