# From the actual question bank to the sharp conditional cost

[Report 31](../README.md) · [Entropy proof](Geometry.lean) · [Imported bank](Bridge.lean) · [Ancilla test](Ancilla.lean) · [Replay](replay.sh) · [Transcript](lean.log)

## 1. Which entropy theorem is checked?

The Lean calculations use natural units. Divide both sides by $\log 2$ for bits. Define
$$
 F(x)=\log 2-\mathrm{binEntropy}((1+\sqrt x)/2),\qquad 0\le x\le1.
$$
For a finite law on attained alternatives, write $a$ for the child mean vectors and $b=Ea$. Put $u=\|b\|^2$, $v=E\|a-b\|^2$ and $q=E F(\|a\|^2)-F(u)$. A `Cell` is one old record value. A `Tree` allows different numbers of children and different positive conditional laws at each such value.

`F_convex` proves strict convexity on the closed interval. It first establishes strict convexity of $L(s)=\log((1+s)/2)-\log((1-s)/2)$ on $[0,1)$ by its derivative $2/(1-s^2)$. Hence $L(s)/s$ grows strictly, so the derivative $F'(x)=L(\sqrt x)/(4\sqrt x)$ does too. Continuity handles the endpoints. The same slope argument for $F$ gives strict superadditivity for positive arguments with sum at most one.

`Cell.energy` proves $E\|a\|^2=u+v$ from finite sums. `Cell.fixed` proves $q\ge F(u+v)-F(u)$ with equality exactly at constant child radius. `Cell.universal` adds the bound $q\ge F(v)$ with equality requiring also $b=0$ or $v=0$. `Tree.absolute` proves the averaged bound $E q\ge F(E v)$ and equality requires equality in each cell and common $v$. At positive total displacement every old vector must then vanish. `Tree.fixedRadius` treats a common old radius and equality at a common child radius.

## 2. Arbitrary old profiles

`Tree.exists_level` finds $t\in[0,1]$ satisfying $E\max(u,t)=E(u+v)$. `Tree.price` proves
$$
 E q\ge E[F(\max(u,t))-F(u)].
$$
Equality holds exactly when every child has squared radius $\max(u,t)$ for its own parent. For $0<t<1$ the function $F(y)-F'(t)y$ on $[u,1]$ is uniquely minimized at $\max(u,t)$. The affine correction cancels on averaging. At either endpoint equality of the first moments with ordered bounds fixes every value. This also proves that a nonunique threshold cannot lead to distinct minimizing profiles.

`right_angle` characterizes equal radii of the balanced pair $x\pm y$ by orthogonality. `realize_pair` constructs its law and checks its variance and entropy charge given perpendicular vectors in the allowed ball. Thus with two or more directions and freely preparable children the profile is sharp. Give parent $x$ a perpendicular displacement of squared length $\max(\|x\|^2,t)-\|x\|^2$. This achievability requires the corresponding conditional preparations. It says nothing about the posterior law of an externally fixed instrument.

## 3. Direct use of Claude's tables

The replay compiles [ManyQuestions.lean at 531d20f7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean) unchanged. `Bridge` imports that module. An admitted real table bank has a nonempty dimension list, an exhaustive finite list of questions without repetitions and at least two questions satisfying `ManyQ.Questions`. Each mixture has positive whole. The proof normalizes by that whole. `Mix.ball` invokes `cone_many` and `Bank.image` uses `ball_full` with a single real residual square. Together these give the unit ball exactly. `Bank.table_floor` checks the entropy inequality for the actual normalized table means. `Bank.sharp` realizes the balanced orthogonal pair as table mixtures.

On the bank coordinates, `Bank.E` is the real linear projection specified by trace and question moments. `trE`, `obsE` and `idem` prove preservation and idempotence on arbitrary real matrices. `positive` uses `dens_eq` to exhibit the image of every normalized Gram mixture as the normalized Gram table of a concrete new mixture. The formula therefore gives a positive projection in this table model.

`packet_chart` specializes the bank to the five verified axes of three wires. Taking $x=(6/7,0,0,0,0)$ and $y=(0,\sqrt{4/147},0,0,0)$ proves a real mixture pair with $u=36/49$, $v=4/147$ and charge $F(16/21)-F(36/49)$. The squared radii coincide with the December coordinates. These are independently built table mixtures. No operation transporting an original packet receipt into a Clifford expectation is presumed.

## 4. The obstruction with an ancilla

`Ancilla` installs a pair of real anticommuting questions, exchange and sign, in that same bank definition. The projected matrix is $(A+A^\top)/2$. `bell_pos` proves positivity of the unnormalized projector on $|00\rangle+|11\rangle$. `bell_test` proves that after applying the projection to its second factor the quadratic form on $|01\rangle-|10\rangle$ is $-1$. Thus `fails_with_ancilla` gives a concrete violation with a two-dimensional spectator. The same real matrices witness failure for the corresponding complex linear extension.

The 60 new theorem declarations include auxiliary lemmas. The formalization covers the finite vector entropy inequality, its equality geometry, Claude's real-table specialization and the explicit obstruction. The complex classification, von Neumann spectral interpretation, relative-entropy data processing and recovery arguments in the report are separate mathematics.

For replay supply `MATHLIB` at the pinned checkout, Lean 4.36.0 and access to the pinned Git object. Run `bash replay.sh` and compare with `lean.log`. The script checks SHA-256, treats warnings as errors, prints selected axiom dependencies and builds in scratch.
