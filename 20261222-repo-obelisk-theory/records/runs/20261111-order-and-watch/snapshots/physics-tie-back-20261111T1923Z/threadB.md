# Thread B: points as cones, light first (notes)

Read depths are what I actually read through tools on 2026-11-11. "Part" = pages returned by targeted page retrieval, listed.

## Papers

1. Surya, S. (2019). The causal set approach to quantum gravity. Living Rev. Relativ. (arXiv:1903.11544). https://arxiv.org/abs/1903.11544
   READ: part (pp. 1-3, 9, 11-13, 27, 72-77).
   - HKMM theorem (Hawking-King-McCarthy 1976; Malament 1977), as stated on p.9: a chronological (equivalently causal, Levichev) bijection between future-and-past-distinguishing spacetimes of dimension > 2 is a conformal isometry. Causal order fixes the metric up to one scalar, the local volume factor.
   - Slogan (p.12): causal structure + volume element = Lorentzian geometry; discrete: order + number ~ geometry. Number of elements in a region ~ its volume (Poisson sprinkling).
   - Myrheim-Meyer: the ordering fraction r = 2R/(n(n-1)) of an interval depends only on dimension (p.27). d < 2 caveat: HKMM is for d > 2.
   - Model: cells = elements; casts = order relations; cell count in a triangle = volume. Since the lattice is fixed (number fixed) and casts fixed at 45 deg (order fixed), geometry is flat unless the expression state supplies the missing scalar (conformal factor).

2. Amelino-Camelia, Freidel, Kowalski-Glikman, Smolin (2011). The principle of relative locality. Phys. Rev. D 84, 084010. https://arxiv.org/abs/1101.0931
   READ: full text.
   - Momentum space P primary; mass = geodesic distance from origin, D^2(p)=m^2; origin k=0 is physically defined (ground state).
   - Composition rule p (+) q defines a connection: Gamma = -d_p d_q (p(+)q) at 0; torsion = non-commutativity; curvature = non-associativity, eq (11).
   - Spacetime coordinates x are canonically conjugate to momenta; spacetime is the cotangent space of P; the observer's coordinates are the cotangent space at the origin, other particles' positions must be parallel-transported from p to 0 (eq 38).
   - Interaction local for observers at it; a distant observer at separation z sees it smeared by dx ~ |z||Gamma|k (eq 31). Flat momentum space <=> absolute shared spacetime.
   - Test: compare (p(+)q)(+)Q vs (p(+)Q)(+)q (two excitation routes) => curvature.
   - Model: apex A (E = 1-h = 0) = origin of momentum space; fixed lattice = cotangent space at A (coordinates of the observer at A). Depth below A = rest energy = distance from origin.

3. Gibbons, Solodukhin (2007). The geometry of small causal diamonds. Phys. Lett. B 649, 317. https://arxiv.org/abs/hep-th/0703098
   READ: full text (17 pp.).
   - d dims: V = V_flat(tau)[1 - d R tau^2/(24(d+1)(d+2)) + d R_00 tau^2/(24(d+1)) + ...]. Flat 4D: V = pi tau^4/24.
   - Volume is directional: varying the diamond axis T determines the whole Ricci tensor. Area of edge only gives R (in d=4).
   - Isoperimetric ratio (max slice volume vs edge area) depends only on energy density T_munu T^mu T^nu at centre; > 1 iff positive energy.
   - 2D to higher order: V(tau) = 2(tau/2)^2 - (1/6)R(tau/2)^4 + ...; flat 2D V = (1/2)V_1 tau.
   - Model: the half-diamond triangle between a cell and its lit strip; weighted cell count in it would measure curvature at its centre.

4. Adamo (2017). Lectures on twistor theory. arXiv:1712.02196. https://arxiv.org/abs/1712.02196
   READ: part (secs 1.4, 2.1-2.3, 3.1-3.2, pp. 9-31 selected).
   - Incidence relation mu = x lambda (Lorentzian: mu = i x lambda). Fixed x: a line (Riemann sphere) in twistor space. A twistor point = alpha-plane; null twistor (Z.Zbar=0) = a real light ray.
   - Two spacetime points null-separated iff their twistor lines intersect. Holomorphic structure on twistor space <=> conformal structure on spacetime; infinity twistor needed to fix a metric in the class.
   - Penrose transform: massless helicity-h fields <=> H^{0,1}(PT, O(2h-2)); field at x = contour integral over the line X of the twistor data. A point's value is an integral over its sky.
   - Model: cell <-> its set of light rays (in the meridian plane, a pair; around the axis, a circle); two cells share a cast ray iff null separated.

