# Transport through occupied banks

Grant the coherent rebit edge exchanges of [c08](../c08/Report.md). Fix a graph and a word carrying the labelled carriers of a connected input block \(A\) to its translated block \(A'\). All other carriers \(B\) are arbitrary, including coherences and correlations. For each \(a,b\), let \(C_{ab}\) count exchanges between those carriers modulo two. In the \(X\) basis, each exchange contributes \(uv\) and a linear term. Identifying output carriers and removing the known phases within each bank gives
\[
|x,y\rangle\longmapsto(-1)^{x^TCy}|x,y\rangle.
\]

**Exact recovery.** A calibrated receiver observable \(O\) pulls back to \(\sum_y X^{Cy}OX^{Cy}\otimes |y\rangle\langle y|\). The largest algebra tested exactly on \(A'\) for every input is
\[
\mathcal A_C=\{X^v:v\in\operatorname{im}C\}',\qquad
X^v=\prod_{a\in A}X_a^{v_a}.
\]
Product inputs with definite \(y\) force this condition. The case \(y=0\) fixes the decoder and every other \(y\) must give the same observable. The matrix unit \(|x\rangle\langle x'|\) survives exactly when \(C^T(x+x')=0\). Otherwise choose \(y\) reversing its sign. Opposite input superpositions on \(x,x'\), paired with \(0,y\), then give identical receiver outputs. Writing \(r=\operatorname{rank}C\), the fibres of \(C^Tx\) give \(2^r\) matrix sectors of equal dimension \(2^{|A|-r}\). A joint correction requires exactly \(\operatorname{rank}C\) bits of spent-bank information, since each distinct syndrome \(Cy\) induces a distinct conjugation and that syndrome suffices.

**Ordered block handoffs.** An order-preserving adjacent exchange of contiguous banks crosses each interbank pair once and preserves internal order. The raw sign for a forward handoff is \((-1)^{(|x|+|A|)|y|}\), so the calibration on the transported block is the identity. The native [two-slot word](../../native/paths.py) is the \(2\times2\) instance. On a graph whose edges supply these exchanges, one active block can follow any walk. The rows of \(C\) agree, with ones on the spectator carriers it crosses an odd number of times. For a nonzero row, \(\mathcal A_C=\{P\}'\), \(P=\prod_{a\in A}X_a\), with two full matrix sectors of dimension \(2^{|A|-1}\). This superselection follows from receiver-only access. All \(X_a\) and \(Z_a Z_{a'}\) survive. On a connected block, the internal edge products \(Z_a Z_{a'}\) generate the even flip masks by multiplying along paths. Together with the \(X_a\), they generate the whole surviving algebra. For \(C=0\), the entire matrix algebra survives.

Ordinary graph connectivity does not supply the complete interbank crossing. Two parallel matched exchanges between adjacent two-slot banks have \(C=I_2\). They retain both \(X_a\), while witnessing \(Z_1 Z_2\) requires access to the spent bank or a different exchange word.
