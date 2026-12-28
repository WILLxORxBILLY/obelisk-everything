# What a delayed probability test costs

A record can preserve every named response and still make a population question expensive. The late reader in O010 gives an instance where the two claims use the same character table. The character table gives an exact dimension obstruction. Its inverse, weighted by the reader's calibration, gives the exact number of trials. The entropy of a retained writing choice and the entanglement of the writing source enter through separate hypotheses.

## O010, O014, P040–P041, X025–X030 · Which differences survive?

Let $V=\mathbb F_2^n$, $D=|V|$ and $\chi_a(z)=(-1)^{a\cdot z}$. The two stations write $x$ and $y$ before learning the mask $a$. For $Z=x+y$ the one reported sign has conditional mean $\beta_a\chi_a(Z)$, with $0<\beta_a\le1$ for every nonzero mask. The constant mask has strength one by convention. The coefficient of a probability law $p$ is $\widehat p(a)=\sum_z p(z)\chi_a(z)$. The available population means on any fixed set $A$ are $\beta_a\widehat p(a)$, $a\in A$. Their common kernel on signed mass-zero perturbations is the span of the unqueried nonconstant characters, by orthogonality. In particular, for any missing $a$, the two probability laws $p_\pm(z)=D^{-1}(1\pm\chi_a(z))$ have identical available means and give respective masses $2/D$ and zero at $Z=0$. Taking $X=0$ realizes these as legitimate preparations. An adaptive choice confined to $A$ faces identical transcript distributions by induction, using independent rows at every step.

This is the linear population version of the period quotient in O014. For individual deterministic inputs, answers to masks in $A$ recover the coset modulo $\operatorname{span}(A)^\perp$. A basis thus suffices to separate individual inputs. For an arbitrary population accessed by one question per fresh row, a basis leaves unqueried character coefficients free. In X025–X030 the corresponding conditional claim also involves all characters: a distribution of hidden binary words in a fixed visible fibre is uniform exactly when all its nonconstant parity means vanish. In P040–P041 every complete prediction fibre can contain all $2^d$ delayed event strings. If a new reader accesses those strings through calibrated named characters on fresh independent histories in that fibre, every unqueried parity again supports a pair of indistinguishable populations. The history theorem supplies the preparations. Independent sampling and the character readout are additional conditions. [Recovered delayed reader](archive/295)

The calibration has a dimension consequence even at arbitrarily small positive strength. Fix $X=0$ and denote the joint record at the cut by $\rho_z$. Include every billed persistent flag and take the expectation over any fresh readout coins to obtain a linear functional $\ell_a$ of the record. Set $F_b=D^{-1}\sum_z\chi_b(z)\rho_z$. Then $\ell_a(F_b)=\beta_a\delta_{ab}$ on nonzero masks, while trace is one on $F_0$ and zero on the other $F_b$. The $D$ operators $F_b$ are therefore linearly independent over the reals. A classical record has at least $D$ joint values. A quantum joint record of dimension $q$ has $q^2\ge D$. For classical blocks of quantum dimensions $q_j$, the bound is $\sum_j q_j^2\ge D$. These bounds use a single joint record space and do not require the later observables to commute. They are necessary linear dimension bounds. Locality and exact signed product constraints, such as the ones tested in X018–X024, can force additional dimension. The dimension bound applies to each fully calibrated row of a public program. For the trial bound below, a program that changes the encoding changes the hypothesis. Each row has its own record space map $z\mapsto\rho_z$, and cumulative exposure to masks is part of its design. [Recovered public schedule](archive/291)

## O010, B003–B004 · The exact cost of weak responses

The reciprocal-sum proof in O010 extends to any centred real population contrast $f(z)=\sum_{a\ne0}c_a\chi_a(z)$. Define $L=\sum_a|c_a|/\beta_a>0$. Consider the two hypotheses $\mathbb E_p f\le-\Delta$ and $\mathbb E_p f\ge\Delta$, for $\Delta>0$. The exact answer below applies when the explicit pair of populations is admissible.

Ask $a$ with probability $|c_a|/(L\beta_a)$ and multiply the answer by $\operatorname{sgn}(c_a)$. The resulting iid sign has mean $\mathbb E_p f/L$. Put
$$
g(z)=\sum_{a:c_a\ne0}\frac{\operatorname{sgn}(c_a)}{\beta_a}\chi_a(z).
$$
If $\Delta\max_z|g(z)|\le L$, the laws $p_\pm(z)=D^{-1}(1\pm\Delta g(z)/L)$ are nonnegative and give $\mathbb E_{p_\pm}f=\pm\Delta$. At every mask in the support, the signed answer has mean $\pm\Delta/L$. At every other mask the answer is fair under both laws. Any adaptive transcript on these populations can be simulated from $R$ independent signs of bias $\pm\Delta/L$ and independent fair randomness. At each question, use the next sign with its prescribed orientation, or a fresh fair sign if the coefficient vanishes. Then use the simulated history to select the next question. Equal-prior likelihood comparison for the independent signs is majority with fair ties. Its average success upper bounds the worst-case success of any adaptive protocol. The proposed independent mask policy attains the same bound by monotonicity of majority success in the sign bias.

