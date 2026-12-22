# The exact price of one or two qubits on a biased path

Keep **every comparison exact** on arbitrary inputs. Permit an error on the probability of an answer to each later gap question. Minimize the worst error over inputs and questions, with a free classical register and q=0,1,2 qubits stored before the question is known. The encoding and decoders are unrestricted channels. This is an error in a binary probability, equivalently total variation for that question. No common reconstructed quantum output is required.

Use the path hypotheses of [Acquisition](Acquisition.md). There is no condition that the detectors forget the neighboring signs completely. We obtain a scalar answer even when every gap is tilted differently.

## The formula

In each joint central sector consider the r nonsilent gaps. Each has exchange amplitude a_i=√t_i and diagonal amplitude b_i=√(1−t_i). On that sector, up to multiplicity and an orientation per gap,

    S_i = a_i X_i + b_i Z_i.

Indeed the normalized exchanging parts transport the word spaces in a common basis. Their action on a path is independent single-bit reversal in prefix coordinates. The diagonal part commutes with every other reversal and anticommutes with its own. Multiplying it by its own prefix sign therefore gives a central operator. Resolve these extra central signs to obtain the display, reversing the corresponding Z convention if needed. Silent questions can be stored as central signs. The r active bits are free and the remaining prefix signs are fixed after further resolving the center. The sharp comparisons distinguish all words within the resulting block.

Let E denote **twice** the allowed probability error. Drop the subscript i temporarily and put c=1−b. Define a required fraction

    h(E,a) = max(0,a−E)                  if a−E ≤ c
             (2c−E²)/(2(c+E))           otherwise.

Set h(E,0)=0. Then the exact optimum is

    ½ min { E ≥ 0  |  in every sector  Σ_i h(E,a_i) ≤ q }.

In particular when every active gap in a sector has the same tilt and q≤r, put v=q/r. Its optimal probability error is

    ½ max(0, √(a² + max(0,b−1+v)²) − v).

The worst sector determines the total. If r≤q that sector needs no approximation. Any nonzero amplitude requires h(0,a)=1. This recovers the exact result and shows why the error for a very weak detector approaches zero continuously even though the exact cost jumps.

## Proof for general encoders

Work in a single irreducible copy of a sector, restricting the input to that copy. Each classical branch f with input word x has weight r_fx. All different words giving that label have orthogonal output supports. Indeed for each pair some comparison has opposite definite answers, so the corresponding decoder separates the two supports perfectly. There are at most k=2^q words on each label and Σ_f r_fx=1. Use a branch dilation to represent word x by a vector of norm √r_fx. Distinct nonzero vectors within a branch are orthogonal even before tracing out the environment. The decoder sign on each pair of normalized vectors compresses to a Hermitian contraction. This allows arbitrary discarded environments and unrelated readers.

For gap i let v_i be the uniform mean over x of Σ_f √(r_fx r_f,y), with y the word x with bit i changed. Thus 0≤v_i≤1. With Q_r the adjacency matrix of the r-dimensional cube and u_f(x)=√r_fx,

    Σ_i v_i = 2^(−r) Σ_f u_fᵀ Q_r u_f ≤ q.

For the inequality, every induced subgraph on at most 1, 2 or 4 vertices has largest eigenvalue at most 0, 1 or 2 respectively. The cube is bipartite and a bipartite graph on s vertices embeds in a complete bipartite graph with spectral radius at most s/2. The single vertex case is separate. The normalized squared norms sum to one. This step is the restriction to q≤2.

What does the overlap v allow for a **tilted** question? In each pair take the real off-diagonal entry x and half the diagonal difference z of the recovered sign, using the chosen orientation. Average these two numbers uniformly over pairs in direction i. The resulting point obeys

    (x,z) ∈ v_i · unit disk + {0} × [−(1−v_i), 1−v_i].                 (1)

To see this, test any linear functional αx+βz. A branch with weights p,s at the two ends contributes at most the trace norm of

    ½ [ βp        α√(ps) ]
      [ α√(ps)   −βs     ] .

