# From a changed mark to a light cone

## Start with the existing operations

The [setpoint predicates](../chatgpt-intake/core/Obelisk/Pairs.lean) give two labels to a position in one meridian. Swapping fixes precisely coincident labels. For $n$ distinct nonapex labels in the admissible range, there are $n^2$ ordered positions. There are $n$ coincidences. **The full square includes interior positions.** The exterior including the boundary has only $n(n+1)/2$ cells. Choosing the full square as the sampling space will matter.

The [frozen backend](backend.py) implements permutation of the endpoints and conditional motion of a mark. Subtract the two mark states for each orientation. Reversal of the mark now acts as $-1$. Ordering the orientations with the positive $Z$ port first gives
$$
X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\quad
N=\tfrac12(I+Z)X=\begin{pmatrix}0&1\\0&0\end{pmatrix}.
$$
The last matrix is the actual [boundary element Nb](../chatgpt-intake/core/ObeliskV6/Forms/BoundaryResponse.lean). The two operations $S_\pm=I\pm N$ are the project's modular generator `Tm` and its inverse. These are shears with determinant one. The [Lean port calculation](Port.lean) links them to the existing lift and the [Hermitian Lorentz cone](../chatgpt-intake/core/ObeliskV6/Bridges/LorentzCone.lean).

## The extra operation

Represent four real coefficients by
$$
H=\begin{pmatrix}a&p-iq\\p+iq&b\end{pmatrix}.
$$
At a writable address update the propagation coefficients by
$$
T(H)=\tfrac12(S_+HS_+^\dagger+S_-HS_-^\dagger)=H+NHN^\dagger .
$$
Each branch alone leaves $\det H$ unchanged. The sign cancels in the linear term. The remaining term puts $b$ in the upper left entry and zero elsewhere. In particular
$$
D(H)=T(H)-H,\qquad D^2=0,\qquad \det T(H)=\det H+b^2 .
$$

This is a proposed operation on coefficients. It is completely positive and does not preserve the trace of a density matrix. No state normalization, quantum measurement outcome, or unitary time evolution of the entire table is implicit.

**An operational interpretation.** A first-order wave equation couples an internal two-component probe to matrices multiplying each derivative. Its symbol is the matrix obtained by replacing derivatives by covector components. If two equally weighted kinetic terms act on the *same* probe amplitude $\psi$, their quadratic forms sum to $\psi^\dagger T(H)\psi$. One can use the real, symmetrized derivative form $i(\psi^\dagger A^\mu\partial_\mu\psi-\partial_\mu\psi^\dagger A^\mu\psi)/2$ for each term. Derivatives of the coefficients affect lower-order terms. If instead the two terms act on distinct unlinked amplitudes, the resulting block diagonal symbol has determinant $(\det H)^2$. Its propagation cone remains flat. Both constructions use the same individual shears.

**Variance identity.** Allow $S_t=I+tN$ with a real amplitude of finite second moment. Let its mean be $\mu$ and variance $\beta$. Direct expansion gives
$$
\mathbb E[S_t H S_t^\dagger]=
S_\mu(H+\beta NHN^\dagger)S_\mu^\dagger,\quad
\det\mathbb E[S_t H S_t^\dagger]=\det H+\beta b^2 .
$$
This also holds for unequal weights. The finite two-branch identity is in [Port.lean](Port.lean). The mean shear can be removed for the local determinant. The repeated update in the test uses the centered rule. Two opposite signed glides applied coherently before pooling multiply to the identity. Averaging the glides themselves gives $I$. The model specifically averages their actions on the coefficients.

## What is selected, and what is chosen?

Consider any linear increment at each ordered address, possibly depending on the table. Suppose the following hold in a common frame.

1. Inserting labels without changing the relative order leaves the response of an existing pair unchanged.
2. The event map preserves the positive cone. Two successive identical writes at an isolated address give twice the single increment.
3. The trace of the uniform mean increment at the identity tends to zero as the table grows. No decay exponent is stipulated.
4. Each row reaches agreement after a write while preserving its sum. All rows start with the same symbol.

The [selection proof](selection.md) implies that a nonzero write is confined to coincidences and has one null output direction. In a frame aligned with that direction it is $D(H)=\beta NHN^\dagger$ for a constant $\beta>0$. The concrete sign experiment has $\beta=1$. Importantly this classification concerns a response on coefficients. It does not force a system of bare labels to have such a response.

