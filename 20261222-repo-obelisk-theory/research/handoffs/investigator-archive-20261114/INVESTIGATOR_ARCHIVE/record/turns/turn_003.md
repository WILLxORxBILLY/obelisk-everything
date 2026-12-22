# Turn 3

User node: `442585be-d0dd-45d8-8c77-a945a3fd43d9`
When: 2026-11-14 11:55 AM CT

## Shown in the chat

### User · `442585be-d0dd-45d8-8c77-a945a3fd43d9` · 2026-11-14 11:55 AM CT

Continue with **Scaling Sufficiency**, but sharpen the target considerably.

Your generic finite-system lumpability obstruction is valuable. Do not generalize it again.

First, investigate a potential interpretive defect: a scalar Laplacian-eigenvector observable can be injective on the microscopic configuration space. Coordinate reduction is not necessarily information reduction. Explicitly distinguish them.

Second, derive the approximate observable-algebra closure bound for normalized exclusion-process eigenmodes using the carré-du-champ operator. In particular, test whether the quadratic variation is bounded by λ_N/N under natural normalization and establish the corresponding generator and finite-horizon prediction-error bounds.

Treat those results as established-style mathematics unless a genuine novelty survives prior-art checking.

Then go underneath the deterministic limit.

**Your primary target is to identify conditions under which a natural conservative interacting system dynamically selects a small set of observables whose drift AND nontrivial stochastic fluctuations admit a closed macroscopic law.**

Do not prescribe the collective variables in advance. Do not assume microscopic synchronization, special exact symmetry, or local equilibrium without establishing the conditions that justify it.

Use generic heterogeneous interactions as the adversarial test. Find where approximate closure survives and where microscopic correlations obstruct it.

Pursue one theorem or a sharp impossibility result. Do not launch a broad fan-out, repeat hydrodynamic-limit theory, or declare familiar martingale estimates a breakthrough.

The decisive question is whether robust, genuinely information-compressing, probabilistically sufficient collective variables can be selected from the microscopic generator itself.

Find the minimal natural assumptions that make this possible—or prove why they are insufficient.

### Assistant · `0fe199eb-4c44-437a-bf97-7391283b042b` · 2026-11-14 11:56 AM CT · thoughts

I’m relating the Dirichlet-form bracket to the eigenvalue and particle density. After scaling the fluctuation by √N and time by 1/λ, I’m examining concentration under the uniform fixed-particle stationary law, using weighted-energy bounds.

I’m using a weighted edge sum for the quadratic variation. Its total weight is tied to \(N\lambda\), while a complete-graph exchange inequality bounds variance through weighted vertex degrees, yielding concentration when no vertex dominates.

I’m distinguishing exact state reconstruction from meaningful asymptotic compression. A single eigenmode can generically identify finite configurations, so I’m considering coarse quantization or multiple modes to obtain genuine information reduction without assuming local equilibrium.

I’m moving beyond stationary marginals: equilibrium supplies exact sampling structure, while bounded-density or entropy-controlled starts may extend the martingale argument. Delocalized low modes, small jumps, and spread edge energy support an OU limit.

Formulated a limit theorem by bounding spectral bracket concentration and information loss

### Assistant · `7b019b5e-63da-42f1-9cc1-e0b68f03875f` · 2026-11-14 11:58 AM CT · text

I’ll work in the symmetric exclusion process with heterogeneous edge rates. First I’ll check whether a selected eigenmode actually loses information. Then I’ll derive the exact fluctuation generator, and test whether the resulting stochastic limit remains predictive when the microscopic state is not at equilibrium.

### Assistant · `7e1498a4-c471-4321-935e-826f5a6f3a1c` · 2026-11-14 11:58 AM CT · text

_[empty]_

### Tool · `7c512961-dfd9-4778-b9f2-bfae3b7cd3de` · 2026-11-14 11:58 AM CT

The output of this plugin was redacted.

### Tool · `2ed48c25-46d6-4601-a3e8-7b0d0084e972` · 2026-11-14 11:58 AM CT

The output of this plugin was redacted.

### Assistant · `740e129a-17d7-445c-9efe-fb2a11aed69b` · 2026-11-14 11:59 AM CT · thoughts

I’m deriving a quantitative OU approximation for the rescaled eigenmode. Stationarity gives bracket concentration, while bounded-density initial laws preserve the estimate; coarse quantization then yields genuine asymptotic information loss and approximate Markov behavior.

I’m comparing configurations with nearly identical low-mode values but different active-edge densities. Alternating and paired patterns can produce distinct quadratic variations, showing that macroscopic eigenmodes alone need not determine dynamics for arbitrary microscopic starts.

I’m refining the conclusion: delocalized modes can yield OU limits after bracket averaging, while localized slow modes can produce telegraph-like limits. Thus spectral selection may produce different closed macroscopic laws, depending on localization and time-scale separation.

Established approximate Markovity, tested microscopic dependence, and identified universality regimes

### Assistant · `ce24ffba-a64d-4741-af35-6d511a878939` · 2026-11-14 12:01 PM CT · text

_[empty]_

### Tool · `73113a2f-72e7-4464-83f8-0f88fa3557a2` · 2026-11-14 12:01 PM CT

The output of this plugin was redacted.

### Assistant · `ef4fe8dc-1faf-4841-9a62-c2e220670fd1` · 2026-11-14 12:01 PM CT · thoughts

I’m separating two regimes: delocalized modes support Gaussian OU behavior through bracket averaging, whereas localized slow modes can retain discrete telegraph dynamics. The spectrum alone doesn’t determine the macroscopic law; localization and mixing scales matter.

Contrasted limiting laws

### Assistant · `53b8b242-38fe-4e24-9259-00c71bad3923` · 2026-11-14 12:01 PM CT · thoughts

Searched 17 websites

### Assistant · `3a719e7f-67fd-45ab-97e5-fd0db7826b71` · 2026-11-14 12:01 PM CT · text

The quadratic-variation bound is exact: for a Laplacian eigenvector normalized by \(N^{-1}\sum_i v_i^2=1\), the normalized density mode has \(\Gamma\leq\lambda_N/N\). After the fluctuation and time rescalings, however, that bound is order one—not vanishing. For bounded heterogeneous rates on a path, I can prove that the random quadratic variation concentrates, producing nonzero Gaussian noise without assuming local equilibrium for arbitrary initial configurations.

### Assistant · `d211ac02-8f5e-492c-84dc-d08da444aa58` · 2026-11-14 12:01 PM CT · text

_[empty]_

### Tool · `b4fa4afb-2466-4359-86fe-e9a8e38305e2` · 2026-11-14 12:01 PM CT

The output of this plugin was redacted.

### Assistant · `3fe9a2f0-be9c-4ffe-82b6-f85d4bdeee9f` · 2026-11-14 12:01 PM CT · text

_[empty]_

### Assistant · `7d9635b4-0c6d-4c6c-8f2c-955f9fbd1ac0` · 2026-11-14 12:01 PM CT · thoughts

I’m separating assumptions from conclusions: canonical equilibrium is established exactly, while broader initial ensembles need density control. I’ll state delocalized OU and localized telegraph regimes, then identify the conditions distinguishing them.

I’m bounding the eigenvector’s amplitude and edge increments for uniformly elliptic paths. These estimates make the weighted bracket energy spread across many edges, giving variance decay under the fixed-particle equilibrium law.

I’m extending the path calculation to graph eigenmodes. Delocalized coordinates, small jumps, and dispersed edge energy imply Gaussian equilibrium fluctuations and OU behavior; quantization then provides genuine asymptotic compression.

Organized theorem, derived path estimates, and generalized criterion

### Assistant · `0574b830-8b5f-4118-8c33-87c4bdbd0ae8` · 2026-11-14 12:03 PM CT · thoughts

Searched 3 websites

### Assistant · `c20beb73-7dba-4ee4-accd-1f29f90bef4e` · 2026-11-14 12:03 PM CT · code

```unknown
import numpy as np
from scipy.linalg import eigh_tridiagonal
def check(N):
    c=0.6 + 1.7*(np.arange(N-1)*np.sqrt(2)%1)
    d=np.r_[c[0],c[:-1]+c[1:],c[-1]]
    w,v=eigh_tridiagonal(d,-c, select='i',select_range=(0,1))
    lam=w[1]; phi=v[:,1]*np.sqrt(N)
    if phi[0]<phi[-1]:phi=-phi
    rho=.5
    alt=np.zeros(N);alt[::2]=1
    k=N//2
    sums=np.convolve(phi, np.ones(k), 'valid')
    start=np.argmin(abs(sums))
    blk=np.zeros(N);blk[start:start+k]=1
    weights=c*np.diff(phi)**2
    W=weights.sum()
    def stats(eta):
        return np.dot(phi,eta)/np.sqrt(N), np.dot(weights,np.diff(eta)**2)/W
    return lam, max(abs(phi)),max(abs(np.diff(phi))),stats(alt),stats(blk),start, max(np.r_[weights[0],weights[:-1]+weights[1:],weights[-1]])/W
for n in [20,50,100,200]:
    print(n,check(n))

```

Also saved as `record/code/t003_0131_c20beb73.unknown`.

### Tool · `a9c2ba45-8ae0-4fd6-8c79-3dc63d86d646` · 2026-11-14 12:03 PM CT

{"content_type": "execution_output", "text": "20 (np.float64(0.032057411624443206), np.float64(1.473958281003457), np.float64(0.33781742155448097), (np.float64(0.15257288368984187), np.float64(1.0)), (np.float64(-0.06953914493582049), np.float64(0.07162152068217406)), np.int64(5), np.float64(0.2236835808020307))\n50 (np.float64(0.004927610193173767), np.float64(1.405982789597468), np.float64(0.1714944606390676), (np.float64(0.09543920178529512), np.float64(1.0000000000000002)), (np.float64(-0.12102722196791155), np.float64(0.03179626902142808)), np.int64(13), np.float64(0.10716288446293594))\n100 (np.float64(0.001255095426771202), np.float64(1.4231503138815653), np.float64(0.08457475641981799), (np.float64(0.07027115938135889), np.float64(1.0)), (np.float64(-0.03795522747841984), np.float64(0.013200330967785204)), np.int64(25), np.float64(0.05467272432430487))\n200 (np.float64(0.0003121854809289126), np.float64(1.418423190374768), np.float64(0.04597528911837685), (np.float64(0.04945318624440612), np.float64(1.0)), (np.float64(0.01337753620157921), np.float64(0.009188361343225133)), np.int64(50), np.float64(0.030356314737616345))\n"}

