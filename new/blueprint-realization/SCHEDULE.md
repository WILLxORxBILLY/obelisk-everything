# A sharp reversible schedule compiler

Consider a finite family of supplied deterministic trajectories, all starting at phase zero and ending at phase T. The phase is public. A cell contains a visible label and the exact mandatory command of that tick. At the terminal phase the action is disabled. Initializing from the supplied origin is allowed. Thereafter only the current live state drives the next command and state. An undo step receives the phase, current state and its own receipt from an alphabet of size R ≥ 1. Earlier receipts cannot be used for forward decisions or peeked at during this undo. The requirement is to restore the preceding **code**, even if the command was private. Origin identities inside identical complete trajectories need never be restored.

Let A be a distinct suffix of cells at phase t and write A → B for deletion of its first cell. Across all reached states the exact simultaneous minima per suffix are

    g₀(A) = 1
    gₜ₊₁(B) = ceil( Σ_{A → B} gₜ(A) / R ).

Indeed, one code cannot have different future mandatory words. Among all predecessor codes feeding the same suffix B, distinct predecessors need different pairs (next code, receipt). Induction and monotonicity give the lower bound at every phase. For equality, start with one code per complete word. Group current codes by successor suffix, chunk each group in batches of R, allocate one destination per chunk and emit the within-chunk index. The first cell of the current suffix determines the command. Reading the stored inverse list by destination and index undoes the step. All phase bounds hold together. This proof permits extra process memory only in the charged receipt stack.

If m initially distinct labels fade immediately into a common future, the live width after t steps is exactly ceil(m/Rᵗ). R=1 permits no live erasure. A one-bit receipt allows a factor of two per step. Hidden command differences can delay a merger even when all displays agree.

[Implementation](src/chain.rs) interns suffixes using ordered maps in O(n(T+1) log(n+1)) word operations and O(n(T+1)) temporary words for n origins. The compiled structure uses O(n + Σ widths) words including the initialization map and inverse lists. Initialization, label query and undo take constant word time, dispatch amortized constant. The live phase and index require ceiling-log bits each at fixed width. The receipt stream costs at most T ceil(log₂ R) bits if packed. The reference implementation stores one usize per receipt including padding for R=1. These costs count no stochastic arithmetic. The same bounds do not follow for a branching menu with cycles.

[Replay](examples/chain.rs) checks all 42 fading families and every reached origin both ways. [Mixed commands](tests/schedule.rs) verifies the split invisible in the display. [Lean](lean/Reversible.lean) proves the fixed-code reversible criterion and the sharp four-state obstruction separately. The recurrence above is a mathematical proof with executable checks.