For equality, $f(z)=D\mathbf1_{z=0}-1$ has every coefficient one and $\Delta=1$. Here $\max_z|g(z)|=L$ because all characters equal one at zero. The proof gives the exact O010 formula with $L=\sum_{a\ne0}\beta_a^{-1}$, and shows which tests attain it. Arbitrary payoff functions or population restrictions need their own positivity and admissibility check for this converse. [Recovered statistical reduction](archive/295)

There is an information calculation for the same pair. For a fair latent hypothesis $S$ and an observed transcript $T$, set $P_\pm(t)=\Pr(T=t\mid S=\pm)$. Applying $h_2(u)\le2\sqrt{u(1-u)}$ to the posterior, as in B003, yields
$$
H(S\mid T)\le\sum_t\sqrt{P_+(t)P_-(t)}.
$$
For the optimal mask policy the likelihood ratio depends only on the signed answers. The sum on the right factors and is $(1-(\Delta/L)^2)^{R/2}$. A lower bound for the best worst-case error is
$$
\frac{1-\sqrt{1-(1-(\Delta/L)^2)^R}}{2}.
$$
Indeed the equal-prior error is $(1-\operatorname{TV})/2$ and Cauchy–Schwarz applied to the difference of square roots times their sum gives $\operatorname{TV}\le\sqrt{1-(\sum_t\sqrt{P_+P_-})^2}$. The exact binomial risk remains the sharper finite answer. The conditional entropy here is posterior uncertainty about a population hypothesis. B003 also uses affinity for a dark input and a filtered bright input, then uses an operator hypothesis to relate the corresponding spectral distribution to the entropy of a physical register. That extra operator step does not follow from this transcript calculation. [Recovered source-entropy theorem](archive/305)

## O010, J038–J046, C040–C042 · Paying for the setting

The archived free-setting equality for one entangled pair distributes error over three nonzero offsets for each writing setting. Let $K$ label the effective setting, with weights $w_k$. Uniform error on $D-1$ offsets forces $w_k\le3/(D-1)$, because each of the three offsets for that setting receives $w_k/3$ and other contributions are nonnegative. Consequently $H(K)\ge\log_2((D-1)/3)$. For even $n$ the $\mathbb F_4^\times$ orbits partition the nonzero offsets into triples and attain equality. At $D=256$ there are 85 settings. Retaining the explicit setting uses at least 85 values at each reader who must know it, or seven whole fixed-length bits. Independent readout randomness has $H(K\mid U)=H(K)$. With a retained record $R$ and $U$ independent of $(K,R)$, $H(K\mid R,U)=H(K\mid R)$. This is the probabilistic form of the J042 observation that a helper computed from a report adds no distinctions to its fibres. C042 supplies a useful qualification: changing what operations can interrogate a record may change its prediction classes. The setting bound concerns a reader required to know the original setting at equality, and the fixed-reader cost below allows alternative encodings. [Recovered calibration audit](archive/222)

The fixed-reader proof gives a quantitative stability conclusion. Adopt the high-visibility hypotheses and widths of the O010 **Entropy Margin Theorem**. Write $v_a=1$ on the common quarter $K$ supplied by its reader theorem and $v_a=b$ elsewhere, with average $F_*\ge0.9999$ and $b=1-4(1-F_*)/3$. Use $\alpha_a$ for the optimized fixed-reader Fourier coefficients, including $\alpha_0=1$. Brackets denote averages over all $D$ masks, including when restricted to $K$. The recovered proof gives a nonnegative tangent excess $\Gamma$ with $\langle1-\alpha\rangle_K\le1000\Gamma$ and
$$
E_{\rm av}-G_2(F_*)=\Gamma+m(\langle\alpha\rangle-F_*),
\qquad m=G_2'(F_*)\in(2.8,3).
$$
Here $E_{\rm av}$ is the mean Schmidt entropy in the source decomposition used by the proof. For $r=\langle b^2\mathbf1_K(\alpha-1)^2/\alpha+\mathbf1_{K^c}(\alpha-b)^2/\alpha\rangle$, retain the exact remainder in the archived reciprocal tangent:
$$
F_*-\langle\alpha\rangle
=(1-b^2)\langle1-\alpha\rangle_K
+b^2\langle 1/\alpha-1/v\rangle-r.
$$
By the reciprocal-sum constraint the middle term is nonpositive. As $1-b^2\le1/3750$, substitution gives the strengthened inequality
$$
E_{\rm av}-G_2(F_*)\ge\Gamma/5+mr
\ge\Gamma/5+mb^2\langle(\alpha-v)^2\rangle.
$$
The quarter is chosen from the fixed left reader, independently of the pure decomposition. Infimizing therefore preserves the mean-square bound for the optimized Fourier vector. In particular at the optimal source charge these coefficients equal the bimodal profile on that quarter and its complement. This conclusion controls coefficients, with no assertion of uniqueness of the realizing channels. It uses the recovered operator estimates through the common-quarter theorem. The displayed remainder calculation is a written consequence of those estimates and the statistical constraint. [Recovered operator and entropy argument](archive/292) · [Recovered scalar proof](archive/243)
