# A shorter homogeneous routing schedule

[Compiler](pitch.py) · [Run log](pitch.log) · [Kernel controls](../lean/Exact.lean). Reproduce with `python3 -B pitch.py --test` or pipe a circuit JSON object as in [the main compiler](../compiler/README.md). The same saved-label-free and conditional-history interpretation applies. Every nonempty action uses the whole menu of five fresh prefix lengths. Only prescribed single-site observations constrain admission.

The homogeneous compiler's C4 is valid at pitch four. Directly reducing its spacing to three fails because for the reflected CNOT a guard can land on a live spectator. We instead move the docking point to the control side. A swap temporarily moves the endangered spectator out of the way. For n logical wire positions including the scratch pair use 3n+7 sites and place wire i at 5+3i. Let p be the left location in a neighboring pair. This places the right logical bit at p+3.

| Operation | Fresh width-four draws | Taps | Baseline draws at pitch four |
|---|---:|---:|---:|
| Right controlled XOR | 21 | 43 | 27 |
| Left controlled XOR | 21 | 43 | 27 |
| Swap at the first pair | 35 | 67 | 41 |
| Swap with a preceding spectator | 41 | 81 | 41 |
| Destructive order test | 8 | 18 | 11 |

**Right.** Use MOVE followed by D4 inside the six-site window starting at p−1. The inputs on its positions 1 and 4 now occupy positions 1 and 2. Invoke C4 centered on these bits with base p−4. Its leftmost padded draw covers p−3 to p. The test forcing length at least two is at p−2. In every survivor p−3 therefore receives a *known* flip. That spectator is never tested. In the model which carries offsets, this flip is already part of C4OFF. The remaining taps fit between both spectators. Return by undoing D4 and MOVE, carrying the known offsets.

**Left.** Reflect the entire right program in the midpoint of p and p+3. This mirrors the **docking** as well as C4. The six-site window remains fixed under reflection. C4's reflected base is p−2. The potentially occupied site p+6 is untested and encounters the reflected version of the same known correction. Reflection bijects choices by replacing each stop j with 4−j and accounting for a full-interval translation. This is also how the reference compiler handles its reflected pulse.

**Swap.** Use one right docking and the sequence right, reflected, right on the adjacent bits. Now the middle reflected pulse is centered at p,p+1, so a required guard indeed lies at p−3. When i is positive, first apply the four-site part of MOVE over p−5 to p−2 to transfer this preceding logical bit one slot left, to p−4. The schedule uses base p−7 because MOVE's first two sites are inactive. The right and reflected C4 pulses touch no sites left of p−3. After the two data bits return, transfer the spectator back using the reversed MOVE, checking only its active guards with mask 44. Sites from p−6 leftward are untested and unchanged. At i=0, p−3 is already a blank. The kernel verifies the interior construction with both neighboring spectators universally quantified.

**Order.** Use the right dock and the baseline four-place destructive comparison. Its first two residual coordinates must be zero, and the third must be zero, leaving exactly lengths 0,1,2. This gives the familiar condition y ≤ x. Initialization, clearing, parity offsets and final physical restoration use the baseline homogeneous rules unchanged.

On the six-gate mixed fixture in the replay, there are eleven logical positions including the input and scratch registers. Exact closed counts remain 5 and 3. For the output-one run the compiler uses 40 sites, 10,484 draws and 20,788 taps. This compares with 50 sites, 10,702 draws and 21,305 taps at pitch four. These figures include closure. These are attainable costs, with no global optimum claimed.
