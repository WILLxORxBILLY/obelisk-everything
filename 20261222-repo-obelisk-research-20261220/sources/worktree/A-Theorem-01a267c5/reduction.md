### The Eventual Equality Theorem

There is a general form of the phase calculation. It puts the earliest question about a single exchange and the last question about a first state in the same notation. Take one set $X$ and one total operation $F:X\to X$. Equality is the only test used to form the following relation.

$$x\sim y\quad\Longleftrightarrow\quad\exists n\ge 0,\ F^n x=F^n y.$$

Both sides use the **same** number of applications. Two positions on the same cycle that never coincide at equal times remain distinct. For transitivity take the larger of two witness times. Applying $F$ to representatives induces a map $\bar F$ of the quotient. It is injective because equality of the images after $n$ further applications is equality of the original states after $n+1$ applications.

If $uF=Gu$ with $G$ injective, then $x\sim y$ implies $G^nu(x)=G^nu(y)$, hence $u(x)=u(y)$. Directly by §Obelisk.recovery_iff_constant_on_fibres§, $u$ has a unique decoder from the quotient. Thus this quotient retains **every** reading whose evolution can be injective. This part needs no finiteness.

For finite $X$, the descending chain of images stabilizes at some $X_*=F^h(X)$. The restriction of $F$ to $X_*$ is a permutation. Therefore $x\sim y$ exactly when $F^h x=F^h y$. Earlier equality persists, and later equality cancels back on $X_*$. Each class contains exactly one periodic representative because $F^h$ is bijective there. The quotient is precisely the recurrent part, with its phase preserved. For any desired original answer $T$, after stabilization the necessary and sufficient unrestricted tag alphabet is

$$\max_{C\in X/{\sim}} |T(C)|,$$

where $T(C)$ is the set of answers attained in class $C$. Use the fibre theorem for $R=F^h$. At later known times the same tag suffices since the recurrent part moves bijectively. This also proves the bound is attained simultaneously for all known earlier times by first evolving an earlier record to time $h$.

| Session model | What is identified | What remains |
|---|---|---|
| A single exchange on two alternatives | Nothing at equal times | Both alternatives, exchanged forever |
| A nontrivial constant reset | Every pair after one step | One class |
| Projecting $(s,m)$ to $(s,0)$ as an idempotent update | Histories differing only in the lost bit | The profile, with identity dynamics |
| The guarded rule on the simple 54-state basin | Six shapes per eventual phase | Nine classes with a cyclic permutation |

The projection example deliberately turns a readout into an idempotent update. A readout in isolation is not a law of motion. The theorem accepts any supplied endomap and answers a structural question about it. It does not choose that map from positivity or otherness.