Also saved as `record/tool_outputs/t003_0132_a9c2ba45.txt`.

### Assistant · `a9c832d7-1cd4-485f-94b5-01c4ce491c3e` · 2026-11-14 12:03 PM CT · thoughts

Corrected damped convolution bounds and spectral checks

### Assistant · `e7fe7fe2-a642-49b6-988a-0039140bcb6a` · 2026-11-14 12:03 PM CT · text

The output of this plugin was redacted.

### Tool · `39dd8e63-f11f-4c0d-96c4-31ed3198b26b` · 2026-11-14 12:03 PM CT

The output of this plugin was redacted.

### Assistant · `baa0e778-aa98-42ec-8dcb-682fb80c0a0a` · 2026-11-14 12:03 PM CT · text

The output of this plugin was redacted.

### Tool · `2e7e822a-e2d2-4a78-b396-7cf05956c44f` · 2026-11-14 12:03 PM CT

The output of this plugin was redacted.

### Assistant · `0e8120b7-e3e6-4552-bd99-bded8a8a0987` · 2026-11-14 12:03 PM CT · text

The output of this plugin was redacted.

### Tool · `d559ae64-69fd-434f-bc3c-2a27e44ef19f` · 2026-11-14 12:03 PM CT

The output of this plugin was redacted.

### Assistant · `b9d0c20c-a77a-480b-9b09-36851ca67277` · 2026-11-14 12:04 PM CT · thoughts

I’m formulating a sufficient OU-limit theorem for delocalized low modes, with bracket concentration proved by exchangeable sampling. I’m also checking sharp failure modes from localized modes, bottlenecks, and unrestricted microscopic initial states.

Refined the theorem

### Assistant · `d7238f12-99e0-4de1-936b-eb815dfa5568` · 2026-11-14 12:05 PM CT · thoughts

Evaluated spectral fluctuation limits, literature, and OU obstructions

### Assistant · `06371c6b-aec4-473a-bef6-32de5138ce89` · 2026-11-14 12:05 PM CT · text

I found a stronger form of sufficiency than convergence of the fluctuation process: after explicitly quantizing the selected spectral mode, one can bound the error in its conditional future law given its entire observed past. The bound is uniform over prediction horizons, in an averaged sense under a stated class of initial laws. The same proof shows exactly why no comparable claim can hold uniformly over all microscopic configurations.

### Assistant · `defb28dd-0861-44ad-83dc-6047d01a26be` · 2026-11-14 12:06 PM CT · thoughts

I’m organizing this around a delocalized slow eigenmode: under equilibrium-like initial laws, its rescaled dynamics converge to OU, while localized modes produce non-Gaussian limits. I’m also separating generator-level obstructions from finite-time claims.

I’m formulating a rigorous spectral-compression result: a delocalized slow mode yields an approximate OU predictor under bounded-density initial laws, while localized modes and unrestricted microstates reveal sharp limitations.

Formulated and consolidated the theorem

### Assistant · `85be3242-c480-4e9f-a9c2-61834de8fcb1` · 2026-11-14 12:07 PM CT · reasoning_recap

Worked for 12m 1s

### Assistant · `236f1bb7-afd9-4753-806b-6720fd7496e3` · 2026-11-14 12:02 PM CT · text

# Scaling Sufficiency — Investigation III
## Dynamically selected stochastic closure in conservative interacting systems

**Principal finding:** A natural interacting system can select a genuinely information-compressing observable whose *entire stochastic future* becomes approximately autonomous, without microscopic synchronization or exact finite-system lumpability.

I can establish this for symmetric exclusion on paths with arbitrary heterogeneous edge rates bounded uniformly above and below. No spatial reflection symmetry, translation invariance, or homogeneous conductance is needed.

The mechanism requires more than a slow eigenmode:

\[
\boxed{
\begin{gathered}
\text{Dynamically selected spectral mode}\\
+\ \text{delocalized microscopic jump activity}\\
+\ \text{controlled initial statistical ensemble}\\
\Longrightarrow\\
\text{nondegenerate autonomous stochastic limit}.
\end{gathered}
}
\]

The resulting law is an Ornstein–Uhlenbeck diffusion, with both its drift and noise coefficient determined by the microscopic generator and conserved particle density.

There is also a sharp obstruction: **the same selected observable cannot support a uniformly valid fluctuation generator over all microscopic initial states.** Hidden occupation arrangements can produce different noise strengths even when the collective observable agrees asymptotically.

The equilibrium fluctuation limit itself is established-style mathematics. Ornstein–Uhlenbeck fluctuation limits for exclusion processes, including systems with heterogeneous conductances, have substantial prior art. <Cite refs={["turn794029search6","turn794029search0"]}/>

The value of this investigation is a precise proof of when the generator-selected observable really compresses information, a quantitative finite-horizon prediction guarantee, and an explicit account of what obstructs extending it to unrestricted microscopic states.

---

## 1. First correction: one coordinate need not discard any information

Let \(\Omega_{N,k}\) be the configurations of \(k\) indistinguishable particles on \(N\) sites.

For a graph-Laplacian eigenvector \(v=(v_1,\ldots,v_N)\), consider

\[
F_v(\eta)=\sum_{i=1}^N v_i\eta_i.
\]

The fact that \(F_v\) is scalar does **not** imply that it is an information-losing projection.

If

\[
\sum_{i\in A}v_i\ne\sum_{i\in B}v_i
\]

for every distinct pair of \(k\)-element subsets \(A,B\), then \(F_v\) is injective on the entire microscopic configuration space.

It encodes every configuration into a single real number.

An exact Markovian law for such a scalar is merely the original microscopic process with its states relabeled.

This is a genuine defect in treating coordinate count as information count.

For example, with one particle on a three-site path, the first nonconstant Laplacian eigenvector has three distinct entries. The scalar \(F_v\) identifies the particle's position exactly. It is one-dimensional but contains all microscopic state information.

The same issue can occur in larger particle sectors. With heterogeneous real-valued eigenvector entries, distinct subset sums need not coincide.

Therefore the relevant questions are not merely how many real coordinates an observable uses, but whether it actually identifies microscopic states, how many distinguishable macrostates remain at specified precision, and whether those discarded distinctions influence future observable probabilities.

The theorem developed below uses an explicitly many-to-one observable and supplies a quantitative information bound.

---

## 2. The exact carré-du-champ calculation

Consider symmetric exclusion on a finite connected weighted graph with generator

\[
(\mathcal L_N f)(\eta)=
\sum_{\{i,j\}\in E_N}c_{ij}
\bigl[f(\eta^{ij})-f(\eta)\bigr].
\]

Here \(\eta_i\in\{0,1\}\), \(\sum_i\eta_i=k_N\), and \(\eta^{ij}\) swaps the occupations of sites \(i,j\).

Let \(v_N\) be a nonconstant eigenvector of the weighted graph Laplacian,

\[
L_Nv_N=\lambda_Nv_N,
\]

normalized by

\[
\sum_i v_N(i)=0,\qquad
\frac1N\sum_i v_N(i)^2=1.
\]

Define the normalized density mode

\[
m_N(\eta)=\frac1N\sum_i v_N(i)\eta_i.
\]

Its drift closes exactly:

\[
\boxed{\mathcal L_Nm_N=-\lambda_Nm_N.}
\tag{1}
\]

Use the convention

\[
\Gamma_N(f)=\mathcal L_N(f^2)-2f\mathcal L_Nf.
\]

For a pure-jump process,

\[
\Gamma_N(f)(\eta)
=
\sum_{\{i,j\}}c_{ij}
\bigl[f(\eta^{ij})-f(\eta)\bigr]^2.
\]

An exchange changes the mode by

\[
m_N(\eta^{ij})-m_N(\eta)
=
\frac{(v_N(j)-v_N(i))(\eta_i-\eta_j)}{N}.
\]

Consequently,

\[
\boxed{
\Gamma_N(m_N)(\eta)=
\frac1{N^2}
\sum_{\{i,j\}\in E_N}
c_{ij}(v_N(i)-v_N(j))^2
(\eta_i-\eta_j)^2.
}
\tag{2}
\]

The spectral identity

\[
\sum_{\{i,j\}}c_{ij}(v_N(i)-v_N(j))^2
=
N\lambda_N
\]

immediately yields

\[
\boxed{
0\le\Gamma_N(m_N)(\eta)
\le\frac{\lambda_N}{N}.
}
\tag{3}
\]

This holds **pointwise for every microscopic configuration**, on every connected weighted graph. No statistical assumption is involved.

It is the proposed quadratic-variation bound, with the normalization and constants made explicit.

### Finite-horizon generator closure

For \(g\in C_b^3(\mathbb R)\), Taylor expansion of \(g(m_N)\) gives

\[
\mathcal L_N(g\circ m_N)
=
-\lambda_Nm_Ng'(m_N)
+
\frac12\Gamma_N(m_N)g''(m_N)+R_N,
\]

where

