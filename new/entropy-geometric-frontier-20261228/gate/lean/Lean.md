# Formal checks on the actual nine slots

[Lean source](Gate.lean) · [Input comparison](panel.py) · [Clean build](replay.sh) · [Axiom reports](lean.log)

## What is verified

The eight-bit comparison uses binary rows $22,41,73,134,97,146,148,104$. For each of the ten published E and U layouts, **banks** checks the five positive address writes, the installed nine grades, the five actors found in the bank, both route traces with every response and new slot-7 grade, and five successful inverse writes restoring all addresses. **false_controls** checks both fabricated fifth success and unchanged seventh target on both routes in all ten layouts. Each fabricated trace fails verification. The input comparison checks that the ten literal layouts come from the exact [pinned layout file](../inputs/simultaneous-axis-replay.json).

**fixture**, **coarse** and **signed** compute the post-attempt grade traces, success counts, common refusal and endpoint, and opposite inversion parities on the successful words. The conversion of these parities to relative signs uses the stipulated anticommuting lift and grouped squares. No executed signed operation is presumed.

## How an observation loses the distinction

On the displayed two routes, let $f$ read a post-attempt target. Write $(a,b)$ for its values at attempts seven and eight on the negative route, $(c,d)$ on the positive. The rest of the observations agree. By **chronological** and **histogram**, the ordered readings coincide precisely under direct matching, and the multisets coincide precisely under direct or exchanged matching. **weighted_pair** proves that the exchanged case without direct matching is invisible only for equal weights at these two attempts, assuming common positive weights across routes. **minimum_bit** shows a binary decoder exists exactly on separation of the two possible records.

For a joint panel of binary tests $x\mapsto B(v_i,x)$, direct matching means every $v_i$ misses 103. Exchanged matching means every $v_i$ misses 7. These are **panel_chronology**, **panel_histogram** and **weighted_panel**, proved for arbitrary menus. All five individual actor histograms coincide across routes, yet the joint histogram for actors 36 and 99 separates them. Grade 16 separates even by one histogram. The full grade histogram also separates.

## Time weighting and F09

**mask_51** and **archival_slots** use $B(204,x)=51\cdot x$. The changed attempts give 01 on the positive route and 10 on the negative one. Losing the time label can now be priced exactly. Suppose an exposed event consists only of one of these two attempts, with the same within-route fraction $a$ on attempt seven for both routes, and $p$ the positive-route fraction among all exposures. These quantities are conditional on a specified ledger.

Write $m=2p-1$ and $c=2a-1$. The bit-only cells 0 and 1 have weights $(1\pm mc)/2$ and respective conditional means $(m\pm c)/(1\pm mc)$ when both are occupied. **timed_weights** and **timed_defect** give
$$
 U(1-m^2c^2)=(1-m^2)(1-c^2),\qquad
 V(1-m^2c^2)=(1-m^2)^2c^2 .
$$
For balanced routes, $r^2=U=1/2$ iff $c^2=1/2$. **timing_ratio** reduces this to $u^2-6uv+v^2=0$ for positive attempt exposures $u,v$ with $a=u/(u+v)$. A finite positive integer ledger cannot attain these irrational ratios. This is an event ledger. A retained histogram of both responses on each individual run is a different record.

**adjoint**, **residual_output**, **conditional_return**, **quarter_iff** and **full_defect_iff** establish the weighted two-sign algebra directly on pairs of real readings. With positive fraction $t$, the retained part is the constant pair given by the weighted mean. Multiplication by the sign is $T$, and $L=(I-P)TP$. Then $L^*L=PT(I-P)TP=4t(1-t)P$. The rotation $(2P-I)T$ acts by a quarter turn on the constant and residual exactly when $t=1/2$. At zero mass on one side the weighted form is degenerate and the mixed plane is absent. No physical inner product is an input.

## Widening the legal order

**complete** proves the recursive enumeration accepts precisely all legal orders at given length drawn without replacement from the indicated stock. For two copies each of A through D, **all_orders** verifies 44 distinct orders, 28 positive relative to grouped squares. Every one restores the target and refuses E after four successes. Requiring four distinct first actors leaves 16 orders with eight of each sign, by **strict_orders**. These are counts of possibilities.

Here successful ordinals omit the refusal. **single_cut** verifies that every one of the eight individual grade cuts on the 16 orders has an opposite-sign partner for each order. **two_times** verifies that the XOR of the probes by $36+96$ in binary addition at successful ordinals two and six yields the inversion bit. **chronology_code** verifies the two probes by 36 and 96 at those same ordinals give 16 different four-bit records. The checks give no authority for extra reads or formation of a temporary actor.

## Build and limits

Set `MATHLIB` to a prepared Mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and run `bash replay.sh | diff -u lean.log -` in this directory. Lean 4.36.0 checks the file with warnings fatal. The 39 public theorems have printed axiom reports using at most `propext`, `Classical.choice` and `Quot.sound`. The finite examples use kernel decision. The 270-layout census, transcendental entropy estimates, physical source identification, acquisition and authorization are outside this Lean check.
