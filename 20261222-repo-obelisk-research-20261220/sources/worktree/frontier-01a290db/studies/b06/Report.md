# Reading the crossing in the raw Ising coordinates

The fixed vacuum encoding uses **ten strands, sixteen paths, and two binary parity probes**. In an even vacuum path of length \(2m\), odd heights are forced to \(\sigma\), and the \(m-1\) internal even heights are free outer charges. Thus ten strands are the first even vacuum length with sixteen coordinates. Use the raw height order \((u,v,y,x)\) from [a05](../a05/Report.md). Write \(Q_i=2e_i/\sqrt2-I\) for the adjacent-channel sign. With fixed boundary signs \(Z_0=Z_5=I\), the path rules give
\[
Q_{2j}=X_j,\qquad Q_{2j-1}=Z_{j-1}Z_j.
\]
Taking \(J=XZ\) gives \(D=Y_1Y_2Y_3Y_4\); the opposite convention for \(J\) gives the same \(D\). In particular,
\[
D=(Q_2Q_3Q_4)(Q_6Q_7Q_8).
\]

Label a product of adjacent signs by the symmetric difference of their endpoint sets \(\{i,i+1\}\), ignoring scalar phase. The signs anticommute precisely for neighboring indices, so a product commutes with \(Q_i\) precisely when its label contains both or neither of \(i,i+1\). Consequently a scalar product has empty or full label. Conversely the full label is represented by \(Q_1Q_3Q_5Q_7Q_9=I\). Labels therefore identify products up to phase and complement. Each braid generator is proportional to \(\exp(\pm i\pi Q_i/4)\), since its two channel eigenvalues have ratio \(\pm i\). Its conjugation fixes commuting products and multiplies anticommuting products by \(Q_i\) up to phase. On labels this is precisely the adjacent transposition \((i\ i+1)\).

Every single braid-preprocessed adjacent test therefore has a two-element label up to complement. The displayed expression for \(D\) has label \(\{2,5,6,9\}\), of size four or six. For any single test \(Q\), the two admissible states \((I\pm D)/16\) give the same fair outcome distribution: \(Q\) and \(QD\) have nonempty, nonfull labels, so each anticommutes with some adjacent sign and has trace zero. Their target signs are opposite.

A fixed strand permutation sends \(\{2,5\}\) to \(\{1,2\}\) and \(\{6,9\}\) to \(\{3,4\}\). Implement it by a braid, measure commuting \(Q_1,Q_3\), and report their product with the fixed conjugation sign. Summing the joint outcome projectors with the same reported sign gives \((I\pm D)/2\). This uses standard coherent Ising braid preprocessing and ideal adjacent-channel sign measurements, with both outcomes available.
