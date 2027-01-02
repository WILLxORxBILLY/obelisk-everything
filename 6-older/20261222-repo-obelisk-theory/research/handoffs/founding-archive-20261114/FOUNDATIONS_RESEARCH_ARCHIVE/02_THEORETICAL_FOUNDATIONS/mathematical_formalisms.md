# Mathematical formalisms

Every formula in this file is a formulation that appears in the conversation. Status is marked. None of the social formulae is an established law of society. The classical field formulae are standard mathematics, written down in the chat as the specification of a toy universe.

## Gauge sketch for local social frames

Status: original conjecture in the conversation. Not estimated. Not tested.

Each actor \(i\) has a state \(\psi_i\). A linear map \(U_{ij}\) translates \(j\)’s description into \(i\)’s frame. The chat proposes minimizing

\[
E=\sum_{(i,j)} J_{ij}\,\lVert \psi_i-U_{ij}\psi_j\rVert^2.
\]

\(J_{ij}\) is the strength of the tie. Gauge invariance is the requirement that a local change of frame act on both the states and the \(U_{ij}\) so that \(E\) is unchanged.

Around a triangle,

\[
H_{ijk}=U_{ij}U_{jk}U_{ki},
\]

and a scalar the chat suggests as an observable, for a unitary representation of dimension \(d\),

\[
\mathcal C_{ijk}=1-\frac{1}{d}\operatorname{Re}\operatorname{Tr}(H_{ijk}).
\]

Identity holonomy gives \(\mathcal C=0\). The chat lists what is missing before this measures anything: a real redundancy, a group, an estimation procedure that is not the prediction itself, and a separation from noise and ordinary conflict.

## Continuum social flow

Status: analogy, plus one empirical literature the chat cites.

Incompressible Navier–Stokes, as written in turn 3:

\[
\partial_t\mathbf u+(\mathbf u\cdot\nabla)\mathbf u=-\frac1\rho\nabla p+\nu\nabla^2\mathbf u+\mathbf f.
\]

The social Reynolds number

\[
Re_{\text{social}}=\frac{\text{influence speed}\times\text{network scale}}{\text{resistance to change}}
\]

is labeled in the same turn as not an established dimensionless number.

A field-theory skeleton used later:

\[
\partial_t\phi=D\nabla^2\phi-\frac{\delta\mathcal F[\phi]}{\delta\phi}+\eta.
\]

A continuity equation and a closure, which is the sociohydrodynamic pattern:

\[
\partial_t\rho+\nabla\cdot J=0,\qquad J=-D\nabla\rho+\chi\rho\nabla U.
\]

The chat’s point is that the continuity equation is nearly bookkeeping. The science is the closure, and whether it was derived, inferred, or learned.

Coarse-graining from agents:

\[
\dot x_i=f(x_i,\{x_j\},\theta_i),\qquad \rho(x,t)=\sum_i K_\ell(x-x_i(t)).
\]

## Topology and Hodge

Status: established mathematics; social reading is a hypothesis.

Betti numbers \(\beta_0,\beta_1,\beta_2,\ldots\) count components, loops, and higher cavities of whatever complex you built. The chat warns that a topological hole is not automatically a social schism. The hypothesis is that a change in persistent features precedes a change in collective behavior beyond ordinary graph statistics.

A discrete Hodge decomposition of an edge flow:

\[
f=\nabla\phi+\delta_2\psi+h.
\]

Gradient, circulation, harmonic. The chat treats the decomposition as standard and the predictive use as open. Persistent circulation is the interesting social reading, because a hierarchy of potentials cannot represent it.

## Cross-model signal

Status: standard forecast-combination mathematics, applied here as a proposed instrument.

\[
\cos\theta=\frac{\mathbf a\cdot\mathbf b}{\lVert\mathbf a\rVert\,\lVert\mathbf b\rVert},
\qquad
\hat p(t)=\sum_{i=1}^{N} w_i p_i(t),
\qquad
D(t)=\sum_i w_i\big(p_i(t)-\hat p(t)\big)^2.
\]

Weights nonnegative and summing to one, fit on past out-of-sample forecasts. \(D(t)\) is the object the chat wants tested as a signal in its own right. Centered kernel alignment is named for comparing internal representations that do not share coordinates. Wasserstein or Jensen–Shannon is named when the objects are distributions.

The predictive-sufficiency target:

\[
P(Y_{t+\tau}\mid \mathcal H_t)\approx P(Y_{t+\tau}\mid Z_t).
\]

A stochastic skeleton around that target:

\[
dX_t=F_\theta(X_t,K_t,A_t)\,dt+\Sigma_\theta\,dW_t,
\]

with \(X\) collective state, \(K\) higher-order network, \(A\) connection. This is a research objective, not a derived equation.

## Universe V1

Status: standard vacuum electromagnetism on a flat 3-torus. Fully specified in the chat. A legitimate toy, not a social model.

\[
ds^2=-dt^2+dx^2+dy^2+dz^2,\qquad F=dA,\qquad dF=0,\quad d\star F=0,
\]

\[
S[A,g]=-\frac12\int_M F\wedge\star F,
\]

\[
E_y=E_0\cos[k(x-t)],\qquad B_z=E_0\cos[k(x-t)],
\]

with \(c=\epsilon_0=\mu_0=1\), spatial topology \(T^3\), no charges, and \(k\) an allowed integer mode for periods of \(2\pi\). Stokes’ theorem is the structural reason the divergence theorem was the right instinct:

\[
\int_M d\omega=\int_{\partial M}\omega.
\]

## Compression of a many-body distribution

Status: standard tensor-network representation; the social application is a 2027 hypothesis in the chat.

\[
P_t(x_1,\ldots,x_N)\approx\sum_{\alpha} A^{[1]}_{x_1\alpha_1}A^{[2]}_{\alpha_1 x_2\alpha_2}\cdots A^{[N]}_{\alpha_{N-1}x_N}.
\]

A reducibility diagnostic the chat writes for group interactions versus pairs:

\[
R_t=D_{\mathrm{KL}}\big(P_{\mathrm{group}}(Y_{t+h}\mid H_t)\,\big\|\,P_{\mathrm{pair}}(Y_{t+h}\mid H_t)\big).
\]

## Bioelectric sketch

Status: a standard single-compartment form, used in the chat as the shape of Levin-style coupling, not as a fitted social model.

\[
C_i\frac{dV_i}{dt}=-I_{\mathrm{ion}}(V_i,\mathbf q_i)+\sum_j g_{ij}(V_j-V_i).
\]

The chat’s packing of a portable unit is verbal rather than a Lagrangian: state, local dynamics, coupling, energy throughput.

## What is deliberately not here

There is no social Lagrangian that has been varied to produce the equations above. There is no theorem in the transcript proving a social gauge theory. Writing one and calling it derived would break the archive’s rule that synthesis does not impersonate the record.