There is one coincidence per row. Agreement and preservation of the sum uniquely determine the new row entries. After one event every position contains $H+D(H)/n$. Since $D(D(H))=0$, induction gives
$$
H_k=H+\frac{k}{n}D(H)
=\begin{pmatrix}a+u b&p-iq\\p+iq&b\end{pmatrix},\qquad u=\frac{\beta k}{n}.
$$
[Consensus.lean](Consensus.lean) verifies the exact update for every $n>0$ and every event count $k$. If one removes mixing, a final average gives **the same measured mean** while distinct sites see $H$ and $H+kD(H)$. Agreement of the mean cannot test the universal propagation of local probes.

## A finite implementation of sharing

The [binary circuit](wires.py) realizes the required row mean without a table-wide rate supplied to any site. Leaves submit an increment and a count of one. Padding submits zeros. Each merge adds two increments and their counts. At the root divide the total by the count. Copy the resulting classical coefficients down a binary tree. This takes $2\lceil\log_2 n\rceil$ edge stages plus local arithmetic. Each row can have its own tree. These are numerical coefficients, so copying here involves no cloning of an unknown quantum state.

The updates can overlap. Every local state stays in $H+\mathbb R D(H)$, where $D$ is constant as a function of that state. An arriving event therefore computes exactly the same increment even if previous writes are still traveling. The circuit can deliver one completed batch per stage after the initial latency. The test checks all rows for sizes 1 through 16 under the five-tick word on, on, off, on, off.

The tree adds connectivity and ideal arithmetic. In a line with only adjacent communication, an address at distance $n-1$ from the writer cannot know of a new event in fewer than $n-1$ stages. Induction on the stage bounds its input neighborhood. In the tree model, taking a stage to last $O(h)$ and $n$ proportional to $1/h$ gives a delay $O(h\log(1/h))$ tending to zero. On the line the corresponding delay can stay finite. Nothing in the order relation specifies the wiring, the clock or the physical cost of broadcasting an arrival to each writable position.

## From the coefficients to radial motion

Adopt a flat initial cotangent chart with time and radial components $\tau,\rho$, and transverse orthonormal components $p,q$. Set $a=\tau+\rho$, $b=\tau-\rho$. The time derivative matrix after the update is $\operatorname{diag}(1+u,1)$, positive for all $u\ge0$. The first-order radial propagation speeds are the eigenvalues of the inverse time matrix times the radial derivative matrix. Thus
$$
c_{\rm in}=-1,\qquad c_{\rm out}=\frac{1-u}{1+u}.
$$
An incoming wavefront retains speed $-1$. This makes $v=t+r$ a consistent label for a packet sent from one layer to the next. Identifying the selected port with this incoming direction and conserving the packet count across layers are inputs. At unit gain the outgoing speed is zero when the event count equals the number of labels. This is a local marginal surface in the spherical geometry. An event horizon is a global question.

For a covector written as $V\,dv+R\,dr+P\,d\theta+Q\,d\varphi$, choose $p=P/r$ and $q=Q/(r\sin\theta)$. Then $\tau=V,\rho=R+V$, giving
$$
-\det H_k=2VR+(1-u)R^2+\frac{P^2}{r^2}+\frac{Q^2}{r^2\sin^2\theta}.
$$
The inverse of this quadratic form yields
$$
ds^2=-(1-u)\,dv^2+2\,dv\,dr+r^2d\Omega^2 .
$$
This is where a smooth spherical spacetime enters. The characteristic zero set fixes only a conformal class. Keeping the angular ruler and the displayed normalization fixes its scale. Taking its Levi-Civita connection is a geometric prescription. No field equation or radial focusing equation was used to evolve the table.

### Two probes and the equivalence principle

The massless two-component equation has characteristic determinant $\det H_k$. Pair it with the adjugate action on the dual and couple the two by a constant scalar mass $m$. The frozen coefficient dispersion determinant is
$$
\det\begin{pmatrix}H_k&mI\\mI&\operatorname{adj}H_k\end{pmatrix}
=\left(g^{ab}\xi_a\xi_b+m^2\right)^2 .
$$
This follows from $H_k\operatorname{adj}H_k=(\det H_k)I$. It is a mass shell, distinct from the highest-derivative characteristic of a massive equation. For a smooth field the Hamiltonian $(g^{ab}\xi_a\xi_b+m^2)/2$ gives $\dot x^a=g^{ab}\xi_b$ and $\dot\xi_a=-(\partial_a g^{bc})\xi_b\xi_c/2$. Substituting $\xi=g\dot x$ yields the geodesic equation at ray order. Both probes inherit the same geometry **because they use the same coefficients**. A second species with gain $2\beta$ obeys the same positivity, insertion and attenuation rules yet sees a different cone. This is an explicit obstruction to claiming universal coupling from those rules.

