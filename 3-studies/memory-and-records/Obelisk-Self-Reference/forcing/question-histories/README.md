# When questions are histories

[Lean proofs](Collapse.lean) · [Clean replay](check.txt) · [Integer comparison](audit.py) · [Results](audit.txt)

The starting phrase is *charge and otherness*. I interpret recursion using the [previous definition](../../minimum-recovery/recursive-otherness/Terms.lean). A history is an open question identified by all of its answers. The only composition is recursive disagreement. Write $B$ for a live answer, $+$ for disagreement and $0$ for the everywhere silent question. Inherited comparison is symmetric, alternating and additive in each slot over the two-element field. All of these statements follow from the recursive rule. They can be checked before identifying equivalent questions.

## The Double Erasure Theorem

For every question $x$ and history $h$, $x+(x+h)=h$ against every probe. Hence two copies disappear in every larger expression. This loses the number of copies, keeping at most parity. A raw expression tree retains its leaves, but counting them distinguishes expressions that answer every question identically.

For any fixed yes/no acceptance rule $C$ on these histories, the continuation profile of $h$ is the function $u\mapsto C(h+u)$. Two profiles agree exactly when the sum of their starting histories belongs to the subgroup of translations preserving $C$. Thus the profile set is a binary vector space quotient. Every profile returns after at most two repetitions of any given continuation. If finite, its size is a power of two. In particular no choice of acceptance rule on these histories can give nine returning classes. This general quotient argument is a written proof. Lean checks the cancellation identity.

## The Universal Reach Theorem

The [existing reachability rule](../frontier/Recover.lean) is even more restrictive here. An allowed function fixes zero and satisfies $B(x+y,Fx+Fy)=0$ for all inputs. A target $w$ is reachable from $a,v$ if $w=Fa+Gv$ for some two allowed functions. Subtraction equals addition in this model.

Whenever $B(a,v)=1$, **every target is reachable**. For each requested $w$ take

$$F(x)=B(x,v)w+B(x,w)v,\qquad G(x)=B(a,w)x.$$

A bit times a question means selecting it or the empty question. The maps respect answer equality and are additive. The two terms in $B(x,Fx)$ cancel, and $B(x,Gx)=0$ by alternation. Therefore both satisfy the full two-input condition. Now $Fa=w+B(a,w)v$ and $Gv=B(a,w)v$. Their sum is $w$.

For the signed model's live table restricted to the letters, $v=b+b+s=s$ and $B(a,s)=1$. Hence every continuation is accepted from every start. There is exactly one profile, and it returns immediately. Lean checks the argument on terms with explicit respect for answer equality, including the concrete trial. This uses the same quantifier order as the original definition. The maps may depend on the target.

## The Nine-Step Register Theorem

The earlier [signed continuation calculation](../continuation/Continuation.tex) at shift zero assigns $i-2j+2h$ modulo nine to a word with signed totals $i,j,h$ of $b,s,t$. The letter $a$ contributes zero. Here is an exact simulation once **registers and a repeated update** are admitted. Choose a live question $q$. Use $q$ and $[q,q]$ as one and zero. Initialize six registers to $100000$ and take

$$T(u,v,w,x,y,z)=(z,u,v,w+z,x,y).$$

Only the fourth output makes a new comparison. Read $a,b,s,t$ by applying $I,T,T^{-2},T^2$ respectively, with inverses for reversed letters. Accept on return to the seed. The orbit in [audit.txt](audit.txt) has nine distinct states. The update preserves the residue exactly for every word by induction. A suffix of inverse steps takes any chosen class, and only that class, to the seed. This establishes the full continuation equivalence. No exact unbounded count is retained. The register wiring, seed, letter actions and acceptance are additional choices. The machine is an existence result for simulation.

**Minimality within fixed linear disagreement updates.** Suppose an orbit of a binary linear update $T$ has exact period nine from $v$. Put $w=(T^3+I)v\ne0$. Then $(T^6+T^3+I)w=0$. The polynomial $X^6+X^3+1$ is irreducible over the binary field. Otherwise a factor of degree $d\le3$ would have a root in a field of size $2^d$ with multiplicative order nine, since roots have ninth power one and cannot have third power one. None of $1,3,7$ is divisible by nine. Thus $w,Tw,\ldots,T^5w$ are independent. The same bound holds for registers containing arbitrary questions with fixed XOR wiring, by projecting onto a probe detecting $w$. Six are necessary and sufficient here. With arbitrary Boolean logic, four bits can label nine states. Lean checks reversibility, ninth power and distinctness of the seed orbit. Minimality is a written proof.

## The Independent Memory Theorem

On the four letters every pair of different letters is live. The response matrix over the binary field is $I+J$ with $J$ all ones. Its square is the identity. The four-letter subcalculus therefore has exactly 16 distinct recursive profiles, one per parity vector, even if external probes are allowed. Appending two copies of $b$ leaves any one of these profiles unchanged and advances the signed residue by two. Since two generates the residues modulo nine, all nine return classes occur over every recursive profile. Thus retaining both answers requires and suffices to have **144 states**, or eight bits with fixed-width encoding. The signed residue alone cannot be decoded from any one recursive profile. This is a written argument with exhaustive witnesses in the audit.

## Reproduce

Run from this directory with a built v6 checkout matching the first lines of check.txt.

~~~sh
./check.sh "$HOME/Developer/obelisk-v6"
python3 -B audit.py
~~~

The replay compiles local dependencies into a temporary directory. The Python audit compares every signed transition with integer column elimination, checks the 144 pairs and enumerates binary companion recurrences through degree six.
