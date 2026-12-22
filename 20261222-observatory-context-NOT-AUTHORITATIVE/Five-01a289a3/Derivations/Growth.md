# When a finite predictive record costs exponential reversible memory

The P036, J064, X012 and early CLOCK calculations have a single extension to **every finite deterministic command system** with a fixed answer at each stop. This gives a classification by return paths, an exponential rate formula, and an exact composition law. The key is to distinguish the source of the commands from the device that must execute them. The source may choose any allowed word. The device has to be the same for all those choices.

## 1. Reduce the source before charging the apparatus

Let $X$ be the finite set of permitted initial states, closed under each total command $f_a$. The result asked for at any stopping word is $h(f_w x)$. At horizon $T$ choose one preparation per $x$, one fixed permutation per command, and one fixed readout. Include the empty word. No external age, discarded register, or stored command sequence is given to the machine. A quantum version uses density matrices, unitaries and one exact final measurement, charging the entire Hilbert dimension. This is a deterministic specification. Noise in B015 changes the problem.

Define $Q_r$ by equality of all answers through length $r$. Begin with equality of $h$. Refine by the tuple of old classes reached by each command. The refinement stabilizes at depth $d$ after at most $|X|-|Q_0|$ strict splits. Call the stable quotient $Q$. It is the minimum reusable output predictor, since distinct classes have a distinguishing word and the equivalence is preserved by every command. A merger inside a class is free for this predictive contract.

To see how reversibility changes the answer, start with one dimension per $Q_T$ class. At layer $t$ there are $r=T-t$ steps left. Each old class maps to a $Q_{r-1}$ class either by a command or by simply forgetting the longest tests. Denote the latter map by $\pi$. Set
$$
 m_{t+1}(y)=\max_{g\in\{\pi,f_a\}}\ \sum_{x:g(x)=y}m_t(x),\qquad
 D(T)=\sum_y m_T(y).
$$
This is the exact minimum in both models. Different classes need disjoint states, or orthogonal support spans, because a suffix gives certain distinct answers. Under one command the incoming dimensions add by injectivity. Different commands can reuse the same output space. Retaining already reachable states through $\pi$ deals with early stops. Conversely keep the previous slots under their coarser labels and add slots only to meet the displayed maxima. For each command independently, its old partial injection occupies the same number of slots as its already assigned inputs. Those assignments remain legal by commutation with forgetting. Subtract them from the demand and available capacity at each destination and inject the remaining inputs. Complete each injection to a permutation of the final slots. Its permutation matrix attains the quantum bound. See the [full layer construction](../Foundations/studies/Reversible.md).

On $Q$, include the identity along with the induced commands and set
$$
 (Lv)_y=\max_a\sum_{x:f_a(x)=y} v_x,\qquad F(t)=\mathbf1^{\mathsf T}L^t\mathbf1.
$$
Once the output is the entire stable class, this is exactly the recursion above. For the original report,
$$
 F(T-d)\le D(T)\le F(T)\qquad (T\ge d).
$$
The lower bound uses the first $T-d$ stable layers. The upper bound displays more information. Consequently boundedness, polynomial degree and the exponential base all pass to partial reports.

## 2. A graph test for the entire growth class

Draw the directed graph $x\to f_a(x)$ on $Q$. Collect into a component precisely those states which can reach one another. Process components in forward order, so every input from outside has already received its classification. A **collision within a component** means one command sends two distinct members of that same component to a common member of it.

**Growth theorem.** If there is such a collision the cost grows at least exponentially. If there is none then $D(T)=\Theta((T+1)^h)$ for a nonnegative integer $h$ given by the recursion below. In particular there is no intermediate superpolynomial, subexponential growth for this contract.

