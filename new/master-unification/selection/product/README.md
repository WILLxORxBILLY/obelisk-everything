# Selection after mixing, even when the accepted spectator changes

[Master XI wire](../../matching/WIRE.md) · [Native production](../stock.py) · [Matrix controls](check.py) · [Lean components](Product.lean) · [Replay](replay.sh)

Let E be the delivered memory, R a private spectator and T half the trace norm of the difference. Work with finite-dimensional real or complex operators. All probability and instrument statements assume the indicated physical implementations. No assumption of a prior on candidate devices is used.

## 1. Sharp product lemma

Let Ω=σ⊗τ be a product of density matrices and let 0≤G≤Ω have trace g. Write G_R=tr_E G, **without** dividing by g. Then

    T(G, σ⊗G_R) ≤ g(1−g).

For 0<g<1 equality holds exactly when, on the product support, G=PΩ for a projection P commuting with Ω and tr_E[(σ⊗I)P]=g I_R. Every selector saturating this bound thus returns the original spectator marginal after normalization. This conclusion allows the selection to be coherent and act on a purifier. The elementary estimate against gΩ does not by itself prove the estimate against σ⊗G_R.

**Proof.** The endpoints are immediate. For g>1/2 apply the claim to Ω−G and replace P by I−P. Suppose 0<g≤1/2. Restrict to the product support, which also contains both compared operators. Let M be the positive spectral projection of G−σ⊗G_R and Y=tr_E[(σ⊗I)M]. Both are effects. Lift functions of Y by the identity on E. Define

    A=(1−2g)I+Y,
    f(y)=max(0, 1−√((1−g)(1−2g+y))) / √g,
    F=f(Y).

For 0≤y≤1 the following bounds hold.

    (1−√g f(y))² ≤ (1−g)(1−2g+y),
    f(y) ≤ 2√g,         y f(y)² ≤ g².

In the last inequality equality requires y=g. The first follows by definition. For the second use (1−2g)²≤(1−g)(1−2g+y). This also proves the last bound strictly when y<g/4. For y≥g/4 put u=√(y/g)≥1/2. Then u−g≥0 and

    u²(1−g)(1−2g+g u²)−(u−g)²
       = g(u−1)² [(1−g)(u+1)²−1].

The bracket is at least 1/8. Taking roots gives f(y)≤√g/u, strictly unless u=1. At y=g one has f(g)=√g.

For every vector x, the triangle inequality and 0≤M≤I give

    ‖√M x‖ ≤ √g ‖√M F x‖ + √(1−g) ‖√A x‖.

Weighted Cauchy–Schwarz yields M≤FMF+A, with no assumption that M and Y commute. Consequently

    T(G,σ⊗G_R) = tr[(M−Y)G]
               ≤ (1−2g)g + tr(FMF Ω)
               = (1−2g)g + tr(τ Y f(Y)²)
               ≤ g(1−g).

Equality forces Y=gI on the spectator support because τ is faithful there. Thus tr MΩ=g and tr MG=g. Positivity gives MG=G and M(Ω−G)=0, so P=M works. Conversely these projection conditions imply G_R=gτ and the distance is g(1−g) by the two orthogonal blocks. ∎

For a product with simple spectrum, P must select product eigenvectors. If different subsets of σ's eigenvalues have different sums, every spectator column must use the same subset. Degeneracy permits a fundamentally different selection, exhibited in §3.

## 2. Imperfect mixing and the last exposed discard

Let Ω now be an actual nominal joint output and T(Ω,σ⊗Ω_R)≤β. For 0≤G≤Ω of trace g,

    T(G,σ⊗G_R) ≤ g(1−g)+c(g)β,
    c(g)=4g if g≤1/2,    c(g)=min(2,1+4(1−g)) otherwise.

For 0<g≤1/2 use the same M and F on the whole space. Replacing Ω in tr(FMF Ω) costs at most 4gβ since 0≤FMF≤4gI. The extreme masses g=0,1 are immediate. For 1/2<g<1 put q=1−g. Applying the low-mass estimate to Ω−G and adding the original distance β gives coefficient 1+4q. A second argument caps it at two. For the same Helstrom projection M, apply the multiplier at mass q to the effect I−M, with F now computed at I−Y. Then

    tr[(M−Y)G] ≤ (1−2q)q + tr[(M−Y+F(I−M)F)Ω].

