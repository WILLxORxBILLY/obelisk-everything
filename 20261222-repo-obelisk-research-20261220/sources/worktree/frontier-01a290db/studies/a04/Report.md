# The hidden crossing

Take each $H=V\otimes W$ as an indivisible wire, with $V=W=\mathbb R^2$. Use the standard unoriented Euclidean cup $1\mapsto\sum_i e_i\otimes e_i$ and its transpose on $H$. Gates are $A=X_V\otimes I_W$ and $B=Z_V\otimes I_W$. The following visible/hidden regrouping is just index notation.

Every diagram separates into a visible contraction and a hidden contraction. Hidden gates are identities, and each hidden cup or cap connects equal indices. A planar matching of two inputs and two outputs either connects each input straight through or pairs the inputs and pairs the outputs. Closed hidden loops contribute scalars. Thus even allowing real linear combinations, the result belongs to
$$
 \operatorname{End}(V^{\otimes2})\otimes\operatorname{span}\{I,E_W\},
 \qquad E_W=|00+11\rangle\langle 00+11|.
$$
In particular, every admissible operation gives the same amplitude, zero, for both hidden contacts $01\to10$ and $01\to00$, whatever visible indices are chosen. The target $C^{\otimes 2}=(J_V\otimes J_V)\otimes(J_W\otimes J_W)$ distinguishes them: with visible contact $00\to11$, the amplitudes are respectively $-1$ and $0$. Full wire swap also distinguishes them, using visible contact $00\to00$. This obstruction does not depend on the choice of visible gates.

One full-wire crossing suffices in the real-linear diagram calculus. The cap followed by the cup gives $E_V\otimes E_W$. Conjugating it on the first input/output wire by each of $I,A,B,AB$, then summing and dividing by two, yields $I_{V^{\otimes2}}\otimes E_W$, since the four conjugated visible cup vectors are orthogonal with squared norm two. The visible swap is the available operator $(I\otimes I+X\otimes X+Z\otimes Z-J\otimes J)/2$. Compose it with full swap to obtain $I\otimes S_W$. Subtract from $I\otimes E_W$, using $J_W\otimes J_W=E_W-S_W$, then apply the two visible $J$ gates. Conversely, adjoining the target lets one reverse these steps to obtain full swap. Hence the target and swap are equivalent added resources in the linear calculus. In a single diagram without linear combinations, even crossings give only one hidden matching at a time. No such matching is proportional to $E_W-S_W$.
