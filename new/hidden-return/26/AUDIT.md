## 26.22 · A physical rotation and an algebraic projection

The atlas uses a supplied three-level control. Pinch the state into a two-level block and a one-dimensional flag. In the block, A conjugates by $\operatorname{diag}(1,(3+4i)/5)$ and B conjugates by the swap. On either letter keep half the flag mass there and deliver half to the maximally mixed block state. These are rational trace-preserving completely positive maps by measurement and conditional preparation. Forgetting coherences with the flag is irreversible.

![A genuine section of the supplied state cone. The projected marker removes orientation.](atlas/04.png)

Initialize half the mass in the flag and half in the positive X eigenstate. At zero Z the cone is $X^2+Y^2\le(1-F)^2$ for flag mass $F$. On coordinates $(X,Y,Z,\mathrm{total},F)$ the waits have an orthogonal four-dimensional part and a factor $1/2$. Thus 26.8 uses $s=4$. The star is the phase-free projection of the initial state. The error plot takes the largest of the displayed X and Y deviations and the scalar polynomial errors on the flag, total and Z modes, using unit inputs for the latter three. The raw phase need never decay.

The separate sign control evaluates $\operatorname{diag}(1,\pm1,2^{-n})$ at $s=2$. Dropping the outer determinant coefficient gives the wrong sign on the negative branch. These spectral probes establish no native quantum action.

<!-- page -->

## 26.23 · Reading backwards and repairing forwards

![The two-state comparison control. Red shows what is learned about an earlier cut when the move is reported.](atlas/06.png)

The atlas also runs a distinct rational classical control. High mass $x$ starts at one. A sends it to $x/2+1/4$ and B to $x/2+1/8$. These are stochastic updates by evaluation at $x=0,1$. Read shift one with probability $1/2+x/8$. Neither this illustrative control nor the qutrit experiment is presented as an exact minimax device.

At cut $i$ let the high mass be $x_i$. If the move occurs at $j\ge i$ and reports outcome $a$ of probability $p_a$, its conditional high mass at the earlier cut is
$$
      x_i+(-1)^{a+1}\frac{x_i(1-x_i)2^{-(j-i)}}{8p_a}.
$$
The two conditional likelihoods differ by the product of all wait slopes times the read contrast. Bayes' formula gives the display. The conditioning changes the inference. Issuing the move closes the gate. Reopening physically resets the supplied control. Neither operation reconstructs an actual past from the current mass.

<!-- page -->

## 26.24 · Verification boundary

[Proof and source ledger](LEDGER.md) · [Full replay](replay.sh) · [Exact data](data/results.json) · [Atlas](atlas/index.html)

* Python checks all 32,766 nonempty words through length 14 against the first-disagreement bound with outward rational input intervals. It checks 510 penalties with explicit infinite remainder enclosures, 160 separating slopes and all denominator records through 4096.
* Rust independently generates the Fibonacci string by substitution, maximizes the integer score at 8,192 lengths and scans 8,394,752 candidate fractions. A second Python implementation uses dense rational principal minors and powers for 143 qutrit paths and 40 sign controls.
* Lean checks eleven [local declarations](proof/Score.lean). These include the strict integer maximum at every length given its adjacent signs, the support and fractional-linear identities and the two cases of the scaled strip. The real and limiting arguments are written proofs. No full formalization is claimed.
* The original engine and alternate evaluator agree on 22 native judgments. Reversing each independently fails exactly that judgment in the original engine. Raw certification again exits 2 on the missing `StandardComplexity` import. Retain the raw certificates and remove precisely that generated import in separate files. All 22 resulting declarations check with Lean.
* The offline HTML tests include playback, drag rotation, branch selection, refusal, repair, empty history, score disagreement, CSV export, the previous atlas and all 48 A-only nonempty trajectory samples. Numeric labels in the interface are rounded. The finite tests do not certify an infinite equality.

**Next decisive target.** Either construct rational matrices with the one prescribed series value, or prove an arithmetic separation for this particular continued-fraction number. The competing control refutes any argument based only on transcendence and the location of the maximum.
