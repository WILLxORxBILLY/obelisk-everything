# Obelisk and Graph, Wall, Tome in pure theory

3 December 2026. A companion to the [page-by-page comparison](20261203-graph-wall-tome.md). This note starts from Obelisk operators and asks which parts of Witten’s paragraph can actually be obtained by calculation. The strongest result is a common construction for a two-component wave equation, an Abelian gauge coupling, and a flat effective causal cone. It applies to a named angular-ring model in a scaling limit. There is a separate exact curvature on the qubit state chart. Keeping their base spaces explicit makes both results more informative.

## The Graph gives three mathematical obligations

Witten places a spacetime metric on a base manifold, gauge structure over that same base, and matter in spinor bundles carrying internal representations. The Portal points to the Einstein, Yang–Mills and Dirac equations on the Stony Brook Wall. Their common base is essential. It lets the same derivative act on spacetime spin and internal degrees of freedom, and lets stress-energy source the metric. Three formulas on unrelated parameter spaces would establish less. Witten also asks for a quantum interpretation of the laws. A Hilbert space with unitary evolution supplies quantum-state mathematics, while quantizing a relativistic matter field requires additional structure. [Witten’s Berkeley address, printed p. 280](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM1986.1/ICM1986.1.ocr.pdf) · [Portal’s Graph](https://theportal.wiki/wiki/Graph,_Wall,_Tome) · [Original Wall key](https://www.math.stonybrook.edu/~tony/scgp/wall-story/images/Key-to-wall.png)

Obelisk begins with a fixed reference $A$, a geometry that indexes a joint organization of two fields, fixed admissible sites, and a distinction between complete state and readings. Its full framework allows multiple realizations. In the implemented apex model, for example, $A$ fixes a boundary condition of the principal operator. The calculations below concern the independently specified polar ring and cell-to-qubit chart. They require no interpretation of the fields as people, assertions, or beliefs, and no learning objective. [Canon](../canon/fields_and_state.md) · [Reference and geometry](../canon/geometry.md) · [Implemented apex dynamics](../engine/coherent_bridge/README_apex.md)

## Wall 7 · The two-field ring has a Dirac limit

Use the repo’s cyclic shift $(Uz)_j=z_{j+1}$ in a fixed interior/exterior unit cell. The two footprints $B_0=vI+uU$ and $B_+=uI+vU$ have the same overlap matrix $G=B^\dagger B$ for $0<u<v$. The full reciprocal operator on the two fields gives the Fourier symbol

$$
K(k)=\begin{pmatrix}0&b(k)\\\overline{b(k)}&0\end{pmatrix}
=\operatorname{Re}(b)\,\sigma_x-\operatorname{Im}(b)\,\sigma_y,
\qquad b_0=v+ue^{ik},\quad b_+=u+ve^{ik}.
$$

This is the dimerized chain studied in the SSH literature. Here its two components come from the two sides of Obelisk’s footprint map. Its gap closes at $u=v$, $k=\pi$. Take $v=c+\epsilon m/2$, $u=c-\epsilon m/2$, $k=\pi+\epsilon p$, with fixed $c,m>0$. Then

$$
\frac{K_0}{\epsilon}\longrightarrow m\sigma_x+cp\sigma_y,
\qquad
\frac{K_+}{\epsilon}\longrightarrow -m\sigma_x+cp\sigma_y.
$$

This follows directly from $e^{i(\pi+\epsilon p)}=-1-i\epsilon p+O(\epsilon^2p^2)$. The two Pauli matrices square to the identity and anticommute. Consequently both limiting operators square to $(m^2+c^2p^2)I$. Even before taking the limit their squared energies agree exactly,

$$
(E_\epsilon/\epsilon)^2=m^2+4uv\,\sin^2(\epsilon p/2)/\epsilon^2 .
$$

Writing $x=\epsilon j$ and $t=\epsilon\tau$ for position and evolution stage of the slowly varying envelope gives $i\partial_t\Psi=(-ic\sigma_y\partial_x\mathbin{\pm}m\sigma_x)\Psi$. Squaring yields the Klein–Gordon equation $(\partial_t^2-c^2\partial_x^2+m^2)\Psi=0$. Its characteristics give the flat cone $dx/dt=\pm c$. This is a genuine one-space, one-time Dirac wave equation in the indicated units. Its speed is set by the hopping scale, its signed mass coefficient by the difference of the footprints. A fixed choice of grading, angular orientation and unit cell gives those signs meaning. Globally distinct winding and interface conditions give the sign difference operational content beyond the choice of matrices. [Actual ring constructor](../engine/coherent_bridge/topological_polarity.py) · [Project’s winding and seam theorem](../theory/dynamics/topological-chiral-polarity.md) · [Asbóth, Oroszlány and Pályi, chapters 1 and 7](https://arxiv.org/abs/1509.02295)

**Which dynamics have we derived?** This calculation uses the full generator $K$. The repo’s positively paired states satisfy $x=Qz$, $B=Q\sqrt G$, and evolve in compact coordinates by $\sqrt G$. Their dispersion is the positive branch. Compact evolution agrees between the two rings because $G$ agrees. The full embedding depends on $Q$, hence can preserve information about the mass sign and winding. A stronger claim about the supported apex generator $H_A$, all native cells, a four-component physical fermion or fermionic statistics would require another derivation. [Exact paired intertwining identity](../theory/dynamics/coherent-polar-bridge.md) · [Apex generator](../theory/dynamics/apex-reference-extension.md)

For $c=m=p=1$, even periodic rings of size $N$, and $\epsilon=2\pi/N$, I applied the repository matrices to a normalized Fourier mode. This uses allowed discrete momenta. The errors below are operator-norm errors of the two-by-two scaled symbols against their respective limiting matrices.

| Sectors | Error, positive mass | Error, negative mass | Common scaled energy |
|---:|---:|---:|---:|
| 32 | 0.136366 | 0.140905 | 1.409675 |
| 64 | 0.068827 | 0.069962 | 1.413078 |
| 128 | 0.034565 | 0.034849 | 1.413930 |
| 256 | 0.017319 | 0.017390 | 1.414143 |

The limiting energy is $\sqrt2$. The complex-symbol errors test the component structure that the energies alone cannot see.

## Wall 9 · What a gauge field amounts to on the same ring

Replace the bare shift by $ (U_L z)_j=L_j z_{j+1}$, $|L_j|=1$. Use the same local rephasing $z_j\mapsto g_jz_j$ for the interior and exterior orbital at site $j$. Then $L_j\mapsto g_jL_j\overline{g_{j+1}}$ conjugates the whole operator by the site basis change. The loop product $\prod_j L_j$ is invariant. With a uniform short link $L_j=e^{i\epsilon a}$, the preceding Dirac limit replaces $p$ by $p+a$. This places a genuine Abelian background connection in the same spatial derivative as the Dirac envelope. The repository already uses a virtual phase across a ring cut to evaluate winding. Distributing a total phase among the links is a gauge-equivalent representation of that twist; choosing different total flux changes the boundary data. [Virtual flux construction](../engine/coherent_bridge/topological_polarity.py) · [Wu and Yang on gauge transport](https://doi.org/10.1103/PhysRevD.12.3845)

A static ring has one spatial direction. Its flux can change a periodic spectrum even though there is no local spatial curvature two-form in one dimension. Independent gauge-field dynamics would require extra degrees of freedom and an action or evolution law; time-dependent local gauges would also require a temporal connection. The present calculation supplies a covariant coupling to a prescribed connection. $A$, the fixed Obelisk reference, plays a separate role from every link $L_j$. In a nonuniform sixteen-link check, rephasing gave the predicted conjugate operator to $2.4\times10^{-16}$ maximum entry error. Both descriptions gave total phase 0.4 radians.

## What the paired state itself retains

For a gapped one-channel ring the positive-band state at momentum $k$ has the particularly simple normalized representative $\Psi_+(k)=(q(k),1)^T/\sqrt2$, where $q=b/|b|$ is the polar factor. Its geometric phase over one momentum period is

$$
\gamma=i\oint\langle\Psi_+|d\Psi_+\rangle
=\frac i2\oint\overline q\,dq=-\pi\nu\pmod{2\pi},
\qquad \nu=\frac{1}{2\pi i}\oint q^{-1}dq.
$$

The phase is observable through the band holonomy $e^{i\gamma}$. For the project’s three rings $(B_0,B_+,B_-)$, with $B_-=uI+vU^\dagger$, the overlap observable, band holonomy and signed winding have three different resolving powers:

| Reading in the declared unit cell | $B_0$ | $B_+$ | $B_-$ |
|---|---:|---:|---:|
| Overlap Gram matrix and energy dispersion | Same | Same | Same |
| Positive-band holonomy | +1 | −1 | −1 |
| Winding of the polar factor | 0 | +1 | −1 |

Thus the phase recovers the **parity** of a topological distinction the overlap lost. A signed winding measurement resolves the remaining orientation. Under the repo’s stated gap, termination and port conditions, its boundary reflection observable can read that sign. Changing the orbital convention can change the quoted winding, so a comparison across an interface must fix the same unit-cell convention and physical termination. A rephasing of the band eigenvector leaves its closed holonomy invariant. The band path here is in momentum space. The prescribed link flux in the preceding section lives on the spatial ring. They answer different physical questions. [Obelisk boundary readout](../theory/dynamics/topological-chiral-polarity.md) · [Zak on the geometric phase of a band](https://doi.org/10.1103/PhysRevLett.62.2747)

## Wall 5 · Three places where geometry enters

**Propagation.** The Dirac limit above supplies a flat Lorentzian characteristic cone for angular envelopes. The Hermitian lift elsewhere in Obelisk supplies a separate algebraic identity, $\det(sI+\mathbf w\cdot\sigma)=s^2-|\mathbf w|^2$. The first result derives a propagation speed from a model. The second identifies a signature on matrices. Neither specifies a dynamical spacetime metric or its response to stress-energy. Gödel’s rotating solution from the reel would require that extra structure. [Hermitian lift](../theory/lenses/quantum-4d-bridge.md) · [Gödel’s solution](https://doi.org/10.1103/RevModPhys.21.447)

**Pure-state geometry.** In the implemented qubit chart at $r=1$, a normalized representative is $\psi=(\sqrt{1-h/2},e^{i\theta}\sqrt{h/2})^T$. For $0<h<1$ write $f=h(2-h)$. Its Fubini–Study metric, Berry potential in this gauge, and curvature are

$$
ds^2_{\rm FS}=\tfrac14(dh^2/f+f\,d\theta^2),\qquad
\mathcal A=i\langle\psi|d\psi\rangle=-\tfrac h2\,d\theta,\qquad
F=d\mathcal A=-\tfrac12\,dh\wedge d\theta .
$$

These follow either by differentiating the state or substituting $\cos\beta=1-h$ into the radius-one-half sphere metric. The Gaussian curvature is 4. With orientation $dh\wedge d\theta$, the metric area form is $\tfrac14 dh\wedge d\theta$, so $F=-2\,\mathrm{vol}_{\rm FS}$. In particular $d{*}F=0$ in the interior for this metric. This gives an exact source-free **two-dimensional Abelian Yang–Mills equation on preparation space**. Its metric and connection are both induced by the same qubit map. The identity follows because the curvature is a constant multiple of the area form. It supplies no independent gauge-field dynamics or backreaction. It also supplies no Einstein equation in four dimensions. The canonical $r=1$ cylinder is intrinsically flat in its own Euclidean metric. The curved object here is the image under the encoding. [Actual chart](../engine/quantum/bridge.py) · [Measured geometry of the qubit state manifold](https://arxiv.org/abs/1811.12840)

For the positively oriented rectangle $0.2\le h\le0.6$, $0.1\le\theta\le1.1$, the predicted transport phase is $-0.2$ radians. A 400-point closed product reconstructed from the engine Bloch vectors gave $-0.1999998000$. The pure chart covers the northern hemisphere with the equator excluded. At $h=0$ the angular circle maps to a single ray. The total flux approaching the equator is $-\pi$ on an open cap; its value divided by $2\pi$ is not a Chern number.

**Native footprint geometry.** The canon separately assigns a native amplitude $\phi_P=\sqrt{p_P}$ to an exterior cell. For a normalized differentiable family of these real nonnegative amplitudes, $\langle\phi|d\phi\rangle=0$. The single-footprint Berry curvature therefore vanishes. More directly, the cyclic product of consecutive overlaps is positive whenever every link overlaps, yielding zero phase. A zero overlap makes that phase undefined. Distinguishability can still vary: on a regular common support its metric is $\tfrac14\int(\partial_i p)(\partial_j p)/p\,dV$, a quarter of the Fisher information tensor. An eight-site native ring with depths 0.55 and 0.8 gave adjacent overlaps 0.25 and loop phase zero. The qubit chart, the band states and the native footprints are three different mathematical maps supplied or supported by Obelisk. Geometric phase belongs to the specified map and transport rule. [Native amplitudes](../canon/fields_and_state.md) · [Native operator construction](../engine/coherent_bridge/roughness.py)

## Where the comparison ends

Obelisk supplies an explicit special case of the Dirac wave equation, its coupling to an Abelian background, and a flat effective causal structure **in one model on one base**. It also supplies a curved Abelian connection on a different base and a means of measuring how much of an invariant a specified reading retains. The signed-mass comparison, Berry phases and state-space curvature apply established mathematics to named Obelisk constructions. They give no evidence by themselves for fundamental particles, a four-dimensional gravitational theory or the universe’s gauge group.

The next theoretical question internal to Obelisk is whether a family of allowed perturbations of the actual fixed-reference generator $H_A$ produces a separated spectral subspace of rank at least two with genuinely noncommuting transport. At fixed $A$ and with a maintained spectral gap, form the spectral projector $P(\lambda)$, use the projected connection $P\,d$, and compute $P[\partial_iP,\partial_jP]P$. Two based loops with nonidentity holonomy commutator would witness non-Abelian transport. A pure frame change of a constant plane must give identity. This remains a proposed test. The rank-two viewer routine’s known order issue makes that null check particularly important. Even a positive result would identify a connection over control parameters. Turning such a connection into a spacetime gauge field would require a common spacetime base and dynamics of its own. [Apex operator and permitted perturbations](../engine/coherent_bridge/README_apex.md) · [Constant-plane counterexample](20261203-graph-wall-tome.md)

## Reproducing the numerical checks

Run the following from the v3 root with the repository Python environment. The analytical scaling argument above states the limit. These checks compare its predictions with the actual ring, native profiles and qubit map.

```python
import numpy as np
from engine.coherent_bridge.topological_polarity import polarized_ring_bridge
from engine.coherent_bridge.roughness import native_operators, ring_cells
from engine.quantum.bridge import cell_to_bloch

for n in [32, 64, 128, 256]:
    eps = 2*np.pi/n
    u, v = 1-eps/2, 1+eps/2
    indices = np.arange(n)
    plane = np.exp(1j*(np.pi+eps)*indices)/np.sqrt(n)
    bands = []
    for polarity, mass in [(0, 1), (1, -1), (-1, -1)]:
        B = polarized_ring_bridge(n, u, v, polarity)
        symbol = np.fft.ifft(B[0])*n
        Q = symbol/abs(symbol)
        winding = np.angle(np.roll(Q,-1)*Q.conj()).sum()/(2*np.pi)
        overlaps = (1+Q.conj()*np.roll(Q,-1))/2
        holonomy = np.prod(overlaps/abs(overlaps)).conjugate()
        measured = np.vdot(plane, B@plane)/eps
        target = mass - 1j*(1 if polarity >= 0 else -1)
        bands.append((abs(measured-target), abs(measured), winding, holonomy.real))
        assert np.allclose(holonomy, np.exp(-1j*np.pi*winding))
    print(n, 'errors', *(round(x[0],8) for x in bands[:2]),
          'energy',round(bands[0][1],8),'winding and phase sign',
          [(round(x[2]),round(x[3])) for x in bands])

# Parameter rectangle, evaluated from the actual Bloch map.
def ray(h,theta):
    b = cell_to_bloch(1, theta, h)
    a = np.sqrt((1+b.z)/2)
    return np.array([a, (b.x+1j*b.y)/(2*a)])
corners = np.array([(.2,.1), (.6,.1), (.6,1.1), (.2,1.1)])
path = np.concatenate([np.linspace(start,end,100,endpoint=False)
                      for start,end in zip(corners,np.roll(corners,-1,axis=0))])
rays = np.array([ray(*point) for point in path])
links = (rays.conj()*np.roll(rays,-1,axis=0)).sum(axis=1)
print('qubit rectangle', -np.angle(np.prod(links)), 'exact', -.2)
native = native_operators(ring_cells([(.55,.8,8)]))
edges = np.array([native.G[i,(i+1)%8] for i in range(8)])
print('native ring',edges.min(),edges.max(),np.prod(edges),-np.angle(np.prod(edges)))

# A nonuniform phase on each shift link, in a fixed two-orbital unit cell.
n = 16
B = polarized_ring_bridge(n,.8,1.2,1)
j = np.arange(n)
gauge = np.exp(1j*.7*np.sin(2*np.pi*j/n))
phase = np.exp(1j*(.4/n+.03*np.cos(2*np.pi*j/n)))
def twist(links):
    out = B.copy()
    out[j,(j+1)%n] *= links
    return out
changed = gauge*phase*np.roll(gauge,-1).conj()
gauge_error = np.max(abs(twist(changed)-gauge[:,None]*twist(phase)*gauge[None,:].conj()))
print('gauge error', gauge_error, 'loop phases', np.angle(np.prod(phase)),np.angle(np.prod(changed)))
assert gauge_error < 1e-12 and np.allclose(np.prod(phase), np.prod(changed))

step = 1e-5
for h in [.2,.5,.8]:
    theta=.43
    center=ray(h,theta)
    deriv=np.array([(ray(h+step,theta)-ray(h-step,theta))/(2*step),
                    (ray(h,theta+step)-ray(h,theta-step))/(2*step)])
    horizontal=deriv-np.outer(deriv@center.conj(),center)
    tensor=horizontal.conj()@horizontal.T
    area=np.sqrt(np.linalg.det(tensor.real))
    curvature=-2*tensor[0,1].imag
    print('height, metric area, Berry curvature',h,area,curvature)
    assert np.allclose([area,curvature],[.25,-.5],atol=1e-8)
```