For a collision $a(x)=a(x')=y$, follow paths from $y$ back to $x$ and $x'$. Let $l$ be the greater path length. Slots at an origin lower-bound the slots at every successor one iteration later. Waiting by the identity fills unequal path lengths. At step $t+l$ each of $x,x'$ therefore has capacity at least $m_t(y)$. The colliding command requires at least $2m_t(y)$ at $y$ one step later. Iterate. The general upper bound is $|Q|$ times the previous total at each step. These are inequalities on simultaneous device requirements. A single physical run need not follow two paths.

For the other case let $c$ be a component and set its degree initially to zero. For every incoming arrow $x\to y$ with $x$ outside $c$, $y$ inside $c$, induced by command $a$, consider
$$
 h(c_x)+[\,\text{some }z\in c\text{ has }f_a(z)=y\,].
$$
Take the maximum of all these candidates and zero. This defines $h(c)$, and $h=\max_c h(c)$. The bracket asks whether the external contribution is **added to** circulating demand under the very same command.

Here is a proof. Write $H_t$ for the largest demand in $c$. With no internal collision, an output row gets either no internal term or one. A row without one imports at most $O((t+1)^{h(c)})$ by induction. A row with one gets at most $H_t+O((t+1)^{h(c)-1})$ for positive degree, with zero additional import in degree zero. Unrolling the maximum takes one largest pure import and a sum of the incremental bounds. This gives $H_t=O((t+1)^{h(c)})$.

For the lower bound, a pure import already supplies its degree, and a path of bounded length transfers that order to every member. For a maximizing import with internal predecessor $z$, choose a path of length $l$ from $y$ to $z$. Then
$$
 m_{t+l+1}(y)\ \ge\ m_t(y)+m_{t+l}(x).
$$
Summing on each arithmetic progression of step $l+1$ raises degree by one. Degree zero has the initial slots. This completes the induction.

## 3. The exponential rate is a finite matrix maximum

For each output $y$ independently select a command $a_y$, including identity. Form the zero-one matrix $A_{yx}=[f_{a_y}(x)=y]$. Write $\mathcal A$ for the finite set of matrices so obtained. Then
$$
 \lim_{T\to\infty}D(T)^{1/T}=\max_{A\in\mathcal A}\rho(A).
$$
Here $\rho$ denotes spectral radius. The optimizing choices specify which lower bounds are active. They are not a controller allowed to inspect the hidden destination.

For the lower bound $L^t\mathbf1\ge A^t\mathbf1$ by monotonicity. The maximum row sum of $A^t$ is at least its spectral radius, as follows by applying the matrix to an eigenvector of largest eigenvalue modulus. For the upper bound perturb the map on the probability simplex to $L_\epsilon(v)=Lv+\epsilon\mathbf1\sum_i v_i$ and normalize by coordinate sum. This continuous self-map has a fixed point by the finite-dimensional Brouwer theorem. The fixed point $v_\epsilon$ is strictly positive and
$$
 L_\epsilon(v_\epsilon)=\lambda_\epsilon v_\epsilon
 =(A_\epsilon+\epsilon\mathbf1\mathbf1^{\mathsf T})v_\epsilon
$$
for one maximizing row selection. Since $\mathbf1$ is dominated by a finite multiple of $v_\epsilon$, iterating $L$ bounds the upper exponential rate by $\lambda_\epsilon$. The eigenvalues are bounded by the largest row sum. Along a sequence decreasing to zero, take a subsequence with constant row selection and convergent eigenvalue and vector. The limiting vector still sums to one. The limiting eigenvalue is an eigenvalue of that unperturbed matrix, hence at most the claimed maximum. The stable-layer squeeze completes the proof.

## 4. Exact composition and how it fails under a shared controller

Take two separate contracts with joint initial possibilities the full product and a joint report of both answers. Suppose one can choose every pair of commands at each step, including independent physical identity commands. Then for every horizon,
$$
 \boxed{D_{12}(T)=D_1(T)D_2(T).}
$$
The depth partitions are products since each coordinate can be tested with the other waiting. The initial masses factor. Preimages of a pair under a paired command are products. Their sums therefore factor, and maximizing the two factors independently preserves the product. The coarsening operation is a simultaneous wait. Induct over the finite recursion. In particular the polynomial degrees add and exponential rates multiply.

If the two devices must be commanded together, separate optimal machines still give an upper bound. Already a synchronized reset demonstrates failure of equality. Reset a visible bit to zero by the only command. It costs $T+2$ slots. Two independent resets cost $(T+2)^2$. Only simultaneous resets on the four visible pairs cost $4+3T$, since three off-target slots persist and feed the single target at every layer. The initial data and observations agree in both experiments. Which composite operations are available changes the growth degree. This is precisely the qualification in C029–C032 about treating synchronized copies as free interventions.

## 5. Recover the earlier laws and expose the missing regime

* **The P041 scanner.** On a visible depth-$d$ stack of $k$ symbols, a left shift inserts a fixed neutral symbol. For any one deterministic map the demand of a state with a predecessor is its whole incoming mass, since those sums are nondecreasing from at least one. Each missing image contributes one retained slot at each layer. Thus $F(T)=|Q|+T(|Q|-|\operatorname{im} f|)$. The shift costs $k^d+T(k-1)k^{d-1}$. At $d=2,T=3$ the ternary predictive stack costs 27 and the six-symbol enriched stack 126.
* **The J064 settled plant and P038 graph.** One fixed target and fifteen visible transient predecessors give $16+15T$. Asking only whether settlement occurred changes the quotient first, leaving $2+T$.
* **CLOCK and COPY.** Every strict enlargement by joining an element fixes the destination under that same join. Components are singletons and each strict arrow raises the degree by one. The highest degrees are three for the registered subspace clock and eleven for the registered X012 two-cell price table. The exact leading coefficients require the predecessor sums worked out in [the clock calculation](../Foundations/Joins.md) and [COPY calculation](../Foundations/studies/Copy.md). Restricting the action menu can change those constants even when the stable quotient agrees.
* **Returning to an erased choice.** On a bit allow reset to zero and swap. The output-zero row collects both old masses. The other row takes the larger old mass. Starting at $(1,1)$ gives totals $2,3,5,8,13,\ldots$, exponential base $(1+\sqrt5)/2$. Allow the two constant maps instead and the total doubles each step. In both experiments there are only two stable predictive classes. The golden number here is an eigenvalue of a resource recurrence. P025's golden probability uses separate probabilistic hypotheses.
* **Lossless reference motion.** A menu of permutations on a closed family of named origins acts by permutations on its stable quotient, because inverses are positive powers on a finite set. Capacity is bounded. If a completion removes the seed and only completed comparisons remain, even the original distinction may leave the quotient. If the past is a required output one must include that obligation before computing the quotient.

[Calculation](growth.py) · [Exact output](growth.log) · [Obelisk quotient receipt](receipts/growth.json). For all 729 ordered pairs of three-state maps the test gives 36 bounded, 213 linear, 36 quadratic and 444 exponential classifications. Each was checked against finite slot counts and the constructive layer routine at short horizon. Independent products were checked through 32 steps and one partial-output product through eight. Classification for unbounded horizons follows from the proofs.
