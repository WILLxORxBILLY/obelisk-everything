# 17.1 · Two probes certify fixed three-turn paths

[Session assignment](packet/FOCUS.md) · [Echo algebra](packet/Action.md) · [Reuse](packet/Reuse-rigidity.md) · [Original replay](evidence/upstream.log)

Consider a separated binary alternating bank of rank $n>0$. Its aggregate has a physical basis $F$ of $n$ residents. We know $B,L=FF^t B$ in a public chart. Set $g(v,w)=B(L^{-1}v,w)$. Then $g(F_i,F_j)=[i=j]$. There is a unique characteristic vector $u$ with $g(u,z)=g(z,z)$, given by solving this linear system on chart axes. In hidden coordinates it is $F\mathbf1$. Thus $t=L^{-1}u$ hits every resident. Neither computation requires a factor list.

**Declared fault menu.** There are $n$ signal paths. Their first and third gates independently connect to arbitrary actual residents or to nothing. Their middle gates either apply the requested common turn or are missing. Those connections stay fixed throughout the experiment. Each gate is traversed once in order. The probes read the actual before and after versions, the XOR takes those paths once each, and only these versions can enter the reader. The wiring may permute the paths. This is a physical restriction. Below we test failures of this restriction too.

Issue $T_v,T_x,T_w$ to a fresh $y$. On correct paths $w=v$. With $a=B(v,x),b=B(v,y),c=B(x,y)$ the three changes have indicators
$$b,\qquad m=c+ab,\qquad b+am.$$
If $a=1$ these are $(b,c+b,c)$. At most two are one. For any nonzero $x$ there is such a resident by separation. For $x=0$ no middle changes. Replacing an inactive gate by absence in a single trial gives exactly the same intermediate values and restores. Consequently **one common launch cannot certify all three stages**, even adaptively with full version readout of that trial. This is an effective-change test. A hardware status channel or an independently guaranteed gate changes its premise.

**Sufficiency.** Put $x=t$. Launch A at $t$ and B at any $h$ with $B(t,h)=1$. Proper A changes are 110 and proper B changes are $(b,1+b,1)$. Denote first differences on A by $d_i$, middle flags on A by $m_i$, last differences on B by $e_i$. Check

$$\bigoplus_i d_i=u,\qquad \bigwedge_i m_i=1,\qquad \bigwedge_i B(L^{-1}d_i,e_i)=1.$$

The first equality forces every resident to contribute oddly. With exactly $n$ slots each contributes once. The second test rules out any missing middle. Each final difference is zero or the delivered resident. The last test therefore forces a hit of the first resident in that same path. Conversely the hit formulas give all three tests for every correct permutation. The $g$ test needs one local scalar after transport. A wrong end can be silent even on an otherwise valid probe. Both silence and an effective wrong return fail. At no point is an ordinal or hidden change certificate supplied.

**A version with positive middle actors.** Suppose one positive common resident $p$ is available as a profile. Use $x=p$ both times, $y_A=t,\ y_B=L^{-1}p$. Both have $c=1$. On A all first and last gates hit. On B the first hit is $g(v,p)$, so $ab=0$ and every middle gate hits. Apply the same tests using A for the end test and B for the middle. This avoids assuming that $t$ itself is positive. Rank eight has $q(t)=0$.

**Scope.** The proof establishes a wiring property in a fixed fault class, not the provenance of an arbitrary device. The first sum alone cannot catch swapped ends. Dropping the exact slot count permits two cancelling duplicates. A route going to a copy with the same profile can pass every numerical test. A route changing after the probes can fail on service. An unobserved silent occurrence needs a genuine invocation premise. With these caveats, the tests certify the actual paths used for every subsequent legal word under the fixed connections. The same argument applies again at a new installation only after establishing its premises. Reuse of numerical answers alone supplies no such connection.