5. Choquet-Bruhat, Chrusciel, Martin-Garcia (2010). The Cauchy problem on a characteristic cone for the Einstein equations in arbitrary dimensions. arXiv:1006.4467. https://arxiv.org/abs/1006.4467
   READ: part (pp. 1-2, 4-6, 10-12, 16, 27, 30-34, 67, 69, 74).
   - For quasilinear wave systems (Cagnac-Dossa thm 3.1): only the value of the unknown on the cone is data (no transverse derivative), plus regularity at the vertex; unique solution inside the future cone near vertex.
   - Null data determine the solution in one time direction only.
   - Einstein: data = degenerate induced metric on cone (or its conformal class gamma plus a function kappa); constraints are ODEs along generators, first one the Raychaudhuri equation d tau + tau^2/(n-1) + |sigma|^2 + T_11 = 0. Uniqueness thm 13.1: same induced degenerate metric on cone => isometric near vertex.
   - Model: if the surface is a null cone (energy reading), its data = values only, integrated along generators; shear sigma (conformal class on the circle of directions) is free data.

6. Jacobson, Visser (2019). Gravitational thermodynamics of causal diamonds in (A)dS. arXiv:1812.01596. https://arxiv.org/abs/1812.01596
   READ: part (pp. 1, 4, 7-8, 16, 37, 42-43, 56-57).
   - Each diamond has a unique conformal Killing flow zeta preserving it, vanishing at both tips and the edge, null on the boundary; flat: zeta = (1/2R)[(R^2 - t^2 - r^2) d_t - 2tr d_r]. Edge behaves as bifurcation surface with surface gravity kappa.
   - First law: delta H_zeta = -(kappa/8 pi G) delta A; temperature negative. Flat limit includes - (d-2)/R delta V term.
   - Orbits of zeta have uniform acceleration, a = sinh(x)/R, central orbit unaccelerated.
   - Model: half-diamond triangle has a canonical internal flow; boundary area/volume variations account for energy inside.

7. Pasterski, Shao, Strominger (2017). Flat space amplitudes and conformal symmetry of the celestial sphere. arXiv:1701.00049. https://arxiv.org/abs/1701.00049
   READ: full text (14 pp.).
   - Lorentz group SL(2,C) acts as global conformal group on the sky sphere w; null momentum p = omega q(w), q = (1+|w|^2, w+wbar, -i(w-wbar), 1-|w|^2).
   - Conformal primary wavefunctions: massive = plane waves smeared with H3 bulk-to-boundary propagator; massless = 1/(-X.q)^Delta. Delta-normalizable iff Delta = a + i lambda (principal series). Massive trajectories asymptote to a point on the hyperboloid fixed by their 4-momentum: momentum-space and late-time position hyperboloids are identified.
   - Model: surface point (h, phi) = null momentum with energy 1-h and direction phi; sky = phi circle; interior points = massive momenta on hyperboloids.

8. Freidel, Leigh, Minic (2013). Born reciprocity in string theory and the nature of spacetime. arXiv:1307.7080. https://arxiv.org/abs/1307.7080
   READ: full text (5 pp.).
   - Born reciprocity x -> p, p -> -x. Spacetime = a Lagrangian subspace L of phase space; momentum space = complementary L~; T-duality = Fourier transform.
   - Born geometry: (eta neutral metric, omega symplectic, H) with I^2=-1, J^2=+1, K^2=+1 anticommuting; L, L~ = eta-null eigenspaces of K.
   - Model: the two casts (straight down, straight across) are the two eta-null directions of the pixel lattice: candidate L and L~.

Not read directly (statements only via Surya): Malament 1977; Hawking-King-McCarthy 1976. Not read: Penrose 1967 Twistor algebra; Friedlander 1975 book; Bondi-Sachs / Rendall 1990; Born 1938; Sorkin 2003 review; Kravchuk-Simmons-Duffin light-ray operators.

## Own derivation (agent-made, not from a paper; textbook facts marked)

Coordinates: cell (r,h), r > 1-h. Down-cast hits (r, 1-r); across-cast hits (1-h, h). Treat r and h as NULL coordinates, eta = dr dh (this is the owner's "tilted 45 deg" reading). Then:
- surface r + h = 1 has tangent (1,-1): eta-spacelike => it is a Cauchy line.
- cell's past cone = quadrant {r'<=r, h'<=h}; meets surface on the segment heights 1-r..h = the lit strip. Triangle = past domain of dependence. Each surface point's future = 90 deg wedge. Matches the owner's law exactly.
- Textbook: wave equation phi_rh = 0 => phi = F(r) + G(h); cell value fixed by surface value and transverse gradient on the lit strip (d'Alembert). Discrete version on the pixel lattice is exact: phi(i+1,j+1) = phi(i+1,j) + phi(i,j+1) - phi(i,j) (null-rectangle / parallelogram rule).
- Fourier: solutions of phi_rh = 0 have spectrum on k_r k_h = 0; with E = k_r + k_h, p = k_r - k_h, E^2 - p^2 = 4 k_r k_h. So the dual (energy) light cone is the spectral support of free expression; mass m: phi_rh + (m^2/4) phi = 0, spectrum on hyperbola E^2 - p^2 = m^2 (interior of energy cone). Massive Goursat/Riemann function J0(m sqrt((r-r')(h-h'))) weights the whole strip.
- The two metrics eta = 2 dr dh and G = dh^2 - dr^2 are Im and Re of (dh + i dr)^2: one makes the casts null (emission), the other makes the surface null (energy). Link to Born geometry suggested, not established.
