const title=['Where one bit comes from','Two directions we already know','Repairing three arbitrary flips','Rolling back a bad prefix','Two learning problems']
const sub=[
 'The same resident acts twice on a signal. Only the corrected comparison leaves the rack.',
 'Subtract the reference product. The resulting alternating form vanishes on both x and the cell unit c.',
 'Encode both inputs before each contact. Reading the strict upper triangle avoids paying twice for symmetry.',
 'A short demonstration with concentrated faults. A fresh set of checks can invalidate an earlier answer.',
 'Use the product law to identify an unordered frame. Removing that promise changes the information budget.'
]
const note=[
 'Profiles use decimal bit masks. Pulse shows the resident after all capture turns. The returned resident acts on the signal, then the selector acts, then the resident acts again. The last displacement is turn 2 ⊕ turn 3. The Read column shows its contribution before correction. The three inverse turns restore Start.',
 'The matrix shows the reconstructed projection M in the displayed cell basis. The two image bases describe complementary subspaces. At dimension three or less there is just one unordered orthonormal frame, so that branch stops.',
 'After subtracting the reference comparison, the six residual bits in the rank-six U example determine a 7 × 7 alternating word. The labels give four-bit linear masks. Gray entries are free by symmetry. Orange shows flipped readings. The upper triangle has minimum distance eight. Four flips can tie two answers and five can cause a wrong acceptance.',
 'Each round issues 32 partition tests, six full-row tests, six partial-row tests and one data call, padding unused slots. A failed test or impossible state retracts one step if available. Tail steps keep testing a completed frame. The 24-round example illustrates behavior, without a finite-sample reliability guarantee.',
 'The purple algorithm reuses both halves of every column. All three decoders use the same random split law. The orange curve is log₂ of the frame count. The navy curve is the dimension of a calibrated alternating defect on the quotient by the unit, equal to (r−1 choose 3). All costs here exclude noise and installation.'
]
const keys=['contact','split','noise','walk','cost']
const labels=['Contact','Split','Repair','Rollback','Scaling']
const turns=n=>n*(n===6?8:10)
const r6=traces.find(r=>r.name==='U6noisy')
const r8=traces.find(r=>r.name==='U8')
const step8=r8.steps[0]
const preset=[0,10,20]
const witness=range(21).filter(i=>word(makeSquare(4,1))[i]==='1')
const records=()=>[
 drawQuery(contact(r8,step8.queries[0])),
 drawSplit(step8),
 drawNoise(rowBoard(1,preset)),
 plotWalk(walk,3),
 drawCost(64)
]
const caps=[
 'U8   /   split 1   /   call 1   /   48 signal turns + 32 capture turns',
 'U8   /   15 clean reads for this split   /   17 over the whole tree',
 'U6   /   21 acquired bits   /   positions 1, 11 and 21 flipped',
 'U6   /   24 rounds   /   1,080 calls   /   4 injected flips',
 'Ranks 4 through 256   /   base-two axes   /   one bit per clean read'
]
