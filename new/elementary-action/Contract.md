# A paid capture and an elementary factor

[Overview](README.md) · [Intervention theorem](Action.md) · [Replay](CHECKS.md)

## Two original contracts

The sources for this experiment are [Blueprint 15](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c614edacdb2229f35dc0d9cce7c4d2b0b23d9233/new/blueprint-pairfold) including [ACCESS](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c614edacdb2229f35dc0d9cce7c4d2b0b23d9233/new/blueprint-pairfold/ACCESS.md), and [Origin Report 43](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3eda758f10c4892bb90244fb9bc154155ea9f23f/new/relational-origin/REPORT-43.md) with its [operational source](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3eda758f10c4892bb90244fb9bc154155ea9f23f/new/relational-origin/obligation).

Blueprint's three fixed taps live in an eight-bit hyperbolic register bank. Write a profile as low and high nibbles $(x,y)$ with pairing $x\cdot y'+x'\cdot y$. A phase-$p$ actor $17+64p$ hits the resident $1,1+2b,3$ at any installed slot for either private bit $b$. The high difference is $Y=1+4p$. Guarded compares the installed versions before and during the pulse, independent of the requested target. A single installed change at $k$ yields the packed code $Y+16(kY)$, with multiplication in the six-bit field. For these inputs no reduction is needed. Bits 2 through 5 give $p+4k$. Under the specified single-change promise, idle plus ten issued pairs require four bits without a slot and idle plus three possible taps need two given a trusted phase. The ten-bit original encoding is retained. This is a different installation from the graph bank.

Origin binds a payment to a **successful transfer** from the demanded stationary cut of the held mass table to its empty cell. From closed with work remaining, fold and open atomically. From open, capture any ready cell in this layer and close on the last. A successful action removes one fold or one capture from outstanding debt. With continued service, no unpaid stop, no unbounded stalled attempts and this commit rule, the 14 actions finish. A failed actuator cannot advance the flags. The native priority controller uses the actual valid bits and shutter. Even identical mass and empty cells can demand different next actions with the shutter changed. A pulse code without the scalar transfer is insufficient.

### Joint replay on table II

[contract.py](contract.py) composes these contracts at the level of issued pairs, observed mass and commit order. The original programs run separately. All 23 original Origin trajectories run on its constant native body. For II the ordered table denominator is $144\cdot256$. At fold $t$, Blueprint's numerator unit is $1/(24\cdot 4^t)$. Multiplying across verifies equality at every cell without rounding.

| Fold | Taps | II numerators in Blueprint units | Fixed phase-site codes |
|---|---|---|---|
| 1 | 1, 2, 3 | 0, 0, 36 | 17, 33, 49 |
| 2 | 1, 2 | 0, 36 | 85, 165 |
| 3 | 1, 2, 3 | 0, 120, 540 | 153, 297, 441 |
| 4 | 1, 2 | 120, 780 | 221, 429 |

All $3!2!3!2!=144$ within-layer orders reach the same phase-and-tap indexed record, through 25 permission cuts. Only one matches the fixed **chronological** sequence of codes. The published priority path is that order. Indexing by the cell is an explicit alternative handoff. It does not make the original hardwired issuer accept new orders.

At the second capture of II, the first two scalar answers are both zero. Guarded records 33 for the installed target, Rewire 17 for its equal-valued installed neighbor, Decoy zero for the outside copy. Only Guarded proceeds. Separately, the Tagged, Shift and Mute programs on Base check tagged, wrong-phase and missing activation. Base uses a different mass input. The phase test in the product calculation also checks that 165 cannot pay a demand for 33. The [small direct scan](native/Tap.obl) sweeps every phase, private bit and target including idle and an outside copy. It checks all eight coordinates after reversal. Codes are conditional on single changes, fixed bank connections, correct phase, version and sampling window. Whole-window repetition or an untrusted monitor introduces other aliases.

## The product countermodel

Run the same installed trajectory and the same Blueprint bank alongside each factorization. Use actual paid transfers in both. Give the experimenter the entire common record, including intermediate instrument states if desired. A policy may condition every next public request on it. No service argument depends on which of the two unresolved factor sets underlies $L$. The public transition equality in [the proof](Action.md) therefore survives successful execution. In particular observing $33$ instead of $17$ authenticates an installed tap under these premises. It never asserts that a particular profile in the other device is elementary. F18 makes the local change reversible, F20 permits an empty trace absent obligations, and Force can check constancy on supplied alternatives. The 32-word language supplies no missing physical binding.

## A sufficient extension with an actual live recipient

A useful implementation contract permits one broadcast to **all actual resident factors of the same aggregate** and a return computation using each resident's before and live versions, with stable coverage and no substitution. There is no caller-selected hidden slot. Let $v'=T_xv$ and read the difference while the shutter is open. On each wire compute

$$h=v'+v=B(v,x)x,\qquad
 d=T_v h+h=B(v,x)^2v,\qquad w=T_d y+y.$$

Thus even a pulse in the **opposite actor direction** from the original sum implements exactly the same joint response. It uses three turns and three cancellations per lane, the common reduction, and optionally a fourth turn for undo of the resident. Capturing only the terminal versions gives $h=0$ throughout. Commit the distinguishing response before restoring, or use it at that cut. No permanent record is necessary for an immediate response. No later rediscovery of an erased event follows.

[Action.obl](native/Action.obl) connects this arithmetic directly to the resident versions. The declared lines distinguish the actual name `u3` from `shadow`, both carrying profile 7. At $x=16,y=32$ all other lanes remain genuine. The nominal live version and the actual installed version can differ. The raw XOR changes below are in the ambient verification basis.

| Reading | Genuine | Equal copy | Skipped | Restored before sampling |
|---|---:|---:|---:|---:|
| Offered pulse difference at fixed 7 | 1 | 1 | 0 | 0 |
| Installed difference at fixed 7 | 1 | 0 | 0 | 0 |
| Sum following offered route | 12 | 12 | 11 | 11 |
| Sum computed from installed versions | 12 | 11 | 11 | 11 |
| Installed sum at fixed 64 | 1 | 0 | 0 | 0 |
| Reader transported with actual recipient | 0 | 0 | 0 | 0 |
| Installed change after full undo | 0 | 0 | 0 | 0 |

A reader transported by the actual same turn preserves $B$. Moving a reader on **issue** when the target did nothing instead produces a discrepancy, checked in `issued`. Neither convention authenticates the physical binding by itself. An invalid capture must be rejected or retried. Reading a zero from a missing term as a cube verdict would be unsound. Even the installed monitor assumes its own trusted wiring. A scalar graph test cannot certify that every silent lane ran.

![Recipient and restoration controls](plates/capture.png)

All circuits above are immutable named-expression executions on the repository interpreter. The obligation experiment specifies exactly which version and route would have to be physical. The results do not attest to a hardware installation, a spatial dimension, or an identification of two eight-label systems.