\[
\boxed{
|R_N|
\le
\frac{\|g'''\|_\infty}{6}
\frac{\lambda_N}{N}
\max_{\{i,j\}\in E_N}
\frac{|v_N(i)-v_N(j)|}{N}.
}
\tag{4}
\]

In particular,

\[
\left|
\mathcal L_N(g\circ m_N)
+\lambda_Nm_Ng'(m_N)
\right|
\le
\frac{\lambda_N}{2N}\|g''\|_\infty+|R_N|.
\]

On the natural relaxation-time scale \(t/\lambda_N\), the deterministic approximation \(\dot m=-m\) therefore has a second-order generator error of order \(N^{-1}\), plus the Taylor remainder.

The martingale decomposition is

\[
m_N(\eta_t)
=
m_N(\eta_0)
-\lambda_N\int_0^t m_N(\eta_s)\,ds
+M_N(t),
\]

with

\[
\langle M_N\rangle_t
=
\int_0^t\Gamma_N(m_N)(\eta_s)\,ds.
\]

Doob's inequality and (3) give the explicit bound

\[
\boxed{
\mathbb E\left[
\sup_{0\le t\le T/\lambda_N}
\left|
m_N(\eta_t)-e^{-\lambda_Nt}m_N(\eta_0)
\right|^2
\right]
\le\frac4N
}
\]

after interpreting the difference through the exponentially damped martingale convolution; more conservatively, a direct unweighted martingale estimate gives \(4T/N\), with the same vanishing order on any fixed rescaled horizon.

The essential conclusion is that normalized-density fluctuations vanish.

But that is not yet a stochastic macroscopic theory.

---

## 3. The crucial rescaling: the noise does not disappear

Define the fluctuation-scale observable

\[
\boxed{
F_N=\sqrt N\,m_N
=
\frac1{\sqrt N}\sum_i v_N(i)
\left(\eta_i-\frac{k_N}{N}\right).
}
\tag{5}
\]

Observe the process on relaxation time:

\[
X_N(t)=F_N(\eta_{t/\lambda_N}).
\]

Then its drift is

\[
\mathcal G_NF_N=-F_N,
\qquad
\mathcal G_N=\frac{\mathcal L_N}{\lambda_N}.
\]

Its carré-du-champ is

\[
\boxed{
a_N(\eta)
:=
\Gamma_{\mathcal G_N}(F_N)(\eta)
=
\frac1{N\lambda_N}
\sum_{\{i,j\}}c_{ij}(v_N(i)-v_N(j))^2
(\eta_i-\eta_j)^2.
}
\tag{6}
\]

Importantly,

\[
0\le a_N(\eta)\le1.
\]

The original density noise was \(O(N^{-1})\) in quadratic variation over a relaxation time. Multiplication by \(\sqrt N\) makes it order one.

So a potentially nontrivial diffusion survives.

The question is no longer whether the noise is small. It is whether its random intensity becomes predictable from the reduced state—or, more restrictively, converges to a deterministic coefficient.

That is where microscopic correlations enter.

## 4. The principal theorem: information-compressing stochastic sufficiency

I will first give a general criterion, then verify its hypotheses for heterogeneous interacting paths.

### Theorem — Spectral-mode stochastic closure under delocalization

Let \(G_N\) be a sequence of connected weighted graphs with \(N\) vertices. Run symmetric exclusion with \(k_N\) particles, where

\[
\rho_N=\frac{k_N}{N}\to\rho\in(0,1).
\]

Let \((\lambda_N,v_N)\) be a normalized nonconstant graph-Laplacian eigenpair as above. Define

\[
w_{ij}=c_{ij}(v_N(i)-v_N(j))^2,
\]

\[
W_N=\sum_{\{i,j\}}w_{ij}=N\lambda_N,
\qquad
b_i=\sum_{j:\{i,j\}\in E_N}w_{ij}.
\]

Assume

\[
\boxed{
\ell_N:=\frac{\max_i b_i}{W_N}\to0
}
\tag{7}
\]

and

\[
\boxed{
d_N:=
\frac{\max_{\{i,j\}\in E_N}|v_N(i)-v_N(j)|}{\sqrt N}
\to0.
}
\tag{8}
\]

The first condition says no single microscopic site controls a macroscopic fraction of the mode's exchange energy.

The second says individual exchange events make vanishingly small changes to the fluctuation-scale observable.

Let \(\mu_N\) be the uniform measure on all \(k_N\)-particle configurations.

Then the following hold.

**A. Concentration of stochastic activity.** The scaled quadratic variation satisfies

\[
\boxed{
\mathbb E_{\mu_N}a_N
=
\alpha_N
:=
\frac{2k_N(N-k_N)}{N(N-1)}
\longrightarrow2\rho(1-\rho),
}
\tag{9}
\]

and

\[
\boxed{
\operatorname{Var}_{\mu_N}(a_N)
\le
\ell_N+\frac2N.
}
\tag{10}
\]

**B. Predictive closure with an error bound.** Let \(K_t\) be the transition semigroup of

\[
\boxed{
dX_t=-X_t\,dt+\sqrt{2\chi}\,dB_t,
\qquad
\chi=\rho(1-\rho).
}
\tag{11}
\]

For every \(g\in C_b^3(\mathbb R)\),

\[
\begin{aligned}
&\sup_{t\ge0}
\mathbb E_{\mu_N}
\left|
\mathbb E_{\eta_0}\big[g(X_N(t))\big]
-(K_tg)(F_N(\eta_0))
\right|\\
&\quad\le
\frac{\|g''\|_\infty}{4}
\left(
\sqrt{\ell_N+\frac2N}
+|\alpha_N-2\chi|
\right)
+
\frac{\|g'''\|_\infty}{18}d_N.
\end{aligned}
\tag{12}
\]

Here \(\mathbb E_{\eta_0}\) is conditional expectation given the complete microscopic initial state.

This is an averaged error bound on the **full conditional law of the future scalar observable**, tested against smooth functions. It is not just a conditional-mean estimate.

**C. Stochastic limit.** If the initial distributions \(\nu_N\) satisfy

\[
\frac{d\nu_N}{d\mu_N}\le C
\]

for a constant independent of \(N\), and \(F_N(\eta_0)\) converges in law, then \(X_N\) converges on each fixed time interval to the diffusion (11), with the corresponding limiting initial law.

At stationarity, provided the eigenvector satisfies the standard finite-population Lindeberg condition

\[
\frac{\max_i|v_N(i)|}{\sqrt N}\to0,
\]

the limit is the stationary Ornstein–Uhlenbeck process.

The stochastic limit is nondegenerate because \(0<\rho<1\).

### Proof of quadratic-variation concentration

This is the mathematical step that allows microscopic correlations to disappear from the selected mode's stochastic dynamics.

Write

\[
S_N(\eta)=\sum_{\{i,j\}}w_{ij}(\eta_i-\eta_j)^2,
\qquad a_N=\frac{S_N}{W_N}.
\]

Under \(\mu_N\), the occupations are a uniform sample of \(k_N\) occupied sites.

For two distinct sites,

\[
\mathbb E_{\mu_N}(\eta_i-\eta_j)^2
=
\frac{2k_N(N-k_N)}{N(N-1)}.
\]

This proves (9) exactly.

For the variance, consider exchanging two arbitrary sites \(i,j\). Only terms involving those sites can change, giving

\[
|S_N(\eta^{ij})-S_N(\eta)|\le b_i+b_j.
\]

The Bernoulli–Laplace chain on the complete graph with exchange rate \(1/N\) per edge has spectral gap one. Its Poincaré inequality gives

\[
\operatorname{Var}_{\mu_N}(S_N)
\le
\frac1{2N}\sum_{i<j}(b_i+b_j)^2.
\]

Since \(\sum_i b_i=2W_N\),

\[
\sum_{i<j}(b_i+b_j)^2
=
(N-2)\sum_i b_i^2+4W_N^2.
\]

Using

\[
\sum_i b_i^2\le2W_N\max_i b_i
\]

and dividing by \(W_N^2\) yields (10).

This argument requires no independence of neighboring occupations and no assumed local-equilibrium approximation.

It exploits the exactly known invariant measure supplied by conservation and reversible exchange.

### Proof of the predictive error

For a smooth function \(g\), the scaled microscopic generator acts as

\[
\mathcal G_N(g\circ F_N)
=
-F_Ng'(F_N)
+\frac12a_Ng''(F_N)+R_N,
\]

with

\[
|R_N|\le\frac{d_N}{6}\|g'''\|_\infty.
\]

The proposed limit generator is

\[
(\mathcal Ag)(x)=-xg'(x)+\chi g''(x).
\]

Hence

\[
\big|
\mathcal G_N(g\circ F_N)-(\mathcal Ag)\circ F_N
\big|
\le
\frac12|a_N-2\chi|\|g''\|_\infty
+\frac{d_N}{6}\|g'''\|_\infty.
\]

The OU semigroup satisfies

\[
\|(K_tg)^{(r)}\|_\infty
\le e^{-rt}\|g^{(r)}\|_\infty,
\qquad r=1,2,3.
\]

Apply Dynkin's formula to the backward test function \(K_{t-s}g\), average over the invariant measure, use (10), and integrate the exponential derivative bounds.

This gives (12).

The time-uniform estimate is possible because the limit semigroup contracts derivatives. It does not imply a uniform pathwise coupling of the microscopic and OU processes.

The martingale functional limit follows from vanishing jump sizes, convergence of integrated quadratic variation, and uniqueness of the OU martingale problem. These are classical martingale-limit arguments.

**Correction to the earlier maximal estimate:** the stated constants \(4/N\) and \(4T/N\) for the supremum of the exponentially damped microscopic martingale error were too small. A valid direct bound, on rescaled time \(0\le t\le T\), is

\[
\mathbb E\sup_{0\le t\le T}
|m_N(\eta_{t/\lambda_N})-e^{-t}m_N(\eta_0)|^2
\le
\frac{2(e^{2T}-1)}N.
\]

At a single fixed time \(t\), the sharper bound is \((1-e^{-2t})/(2N)\). Neither correction changes the fluctuation theorem.

---

## 5. Establishing the assumptions for generic heterogeneous interactions

Take a path of \(N\) sites with completely arbitrary edge rates

\[
\boxed{
0<c_-\le c_i\le c_+<\infty.
}
\tag{13}
\]

The sequence \(c_i\) need not be periodic, smooth, symmetric, or generated by a stationary random environment.

Choose the first nonconstant eigenvector of the weighted path Laplacian.

This is a dynamical selection: it is the slowest nonconstant mode in the natural linear occupation-observable space, and the spectral-gap theorem of Caputo, Liggett, and Richthammer guarantees that its eigenvalue equals the full exclusion process's relaxation spectral gap. <Cite ref="turn111109search48"/>

On a weighted path, this graph eigenvector is unique up to sign. Its qualitative oscillation properties follow from discrete Sturm theory. <Cite ref="turn111109search49"/>

Standard Rayleigh bounds give

\[
\frac{C_1}{N^2}\le\lambda_N\le\frac{C_2}{N^2},
\]

with constants depending only on \(c_-,c_+\).

The eigenvector energy satisfies

\[
\sum_{i=1}^{N-1}(v_N(i+1)-v_N(i))^2
\le\frac{N\lambda_N}{c_-}
=O(N^{-1}).
\]

By Cauchy–Schwarz and the zero-mean normalization,

\[
\|v_N\|_\infty=O(1).
\]

There is a stronger bound on the individual gradients. Summing the eigenvalue equation from site \(1\) through site \(i\) gives

\[
\boxed{
c_i(v_N(i)-v_N(i+1))
=
\lambda_N\sum_{j=1}^i v_N(j).
}
\]

Therefore

\[
\max_i|v_N(i+1)-v_N(i)|=O(N^{-1}).
\]

It follows that

\[
w_i=O(N^{-2}),
\qquad
W_N=N\lambda_N=\Theta(N^{-1}),
\]

and hence

\[
\boxed{
\ell_N=O(N^{-1}),
\qquad
d_N=O(N^{-3/2}).
}
\tag{14}
\]

All the hypotheses of the theorem are therefore established uniformly for this heterogeneous class.

Taking \(k_N=\lfloor\rho N\rfloor\) gives the concrete prediction error

\[
\boxed{
\sup_{t\ge0}
\mathbb E_{\mu_N}
\left|
\mathbb E_{\eta_0}g(X_N(t))
-(K_tg)(F_N(\eta_0))
\right|
\le C_gN^{-1/2}.
}
\tag{15}
\]

There is no geometric collapse, microscopic synchronization, or specially imposed collective symmetry.

The macroscopic stochastic law is selected by the generator's first slow occupation mode and by the statistical self-averaging of its exchange activity.

---

## 6. Making the selected observable genuinely information-compressing

The raw eigenmode \(F_N\) may still be injective. We must explicitly resolve this problem.

Choose a resolution

\[
\delta_N=N^{-1/4}
\]

and quantize the fluctuation coordinate:

\[
Q_{\delta_N}(x)=
\delta_N\left\lfloor\frac{x}{\delta_N}\right\rfloor.
\]

Now define the compact-valued macroscopic observable

\[
\boxed{
Z_N(\eta)
=
\tanh\!\left(Q_{\delta_N}(F_N(\eta))\right).
}
\tag{16}
\]

The nonlinear map \(\tanh\) compactifies the coordinate; the quantization is what actually loses information.

Because \(\|v_N\|_\infty=O(1)\),

\[
|F_N(\eta)|=O(\sqrt N)
\]

uniformly over microscopic configurations.

Therefore the number of distinguishable macrostates is at most

\[
\boxed{
|Z_N(\Omega_{N,k_N})|=O(N^{3/4}).
}
\]

By comparison, the microscopic state count is

\[
|\Omega_{N,k_N}|=\binom{N}{k_N},
\]

which grows exponentially.

At the uniform equilibrium,

\[
H(\eta)=\log_2\binom{N}{k_N}
=
Nh_2(\rho)+O(\log N),
\]

where \(h_2\) denotes binary entropy.

But

\[
H(Z_N)\le\frac34\log_2N+O(1).
\]

Consequently,

\[
\boxed{
H(\eta\mid Z_N)
\ge
Nh_2(\rho)-O(\log N).
}
\tag{17}
\]

Almost all microscopic configuration information has genuinely been discarded.

Yet the stochastic future of \(Z_N\) is approximately predictable.

### The compact limiting law

Let \(X_t\) satisfy (11), and set \(Z_t=\tanh X_t\).

Itô's formula gives

\[
\boxed{
\begin{aligned}
dZ_t={}&-(1-Z_t^2)
\bigl[\operatorname{artanh}(Z_t)+2\chi Z_t\bigr]dt\\
&+\sqrt{2\chi}(1-Z_t^2)dB_t.
\end{aligned}
}
\tag{18}
\]

This is a nondegenerate diffusion on the interior of the compact interval \([-1,1]\). The endpoint coefficients extend continuously to zero, permitting an absorbing-endpoint Feller extension; trajectories starting in the interior do not reach those endpoints in finite time.

Both drift and stochastic fluctuations are closed functions of the current macroscopic state.

The compactification is a coordinate choice, not a newly generated spatial geometry. The meaningful result is the information-losing selection and its autonomous stochastic law.

### Predictive sufficiency conditional on observed history

Let \(\mathscr H_s^N\) contain the entire history of the quantized macroscopic observation through rescaled time \(s\).

Let \(S_t\) denote the transition semigroup of (18).

If the microscopic initial law satisfies

\[
d\nu_N/d\mu_N\le C,
\]

then for every \(g\in C^3([-1,1])\),

\[
\boxed{
\sup_{s,t\ge0}
\mathbb E_{\nu_N}
\left|
\mathbb E_{\nu_N}
[g(Z_N(s+t))\mid\mathscr H_s^N]
-(S_tg)(Z_N(s))
\right|
\le C_g\bigl(N^{-1/2}+\delta_N\bigr).
}
\tag{19}
\]

Here \(Z_N(t)\) denotes the quantized observation of the time-rescaled microscopic process.

To prove this, apply (15) to \(h=g\circ\tanh\), condition first on the complete microscopic state at time \(s\), and then on the observed history. The density bound persists at time \(s\) because the microscopic Markov semigroup preserves \(\mu_N\) and contracts \(L^\infty\) densities.

Finally, \(\tanh\) is Lipschitz, and the OU semigroup contracts Lipschitz constants. Quantizing both the current and future observations introduces at most \(2\|g'\|_\infty\delta_N\) additional error.

Thus (19) establishes more than convergence of one-time marginals:

**The observed history asymptotically supplies no extra predictive advantage over the current compressed state, for smooth future tests and in the stated averaged sense.**

The entire finite-resolution observation process approaches a genuine Markov diffusion.

This is a quantitative, information-theoretic and probabilistic sufficiency statement.

It is not exact finite-\(N\) lumpability, and the bound is not uniform over every microscopic initial state or every individual low-probability observed history.

---

## 7. The obstruction: the same collective coordinate can conceal radically different stochastic activity

We now attack the result by removing its statistical initial-condition restriction.

Fix a weighted path with rates satisfying (13), take even \(N\), and put \(k_N=N/2\).

Let \(v_N\) be the first nonconstant eigenvector, oriented so that its entries decrease along the path.

Consider two deterministic configurations.

<box gap={3}>
  <box gap={1}>
    **Configuration A — Alternating occupations**

    <row gap="4px">
      {#each Array.from({length:16},(_,i)=>i) as i}
        <box key={i} flex="1" height="24px" background={i%2===0?"#2077b5":"surface-tertiary"} radius="2xs"/>
      {/each}
    </row>
    <caption>One occupied site, then one vacant site, repeated</caption>
  </box>
  <box gap={1}>
    **Configuration B — A contiguous half-filled block**

    <row gap="4px">
      {#each Array.from({length:16},(_,i)=>i) as i}
        <box key={i} flex="1" height="24px" background={i>=4&&i<12?"#2077b5":"surface-tertiary"} radius="2xs"/>
      {/each}
    </row>
    <caption>Illustrative centered block; the exact location can be chosen to match the spectral coordinate asymptotically</caption>
  </box>
</box>

Both configurations can be chosen so that

\[
F_N(A_N)\to0,\qquad F_N(B_N)\to0.
\]

For the alternating state, this follows from the bounded variation and zero mean of the monotone eigenvector.

For the contiguous block, slide an interval of \(N/2\) occupied sites along the path. Its eigenvector sum changes monotonically from positive to negative, in increments bounded by \(2\|v_N\|_\infty\). One placement therefore has total eigenvector sum \(O(1)\), giving \(F_N=O(N^{-1/2})\).

Despite these asymptotically identical collective states, their instantaneous stochastic activities are radically different.

Every edge separates unlike occupations in the alternating state. Hence

\[
\boxed{a_N(A_N)=1.}
\tag{20}
\]

The contiguous block has at most two occupied–vacant boundaries. Since each edge energy is \(O(N^{-2})\) and \(W_N=\Theta(N^{-1})\),

\[
\boxed{a_N(B_N)=O(N^{-1})\to0.}
\tag{21}
\]

Thus the same macroscopic coordinate \(F_N\to0\) is compatible with two different limiting noise intensities:

\[
\boxed{1\quad\text{versus}\quad0.}
\]

For the smooth test function \(g(x)=x^2\), the rescaled microscopic generator satisfies

\[
\mathcal G_N(F_N^2)=-2F_N^2+a_N.
\]

It therefore has different limits along these two sequences of states.

**There is no continuous one-dimensional limiting generator whose pointwise generator action is correct uniformly over every microscopic configuration.**

This is a rigorous obstruction.

It does not, by itself, rule out convergence of finite-horizon predictions from these particular initial configurations: the alternating state's short-range correlations might relax on microscopic timescales. Establishing or refuting that stronger claim requires controlling their evolution, not just their initial quadratic variation.

The theorem (19) avoids this obstruction by controlling the statistical weight of such exceptional configurations rather than asserting that they do not exist.

### Numerical verification with heterogeneous rates

For illustration, I computed the weighted eigenvectors for paths with rates

\[
c_i=0.6+1.7\{i\sqrt2\},
\]

where braces denote fractional part, and constructed the alternating and best-matched contiguous-block configurations.

| \(N\) | \(F_N\), alternating | \(F_N\), block | \(a_N\), alternating | \(a_N\), block |
|---:|---:|---:|---:|---:|
| 20 | 0.153 | −0.070 | 1.000 | 0.072 |
| 50 | 0.095 | −0.121 | 1.000 | 0.032 |
| 100 | 0.070 | −0.038 | 1.000 | 0.013 |
| 200 | 0.049 | 0.013 | 1.000 | 0.009 |

The calculation supports the exact asymptotic proof. Neither the proof nor the discrepancy depends on homogeneous exchange rates.

---

## 8. Why delocalization matters: a bottleneck counterexample

Bounded heterogeneity is not a cosmetic condition.

Consider a path where the first edge has conductance

\[
c_1=N^{-5},
\]

while all remaining edge rates lie between two fixed positive constants.

The first site is connected extremely weakly to the remaining \(N-1\) sites.

The first nonconstant Laplacian eigenvector now becomes localized. Up to normalization and a vanishing error, it approaches

\[
v_N\approx
\left(
\sqrt{N-1},
-\frac1{\sqrt{N-1}},
\ldots,
-\frac1{\sqrt{N-1}}
\right).
\]

This follows from the variational bound \(\lambda_N=O(N^{-5})\) and the fact that fluctuations within the strongly connected remaining path cost energy on the larger \(N^{-2}\) scale.

Consequently,

\[
F_N(\eta)
=
\frac1{\sqrt N}\sum_i v_N(i)(\eta_i-\rho_N)
\approx\eta_1-\rho_N.
\]

Under the uniform stationary measure, \(\eta_1\) is Bernoulli with parameter \(\rho_N\).

Therefore,

\[
F_N\Longrightarrow \operatorname{Bernoulli}(\rho)-\rho,
\]

a two-point distribution—not a Gaussian.

The mode remains dynamically selected as the slowest relaxation mode, but its amplitude is concentrated on one microscopic site. Its stochastic fluctuations cannot have the stationary OU limit established above.

This is an especially useful counterexample because it shows that **spectral separation and conservation do not themselves guarantee Gaussian or diffusion-type predictive geometry**.

The small eigenvalue can represent a delocalized collective fluctuation, or it can represent a single nearly isolated microscopic degree of freedom.

The spectrum alone does not distinguish those possibilities. Eigenvector localization and exchange-energy distribution do.

Slow-bond effects and changes in exclusion fluctuation limits are well established; this particular argument is an elementary localized-mode obstruction, not a claim of a new universality class. <Cite refs={["turn794029search6","turn794029search11"]}/>

---

## 9. What is established, and what is not

The investigation now supports the following distinctions.

| Finding | Mathematical status |
|---|---|
| A scalar eigenmode can encode the full microscopic configuration | Elementary, rigorously established |
| \(\Gamma_N(m_N)\le\lambda_N/N\) | Exact identity and inequality |
| Random fluctuation intensity concentrates under (7) | Proved here using a standard Poincaré argument |
| Bounded-rate heterogeneous paths satisfy the sufficient conditions | Proved |
| Selected fluctuation mode converges to OU dynamics | Established-style equilibrium fluctuation theory; independently supported by the calculations above |
| Explicit quantization loses extensive microscopic information | Proved |
| Quantized observable has approximately Markovian conditional predictions under bounded-density priors | Derived with an explicit smooth-test error bound |
| Same macrostate can conceal order-one differences in instantaneous stochastic activity | Proved by the alternating/block construction |
| Conservation and a slow eigenvalue alone force stochastic sufficiency | False; localized bottleneck counterexample |
| A general necessary-and-sufficient criterion for generator-selected predictive stochastic variables | Not established |

The relevant literature already includes equilibrium fluctuation limits for exclusion processes with random conductances, by Jara and collaborators, and work by van Ginkel and Redig establishing generalized OU fluctuations on compact Riemannian manifolds. <Cite refs={["turn794029search6","turn794029search0"]}/>

The spectral-gap equality enabling canonical mode selection is the established Caputo–Liggett–Richthammer theorem. <Cite ref="turn111109search48"/>

The explicit quantitative conditional-sufficiency formulation and entropy calculation above are deductions of this investigation. I have not established that they are unpublished.

There is an important conceptual limitation: the conclusion relies on a class of initial laws dominated by canonical equilibrium. This hypothesis is proved sufficient, but it is not proved minimal. It excludes arbitrary large-scale nonequilibrium profiles and certain highly correlated deterministic configurations.

It would be inaccurate to say the mathematics has derived local equilibrium for all initial states.

---

## 10. The deeper result and the remaining obstruction

We can now state the strongest principle that survives the adversarial tests.

An exact spectral eigenfunction guarantees closure of one conditional expectation. It does not guarantee stochastic sufficiency.

For stochastic sufficiency, the dynamically selected mode must also have sufficiently small individual jumps and a predictable accumulated carré-du-champ.

The distinction can be summarized precisely:

\[
\boxed{
\begin{aligned}
\text{Drift closure:}\quad
&\mathcal L_NF_N=-\lambda_NF_N,\\[3pt]
\text{Stochastic closure:}\quad
&\int_0^t\Gamma_{\mathcal G_N}(F_N)(\eta_s)\,ds
\ \longrightarrow\ 2\chi t,\\[3pt]
\text{Information reduction:}\quad
&H(\eta\mid Z_N)=\Theta(N),\\[3pt]
\text{Predictive sufficiency:}\quad
&\mathbb E[g(Z_N(s+t))\mid\mathscr H_s^N]
\approx(S_tg)(Z_N(s)).
\end{aligned}
}
\]

These four conditions can hold simultaneously in a natural, conservative, heterogeneous interacting system.

The system does not need to collapse spatially or cease microscopic motion. Its effective variable is selected by its relaxation generator, while the collective noise is generated by the accumulation of many microscopic exchanges.

But the alternating/block counterexample reveals why this cannot simply be extended to arbitrary microscopic initial conditions: **the noise coefficient is a functional of microscopic correlations that the selected slow eigenmode does not determine.**

To go further, one must prove a replacement principle: unresolved microscopic correlations must either become functions of the selected collective state, or average out on the prediction timescale.

For the bounded-density equilibrium class, the theorem obtains that replacement directly through concentration under an invariant measure. For unrestricted nonequilibrium initial conditions, that argument is unavailable.

### The single next decisive mathematical obstacle

The remaining problem is not proving another OU fluctuation limit.

It is identifying dynamical conditions that guarantee *conditional* self-averaging of stochastic activity from a large class of initial ensembles, while still allowing the generator—not a predefined macroscopic density profile—to select the collective coordinates.

That requires separating two distinct mechanisms:

- Fast unresolved modes whose influence washes out before the selected variable changes appreciably.
- Slow unresolved modes whose correlations remain dynamically relevant and must be included in the predictive state.

The decisive missing object is therefore a **controlled predictive spectral subalgebra**, not merely a spectral subspace: a small family of generator-selected observables whose products and carré-du-champ interactions become conditionally closed on their own values.

What is now proved is that this phenomenon is possible, quantitatively and with genuine information loss, under natural statistical hypotheses. What remains unproved is that the hypotheses can themselves be derived dynamically for sufficiently broad microscopic initial states.

That is where the next substantive theorem would have to operate.

**Which boundary should the next proof attack?** <FollowUp value="Beyond equilibrium" query="Continue the investigation by trying to prove dynamically selected stochastic sufficiency for conservative interacting systems from broad nonequilibrium initial states, deriving conditional correlation replacement rather than assuming near-equilibrium initial laws. Seek one rigorous theorem or obstruction."/> <FollowUp value="Minimality of closure" query="Investigate whether carré-du-champ self-averaging, jump delocalization, and observable information compression are necessary as well as sufficient for dynamically selected autonomous stochastic limits. Find the sharpest counterexample or characterization."/>

## In the record, not shown

### assistant · `57fe0f11-6a0c-4da0-949a-647c68a631a2` · 2026-11-14 11:55 AM CT · model_editable_context

_[empty]_

### system · `cefd1d6b-5fa4-49f1-b506-b17936fb4c16` · 2026-11-14 11:55 AM CT · text

_[empty]_

### system · `428be283-a9dd-4ceb-907d-aeb7f208ff76` · 2026-11-14 11:55 AM CT · text

_[empty]_

### system · `4e302647-afe4-44d8-8370-bc6566a6a0e7` · 2026-11-14 11:55 AM CT · text

_[empty]_

### system · `210942f1-2a4b-4cdc-8cbe-f51a58fd74df` · 2026-11-14 11:55 AM CT · text

_[empty]_

### assistant · `8b9916ca-307a-4471-9ea1-708ad0feca72` · 2026-11-14 12:02 PM CT · text

# Scaling Sufficiency — Investigation III
## Dynamically selected stochastic closure in conservative interacting systems

**Principal finding:** A natural interacting system can select a genuinely information-compressing observable whose *entire stochastic future* becomes approximately autonomous, without microscopic synchronization or exact finite-system lumpability.

I can establish this for symmetric exclusion on paths with arbitrary heterogeneous edge rates bounded uniformly above and below. No spatial reflection symmetry, translation invariance, or homogeneous conductance is needed.

The mechanism requires more than a slow eigenmode:

\[
\boxed{
\begin{gathered}
\text{Dynamically selected spectral mode}\\
+\ \text{delocalized microscopic jump activity}\\
+\ \text{controlled initial statistical ensemble}\\
\Longrightarrow\\
\text{nondegenerate autonomous stochastic limit}.
\end{gathered}
}
\]

The resulting law is an Ornstein–Uhlenbeck diffusion, with both its drift and noise coefficient determined by the microscopic generator and conserved particle density.

There is also a sharp obstruction: **the same selected observable cannot support a uniformly valid fluctuation generator over all microscopic initial states.** Hidden occupation arrangements can produce different noise strengths even when the collective observable agrees asymptotically.

The equilibrium fluctuation limit itself is established-style mathematics. Ornstein–Uhlenbeck fluctuation limits for exclusion processes, including systems with heterogeneous conductances, have substantial prior art. <Cite refs={["turn794029search6","turn794029search0"]}/>

The value of this investigation is a precise proof of when the generator-selected observable really compresses information, a quantitative finite-horizon prediction guarantee, and an explicit account of what obstructs extending it to unrestricted microscopic states.

---

## 1. First correction: one coordinate need not discard any information

Let \(\Omega_{N,k}\) be the configurations of \(k\) indistinguishable particles on \(N\) sites.

For a graph-Laplacian eigenvector \(v=(v_1,\ldots,v_N)\), consider

\[
F_v(\eta)=\sum_{i=1}^N v_i\eta_i.
\]

The fact that \(F_v\) is scalar does **not** imply that it is an information-losing projection.

If

\[
\sum_{i\in A}v_i\ne\sum_{i\in B}v_i
\]

for every distinct pair of \(k\)-element subsets \(A,B\), then \(F_v\) is injective on the entire microscopic configuration space.

It encodes every configuration into a single real number.

An exact Markovian law for such a scalar is merely the original microscopic process with its states relabeled.

This is a genuine defect in treating coordinate count as information count.

For example, with one particle on a three-site path, the first nonconstant Laplacian eigenvector has three distinct entries. The scalar \(F_v\) identifies the particle's position exactly. It is one-dimensional but contains all microscopic state information.

The same issue can occur in larger particle sectors. With heterogeneous real-valued eigenvector entries, distinct subset sums need not coincide.

Therefore the relevant questions are not merely how many real coordinates an observable uses, but whether it actually identifies microscopic states, how many distinguishable macrostates remain at specified precision, and whether those discarded distinctions influence future observable probabilities.

The theorem developed below uses an explicitly many-to-one observable and supplies a quantitative information bound.

---

## 2. The exact carré-du-champ calculation

Consider symmetric exclusion on a finite connected weighted graph with generator

\[
(\mathcal L_N f)(\eta)=
\sum_{\{i,j\}\in E_N}c_{ij}
\bigl[f(\eta^{ij})-f(\eta)\bigr].
\]

Here \(\eta_i\in\{0,1\}\), \(\sum_i\eta_i=k_N\), and \(\eta^{ij}\) swaps the occupations of sites \(i,j\).

Let \(v_N\) be a nonconstant eigenvector of the weighted graph Laplacian,

\[
L_Nv_N=\lambda_Nv_N,
\]

normalized by

\[
\sum_i v_N(i)=0,\qquad
\frac1N\sum_i v_N(i)^2=1.
\]

Define the normalized density mode

\[
m_N(\eta)=\frac1N\sum_i v_N(i)\eta_i.
\]

Its drift closes exactly:

\[
\boxed{\mathcal L_Nm_N=-\lambda_Nm_N.}
\tag{1}
\]

Use the convention

\[
\Gamma_N(f)=\mathcal L_N(f^2)-2f\mathcal L_Nf.
\]

For a pure-jump process,

\[
\Gamma_N(f)(\eta)
=
\sum_{\{i,j\}}c_{ij}
\bigl[f(\eta^{ij})-f(\eta)\bigr]^2.
\]

An exchange changes the mode by

\[
m_N(\eta^{ij})-m_N(\eta)
=
\frac{(v_N(j)-v_N(i))(\eta_i-\eta_j)}{N}.
\]

Consequently,

\[
\boxed{
\Gamma_N(m_N)(\eta)=
\frac1{N^2}
\sum_{\{i,j\}\in E_N}
c_{ij}(v_N(i)-v_N(j))^2
(\eta_i-\eta_j)^2.
}
\tag{2}
\]

The spectral identity

\[
\sum_{\{i,j\}}c_{ij}(v_N(i)-v_N(j))^2
=
N\lambda_N
\]

immediately yields

\[
\boxed{
0\le\Gamma_N(m_N)(\eta)
\le\frac{\lambda_N}{N}.
}
\tag{3}
\]

This holds **pointwise for every microscopic configuration**, on every connected weighted graph. No statistical assumption is involved.

It is the proposed quadratic-variation bound, with the normalization and constants made explicit.

### Finite-horizon generator closure

For \(g\in C_b^3(\mathbb R)\), Taylor expansion of \(g(m_N)\) gives

\[
\mathcal L_N(g\circ m_N)
=
-\lambda_Nm_Ng'(m_N)
+
\frac12\Gamma_N(m_N)g''(m_N)+R_N,
\]

where

\[
\boxed{
|R_N|
\le
\frac{\|g'''\|_\infty}{6}
\frac{\lambda_N}{N}
\max_{\{i,j\}\in E_N}
\frac{|v_N(i)-v_N(j)|}{N}.
}
\tag{4}
\]

In particular,

\[
\left|
\mathcal L_N(g\circ m_N)
+\lambda_Nm_Ng'(m_N)
\right|
\le
\frac{\lambda_N}{2N}\|g''\|_\infty+|R_N|.
\]

On the natural relaxation-time scale \(t/\lambda_N\), the deterministic approximation \(\dot m=-m\) therefore has a second-order generator error of order \(N^{-1}\), plus the Taylor remainder.

The martingale decomposition is

\[
m_N(\eta_t)
=
m_N(\eta_0)
-\lambda_N\int_0^t m_N(\eta_s)\,ds
+M_N(t),
\]

with

\[
\langle M_N\rangle_t
=
\int_0^t\Gamma_N(m_N)(\eta_s)\,ds.
\]

Doob's inequality and (3) give the explicit bound

\[
\boxed{
\mathbb E\left[
\sup_{0\le t\le T/\lambda_N}
\left|
m_N(\eta_t)-e^{-\lambda_Nt}m_N(\eta_0)
\right|^2
\right]
\le\frac4N
}
\]

after interpreting the difference through the exponentially damped martingale convolution; more conservatively, a direct unweighted martingale estimate gives \(4T/N\), with the same vanishing order on any fixed rescaled horizon.

The essential conclusion is that normalized-density fluctuations vanish.

But that is not yet a stochastic macroscopic theory.

---

## 3. The crucial rescaling: the noise does not disappear

Define the fluctuation-scale observable

\[
\boxed{
F_N=\sqrt N\,m_N
=
\frac1{\sqrt N}\sum_i v_N(i)
\left(\eta_i-\frac{k_N}{N}\right).
}
\tag{5}
\]

Observe the process on relaxation time:

\[
X_N(t)=F_N(\eta_{t/\lambda_N}).
\]

Then its drift is

\[
\mathcal G_NF_N=-F_N,
\qquad
\mathcal G_N=\frac{\mathcal L_N}{\lambda_N}.
\]

Its carré-du-champ is

\[
\boxed{
a_N(\eta)
:=
\Gamma_{\mathcal G_N}(F_N)(\eta)
=
\frac1{N\lambda_N}
\sum_{\{i,j\}}c_{ij}(v_N(i)-v_N(j))^2
(\eta_i-\eta_j)^2.
}
\tag{6}
\]

Importantly,

\[
0\le a_N(\eta)\le1.
\]

The original density noise was \(O(N^{-1})\) in quadratic variation over a relaxation time. Multiplication by \(\sqrt N\) makes it order one.

So a potentially nontrivial diffusion survives.

The question is no longer whether the noise is small. It is whether its random intensity becomes predictable from the reduced state—or, more restrictively, converges to a deterministic coefficient.

That is where microscopic correlations enter.



### assistant · `ff85d0f7-f462-4526-9354-0e03a070cfba` · 2026-11-14 12:03 PM CT · text

_[empty]_

### assistant · `b30c956b-f136-47bd-b743-0cc55f237fb3` · 2026-11-14 12:03 PM CT · text

_[empty]_

### tool · `42d58cc3-a8b7-4d8d-a283-9dc50fbf5bef` · 2026-11-14 12:03 PM CT · text

The output of this plugin was redacted.

### assistant · `4199722c-609c-4f93-b9f8-9c45224301c6` · 2026-11-14 12:07 PM CT · text

## 4. The principal theorem: information-compressing stochastic sufficiency

I will first give a general criterion, then verify its hypotheses for heterogeneous interacting paths.

### Theorem — Spectral-mode stochastic closure under delocalization

Let \(G_N\) be a sequence of connected weighted graphs with \(N\) vertices. Run symmetric exclusion with \(k_N\) particles, where

\[
\rho_N=\frac{k_N}{N}\to\rho\in(0,1).
\]

Let \((\lambda_N,v_N)\) be a normalized nonconstant graph-Laplacian eigenpair as above. Define

\[
w_{ij}=c_{ij}(v_N(i)-v_N(j))^2,
\]

\[
W_N=\sum_{\{i,j\}}w_{ij}=N\lambda_N,
\qquad
b_i=\sum_{j:\{i,j\}\in E_N}w_{ij}.
\]

Assume

\[
\boxed{
\ell_N:=\frac{\max_i b_i}{W_N}\to0
}
\tag{7}
\]

and

\[
\boxed{
d_N:=
\frac{\max_{\{i,j\}\in E_N}|v_N(i)-v_N(j)|}{\sqrt N}
\to0.
}
\tag{8}
\]

The first condition says no single microscopic site controls a macroscopic fraction of the mode's exchange energy.

The second says individual exchange events make vanishingly small changes to the fluctuation-scale observable.

Let \(\mu_N\) be the uniform measure on all \(k_N\)-particle configurations.

Then the following hold.

**A. Concentration of stochastic activity.** The scaled quadratic variation satisfies

\[
\boxed{
\mathbb E_{\mu_N}a_N
=
\alpha_N
:=
\frac{2k_N(N-k_N)}{N(N-1)}
\longrightarrow2\rho(1-\rho),
}
\tag{9}
\]

and

\[
\boxed{
\operatorname{Var}_{\mu_N}(a_N)
\le
\ell_N+\frac2N.
}
\tag{10}
\]

**B. Predictive closure with an error bound.** Let \(K_t\) be the transition semigroup of

\[
\boxed{
dX_t=-X_t\,dt+\sqrt{2\chi}\,dB_t,
\qquad
\chi=\rho(1-\rho).
}
\tag{11}
\]

For every \(g\in C_b^3(\mathbb R)\),

\[
\begin{aligned}
&\sup_{t\ge0}
\mathbb E_{\mu_N}
\left|
\mathbb E_{\eta_0}\big[g(X_N(t))\big]
-(K_tg)(F_N(\eta_0))
\right|\\
&\quad\le
\frac{\|g''\|_\infty}{4}
\left(
\sqrt{\ell_N+\frac2N}
+|\alpha_N-2\chi|
\right)
+
\frac{\|g'''\|_\infty}{18}d_N.
\end{aligned}
\tag{12}
\]

Here \(\mathbb E_{\eta_0}\) is conditional expectation given the complete microscopic initial state.

This is an averaged error bound on the **full conditional law of the future scalar observable**, tested against smooth functions. It is not just a conditional-mean estimate.

**C. Stochastic limit.** If the initial distributions \(\nu_N\) satisfy

\[
\frac{d\nu_N}{d\mu_N}\le C
\]

for a constant independent of \(N\), and \(F_N(\eta_0)\) converges in law, then \(X_N\) converges on each fixed time interval to the diffusion (11), with the corresponding limiting initial law.

At stationarity, provided the eigenvector satisfies the standard finite-population Lindeberg condition

\[
\frac{\max_i|v_N(i)|}{\sqrt N}\to0,
\]

the limit is the stationary Ornstein–Uhlenbeck process.

The stochastic limit is nondegenerate because \(0<\rho<1\).

### Proof of quadratic-variation concentration

This is the mathematical step that allows microscopic correlations to disappear from the selected mode's stochastic dynamics.

Write

\[
S_N(\eta)=\sum_{\{i,j\}}w_{ij}(\eta_i-\eta_j)^2,
\qquad a_N=\frac{S_N}{W_N}.
\]

Under \(\mu_N\), the occupations are a uniform sample of \(k_N\) occupied sites.

For two distinct sites,

\[
\mathbb E_{\mu_N}(\eta_i-\eta_j)^2
=
\frac{2k_N(N-k_N)}{N(N-1)}.
\]

This proves (9) exactly.

For the variance, consider exchanging two arbitrary sites \(i,j\). Only terms involving those sites can change, giving

\[
|S_N(\eta^{ij})-S_N(\eta)|\le b_i+b_j.
\]

The Bernoulli–Laplace chain on the complete graph with exchange rate \(1/N\) per edge has spectral gap one. Its Poincaré inequality gives

\[
\operatorname{Var}_{\mu_N}(S_N)
\le
\frac1{2N}\sum_{i<j}(b_i+b_j)^2.
\]

Since \(\sum_i b_i=2W_N\),

\[
\sum_{i<j}(b_i+b_j)^2
=
(N-2)\sum_i b_i^2+4W_N^2.
\]

Using

\[
\sum_i b_i^2\le2W_N\max_i b_i
\]

and dividing by \(W_N^2\) yields (10).

This argument requires no independence of neighboring occupations and no assumed local-equilibrium approximation.

It exploits the exactly known invariant measure supplied by conservation and reversible exchange.

### Proof of the predictive error

For a smooth function \(g\), the scaled microscopic generator acts as

\[
\mathcal G_N(g\circ F_N)
=
-F_Ng'(F_N)
+\frac12a_Ng''(F_N)+R_N,
\]

with

\[
|R_N|\le\frac{d_N}{6}\|g'''\|_\infty.
\]

The proposed limit generator is

\[
(\mathcal Ag)(x)=-xg'(x)+\chi g''(x).
\]

Hence

\[
\big|
\mathcal G_N(g\circ F_N)-(\mathcal Ag)\circ F_N
\big|
\le
\frac12|a_N-2\chi|\|g''\|_\infty
+\frac{d_N}{6}\|g'''\|_\infty.
\]

The OU semigroup satisfies

\[
\|(K_tg)^{(r)}\|_\infty
\le e^{-rt}\|g^{(r)}\|_\infty,
\qquad r=1,2,3.
\]

Apply Dynkin's formula to the backward test function \(K_{t-s}g\), average over the invariant measure, use (10), and integrate the exponential derivative bounds.

This gives (12).

The time-uniform estimate is possible because the limit semigroup contracts derivatives. It does not imply a uniform pathwise coupling of the microscopic and OU processes.

The martingale functional limit follows from vanishing jump sizes, convergence of integrated quadratic variation, and uniqueness of the OU martingale problem. These are classical martingale-limit arguments.

**Correction to the earlier maximal estimate:** the stated constants \(4/N\) and \(4T/N\) for the supremum of the exponentially damped microscopic martingale error were too small. A valid direct bound, on rescaled time \(0\le t\le T\), is

\[
\mathbb E\sup_{0\le t\le T}
|m_N(\eta_{t/\lambda_N})-e^{-t}m_N(\eta_0)|^2
\le
\frac{2(e^{2T}-1)}N.
\]

At a single fixed time \(t\), the sharper bound is \((1-e^{-2t})/(2N)\). Neither correction changes the fluctuation theorem.

---

## 5. Establishing the assumptions for generic heterogeneous interactions

Take a path of \(N\) sites with completely arbitrary edge rates

\[
\boxed{
0<c_-\le c_i\le c_+<\infty.
}
\tag{13}
\]

The sequence \(c_i\) need not be periodic, smooth, symmetric, or generated by a stationary random environment.

Choose the first nonconstant eigenvector of the weighted path Laplacian.

This is a dynamical selection: it is the slowest nonconstant mode in the natural linear occupation-observable space, and the spectral-gap theorem of Caputo, Liggett, and Richthammer guarantees that its eigenvalue equals the full exclusion process's relaxation spectral gap. <Cite ref="turn111109search48"/>

On a weighted path, this graph eigenvector is unique up to sign. Its qualitative oscillation properties follow from discrete Sturm theory. <Cite ref="turn111109search49"/>

Standard Rayleigh bounds give

\[
\frac{C_1}{N^2}\le\lambda_N\le\frac{C_2}{N^2},
\]

with constants depending only on \(c_-,c_+\).

The eigenvector energy satisfies

\[
\sum_{i=1}^{N-1}(v_N(i+1)-v_N(i))^2
\le\frac{N\lambda_N}{c_-}
=O(N^{-1}).
\]

By Cauchy–Schwarz and the zero-mean normalization,

\[
\|v_N\|_\infty=O(1).
\]

There is a stronger bound on the individual gradients. Summing the eigenvalue equation from site \(1\) through site \(i\) gives

\[
\boxed{
c_i(v_N(i)-v_N(i+1))
=
\lambda_N\sum_{j=1}^i v_N(j).
}
\]

Therefore

\[
\max_i|v_N(i+1)-v_N(i)|=O(N^{-1}).
\]

It follows that

\[
w_i=O(N^{-2}),
\qquad
W_N=N\lambda_N=\Theta(N^{-1}),
\]

and hence

\[
\boxed{
\ell_N=O(N^{-1}),
\qquad
d_N=O(N^{-3/2}).
}
\tag{14}
\]

All the hypotheses of the theorem are therefore established uniformly for this heterogeneous class.

Taking \(k_N=\lfloor\rho N\rfloor\) gives the concrete prediction error

\[
\boxed{
\sup_{t\ge0}
\mathbb E_{\mu_N}
\left|
\mathbb E_{\eta_0}g(X_N(t))
-(K_tg)(F_N(\eta_0))
\right|
\le C_gN^{-1/2}.
}
\tag{15}
\]

There is no geometric collapse, microscopic synchronization, or specially imposed collective symmetry.

The macroscopic stochastic law is selected by the generator's first slow occupation mode and by the statistical self-averaging of its exchange activity.

---

## 6. Making the selected observable genuinely information-compressing

The raw eigenmode \(F_N\) may still be injective. We must explicitly resolve this problem.

Choose a resolution

\[
\delta_N=N^{-1/4}
\]

and quantize the fluctuation coordinate:

\[
Q_{\delta_N}(x)=
\delta_N\left\lfloor\frac{x}{\delta_N}\right\rfloor.
\]

Now define the compact-valued macroscopic observable

\[
\boxed{
Z_N(\eta)
=
\tanh\!\left(Q_{\delta_N}(F_N(\eta))\right).
}
\tag{16}
\]

The nonlinear map \(\tanh\) compactifies the coordinate; the quantization is what actually loses information.

Because \(\|v_N\|_\infty=O(1)\),

\[
|F_N(\eta)|=O(\sqrt N)
\]

uniformly over microscopic configurations.

Therefore the number of distinguishable macrostates is at most

\[
\boxed{
|Z_N(\Omega_{N,k_N})|=O(N^{3/4}).
}
\]

By comparison, the microscopic state count is

\[
|\Omega_{N,k_N}|=\binom{N}{k_N},
\]

which grows exponentially.

At the uniform equilibrium,

\[
H(\eta)=\log_2\binom{N}{k_N}
=
Nh_2(\rho)+O(\log N),
\]

where \(h_2\) denotes binary entropy.

But

\[
H(Z_N)\le\frac34\log_2N+O(1).
\]

Consequently,

\[
\boxed{
H(\eta\mid Z_N)
\ge
Nh_2(\rho)-O(\log N).
}
\tag{17}
\]

Almost all microscopic configuration information has genuinely been discarded.

Yet the stochastic future of \(Z_N\) is approximately predictable.

### The compact limiting law

Let \(X_t\) satisfy (11), and set \(Z_t=\tanh X_t\).

Itô's formula gives

\[
\boxed{
\begin{aligned}
dZ_t={}&-(1-Z_t^2)
\bigl[\operatorname{artanh}(Z_t)+2\chi Z_t\bigr]dt\\
&+\sqrt{2\chi}(1-Z_t^2)dB_t.
\end{aligned}
}
\tag{18}
\]

This is a nondegenerate diffusion on the interior of the compact interval \([-1,1]\). The endpoint coefficients extend continuously to zero, permitting an absorbing-endpoint Feller extension; trajectories starting in the interior do not reach those endpoints in finite time.

Both drift and stochastic fluctuations are closed functions of the current macroscopic state.

The compactification is a coordinate choice, not a newly generated spatial geometry. The meaningful result is the information-losing selection and its autonomous stochastic law.

### Predictive sufficiency conditional on observed history

Let \(\mathscr H_s^N\) contain the entire history of the quantized macroscopic observation through rescaled time \(s\).

Let \(S_t\) denote the transition semigroup of (18).

If the microscopic initial law satisfies

\[
d\nu_N/d\mu_N\le C,
\]

then for every \(g\in C^3([-1,1])\),

\[
\boxed{
\sup_{s,t\ge0}
\mathbb E_{\nu_N}
\left|
\mathbb E_{\nu_N}
[g(Z_N(s+t))\mid\mathscr H_s^N]
-(S_tg)(Z_N(s))
\right|
\le C_g\bigl(N^{-1/2}+\delta_N\bigr).
}
\tag{19}
\]

Here \(Z_N(t)\) denotes the quantized observation of the time-rescaled microscopic process.

To prove this, apply (15) to \(h=g\circ\tanh\), condition first on the complete microscopic state at time \(s\), and then on the observed history. The density bound persists at time \(s\) because the microscopic Markov semigroup preserves \(\mu_N\) and contracts \(L^\infty\) densities.

Finally, \(\tanh\) is Lipschitz, and the OU semigroup contracts Lipschitz constants. Quantizing both the current and future observations introduces at most \(2\|g'\|_\infty\delta_N\) additional error.

Thus (19) establishes more than convergence of one-time marginals:

**The observed history asymptotically supplies no extra predictive advantage over the current compressed state, for smooth future tests and in the stated averaged sense.**

The entire finite-resolution observation process approaches a genuine Markov diffusion.

This is a quantitative, information-theoretic and probabilistic sufficiency statement.

It is not exact finite-\(N\) lumpability, and the bound is not uniform over every microscopic initial state or every individual low-probability observed history.

---

## 7. The obstruction: the same collective coordinate can conceal radically different stochastic activity

We now attack the result by removing its statistical initial-condition restriction.

Fix a weighted path with rates satisfying (13), take even \(N\), and put \(k_N=N/2\).

Let \(v_N\) be the first nonconstant eigenvector, oriented so that its entries decrease along the path.

Consider two deterministic configurations.

<box gap={3}>
  <box gap={1}>
    **Configuration A — Alternating occupations**

    <row gap="4px">
      {#each Array.from({length:16},(_,i)=>i) as i}
        <box key={i} flex="1" height="24px" background={i%2===0?"#2077b5":"surface-tertiary"} radius="2xs"/>
      {/each}
    </row>
    <caption>One occupied site, then one vacant site, repeated</caption>
  </box>
  <box gap={1}>
    **Configuration B — A contiguous half-filled block**

    <row gap="4px">
      {#each Array.from({length:16},(_,i)=>i) as i}
        <box key={i} flex="1" height="24px" background={i>=4&&i<12?"#2077b5":"surface-tertiary"} radius="2xs"/>
      {/each}
    </row>
    <caption>Illustrative centered block; the exact location can be chosen to match the spectral coordinate asymptotically</caption>
  </box>
</box>

Both configurations can be chosen so that

\[
F_N(A_N)\to0,\qquad F_N(B_N)\to0.
\]

For the alternating state, this follows from the bounded variation and zero mean of the monotone eigenvector.

For the contiguous block, slide an interval of \(N/2\) occupied sites along the path. Its eigenvector sum changes monotonically from positive to negative, in increments bounded by \(2\|v_N\|_\infty\). One placement therefore has total eigenvector sum \(O(1)\), giving \(F_N=O(N^{-1/2})\).

Despite these asymptotically identical collective states, their instantaneous stochastic activities are radically different.

Every edge separates unlike occupations in the alternating state. Hence

\[
\boxed{a_N(A_N)=1.}
\tag{20}
\]

The contiguous block has at most two occupied–vacant boundaries. Since each edge energy is \(O(N^{-2})\) and \(W_N=\Theta(N^{-1})\),

\[
\boxed{a_N(B_N)=O(N^{-1})\to0.}
\tag{21}
\]

Thus the same macroscopic coordinate \(F_N\to0\) is compatible with two different limiting noise intensities:

\[
\boxed{1\quad\text{versus}\quad0.}
\]

For the smooth test function \(g(x)=x^2\), the rescaled microscopic generator satisfies

\[
\mathcal G_N(F_N^2)=-2F_N^2+a_N.
\]

It therefore has different limits along these two sequences of states.

**There is no continuous one-dimensional limiting generator whose pointwise generator action is correct uniformly over every microscopic configuration.**

This is a rigorous obstruction.

It does not, by itself, rule out convergence of finite-horizon predictions from these particular initial configurations: the alternating state's short-range correlations might relax on microscopic timescales. Establishing or refuting that stronger claim requires controlling their evolution, not just their initial quadratic variation.

The theorem (19) avoids this obstruction by controlling the statistical weight of such exceptional configurations rather than asserting that they do not exist.

### Numerical verification with heterogeneous rates

For illustration, I computed the weighted eigenvectors for paths with rates

\[
c_i=0.6+1.7\{i\sqrt2\},
\]

where braces denote fractional part, and constructed the alternating and best-matched contiguous-block configurations.

| \(N\) | \(F_N\), alternating | \(F_N\), block | \(a_N\), alternating | \(a_N\), block |
|---:|---:|---:|---:|---:|
| 20 | 0.153 | −0.070 | 1.000 | 0.072 |
| 50 | 0.095 | −0.121 | 1.000 | 0.032 |
| 100 | 0.070 | −0.038 | 1.000 | 0.013 |
| 200 | 0.049 | 0.013 | 1.000 | 0.009 |

The calculation supports the exact asymptotic proof. Neither the proof nor the discrepancy depends on homogeneous exchange rates.

---

## 8. Why delocalization matters: a bottleneck counterexample

Bounded heterogeneity is not a cosmetic condition.

Consider a path where the first edge has conductance

\[
c_1=N^{-5},
\]

while all remaining edge rates lie between two fixed positive constants.

The first site is connected extremely weakly to the remaining \(N-1\) sites.

The first nonconstant Laplacian eigenvector now becomes localized. Up to normalization and a vanishing error, it approaches

\[
v_N\approx
\left(
\sqrt{N-1},
-\frac1{\sqrt{N-1}},
\ldots,
-\frac1{\sqrt{N-1}}
\right).
\]

This follows from the variational bound \(\lambda_N=O(N^{-5})\) and the fact that fluctuations within the strongly connected remaining path cost energy on the larger \(N^{-2}\) scale.

Consequently,

\[
F_N(\eta)
=
\frac1{\sqrt N}\sum_i v_N(i)(\eta_i-\rho_N)
\approx\eta_1-\rho_N.
\]

Under the uniform stationary measure, \(\eta_1\) is Bernoulli with parameter \(\rho_N\).

Therefore,

\[
F_N\Longrightarrow \operatorname{Bernoulli}(\rho)-\rho,
\]

a two-point distribution—not a Gaussian.

The mode remains dynamically selected as the slowest relaxation mode, but its amplitude is concentrated on one microscopic site. Its stochastic fluctuations cannot have the stationary OU limit established above.

This is an especially useful counterexample because it shows that **spectral separation and conservation do not themselves guarantee Gaussian or diffusion-type predictive geometry**.

The small eigenvalue can represent a delocalized collective fluctuation, or it can represent a single nearly isolated microscopic degree of freedom.

The spectrum alone does not distinguish those possibilities. Eigenvector localization and exchange-energy distribution do.

Slow-bond effects and changes in exclusion fluctuation limits are well established; this particular argument is an elementary localized-mode obstruction, not a claim of a new universality class. <Cite refs={["turn794029search6","turn794029search11"]}/>

---

## 9. What is established, and what is not

The investigation now supports the following distinctions.

| Finding | Mathematical status |
|---|---|
| A scalar eigenmode can encode the full microscopic configuration | Elementary, rigorously established |
| \(\Gamma_N(m_N)\le\lambda_N/N\) | Exact identity and inequality |
| Random fluctuation intensity concentrates under (7) | Proved here using a standard Poincaré argument |
| Bounded-rate heterogeneous paths satisfy the sufficient conditions | Proved |
| Selected fluctuation mode converges to OU dynamics | Established-style equilibrium fluctuation theory; independently supported by the calculations above |
| Explicit quantization loses extensive microscopic information | Proved |
| Quantized observable has approximately Markovian conditional predictions under bounded-density priors | Derived with an explicit smooth-test error bound |
| Same macrostate can conceal order-one differences in instantaneous stochastic activity | Proved by the alternating/block construction |
| Conservation and a slow eigenvalue alone force stochastic sufficiency | False; localized bottleneck counterexample |
| A general necessary-and-sufficient criterion for generator-selected predictive stochastic variables | Not established |

The relevant literature already includes equilibrium fluctuation limits for exclusion processes with random conductances, by Jara and collaborators, and work by van Ginkel and Redig establishing generalized OU fluctuations on compact Riemannian manifolds. <Cite refs={["turn794029search6","turn794029search0"]}/>

The spectral-gap equality enabling canonical mode selection is the established Caputo–Liggett–Richthammer theorem. <Cite ref="turn111109search48"/>

The explicit quantitative conditional-sufficiency formulation and entropy calculation above are deductions of this investigation. I have not established that they are unpublished.

There is an important conceptual limitation: the conclusion relies on a class of initial laws dominated by canonical equilibrium. This hypothesis is proved sufficient, but it is not proved minimal. It excludes arbitrary large-scale nonequilibrium profiles and certain highly correlated deterministic configurations.

It would be inaccurate to say the mathematics has derived local equilibrium for all initial states.

---

## 10. The deeper result and the remaining obstruction

We can now state the strongest principle that survives the adversarial tests.

An exact spectral eigenfunction guarantees closure of one conditional expectation. It does not guarantee stochastic sufficiency.

For stochastic sufficiency, the dynamically selected mode must also have sufficiently small individual jumps and a predictable accumulated carré-du-champ.

The distinction can be summarized precisely:

\[
\boxed{
\begin{aligned}
\text{Drift closure:}\quad
&\mathcal L_NF_N=-\lambda_NF_N,\\[3pt]
\text{Stochastic closure:}\quad
&\int_0^t\Gamma_{\mathcal G_N}(F_N)(\eta_s)\,ds
\ \longrightarrow\ 2\chi t,\\[3pt]
\text{Information reduction:}\quad
&H(\eta\mid Z_N)=\Theta(N),\\[3pt]
\text{Predictive sufficiency:}\quad
&\mathbb E[g(Z_N(s+t))\mid\mathscr H_s^N]
\approx(S_tg)(Z_N(s)).
\end{aligned}
}
\]

These four conditions can hold simultaneously in a natural, conservative, heterogeneous interacting system.

The system does not need to collapse spatially or cease microscopic motion. Its effective variable is selected by its relaxation generator, while the collective noise is generated by the accumulation of many microscopic exchanges.

But the alternating/block counterexample reveals why this cannot simply be extended to arbitrary microscopic initial conditions: **the noise coefficient is a functional of microscopic correlations that the selected slow eigenmode does not determine.**

To go further, one must prove a replacement principle: unresolved microscopic correlations must either become functions of the selected collective state, or average out on the prediction timescale.

For the bounded-density equilibrium class, the theorem obtains that replacement directly through concentration under an invariant measure. For unrestricted nonequilibrium initial conditions, that argument is unavailable.

### The single next decisive mathematical obstacle

The remaining problem is not proving another OU fluctuation limit.

It is identifying dynamical conditions that guarantee *conditional* self-averaging of stochastic activity from a large class of initial ensembles, while still allowing the generator—not a predefined macroscopic density profile—to select the collective coordinates.

That requires separating two distinct mechanisms:

- Fast unresolved modes whose influence washes out before the selected variable changes appreciably.
- Slow unresolved modes whose correlations remain dynamically relevant and must be included in the predictive state.

The decisive missing object is therefore a **controlled predictive spectral subalgebra**, not merely a spectral subspace: a small family of generator-selected observables whose products and carré-du-champ interactions become conditionally closed on their own values.

What is now proved is that this phenomenon is possible, quantitatively and with genuine information loss, under natural statistical hypotheses. What remains unproved is that the hypotheses can themselves be derived dynamically for sufficiently broad microscopic initial states.

That is where the next substantive theorem would have to operate.

**Which boundary should the next proof attack?** <FollowUp value="Beyond equilibrium" query="Continue the investigation by trying to prove dynamically selected stochastic sufficiency for conservative interacting systems from broad nonequilibrium initial states, deriving conditional correlation replacement rather than assuming near-equilibrium initial laws. Seek one rigorous theorem or obstruction."/> <FollowUp value="Minimality of closure" query="Investigate whether carré-du-champ self-averaging, jump delocalization, and observable information compression are necessary as well as sufficient for dynamically selected autonomous stochastic limits. Find the sharpest counterexample or characterization."/>
