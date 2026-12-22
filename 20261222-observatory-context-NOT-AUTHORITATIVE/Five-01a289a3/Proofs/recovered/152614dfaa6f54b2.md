# Obelisk recovery checks

Each row gives the full finite test used here. A positive verdict covers only those cases. A collision disproves recovery for any larger class admitting that pair unchanged. cases.json gives exact witnesses and codings. Trials.lean checks the joint support, with Python constructing the support.

|Name|Cases|Record|Question|Verdict|
|---|---:|---|---|---|
|loop|64|Two adjacent XOR changes on four labels|Outer change|recovers|
|relations|64|Two adjacent equality answers|Outer equality|collision|
|oneProbe|4|One closing answer|Open two-probe question|collision|
|twoProbes|4|Both answers|Open question|recovers|
|deleteD|8|ABC answers in the surviving span|Original word|collision|
|replaceD|8|ABC plus D XOR B|Original word|recovers|
|transfer|16|Three transvections on both registers|Input pair|recovers|
|halfTransfer|16|Output right register alone|Whole original pair|collision|
|occurrence|2|All three pair histograms|Number of joins|collision|
|joint|2|Pair histograms and presence of a third name|Number of joins in the two models|recovers|
|nand|4|Inputs of the fixed gate|Output and four hidden colors|recovers|
|nandLost|4|NAND output|Inputs|collision|
|constantBit|2|A constant answer in a two-value illustration|Arbitrary desired bit|collision|
|hiddenPhase|2|X and Z on opposite Y preparations|Y|collision|
|phaseReference|2|Pooled mismatch with +Y|Y for the same two states|recovers|
|directions|6|Self-disagreement of six pure axial states|Direction|collision|
|radius|6|Uniform self-disagreement at radii 0,.2,…,1|Maximum height|recovers|
|bias|2|Unequal selection weights on two axial inputs|Squared radius|collision|
|detector|2|Shared prepared and test pair, same t and tie constraints|Acceptance across two detector laws|collision|
|calibration|2|Complementary counts, unknown power normalization|Acceptance|collision|
|code|10|Number of patterns at ten positions|Smaller class size|recovers|
|entropy|2|Three-symbol independent disagreement|Support size|collision|
|signs|8|Three absolute axial coordinates|Relative sign|collision|
|fiveLines|8|Five absolute projections of scaled cube vertices|Vertex modulo reversal|recovers|
|path|4|Unit magnitudes with relative phase multiple of pi/2|Half the squared amplitude sum|collision|
|parity|16|Four cycle vertex parities|Edge labels|collision|
|parityBit|16|The same parities and one edge|Edge labels|recovers|
|weak|9|Signed count in the bounded weak model|Posterior for an equal prior|recovers|
|past|3|Same restored state|Probability of one specified balanced word|collision|
|future|16|Whether slot eight was bright|Beginning of the bright arc|collision|
|arcs|16|Slots 1 through 16 of 0 to 31|Arc beginning|recovers|
|clock|5|One fixed tick strength|Matched gain when record length is erased|collision|
|fall|3|Initial separation and slope for three compatible laws|Initial acceleration|collision|
|fallRepair|3|Initial acceleration within the lambda family|Law parameter|recovers|
|localRate|2|Score to center (12,4,1,1)|Within-bag rate|collision|
|scale|2|Score against a named doubled copy|Within-bag rate|recovers|
|light|2|Front and back readings|Side contrast|collision|
|roll|2|Unindexed quadrature intensities|Sign of the sine coefficient|collision|
|turn|2|Front, back and indexed side|Sign of the sine coefficient|recovers|
|mixed|2|Same qubit populations for a pure equal superposition and a mixture|Purity class|collision|
|feedback|16|Simultaneous XOR around a directed loop|Old state|collision|
|backup|16|Same XOR loop and one backup|Old state|recovers|
|pairDistance|4|Alternating components on the four drawn matchings|Flip distance to the target|recovers|
|placement|4|Petersen, three layers, free shared randomness, movement budget hidden|Required installed total (archived optimum)|collision|
