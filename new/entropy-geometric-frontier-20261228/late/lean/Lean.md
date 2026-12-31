# The price of a common future

[Lean source](Suffix.lean) · [Axiom report](lean.log) · [Replay](replay.sh) · [Integration 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4a01c260/new/integration/report-18/04-reference.md)

## 1. Return with a delayed question

Take a single matched cell with positive weights $u_i$ summing to one. The live label remains fixed. A later physical letter $r_i$ controls the last reversible operation. Require exact final label recovery and return of the independent payload. Histories with the same letter therefore need orthogonal memory images. This also applies when a suffix of several letters is identical. Constructive sufficiency below uses **one terminal letter** encoding the suffix. Sequential delivery with intermediate duties has further prefix constraints.

Fix a unit payload, possibly with a reference. Resolve the memory by an allowed terminal measurement into orthogonal sectors $y$, including the dilation registers. Write $v_{iy}$ for the sector vectors weighted by $u_i$, so $a_{iy}=\|v_{iy}\|=u_i\sqrt{p(y\mid i)}$. With a delayed question each allowed measurement gives its own such array. The terminal read need never occur on the continuing branch. Yet
$$
 F=\sum_y\left\|\sum_i v_{iy}\right\|^2,\qquad
 \sum_y\langle v_{iy},v_{jy}\rangle=0
 \quad(i\ne j,\ r_i=r_j).
$$
For complex vectors take real parts. The Lean proof uses real Hilbert coordinates. The common suffix preserves inner products, giving the second identity. Group the weighted vectors into sums by suffix. Their squared norms are the sums of squared weights in those groups. The triangle inequality and Cauchy therefore yield
$$
 F\le\left(\sum_s\sqrt{\sum_{r_i=s}u_i^2}\right)^2
 \le |\mathcal S|\sum_i u_i^2 .
$$
In particular $NF\le |\mathcal S|$ under uniform input. For a **fixed** measurement channel there is a stronger comparison with its clean optimum
$$
 F_* - F\ge
 \sum_{i\ne j,\ r_i=r_j}\sum_y a_{iy}a_{jy},
 \qquad F_*=\sum_y\left(\sum_i a_{iy}\right)^2 .
$$
These are ordered pairs. Expand the two squares, apply common-suffix orthogonality to the entire sum on a blocked pair, then Cauchy to each remaining inner product. Thus clean equality requires suffix injectivity inside every occupied output column. Conversely, when that holds, the vectors with coordinates $a_{iy}$ attain equality and are orthogonal within each suffix. Tensor them with the payload identity. For any given last letter, the orthogonal list can be isometrically sent to distinct final labels, then extended to a unitary with sufficient padding. Other delayed measurements on this vector family remain a separate feasibility question.

## 2. Exact joint width and survival for an issued record

Suppose instead the outcome $y$ is retained in disjoint sectors on the continuing branch. Fix a payload-independent response law and a payload of dimension $b$. A successful issue must preserve the payload on each occupied branch. Each sector then needs orthogonal images within each suffix, since the last step must work on that sector. Put $n_{sy}=|\{i:r_i=s,\ a_{iy}>0\}|$. The **minimum intermediate width and maximum survival at that width** are
$$
 d=b\sum_y\max_s n_{sy},\qquad
 F_{\rm issue}=\sum_y\left(\sum_s\sqrt{\sum_{r_i=s}a_{iy}^2}\right)^2.
$$
All orthogonal records of $y$ are charged once. Each occupied history in a suffix needs a $b$-space in that sector. The same argument as above, applied separately inside each sector, bounds survival. To attain both, choose a space of dimension $\max_s n_{sy}$ for each sector. For each $s$ choose an orthonormal list there, one vector for each occupied input of that suffix. Rotate the whole list so its weighted sum points along one fixed unit direction common to all $s$ in the sector. These rotations are choices of encoding, with no runtime knowledge of a newly delivered suffix. First capture must actually supply the distinguishing input. Use amplitude $\sqrt{p(y\mid i)}$ at each sector, tensor with the payload identity and keep the sector. The sectorwise centroids align, giving the displayed survival. The Gram constraints allow the final isometries when $r_i$ is received. This prices the intermediate cut. A permanent external record or further obligations at the terminal cut must be priced at their own cuts.

## 3. Repricing the 23 versus 24 example

Use $m$ uniformly weighted commands per sign and later reacquire only that sign. Require a permanently issued binary answer with error at most $e\le1/2$ on every input. For each fixed payload let $p,q$ be the two mean probabilities of the positive answer given each sign. Thus $p\ge1-e$ and $q\le e$. The preceding upper bound becomes
$$
 F\le\frac{1+\sqrt{pq}+\sqrt{(1-p)(1-q)}}{2m}
 \le\frac{1+2\sqrt{e(1-e)}}{2m}.
$$
The upper bound applies on each payload separately. The correct sector must accommodate all $m$ payloads of one sign, giving width $2mb$. A symmetric binary channel and the aligned construction attain both bounds. For $m=2,b=3,e=1/3$, this costs **12** intermediate dimensions and gives $F=(1+2\sqrt2/3)/4<1/2$. Integration's 23 and 24 total dimensions include intermediate widths 8 and 9 with a terminal interrupt instead. Its width-9 optimum has $F=1/2$. Issuance changes which directions must stay orthogonal. At the original packet's active address take $m=256$ and the four-slide sign. The same sign-issue experiment with $e=1/5$ has $512F\le9/5$ before imposing any further recurrence constraint.

## 4. Verification boundary

The 17 Lean declarations cover the common-suffix implication, the score and penalty bounds, injectivity and the clean scalar construction, the issued upper bound and its binary specialization. The scalar overlap calculation comes from [Report 34](../../reuse/lean/Receipt.lean). The orthogonal-frame construction, dimension necessity and unitary extensions above are written proofs. Run `bash replay.sh` with `MATHLIB` pointing at the pinned checkout. The script compiles with warnings as errors and prints dependencies of each theorem.
