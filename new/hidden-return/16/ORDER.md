# D · Undo at a selective aperture

## D1 · A real actor, a direction and a receipt

[Origin 44](https://github.com/WILLxORxBILLY/obelisk-everything/blob/639ef562/new/relational-origin/REPORT-44.md) and [45](https://github.com/WILLxORxBILLY/obelisk-everything/blob/639ef562/new/relational-origin/REPORT-45.md) ask which elementary action actually occurs. [Blueprint's feedback implementation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c990d4e7/new/blueprint-aperture/feedback.py) uses the active tap change, reads a reply, restores the tap and can control a later stencil. A valid comparison must bind that very actuator. [Elementary Action](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80/new/elementary-action/README.md) shows how even anonymous repeated access to the same factor can expose more than the aggregate. We take single committed actors with trusted access here. No geometric embedding of the rational mass table into this bank is assumed.

Use the comparison $B(x,y)=x^\top J y$ over binary vectors, J adjacency on the three-bit cube. Profiles are displayed as bit masks. Take the two installed frames
$$
 (1,2,4,8,16,32,64,128),\qquad (14,13,11,7,16,32,64,128).
$$
Both yield the same aggregate $x\mapsto\sum_v B(v,x)v$ on all 256 inputs. At launch $(p,s)=(23,0)$ the active actors are respectively $(1,2,4,16)$ and $(7,16)$. The turn adds $B(v,p+s)v$ to both banks. The active set stays fixed. Require a virgin actor in forward service. Its commit toggles one independent coefficient in each bank. All orders finish at $(0,23)$. Even $(16,7)$ can mean three prior payments or one if the frame is hidden.

The active graphs are a star and an edge. The star center is intrinsic. The edge ends are exchanged by symmetry. Symmetric waiting cannot choose an end. The results below accept every order allowed by the plant. They supply no first firing.

<!-- page -->

## D2 · Exact price of chronological reversal

Provide the actual installed frame and the currently paid subset S from the bank. Each real forward step supplies the actor a and updates S. The apparatus can use $(S,a)$ to control an arbitrary permutation of an additional log. At every cut it must be able to undo the **actual last** step and continue backwards exactly to the blank using only the current subset and log. Reverse operation is explicitly supplied in this test. No spin, date, caller priority or other record is hidden in the log count.

Let a finite relabeling group G act on the allowed orders. Require a G-fixed blank and equivariance of the log, controls and decoder. The output is an actor, transported under G, or stop. Let W denote the set of reachable ordered prefixes. Write $S(w)$ for the current subset.

**Theorem 16.8.** The exact minimum log cardinality is the smallest finite G-set E admitting an equivariant map $c:W\to E$ injective on each $S(w)$ fibre.

**Proof.** Two histories at the same subset and point would generate identical backward outputs and predecessor states until stop. Correctness therefore requires the injection. Conversely prescribe $c(w)\mapsto c(wa)$ for each allowed $(S,a)$. The map is well defined and injective on the required subset. Close each finite open chain into a cycle and fix unused points. This completion is canonical under every relabeling, hence equivariant for the entire family. Decode the last actor using the fibre injection, subtract it from S and apply the inverse permutation using that predecessor subset and actor. The empty history gives the fixed blank. Thus a static injection with this *particular* side information is dynamically sufficient. Removing the subset can make the same construction inconsistent.

The minimum is effective. Taking one distinct point per prefix with the natural action always works. Enumerate actions and maps up to that size. With an external orientation and no symmetry constraint the answer is just the maximum fibre size. In a free pass over m actors it is $m!$. Restoring the bank alone permits any order of clearing the occupied coefficients if actual single-actor access is available. Chronology adds the requirement of reconstructing the past.

<!-- page -->

## D3 · The twins and the four batches

**Corollary 16.9.** For the star with all leaf permutations and the edge with endpoint exchange, the minima are 26 and 3. For the ten taps with arbitrary orders inside the four batches and independent within-batch permutation symmetry the minimum is 235.

For the star the 24 full orders force distinct points with trivial stabilizer. At a fixed paid center and one leaf the two possible orders both need points fixed by the swap of the unused leaves. Neither can reuse any full-order point. Two additional globally fixed points suffice. Use the first through one payment. On a center and a leaf use the two according to who arrived first. For two leaves append the center and remaining leaf to their order. For three actors append the missing actor. Read these completions as full-order points. At each subset the map is injective and equivariant. For the edge use a fixed blank through one step and two exchanged points at completion.

For batches of sizes $3,2,3,2$ let $G=\prod_i S_{m_i}$. At each completed batch boundary the subset is fixed by G and the ordered prefixes form a single orbit with stabilizer the product of the remaining factors. The five distinct orbit sizes force disjoint points totalling
$$
 1+6+12+72+144=235 .
$$
At just one payment within a batch use the preceding boundary point. At two payments of three append the uniquely missing member and use the next boundary point. The paid subset disambiguates both uses. This attains all bounds.

This last price is for an order log on visible occupied tap cells. The permitted group treats the tap names within each batch symmetrically and the log has no access to values. If geometry or installed priority supplies an order, the corresponding unrestricted price is 144. Fold opportunities have fixed positions here. No return of the mass kernel or external data is included. The 235 and 5,759 prices answer different questions and cannot simply be added.

[Reverse any of the 170 histories](atlas/orders.html) · [Permutation constructors and checks](order.py) · [Exact trajectories](data/orders.json) · [Native comparisons](native/Orders.obl)

<!-- page -->

## D4 · What symmetry changes in the unbounded problem

There is also an existence result for B when a finite group acts on the alphabet, respecting inverses and silence, and permutes the labels. Require G-invariant reset constraints, equivariant input requirements and one fully specified answer at each promised cut. Consider a receiver whose log can be any finite G-set, initialized symmetrically. Require the transition at a transported letter to be the transported transition.

**Corollary 16.10.** Equivariance alone introduces no new existence obstruction for these specified answers. Apply 16.5. If the ordinary receiver works, take a tuple of copies indexed by g, feeding copy g the word $g^{-1}w$. Let G permute the copies by left translation. The initialization is fixed and each letter acts by a product of permutations. At reached required points all answers, transported back by their indices, agree. Decode that common answer. Use an invariant undefined output off the promised set if needed. Every reset fixes the whole tuple. Necessity follows by forgetting the action. The construction can cost much more than a minimal equivariant receiver.

This assertion requires already specified equivariant answers. If the policy still has to choose a single actor from a set, the required assignment may itself be impossible. In the edge experiment no answer at the symmetric blank can select one endpoint equivariantly. A two-actor batch, a supplied orientation or an external choice changes that requirement. A chronology log begins to distinguish orders only after actual deliveries.

**Remaining boundary.** The obstruction in A is specific to separate BC tests and to support-only bounds. It leaves a concrete next problem. On a rational boundary row with no common spectral identity, can every finite solution be replaced by one with a computably bounded joint C spectrum using the values of the shared moments? None of the finite-group, order-log or reference criteria converts that unknown-law problem into a regular classifier.
