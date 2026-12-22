# Reversible release on a graph

**Verdict.** The proposed two equalities hold under a common final readout, including the empty word. They also hold for mixed quantum preparations and an arbitrary fixed POVM. Section 4 gives an exact extension to restricted command menus. It does not require that every label be attainable by a command.

## 1. Contract and the side-information trap

Take a nonempty finite simple graph \(G=(V,E)\) with no isolated vertices. A legal \(H\) assigns a label from a palette of size \(r\ge2\) to each incidence \((v,e)\), giving different labels to the two ends of every edge. Unused labels are allowed. Each global selector \(s\) chooses an incident edge at every vertex, independently. Its update sends \((v,e)\) to \((v,s(v))\).

A preparation depends on \((v,e)\). Each command acts by its own fixed permutation or unitary. A **single readout** must return the current label after each word of length \(0,\ldots,T\), \(T\ge1\). Prefix tests are on separate runs. There is no intervening reset, discarded workspace, fresh auxiliary register or uncounted classical transcript. Dimension counts classical states or Hilbert dimension. It does not count binary storage bits.

The observer may combine the emitted label with the edge to identify the endpoint. The edge is not an extra input to the device's readout. That distinction matters. If the readout itself can use the current edge, a device storing the vertex and using identity commands can evaluate \(H(v,e)\) on demand. On the triangle with \(r=2,T=1\) this takes three states, versus six in the stated model. If the empty word is omitted, even the power in the theorem changes.

For a quantum device the support of each nonzero prepared density operator is a nonzero subspace. If an effect \(F_c\) gives label \(c\) with certainty, that support lies in its one-eigenspace, since \(I-F_c\) is positive with expectation zero. A different certain label implies support in the kernel of \(F_c\). Thus distinct certain outputs are orthogonal, and a common unitary suffix preserves orthogonality in both directions. A deterministic classical device is the basis-state case.

## 2. Fixed release

Put \(A_v=\{H(v,e):e\ni v\}\), \(b_v=|A_v|\), and \(S=\{v:b_v\ge2\}\). Let \(p\) count distinct labels at the remaining, constant vertices. The exact minimum is
\[
 D_T(H)=p+\sum_{v\in S} b_v^{T+1}.
\]

For each label \(c\), choose one selector \(s_c\) returning \(c\) simultaneously at every vertex with \(c\in A_v\), using any incident edge elsewhere. For every split vertex and every string \(c_0,\ldots,c_T\in A_v\), start with a preparation of label \(c_0\) and use \(s_{c_1},\ldots,s_{c_T}\). Also choose one constant vertex per constant label and use the corresponding constant string.

Two different strings give orthogonal terminal supports. At their **last** disagreement their prefix readouts differ. Later selectors are identical, so orthogonality survives. This works even across different vertices. Identical strings naming distinct retained preparations necessarily involve different vertices with at least one split. Choose a selector giving unequal replies there, possible by independent choices. The one-command test implies the initial supports were orthogonal. Their common string of commands preserves this. The count follows. A distinguishing test after time \(T\) was never used.

For the upper bound give each constant label one fixed state. At each split vertex use \(T+1\) slots indexed from 0 to \(T\), with its labels identified with \(\mathbb Z/b_v\). Initialize \((c_0,0,\ldots,0)\). If the selector returns \(c\) at the vertex, act on this entire block by
\[
 (a_0,\ldots,a_T)\longmapsto (a_T+c,a_0,\ldots,a_{T-1}).
\]
Each map is a permutation. Just before each of the first \(T\) commands the final slot is zero. Reading slot zero gives exactly the required label. The direct sum over blocks is a common permutation realization, hence also unitary.

## 3. Optimizing over admissible releases

Let \(\chi=\chi(G)\), let \(\tau_r\) be the minimum number of vertices whose deletion makes \(G\) \(r\)-colorable, and put \(L=2^{T+1}\). Then
\[
 \boxed{\min_H D_T(H)=\min(\chi,r)+L\tau_r.}
\]

The constant vertices are properly colored. Write \(|S|=\tau_r+a\), \(a\ge0\). We claim \(p\ge\min(\chi,r)-a\). For \(\chi\le r\), give every deleted vertex a fresh color. Then \(\chi\le p+|S|\) and \(\tau_r=0\). For \(\chi>r\), if \(p+a<r\), restore any \(a+1\) deleted vertices, one fresh color each. This leaves \(\tau_r-1\) deletions, a contradiction. Consequently
\[
 D_T(H)\ge\min(\chi,r)+L\tau_r+(L-1)a
   +\sum_{v\in S}(b_v^{T+1}-L).
\]
This exhibits both penalties separately. The inequality \(|S|\ge\tau_r\) alone would not suffice.

