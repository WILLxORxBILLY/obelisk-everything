# Four questions are necessary even with adaptive XOR

In the [seven-position example](native/SEVEN.md), take the 28 attained rows as inputs. Questions may be any XOR of the old answers with an optional constant, chosen using earlier replies. This counts access to values in the table. No control mechanism or permission to access such values in an actual run is inferred.

Every product of three old columns has even total on the 28 cases, allowing repetitions and the constant one. [FourQuestions.test](FourQuestions.lean) checks all $8^3$ ordered triples. The target bit has odd total, since seven intervals include the last seed.

[Budget.obstruction](Budget.lean) proves the general decision tree bound. With even moments through degree $k$, restrict the sum to either branch of the first question. Multiplying by the question or its complement leaves even moments through degree $k-1$. This holds for arbitrary XORs by linearity. Induct to a constant answer at each leaf. The total answer must be even. Early stopping is allowed.

Consequently no depth-three tree computes the target. [FourQuestions.at_least_four](FourQuestions.lean) proves this on exactly the intervals in the order of the native bank. [FourQuestions.four_suffice](FourQuestions.lean) checks the decoder on $D,E,F,G$. These proofs use the explicit path formula for the columns. The [separate dictionary check](native/SevenRows.lean) uses the actual exported terms. [The Python replay](native/seven.py) compares the two data sets.

The parity argument also excludes every polynomial of degree at most three in all old answers. The native formula has degree four.