This equals ½√(β²(p+s)²+4α²ps). For p+s>0 use convexity of u ↦ √(β²+α²u²) between 0 and 1 at u=2√(ps)/(p+s). The upper bound is

    ((p+s)/2−√(ps)) |β| + √(ps) √(α²+β²).

Summing and averaging gives exactly the support function of (1). A zero-weight pair contributes zero. The operator norm error of each compressed two-dimensional sign dominates the Euclidean error of its real traceless coordinates, so the average point must be within E of (a_i,b_i).

The distance of this target to (1) is

    max(0, √(a_i² + max(0,b_i−1+v_i)²) − v_i).

Solving distance ≤ E for the least allowed v_i gives h. Below v_i=c the inequality is a_i≤E+v_i. Above it, squaring cancels v_i² and uses a_i²+c²=2c. This proves necessity.

**Attainment.** If the sum condition holds, choose a random subset of at most q gaps with inclusion probabilities v_i=h(E,a_i), independently of the input. Such a distribution exists because the polytope 0≤v_i≤1, Σv_i≤q has integral vertices. Two fractional coordinates could be perturbed oppositely and a single one cannot be pinned by an integer sum. Store the chosen bits coherently, measure the others in their side basis and store those outcomes and the chosen subset classically. All comparisons remain exactly readable. When i is chosen, any point of the unit disk is a valid sign contraction on its qubit. When i is absent, any vertical coordinate in [−1,1] is obtained by randomizing the classical answer. Their mixture realizes every point of (1), simultaneously for the separate readers. Choose a nearest point. The resulting sign error has operator norm exactly the Euclidean distance on every pair. Resolving central sectors in advance preserves the statistics of all requested tests and attains the worst-sector bound even on coherent superpositions between sectors.

## What the two endpoint changes alone certify

Let m be the number of gaps. In the sweep of [Acquisition](Acquisition.md) let p be the probability that only the two outer comparisons change. It is an average of ∏ t_i / 2^m over sectors. For p>0 some sector therefore has all gaps active and geometric mean amplitude at least (2^m p)^(1/(2m)). For any k quantum levels define Λ_k as the maximum adjacency eigenvalue on a subset of at most k cube words. The same overlap argument with Σv_i≤Λ_k and v_i≥a_i−E proves

    worst probability error ≥ ½ max(0, (2^m p)^(1/(2m)) − Λ_k/m).

A confidence lower limit on p can replace p. At p=0 the trivial bound remains. This direction works without full rank input. In the balanced case a_i=1 for all i, the bound is exact at any k with free classical storage. Take a nonnegative unit top eigenvector of an optimal induced subgraph, extended by zero. Use its full orbit under cube translations and coordinate permutations as branch amplitudes with common rescaling to unit columns. This packing has uniform edge overlap Λ_k/m by transitivity and the Rayleigh quotient. Reading the sign X on each represented pair and returning a fair answer on unpaired words achieves that uniform attenuation.

For the [record tolerance d](Records.md) below one, every a_i≥√(1−d²). Hence the lower bound can also use √(1−d²) in place of the observed geometric mean. The same orbit encoder with the actual tilted sign compressed to each support gives upper bound (1−Λ_k/m)/2 since its diagonal is preserved exactly. This bounds the change of the optimum from the balanced case by (1−√(1−d²))/2.

## A four-depth prediction

For three balanced gaps and two qubits the optimal error is **1/6**. A square realizes Λ₄=2. Choose uniformly which two of the three sides stay coherent. The forgotten side can still be read classically. With one qubit the corresponding error is 1/3. With three quantum levels the best graph is the three-vertex path, giving (1−√2/3)/2 as in the earlier visibility experiment. This last value allows unrestricted classical flags.

If instead all three have a=4/5, b=3/5, two qubits give error **(2√10−5)/15**. In the same model the sweep probability falls from 1/8 to (8/25)³. The one-event bound remains a lower bound. Measuring the common tilt makes the full distance formula available. These examples concern the path, separate from the triangle of independent detectors.