If \(\chi\le r\), use a minimum coloring. Otherwise take a minimum deletion set \(S\) and a proper \(r\)-coloring of its complement. Every deleted vertex has a neighbor in **each** color class, or it could be restored. Give each deleted endpoint either 1 or 2, avoiding the opposite color on a crossing edge and assigning opposite labels on internal edges of \(S\). Every deleted vertex is forced to use both labels by its neighbors of colors 1 and 2. This attains the bound.

In particular every optimum has a minimum deletion set, every split alphabet has size exactly two and the constant part uses exactly \(\min(\chi,r)\) colors. Conversely any legal release with these properties is optimal, simultaneously for every positive horizon. A finite device for all horizons exists with some legal static release exactly when \(\chi\le r\). For horizon zero alone the optimum is two for a graph with an edge. The empty graph requires a convention on whether a carrier of dimension zero is permitted.

## 4. Stronger theorem for an arbitrary nonempty menu

Keep the same label readout, but allow any nonempty subset \(\mathcal S\) of selectors. The following theorem also applies to any deterministic system in which an initial type stays fixed and the current label after a nonempty word depends only on that type and the last command.

Merge vertices whose entire response functions \(f_v(s)=H(v,s(v))\) on the menu agree. For each distinct function \(f\) let \(A_f\) be the union of possible initial labels at these vertices, \(B_f=\operatorname{im}f\subseteq A_f\). Define a set of words, with length counted in labels, by
\[
 P_f=(A_f\times B_f^{T-1})\ \sqcup\
      \bigsqcup_{\ell=1}^{T-1}
      ((A_f\setminus B_f)\times B_f^{\ell-1}).
\]
For each label \(c\), put
\[
 p_c=\sum_f|\{h\in P_f:\operatorname{last}(h)=c\}|,\qquad
 m_c=\max_{s\in\mathcal S}\sum_{f:f(s)=c}|P_f|.
\]
Then the exact minimum for classical permutations and quantum unitaries alike is
\[
 \boxed{D_T(H;\mathcal S)=\sum_c\max(p_c,m_c).}
\]

**Lower bound.** Realize every word of \(P_f\) using its first label as a preparation and one fixed command representative for each subsequent label in \(B_f\), chosen separately for this \(f\). All these states occur by time \(T-1\). Different functions are distinguished by a common next command even when the two states occur at different times. For the same function compare the two words from the right, undoing the identical suffix. If their lengths differ, the first symbol of the shorter word is outside \(B_f\) and the aligned symbol of the longer word lies in \(B_f\), so a disagreement is guaranteed. For equal lengths distinct words also disagree. Hence every pair of retained supports is orthogonal. The certain-output subspace for \(c\) contains at least \(p_c\) dimensions. Applying any single fixed command to the entire orthogonal family also gives at least \(\sum_{f:f(s)=c}|P_f|\) dimensions in that same subspace. The output subspaces for different labels are orthogonal.

**Upper bound.** Make buckets of sizes \(\max(p_c,m_c)\), read by bucket label. Place one distinct named state \((f,h)\) for every \(h\in P_f\) in its last-label bucket. Choose one padding symbol \(o_f\in B_f\). A preterminal history of at most \(T\) labels starting in \(B_f\) is represented by padding on the left with \(o_f\) to length \(T\). A history starting outside \(B_f\) is represented at its actual length. These rules include the preparations.

For a command \(s\), prescribe the following transitions on named states.
* For words shorter than \(T\), append \(f(s)\).
* For length \(T\) words starting with \(o_f\), drop the first symbol and append \(f(s)\).

These prescriptions are injective. The first outputs start outside \(B_f\), the second lie entirely in \(B_f\), and within each rule the input can be recovered. They agree with every transition whose destination is preterminal. On all remaining named states prescribe any distinct still-free destinations in the \(f(s)\) bucket, reserving the already prescribed destinations for this command. The definition of \(m_c\) guarantees capacity. These remaining transitions are needed only for the last step. Complete the resulting injection on named states to a permutation of all states by any bijection between the two complements. Do this separately for each command. This constructs stationary permutations, without a time-dependent driver. For \(T=1\) the second rule may constrain a terminal step and is still valid.

When the menu is the full selector set, every split vertex has a distinct function, constant vertices with the same label merge, and \(A_f=B_f\). The aligned selectors attain \(m_c=\sum_{f:c\in B_f}|P_f|\), dominating \(p_c\). Summation gives Section 2.

**Why both terms are necessary.** Orient a triangle cyclically and assign each edge a 1 at its tail and 0 at its head. Use only three selectors, each giving a 1 at just one designated vertex and 0 at both others. The three response functions differ, and each has both labels. Here \(p_0=p_1=3\cdot2^{T-1}\), \(m_1=2^T\), \(m_0=2^{T+1}\). The optimum is \(7\cdot2^{T-1}\), above either separate sum \(6\cdot 2^{T-1}\) and below the full-menu cost \(12\cdot2^{T-1}\). Keeping just the two uniform selectors instead merges all three functions and costs \(2^{T+1}\).
