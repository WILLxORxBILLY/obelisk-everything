# Two ordered gates, five ANF layers

This argument uses the highest five layers only, independently of REPORT.md's derivative test. Write E for parity summation on the centered support, H,T,U for second through fourth moments including repeated indices, and V for all linear forms. The earlier review24 exclusion of a missing control at d=17 and its adversarial controls were replayed in prior.sh.

Suppose a 31-AND translated product on 17+15 inputs matches those layers, allowing affine output and invertible affine input transformations. Odd mass forces full degree of both factors. They need 16 and 14 ANDs respectively, leaving exactly the final product. On the source support the final source product can be eliminated by A=1. The first 15 products must be independent modulo affine functions there because they supply all 15 independent translations. Hence each of the first two normalized products can be canceled by an independent combination of translated coordinates up to a source affine term. Let K be the 17-space of source forms. Each raw form splits into a centered source function and a centered pure destination form on the product support. Centered means parity mean zero. Pure refers to the original destination factor before translation.

## Gate one

Absorb affine offsets into free output terms. Let u,v in K be the independent first operands. Write X=x+uv+h for a centered pure destination form, x outside K, h=H(u,v). Then E X p q=0 for p in K and q in V by splitting q into its two components. The matrix M=T(x)+U(u,v)+hH therefore has K in its radical L. At p=u,v this gives

    T(u)(x+v+hu)=T(v)(x+u+hv)=0.

gate.py solves these affine systems for all 16,836 unordered pairs among the 184 masks of individual contraction rank ≤16. gate.cpp exhausts their solution spaces excluding x in span(u,v). It requires rank M≤15, and if rank is 15 requires x outside L. Of 2,662,110 tested triples, 252 remain, all with h=0 and M of rank 12 or 14.

**Additional identity.** Mx equals J=E X q as a vector indexed by q. Indeed x=X+(uv+h), and E X(uv+h)q=0 by centered independence. Thus Mx=Hx+T(u)v. This rejects 72 triples. pairs.py checks the simultaneous assignment translations and variable permutations on the witness cover and reduces the original 252 triples to seven representatives, two rejected by the identity.

## Gate two with reuse

Normalize the second gate modulo existing wires to (l+δuv)m with l,m in K. If both operands contain uv, replace one by their sum, absorbing the squared operand. If m lies in span(u,v), then uvm is zero or uv, so remove that term and swap m and l. If both lie there, no independent product results. This justifies skipping m in span(u,v).

Put w=l+δx. The second centered pure destination form is

    Y=y+wm+δXm+h₂,   h₂=H(w,m).

The images of x,y modulo K must be independent. For p in K and q in V, E X m p q=H(m,p)J(q). Thus the linear map

    N(p)=T(y)p+U(w,m)p+h₂Hp+δ H(m,p)J

vanishes on K. It need not be symmetric. At p=m we obtain T(m)(y+w+h₂m)=0. Write z=y+w+h₂m. Then z belongs to ker T(m) and cannot vanish by independence.

second.cpp iterates every m in L outside span(u,v) and solves N(u)=N(v)=0 as a homogeneous linear system in the coefficients of l in L, δ and the coefficients of z in ker T(m). This is linear for fixed m. The code uses Gray order and packed 64-row elimination. It iterates the entire resulting kernel, requiring independence modulo span(u,v,m,l), N(l)=0 and dimension at least 17 for ker M intersect ker N. If this common kernel has dimension 17, x,y must be independent modulo it. N is stored by rows indexed by q. No rank restriction on m or l is used.

Only 12 ordered descriptions survive, all with δ=h₂=0. Now N is E Y p q for arbitrary p,q. The gate-one identity gives Ny=Hy+T(m)l. jointcheck.py recomputes each matrix directly on the truncated support. Every residual is 0x0000ffff. Therefore no second gate exists under the first-operand rank hypotheses.

Separately fifth.py uses the sixth ANF layer. For each of the 252 triples E X p q r must vanish on K³. In L of excess dimension c=dim L−17 the script constructs a (c+1)-space whose nonzero slices on L all have rank >2c. Intersection with K gives a contradiction. See fifth.json. This check is unnecessary for the five-layer exclusion.

The operand rank hypothesis is supplied. Replacing an AND operand by the sum of both operands changes the gate by an affine term. Thus at most one of u,v,u+v can have rank ≤16. The proof does not require that a first gate admit two such directions for the exact-function result in REPORT.md.
