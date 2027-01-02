# Evidence and replay

## Reproduction

Check the release manifest from the release directory, extract the ZIP and enter Obelisk-33. Python 3.12.14 with the standard library and assertions enabled suffices for standalone replay.

~~~sh
sha256sum -c SHA256SUMS
python -IB replay.py
~~~

Export LEAN as the absolute path to the Lean 4.24.0 executable, OBELISK as the Rust obelisk-lang reader from [27](../27/Replay.md), and REPO as a clone containing the pinned history. The reader used here has SHA-256 2c5b851da6d42f8bc592162f5541f6a03eaa8c0b44d48a1b5d93e1401e528603. Run the same replay for all three extended checks. Omitted dependencies report SKIP individually. Additional commands from a clean extraction are below.

~~~sh
"$LEAN" --trust=0 -DwarningAsError=true Fibre.lean
python -IB native.py --run
python -IB browser.py
python -IB pack.py
~~~

The browser check uses Playwright and system Chromium. The packer fixes ZIP metadata. Use the same Python and zlib versions to reproduce compressed bytes. Relative links outside this directory require the source repository. The checks above exited zero here. An earlier unpruned search for orthogonal frames was stopped after replacing the enumeration with an exact orthogonality-pruned recursion. The packaged recursion completed.

## What is verified

* [split.py](split.py) computes exact minimax depths from all possible unordered inventories and all functional partitions at the small dimensions in [split.txt](split.txt). This verifies the complementary-pair bounds through dimensions five and seven respectively. It separately reconstructs all 28 old three-port frames and their literal tag bits, then tests mixed bursts through rank 24. The demonstration supplies an initially hot probe to the receiver and a simulator that returns spanning mixtures with hidden duplicate contacts. The proofs distinguish acquiring that probe, obtaining enough data, and reconstructing from the data.
* [audit.py](audit.py) covers all 28 three-port frames, all three nonempty-window words of total length three through five, exact all-hot count spectra through rank five and length six, the four-body bypass, and reversible meter sizes for slack zero through 49. With the **individual** parity test it checks 168 honest orders and zero four-turn acceptances. At five turns it finds 3,024 accepted histories returning the wrong inventory and 3,528 returning the right one. These numbers are not for the less restrictive aggregate check at five turns. Aggregate parity is checked independently for totals through four. Rank alone failed during the investigation on (9,18,45). The regression remains. [audit.txt](audit.txt) also covers all 4,608 paired inventory classes at rank eight for the targeted prefix tests and eight-extra margin.
* [menu.py](menu.py) checks the exact two-delivery criterion for all 3,932,160 permitted four-axis menu instances containing the honest actor. It checks both maximal six-axis menus and every one-profile extension, including zero as a possible silent raw actor. See [menu.txt](menu.txt).
* [Fibre.lean](Fibre.lean) checks adaptive cut refinement under a frozen involution, the F16 obstruction, positive-count arithmetic, split dimension arithmetic, an odd-period inequality, two-end heat and explicit small controls. See [lean.txt](lean.txt) for exact axiom output. No sorry or native_decide. The adaptive statement models each choice as a function of the current state and compares one versus three payload applications. Observation-equivalent controller memory is handled by the induction in the text. The full geometric, minimax and meter proofs are mathematical arguments. The archival Once-source.lean is a pinned source, not the Lean target.
* [Window.obl](Window.obl) uses the actual six-axis turn table, computes returned profiles in all 28 cases with five delivery patterns, forms their projected determinant over the binary field using change and other, and computes the total pairing checksum from fixed coordinate comparisons. The cap and inventory are not native judgments. [native.py](native.py) regenerates the file and checks 34 judgments and two mutations. Bypassing the checksum and changing a triple into a double both exit 2. [native.txt](native.txt) lists failed indices. The native result exercises finite value operations only.
* [Atlas](Atlas.html) is offline. [browser.py](browser.py) verifies all five cases, numerical invariance of the spare switch, the false frame, 33 meter settings and mobile layout. The switch represents the proved hidden substitution. The atlas does not operate physical devices.

## Pinned sources and assumptions

[sources.tsv](sources.tsv) retains the 67 pins from [32](../32/Replay.md), adds six direct files of 32, the framework correction and two peer proofs. For GitHub commits with local mirror IDs the full tree must match before substitution. Once-source.lean was recovered from the provider at fed26629, because the sparse mirror retained its tree entry but lacked the blob. The offline copy is checked by SHA-256 and the repository replay checks its Git blob against the pinned path. The other repository checks read the actual blobs.

* Reg, Dict, Guide and F1–F22 together with 27/Register specify the 32 words. F2 self-silence gives the reversible obstruction. F7 addition, F8 comparison, F9 change and F18 turn compute the observations. F12 selects admitted histories, F14–16 distinguish trace, grade and body, and F20–22 govern future tests. F19 does not create a provenance witness. No lexical addition or identification of trace deduplication with physical delivery is used.
* [Framework Step85 source](Once-source.lean) explicitly distinguishes repeated-entry and shared-expression readings. S12 §4.1 is the December 21 algorithm. Remove the grant-delivery equation, keep opposite hidden histories with equal exits, refine the query by a global count constraint, then test again after removing the per-actor restriction. S14, S0, S1 and Six11 supply the premise and cross-session background.
* [Site binding](https://github.com/WILLxORxBILLY/obelisk-everything/blob/91eb665ace07d58bde5d238b1f445ea17c336891/new/site-binding/Binding.md) distinguishes input control from membership in an elementary frame. [Observer progress](https://github.com/WILLxORxBILLY/obelisk-everything/blob/270b4326dda250fc033ce445262355b032202381/new/observer-composition/service/progress/README.md) characterizes unavoidable service and early stopping. 20/Theorem already notes the repeated-grant problem. 21/Shared separates a common event from its parity. Fixed5–6 use independent material access. The equal-spare argument, absence of a built-in scheduler and one-step reversal are antecedents. This pass adds the simultaneous refinement, exact count fibres, delivered-menu characterization and active reconstruction in the declared access models.
* 30/Rigidity gave the n−3 price for trusted individual openings **in addition to a sweep**. Here no opening is trusted. The receiver demands a displacement while the source can synthesize any word over its active inventory. The transvection lower-bound witness is shared, the prefix upper bound uses these different quantifiers. 31's recurrence model and 32's prepared wiring are distinct from this hidden-word interface.

## External comparison

These were targeted primary-record and abstract comparisons. No exhaustive priority or full-paper verification claim is made.

* [Lynch, Mansour and Fekete, Data link layer: two impossibility results](https://doi.org/10.1145/62546.62572) concern fault and ordering assumptions for reliable communication. Those results do not imply the present algebraic three-for-one equivalence. Here one involutive payload suffices at an unobserved cut.
* [Kötter and Kschischang](https://doi.org/10.1109/ISIT.2007.4557321) use subspaces to retain information under unknown linear mixing. Rank, linear coding, and intersection are established tools. The complementary probes here enforce the two complementary sets of contributing actors, with no distribution on their selection.
* [Janusz](https://doi.org/10.1016/j.ffa.2006.05.001) is prior literature on binary orthogonal matrices and the transvection used in 30. The proof here gives the needed explicit action. [Pankov](https://doi.org/10.1016/j.laa.2016.05.023) studies orthogonal apartments in a different geometry. This is context for the coordinate subspaces, not an imported classification of binary frames. The unary cycle argument is elementary finite-state mathematics.