Indeed the complement effect difference is Y−M, so adding its estimate on Ω−G to tr[(M−Y)Ω] gives this bound. In the trace against σ⊗Ω_R the first two terms cancel and the last contributes at most q². When comparing Ω with σ⊗Ω_R the Y term vanishes since the spectator is the same. Put Z=F/√2. Then 0≤Z≤I and

    ‖Mx‖² ≤ 2‖MZx‖² + 2‖(I−Z)x‖²
           ≤ 2‖MZx‖² + 2(‖x‖²−‖Zx‖²).

Since M is a projection this gives 0≤M+F(I−M)F≤2I, hence the claimed cap. In particular c(g)≤4g. The robust constants are sufficient, with no optimality claim.

Use [XI's private slot protocol](../../matching/WIRE.md#3-why-the-same-path-suffices-against-coherent-memory). Its averaged accepted output A has trace p and decomposes as G+H with tr H=b, g=p−b and 0≤G≤Ω. Good live slots act on the side system alone. Completing their filters by failure branches, with ideal delivery on those branches, gives Ω after ignoring flags. This uses the prescribed nominal channel law even on correlated inputs and the completed branches. For s=7, b≤min(p,(1−p)/112). When p>0,

    T(A/p,σ⊗A_R/p) ≤ min(1, [p−g²+c(g)β]/p)
                     ≤ min(1, 1−[p−min(p,(1−p)/112)]²/p + 4β).

Indeed H contributes at most b by positivity. This controls the state against its **accepted** spectator. A test on one accepted run supplies no lower bound on p.

**Delayed exposure.** Suppose new nominal discards cannot reach the side processor during the last L contacts through completion of all decisions. Require the nominal contacts there to act independently of the side system, as Ψ⊗id on retained systems up to separate side processing. On each good branch the remaining filters act solely on the already available side system, hence commute past those L prescribed contacts. Apply their joint replacement bound β_L to the resulting subnormalized input. This gives the alternative (b+gβ_L)/p. All earlier discards may be exposed. Old side memory need never be reset.

More generally group accepted good histories by j, the last delivery of a nominal discard to the side processor, taking j=0 for no deliveries. Suppose subsequent decisions to keep records isolated use only that side system and private randomness, before seeing any such record. On those suffixes the same product action applies and no later record may influence these filters. Then each group has output (Ψ_N⋯Ψ_{j+1}⊗id)(γ_j) on some subnormalized input of trace g_j. To see this, fix a prefix through delivery j and pull every later no-delivery filter on the residual past the corresponding contact. Sum those positive inputs over prefixes. For a **common** comparison state σ at the end,

    T(A/p,σ⊗A_R/p) ≤ (b+Σ_j g_j β_{N−j})/p.

Take β₀=1. For a prescribed sequence use its trajectory from one fixed initial input as the comparison at every cut, as allowed in [XI](../../matching/COEFFICIENT.md). The g_j are weights of the corresponding positive terms in the averaged good map. Bounding them requires additional evidence. Classifying a record by its content and then silently suppressing it already exposes it to the classifier.

## 3. Native saturation with one hidden sign

With access to the full purification of Ω, every 0≤G≤Ω is attainable by a side filter. In the Schmidt basis use the effect (Ω⁻¹ᐟ²GΩ⁻¹ᐟ²)ᵀ on the supporting purifier. Direct contraction gives G. In XI the receiver may withhold delivery on failure and be honest on success, giving b=0. This requires actual access to the purifier before that return. A mixed classical log alone need not grant it.

Use exact replacement by I/16 on half a maximally entangled pair, so Ω=I/256. In the SWAP implementation this requires coherent access to the old input and the partner purifying the fresh replacement. Let J_x be the signed orthogonal matrices of the issued 256 profiles in the [installed lift](../../reference/READER.md). The vectors vec(J_x)/4 are a real orthonormal Bell basis and each has maximally mixed marginal. Any k of them give a projection meeting the lemma with g=k/256. The rank condition forbids equality at other probabilities for this Ω. At k=1 even a perfect nominal reset can yield conditional distance 255/256 without a single faulty live term.

Use the [returned comparison rows](../data/stockE.json) to ask just B(y,x) for some nonzero grade y. Conjugation gives (J_y⊗J_y)vec(J_x)=(−1)^B(y,x)vec(J_x). The two half banks give accepted states

    ρ_s=(I+s J_y⊗J_y)/256,       s=±1,       p=1/2.

They are orthogonal despite identical marginals. Both attain the bound. For each of the 135 symmetric nonzero grades exactly one of the [nine original settings](../../matching/WIRE.md#2-native-synthesis-before-the-probability-bound) reads the required local sign in its own basis. For each of the 120 skew grades the situation changes completely.

## 4. Exact local price of reading a skew sector

Fix y with J=J_y skew. A joint test of J⊗J distinguishes the sectors perfectly. Local real protocols without a shared nonclassical auxiliary cannot distinguish them even on arbitrarily many copies. Transposition on all R registers interchanges the two tensor powers, while each real product effect is fixed. This holds for finite local protocols with classical communication by summing their product effects. The parties here are E and R. Counting R as an accessible testing port is an extra experimental grant.

Give the parties one independent two-rebit state α. Write K for the real matrix with rows (0,−1),(1,0) and t=tr[α(K⊗K)]. For equal priors, any positive number of copies and a single such auxiliary, optimal success by local real operations and classical communication is

    (1+|t|)/2.

**Proof.** Write Δ for the difference of the two tensor powers. Its trace norm is two. Each real product effect is unchanged by transpose on all right-hand systems including the right auxiliary. Hence its response to Δ⊗α equals its response to Δ⊗(α−α^Γ)/2, where Γ transposes just the right auxiliary. A real symmetric two-rebit density has just one skew-skew coordinate, so (α−α^Γ)/2=t(K⊗K)/4 has trace norm |t|. The binary testing bound gives the claim from above. On one copy measure the symmetric involution J⊗K on each side and multiply the signs. Its mean is st. Use the known sign of t. This attains the bound. ∎

One local dimension on either side cannot supply this resource. Real separable references have t=0. A minimal perfect choice is α₊=(I+K⊗K)/4. For each possible local outcome pair a,b, the partial trace over the tested copy after Lüders projections is (1+a·b·s)α₊/4. Indeed α₊ commutes with K⊗I and I⊗K, the single terms have zero trace on the input, and (K⊗K)α₊=α₊. Thus conditioning on any possible pair returns the same reference after discarding the tested copy. This is marginal return for reuse on independent inputs with isolated waste. It does not certify decoupling from every retained purification.

[Caves, Fuchs and Rungta, equations 3.2–3.6](https://arxiv.org/abs/quant-ph/0009063) identify |t| as real concurrence and analyze this mixed-state family up to sign. Their entanglement identity is prior art. Here the operational question concerns the entire native skew bank of equality cases, the many-copy local test, explicit coupling and return. No literature priority claim is made.

## 5. A supplied coupling and exact turn counts

The helper comparison needs physical access beyond the original carrier. Give each side its local rebit, the original 120 charged turns, one additional positive turn with skew actor T=J₆⊗K, and the grade-six detector on the original carrier. The K component of a grade is now a bit. A turn by T toggles this bit exactly when the original part pairs with 6. Original turns leave it fixed. The matrices are the signed quarter turns (I+actor)/√2.

Conjugate J_y⊗K forward to ±J₆⊗I. When B(y,6)=1 issue T then y. When B(y,6)=0 first issue a charged c pairing with both y and 6. Now u=y⊕c is charged and pairs with 6. Issue T then u. Such c exists for every remaining skew y in the issued tables, verified in [both charts](check.log). The signed matrix fixes the output polarity. T must act at least once and any effective T leaves the original part paired with 6, so one more original turn must follow its last effective occurrence. A silent start additionally needs an earlier original turn. This proves the two-turn minimum in 64 cases and the three-turn minimum in 56 cases for this menu per chart, with one final detector read per side. To realize the Lüders instrument used above, reverse each rotation after reading using three positive turns per inverse up to phase. Total per side including these reversals is eight or twelve turns. No local turn stock alone can supply the shared auxiliary.

## 6. Reproduction and scope

After the parent production replay, run `bash replay.sh` here. [Seven Lean components](lean.log) prove rational scalar inequalities and accounting identities. The functional calculus, channel, transposition and continuity arguments above are written proofs. [Independent checks](check.py) use the returned eight comparison rows of each chart, earlier signed axes, integer Bell and coupling matrices, exact rational scalar cases and auxiliary outcomes on the canonical two-dimensional block of a real skew orthogonal matrix. A final numerical stress test uses tolerance 10⁻¹¹ and provides no exact proof. In the fixed eight-generator bank the helper search takes at most 120 candidates per silent grade. Computing a selection bound takes a constant number of scalar operations given its inputs. Acquiring β, exposing the correct waste or isolating a suffix and implementing coherent filtering are separate costs.
