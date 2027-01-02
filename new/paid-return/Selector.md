# The exact cost of selecting a shortest repair

## What is forced

Fix a nondegenerate alternating binary space of dimension d = 2m ≥ 6, a quadratic refinement q of either type and a nonzero singular home t. Write n = 2^(d−2). Give the controller every charged actuator and precisely one nonzero singular actuator, t. A stationary arm on the one damaged resident x has fixed actor a, mandatory hit B(a,x)=1 and at most k further literals B(w,x)=g. No scratch, priority, time index or competing enabled arms. Idle at 0 and t. Require a unique productive arm elsewhere and a shortest return from each nonzero x. Count installed nonempty arms individually even when several use one actor.

| Extra literals per arm | Minimum arms | Eight ports |
|---|---:|---:|
| below d−2 | impossible | below 6 |
| d−2 | n + 2^(m−1) + d−3 | 77 |
| at least d−1 | n + 2^(m−1) + 2 | 74 |

Both use exactly n+1 distinct actuators, also necessary. Exactly d independent fixed binary comparisons suffice and are necessary for a shared front end. Worst repair needs three productive turns. The stronger requirement of pointwise shortest paths matters. This is a space versus guard width theorem, not a bound on general machines with extra residents.

**Derivation.** Start with otherness as XOR, q(e_i)=1 and polar B given by the eight source rows. The resident action is x ↦ x+B(a,x)a. Closing positive sums from the eight ports gives 8,20,68,120. [repair.py](repair.py) calls the original native [derive](data/Class.obl) on the closure indicator, interprets its returned formula on all eight comparison columns in parallel, and uses that mask to generate possible actors. Breadth first closure backwards from 6 produces a *set* of admissible next answers per case before any tie is broken. Translate equal records into common-answer constraints. Reuse after every turn. The following proof generalizes the pattern found there.

## What is supplied

The nonzero fault alphabet, retained address of home, one exceptional actuator, ideal control, no intervening corruption, local incidence and permission for atomic guard evaluation are supplies. In general dimensions allow arbitrary linear guard rows. On eight ports both compilations actually use only charged rows and t. Charge is an algebraic bit, without energy units. On a hit q changes by q(a)+1. Without t neither charge class can reach the other. Zero cannot move. Repeating an unguarded hit undoes it. A rule allowing arbitrary pauses still admits a world with no return.

Call x hot when B(t,x)=1 and cold otherwise. Each hot pair x,x+t contains one of each charge, so there are n direct actors A = {a hot, q(a)=1}. On the cold hyperplane modulo t the refinement descends and its polar is nondegenerate. Consequently both charges occur off {0,t}. For any such cold x exactly n/2 members of A hit it. Indeed choose coordinates with t one hyperbolic basis vector and a singular dual u. Write W for their orthogonal complement. Then A consists of u+v+q(v)t for v in W. For x=bt+w with w nonzero in W the test is b+B(v,w), balanced. A spans the whole space since summing the four lifts at 0,v,w,v+w with B(v,w)=1 gives t.

The forced shortest answer sets now follow.

* Hot singular x needs its unique direct actor x+t.
* Hot charged x needs t, then the direct actor. A charged first hit cannot change q and the last hit into home must be charged.
* Cold x outside {0,t} needs exactly the choices a in A that hit it. It must become hot by a charged hit before either direct return (singular x) or the mandatory t hit and return (charged x). In particular no cold actor can start a shortest path.

This proves the actuator and distance bounds. With a common blind direction h, idle 0 forces h=t. But hot x and x+t need distinct actors. Thus even the action label needs full fixed rank. This argument counts linear observations including the mandatory hit where used as information.

## The minimum repair

An arm occupies an affine flat of size at least 2^(d−k−1) when k<d. Each direct actor must serve its own hot singular point. Its flat through that point meets the hot slice in exactly one point, so has size at most two. This forces k≥d−2. A t arm lies wholly in the hot charged section. Its directions in the cold hyperplane are totally isotropic by polarization and do not contain t. Projection into W is injective. Thus its size is at most 2^(m−1). Partition W by cosets of a maximal isotropic subspace and lift using u+v+(1+q(v))t. On each coset the lift is affine. This attains the resulting 2^(m−1) arms. Each flat here and below can use the mandatory actor row first, extended to a basis of its affine equations.

At minimum width each direct point takes a cold partner. Of 2n−2 cold tasks, n−2 remain. Disjoint affine sizes are powers of two, and n−2 has d−3 ones in binary. At any width at least n−2 cold tasks remain. A cold-only arm fits in B(t,x)=0, B(a,x)=1 for a in A. This size-n intersection contains forbidden t, so an affine subset has size at most n/2. Hence at least two arms even without a width bound.

**Tight at minimum width.** Extend t by a₁,…,a_(d−1) in A to a basis. On the cold hyperplane take first positive tests in this order. The first cell has n points including t. Reserve it minus t and the unique point whose only positive test is the last as the n partners. Cells 2 through d−2 give exactly d−3 residual arms, acting by the first positive test. Match the partners to A by incidence. Each partner has degree n/2. Each actor has at least n/2−1 neighbors on the first cell after t is removed (a₁ has n−1). Thus Hall holds for sets smaller or larger than n/2 on the actor side. At equality two distinct actors have different tests on the first cell, since equality there would require their difference in the span of t, impossible for two distinct charged hot actors. They agree at t. Two distinct size n/2−1 neighborhoods there already cover at least n/2. Each matched pair is an affine line. Simply taking the first cell fails because the controller would leave home.

**Tight with singletons.** Pick distinct a,b in A. Put c=a+b, cold outside {0,t}. For cold points with B(c,x)=1 exactly one of a,b hits. Split accordingly into two size n/2 arms. The n−2 other tasks lie in the common kernel of t,c, excluding 0,t. Each has n/2 actor choices and every actor has n/2−1 neighbors there by independence. For a subset of tasks the number of neighbors is at least its size by counting incident edges. Match all, leaving two direct singleton arms. This proves all claims.

## What remains

The eight-port [77-arm](data/arms.json) and [74-arm](data/armsWide.json) certificates include local arity witnesses. At each active arm a fixed z satisfies B(a,z)=1 and x lies outside span(a,z) throughout its flat. The local roster (a,z,a+z,x) has one relation. A hit into a participant toggles a bit of its support and changes arity. Only x can be written while keeping arity three. It stays outside after the hit. This selects the destination only. Incidence and the guard still choose a. The full bank spans the space, so treating all its columns simultaneously as this four-role roster is invalid. In fact preserving the full global kernel forbids writing a column already dependent on the others.

[Enable](data/Enable.obl) and its wide counterpart force every compiled firing column on the full cube. [Home](data/Home.obl) and its counterpart evaluate every nonzero path by actual turns, checking all eight output comparisons. Every judgment is reversed and required to fail separately. Swift Core independently minimizes the shared probe subset. Proof of the general optimum is mathematical. Fixed-width eight is finite. For variable d the apparatus itself costs Ω(2^d) arms. An explicit compiler can enumerate the cube, work over a quadratic incidence matrix and use cubic-time augmenting paths in the number of cases. This does not preclude much smaller sequential programs or a different price for arbitrary convergent routes.
