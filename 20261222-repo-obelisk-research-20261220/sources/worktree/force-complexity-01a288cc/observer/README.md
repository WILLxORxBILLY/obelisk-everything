# When a control decision becomes a historical record

This finite calculation applies the December signed calculus to the eight-state tours in the [supplied package](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/whole-dec10/README.md#L29). It uses its exact chart and three contacts. The affine decoding test is an additional calculation. It does not change the rules.

[Independent enumeration](window.py) · [All policies that complete the tour and their decoders](window.log) · [Original contact definition](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/unified/autonomous/Forced.lean#L11) · [Transfer theorem](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/whole-dec10/ObserverTransfer.lean#L118)

A state x has displacement x mod 4 and initial sign bit x >> 3. The controller is fixed and known. The public observer sees displacement. Let lo and hi be its two bits. Time 0 is the initial state. One transition is one completed contact. The script compares the 24 possible transitions to the original eight-update register equations, then examines all 3⁸ stationary tables on the eight states.

Every sign-sensitive full tour permits a decoder of the form

    initial sign = lo₂ XOR (a AND lo₀) XOR (b AND hi₀) XOR k

The bits a, b and k are fixed at compile time for each policy. Multiplication by these constants just selects wires. On these inputs decoding uses zero paid change gates in the [shared XOR–AND model](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L5). The calculation tests all eight coefficient choices against all eight starting states for each of the 16 sign-sensitive tours. It finds a valid choice in each case. These three observed bits recover the full initial state, so they attain the three-bit fixed-width information bound for eight states.

The policy column in the log is indexed by states 0,1,2,3,8,9,10,11. The second column is the command word from state 0, and the third is the least cyclic rotation. The three counts are the numbers of distinct consecutive displacement records through times 0, 1 and 2. The last columns report paid decoding gates and the actual expression. The four hidden cases satisfy T(x XOR 8) = T(x) XOR 8, hence induction proves permanent sign blindness.

For policy AAAAAACB, the command word from state 0 is AAABAAAC. States 0 and 8 yield (0,3,0) and (0,3,1). At time 1 their recorded displacements still coincide. At time 2 lo₀ XOR lo₂ is the initial sign for all eight inputs. In every sensitive tour, retaining only the initial displacement and lo₂ suffices. No intermediate sample is necessary, although both contacts must occur. This is a two-contact latency result under the supplied dynamics.

This cost excludes the controller, access to its sign, the intervening dynamics, sensing, storage, and the cost of finding a decoder. The seven and eight comparisons in the original study price a different task, issuing the control choice on the 64 visited snapshots given the flag. The transfer theorem assumes a full tour. This finite decoder conclusion depends additionally on the given binary chart. No claim of recovery of arbitrary histories or derivation trees follows.
