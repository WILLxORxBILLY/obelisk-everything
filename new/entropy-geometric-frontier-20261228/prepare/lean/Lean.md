# Lean verification of initialization bounds

[Report 24](../README.md) · [Theorems](Prepare.lean) · [Dependency](../../cycle/lean/Window.lean) · [Replay](replay.sh) · [Transcript](lean.log)

## What the kernel checks

The common field is $F=\mathbb F_2$. A bank on cases $X$ is a subspace of functions $X\to F$. In the trajectory results let $X=\mathbb N$ and repeat the finite cycle to supply all indices. This indexes the proof. The act of reading a clock is never provided to a circuit.

* `Build A n B` appends $n$ products to a bank $A$. Each operand is drawn from the current span, so all available XORs are free. `cost_one` bounds each gain by one. `fresh` proves equality for an independent product.
* `budget_iff` characterizes feasibility for **any** finite-dimensional starting bank and any target $T$. Budget $n$ is sufficient exactly when a finite-dimensional $C$ contains $A,T$, has dimension at most $\dim A+n$, and satisfies `Generating A C`. This condition means that for every $A\le B<C$ some product of two members of $B$ lies in $C$ and outside $B$. Necessity follows by trapping the entire construction inside any intermediate bank closed for such products. Sufficiency follows by adjoining fresh products one at a time until reaching $C$. Thus a candidate extra span must support the full construction.
* `saturation_iff` gives the equality criterion with $C=T$ when $A\le T$. `extra` proves that a proper trapping subspace forces at least one unit beyond the dimension difference. This implication requires the supplied trapping condition to be verified on the actual data.
* `future_rank` uses [Report 23's lower bound](../../cycle/lean/Window.lean) on the span of all future translates of the sign. At $k\ge3$, for a $2^k$-periodic sign trace with injective $k$-windows, the span has dimension at least $2^{k-1}+k$ whenever it is finite-dimensional. Every computed bank used as an upper bound supplies that finiteness.
* `products` and `nine` give at least $2^{k-1}-1$ products, hence at least 255 for nine signs, from the constant and $k$ arbitrary raw columns. `extra_fair` increases this lower bound to $2^{k-1}$ given a proper trap in the future bank. `prepares` proves that preparing all linear coordinates of the state at every phase suffices to contain every future sign translate. It uses the same linear advance and probe at every step. `state_cost` applies the product bound to those prepared states. `affine_no` excludes any affine preparation. `fixed_no` explicitly defines the F18 turn by the bilinear pairing and rules out any fixed word of these turns on an affine start, for the preparation requirement just stated.
* `Slots` allows a larger class of operations with a separate cost model. Between arbitrary fixed linear maps each charged step adds a fixed vector multiplied by **any** case-dependent bit. `enabled` includes a conditionally enabled fixed transvection in this class. `Slots.capacity` and `slot_cost` show that this freedom still requires at least $2^{k-1}-1$ slots. The proof charges fixed directions and does not count the work to supply their coefficients.
* `split_leaf` treats a different experiment. Suppose the $n$ affine tests on one path separate an input $b$ from its opposite partner $c$. If the indicator of $\{b,c\}$ is affine on that whole path fibre, the linear parts of the path tests and the indicator together must be injective on the raw cube. Hence $k\le n+1$. `two_point_affine` verifies interpolation on a binary line. Identifying a separated pair and making its indicator available on a particular trajectory are additional steps.

The cost models here follow the stated hypotheses. These theorems do not themselves grant nonlinear gates, prescribe an initializer, compile the external control logic, or certify finite search tables.

## Reproduction

Use the same prepared checkout and toolchain as [Report 23](../../cycle/Replay.md). In this directory with `MATHLIB` set to that checkout and `WORKDIR` to a scratch directory, run `bash replay.sh | diff -u lean.log -` with shell pipe failures enabled. No network or project modifications are required. The two modules are copied into a temporary build directory. The log records source SHA-256 values, commands, versions and exit codes.

The run used Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Both compilations exited 0 with warnings fatal and both auto-implicit modes disabled. The 14 upstream and 28 new axiom reports use only `propext`, `Classical.choice` and `Quot.sound`. Neither source uses `sorry`, `admit` or `native_decide`.
