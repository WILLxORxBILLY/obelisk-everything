# CXXXI — Original S12 coherent readout: exact minimum private classical flag criterion

The archived S12 result already gives an unrestricted affinity ceiling with zero output qubits at 16/25 for original even eight-bit product-crossover report p=1/5, an arbitrary-positive-report construction with seven private classical bits, and the separate flat-affine/stabilizer-restricted ceiling 13148/78125. This was not an unrestricted quantum-memory necessity. Source: [S12 original research program](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/S12.md). We extend its zero-output-qubit interface by characterizing **exact attainment** and the minimum accessible private flag alphabet, without imposing a flat-affine writer or new quantum state.

Let X=F₂^r be the declared binary domain (for the old even-eight sector r=7), and S⊂X a set of queried nonzero shifts generating X (the original weight-two shifts do). The public report law P(g|x) is strictly positive for all g,x and sums to one over g. A zero-output-qubit instrument has scalar Kraus rows A_{g,k}(x); k is an accessible private flag, g the public report. It obeys completeness ∑_{g,k} A_{g,k}*A_{g,k}=I and calibration ∑_k |A_{g,k}(x)|²=P(g|x). The reader knows g,k and the requested s, and chooses d(g,k,s) in [-1,1]. The pair score is the signed real off-diagonal matrix coefficient summed over flags. Use the original S12 gate/reader contract; do not supply additional quantum state or alter the report probabilities.

## Exact attainment theorem

All pair scores simultaneously attain their report-affinity ceilings

    ∑_g √[P(g|x)P(g|x+s)]

if and only if there exist nonnegative weights w_{g,χ} for binary characters χ∈X* with

    ∑_χ w_{g,χ}=1  for every g,
    ∑_g √[P(g|x)P(g|y)] ∑_χ w_{g,χ} χ(x+y)=0  for every x≠y.

Define χ_a(x)=(-1)^(a·x). The number of accessible flags needed conditioned on g is exactly the support size of its weights; the minimum common private alphabet size is min over feasible weights of max_g |supp w_g|. This is an exact feasibility polytope plus a minimum-support decision, not a claim that its sparse optimization is polynomial time.

**Proof of necessity.** At each public report g the Cauchy–Schwarz inequality on the column magnitudes gives the S12 affinity bound; the prior triangle and reader inequalities are also nonnegative deficits. Saturation of the total for every edge (x,x+s) forces saturation of each individual inequality, including Cauchy–Schwarz. Because all P(g|x)>0, normalized vectors of column magnitudes over k coincide along each edge. The shifts generate a connected Cayley graph, hence there is a fixed weight vector w_{g,k} with |A_{g,k}(x)|=√(w_{g,k}P(g|x)) everywhere. A nonzero row never vanishes at just one x. Saturation of the reader/phase inequality forces each active flag's ratio of phases between x and x+s to be the same sign for every x: d(g,k,s)=±1, and the row phases satisfy that multiplicative change. Along any closed path their products must be consistent. Since the shifts generate X, the phase function is a common global phase times a binary character. Different Kraus rows with the same accessible flag have the same character (their decoder signs on the generators identify it), so merge their proportional rows into one with summed weight. Completeness gives the displayed equations.

**Sufficiency.** For feasible weights choose A_{g,χ}(x)=√(w_{g,χ}P(g|x))χ(x), answer χ(s). Calibration and completeness are exactly the equations. Every score term is nonnegative and their sum attains the affinity. Uniform character weights always work, reproducing the original seven-bit arbitrary-report construction. If positivity fails, components of a row's support can separate and phases need not extend uniquely to a global character; this theorem deliberately excludes that case.

An exact mixed-integer formulation for the support problem adds z_{g,χ}∈{0,1}, w≤z, ∑χ z_{g,χ}≤K and asks the original collision/minimum repair question for a common K. This does not identify the minimum with raw record entropy nor count nonlinear gates; a coefficient's algebraic bit complexity would need a separate input model.

## Sharp critical exponential accounting for state-independent public randomness

If the report is uniform over G=2^ell outcomes, independent of x, the completeness equations reduce by Walsh inversion to the average character distribution being uniform on X*. Every pair of public flag and active private flag can name at most one character. Thus G K≥2^r. Equality is attained for ell≤r by partitioning the characters into G groups of size 2^(r−ell) and using uniform weights within each. For ell≥r, map the uniform public flags evenly onto characters, one private symbol suffices. Therefore exactly

    K_min=2^max(r−ell,0)

in this model, despite the public report carrying *no information about the input*. The public flag acts as already-supplied randomness for the coherent measurement, not a predictive source record. The critical exponential of CXXI counts 2^r simultaneous signed character alternatives; here the same number appears in the total accessible flag alphabet, and the public entropy ℓ can pay part of that bill under this specific measurement contract.

For the old positive product crossover law, the already-derived tilted basis is the one-character-per-g case, χ_g(x)=(-1)^(g·x) restricted to the even sector. Exact replay confirms the completeness sums at p=1/5 for n=2…6, as well as 49 uniform public/private alphabet controls. This explains precisely why the zero-output-qubit upper bound in S12 and the flat-affine constrained writer separation were distinct from an unrestricted requirement for quantum memory. It neither changes the validated 13148/78125 constraint nor asserts a physical gate implementation for every feasible Kraus law.

Prior art: the original S12 document already states the affinity argument, uniform character construction, and unrestricted tilted basis. The new claims here are the equality-structure reduction to a sparse character polytope for strictly positive reports and its sharp public/private count in the specified uniform subclass. Character orthogonality and Cauchy–Schwarz are classical; external mathematical priority has not been established. See [CXXI](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5e4857ad1243882dacb19567c69c0417cbb37d18/new/joint-acquisition-frontier/core-concordance-v1/core-cxxi-dynamism-critical-binary) and [original critical theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/worktree/consciousness/critical/README.md).
