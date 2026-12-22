# Does an observer need a restricted beginning?

## The Occupied Register Theorem

In the binary charge example fix an internal reference q and let x range over incoming charges for which both answers B(q,x) are possible. The observer holds q and a register m with the same alphabet as x. Swap (m,x) to (x,m). The observer reads B(q,x) after the other participant departs. All initial values m work. The incoming and old register alphabets can have identical full support throughout. A stream of swaps permits indefinitely many successive readings given a stream of inputs. This presumes that a swap and the comparison are allowed. If the encounter menu permits only positive pairs use a variable comparison against another retained reference. This example tests recognition and makes no claim that the source stays unchanged.

Thus observing can occur in a reversible model with no narrowing of the observer's possible prior reports. The old information can go out with the carrier. Requiring an explicit sequence of remembered readings changes the problem.

## The Internal Archive Theorem

Let X be possible realizations of one experiment. Let a,b be the complete operational reports at two stages, including any accessible memories and internal references. The reports can be defined as answer profiles to all allowable internal tests. Let h be the consequence in question. Write E(a) for the set of ordered pairs of realizations with equal a. This definition uses only the comparison of retained consequences.

Assume the earlier report and h are both recoverable from b. In the two-realization criterion this says E(b) is contained in E(a) and E(h). Assume novelty, meaning some pair agrees on a and differs on h. That pair is missing from E(b). Therefore

    E(b) ⊊ E(a).

This result needs no finite dimension, probabilities, reversibility or independent input assumption. Conversely every strict refinement has such an h, for instance the indicator of the later report of one member of a split pair, if such tests are allowed. Under restricted tests a separating allowed question suffices. Logical determination need not imply the existence of a physically executable decoder.

For finite reports the map from attained later reports to earlier ones is onto and has a fiber of size at least two. Thus there are strictly more later reports. If the same apparatus has a fixed finite set of N distinguishable reports, some were unavailable initially. There is no requirement that the two sets of reports be nested as physical labels. A restriction of possible reports can arise from correlations even when every separate component has full support.

More generally if each earlier report m admits d(m) different intended histories, at least the sum of d(m) later reports are required. Each compatible pair must be determined by a later report. This count is attainable at the level of abstract labels by keeping the pair. If n binary answers can vary freely for every m, the initial number of reports is at most floor(N / 2^n). A reversible write into n initially zero slots by controlled XOR attains the bound for N divisible by 2^n. Arbitrary charge comparisons need not realize all binary strings.

## The Gain and Loss Theorem

Let G be the pairs in E(a) but outside E(b) and L the pairs in E(b) but outside E(a). For finite X,

    |G| − |L| = |E(a)| − |E(b)|.

Subtract the common intersection. The counts use pairs of alternatives, not independent bits. Removing diagonal pairs and dividing by two gives the visualization convention. With two independent draws from any fixed law the corresponding probability identity follows by subtracting indicators. For discrete reports the right hand side is the sum of squared earlier report probabilities minus the sum of squared later report probabilities.

For a finite closed world, a permutation U of all preparations and a fixed observer readout yield b = a composed with U. Applying U to both members of each pair bijects E(b) onto E(a). Hence every gain is balanced in number by losses. If all earlier distinctions persist, every later recoverable consequence was already determined by the earlier report. The same conclusion holds on any invariant subset. For a stationary discrete report law the probability balance holds, so positive-probability gains require positive-probability losses. Neither proof requires independent incoming charges.

This gives a boundary condition. In the finite permutation setting, a family of histories on which an observer really accumulates distinctions cannot be invariant under the step. The observer may have started at an intermediate stage of a longer cycle. Conditioning on an accumulating segment gives no proof that such segments are typical or that the entire world has a privileged beginning.

## The Eight Histories Theorem

Take all eight equally possible triples (m,x,y) of old report and successive incoming answers. Archiving gives m, then (m,x), then (m,x,y). Indistinguishable unordered pairs number 12, 4, 0. Overwriting gives m, then x, then y. Counts are 12, 12, 12. At each overwrite four pairs stay indistinguishable, eight separate and eight merge. Both models are reversible when the outgoing carriers are included. The archive uses two prepared slots. Overwriting uses one occupied register. The visualization compares tasks, not equal hardware performance.

## The Quantum Report Theorem

Suppose the final observer is a D-dimensional quantum memory with a fixed exact decoder for the pair of classical labels (old report, new history). One state for each compatible pair suffices for the bound. For the decoder effect P belonging to one pair, that pair's state has expectation one and every other pair has expectation zero. As 0 ≤ P ≤ I, its unit eigenspace contains the first support and its kernel contains all other supports. Thus the supports for distinct pairs are mutually orthogonal and their count cannot exceed D. This is an exact classical record bound. It does not constrain the initial density matrix rank without more hypotheses, nor solve approximate preservation of noncommuting Majorana tests.

## Scope and checks

An orientation follows on intervals of strict accumulation by ordering reports under recoverability. A globally reversible universe may equally contain the reversed interval. An orientation of an archive alone does not derive thermodynamic entropy increase, a first instant, compulsory retention or an asymmetric cosmological law.

Run ./check.sh /path/to/built/obelisk-v6 with the environment recorded in check.log. Archive.lean checks swap reading, strict refinement, finite collision decrease, independent history size, balance, permutation invariance and the resulting obstruction. The probability and quantum statements and general fiber counting are paper proofs. Open archive.html offline. The optional test.cjs checks both modes at two widths with Playwright and macOS Chrome.
