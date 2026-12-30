# Reversible histories with identical sign observations

[Report 25](../README.md) · [Plane](Plane.obl) · [Packet](Packet.obl) · [Menus](Menus.obl) · [Arithmetic](physical.py) · [Transcript](native.log)

## 1. Two histories on the original packet

Use the [original rows](../../signed/atlas/partition1.csv), [Report 23 coordinates](../../cycle/native/Native.md) and [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). A call is effective when $B(a,x)=1$. Its total update is $T_a x=x+B(a,x)a$. The guarded effect restricts the total map to inputs where every call is effective.

Write $C$ for the centre, $a=e_9,b=e_{10}$ for leaves, $\ell$ for listener 10. Active raw words are $C+\sum_i w_i e_i$. Their sign bit is total parity. The address uses only leaves zero through eight. In the raw code $q$, bit zero is sign and bit seven is $w_{10}$. Both actors hit every active word and commute since $B(a,b)=0$. Thus
$$
 T_a:q\mapsto q\oplus1,\qquad T_b:q\mapsto q\oplus129 .
$$
Both permute every active address and fix the 286 inert flats. All weights remain unchanged.

From code zero, words $ab$ and $ba$ visit $0,1,128$ and $0,129,128$. At every call they agree on sign, address and every public star comparison. The difference $a+b$ is silent on the star. The final full state, total permutation and guarded effect also agree. The common domain is
$$
 \mathcal D=\{x:B(a,x)=B(b,x)=1\}.
$$
This is the smallest length for distinct words with equal nonempty guarded effect. One hit on a known input determines its actor by the output difference. At intermediate time $B(\ell,x)$ distinguishes these histories. If the raw code survives, bit seven already gives that answer.

## 2. Exact exterior record cost

Work in a separated comparison space containing these directions, or quotient by globally silent directions. The rank-six space in [Packet.obl](Packet.obl) suffices locally. Its basis is $c,a,b,\ell,h,t$ with just $ca,cb,b\ell,ht$ nonzero among distinct pairs. Here $c$ is the profile at code zero on the chosen address. Its offset from $C$ is silent on this model. The last directions form the existing private pair. The domain above has 16 points locally. Only $a,b$ hit every point, since a common actor belongs to $\langle a,b\rangle$ and has odd coefficient sum. At full rank $N$, $|\mathcal D|=2^{N-2}$, as required by [Relational Origin 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-12.md). Restricting starts to the smaller raw packet can admit further actors.

Both actors preserve $\mathcal D$. Thus the complete words effective on this domain are all binary strings in $a,b$. Having exactly this guarded domain requires and suffices to use both letters. For even $n\ge2$ the numbers of compatible spellings by total permutation are
$$
 \#(I)=2^{n-1}-2,\qquad \#(T_bT_a)=2^{n-1}.
$$
Even counts of both actors give identity, odd counts give the other effect, and precisely two constant strings must be excluded from the first class. From any active input signs alternate. Empirical sign entropy over the $n$ pre-call phases is one, yet the next sign is determined.

Given length, initial state, entire public comparison history and final effect, exact spelling recovery costs $n-1$ bits in either nonempty class. The identity class starts at $n=4$ with six words. The lower bound is the ceiling of the logarithm of the count. Retain $B(\ell,x_i)$ at times $1$ through $n-1$. Each change identifies $b$. Starting and final bits follow from the given data. Future responses depending only on the final state require no spelling receipt. No probability on words is needed.

## 3. A sharp sign intervention

Sign alone is reusable for any word of $a,b$. A single listener question distinguishes the two intermediate states. To make the distinction visible to the old centre, prepare $t$ and set $d=a+h$. On raw inputs plus $t$, $B(d,x)=0$ by cancellation. Since $B(\ell,d)=0$,
$$
 T_{\ell+d}T_\ell x=x+B(\ell,x)d.
$$
This sends codes $1,129$ to $1,128$ with private outputs $t,t+h$. Both outputs are clear of listeners. Reversal restores the inputs. This intervention includes misses and uses total F18 turns.

The costs are sharp for a fixed word with standard public boundaries and an orthogonal private summand. Two public profiles compare by the XOR of their signs. The two inputs with common private start have total comparison zero. Different output signs contribute one. Preserving total comparison forces a private pair of rank at least two. A single separating turn would have to compare differently on the two states, requiring a listener component. On a hit that component would remain in the output. Thus at least two turns are needed with clean listeners. Omitting $t$ in this implementation leaves a listener on every active input.

[Menus.obl](Menus.obl) checks two separate closed domains. Four active codes close under the public actors with reversible sign partition. The second domain contains the two intermediate states and closes under $\ell,\ell+d$. Sign fails reuse there, while adding the listener answer makes it reversible. No call is mandated.

## 4. The smallest separated plane

In the separate [plane experiment](Plane.obl) let $B(e,f)=1$, $g=e+f$ and use sign probe $e$. Rank two is minimal for a hit in an alternating space. Starting at $e$, calls $g$ or $f$ give $f$ or $g$. They have equal sign. The common next actor $f$ misses the former and hits the latter, leaving $f$ or $e$. One additional comparison $B(f,x)$ at the intermediate boundary predicts that response.

There are also two closed all-hit paths
$$
 e\xrightarrow{g} f\xrightarrow{e}g\xrightarrow{f}e,\qquad
 e\xrightarrow{f} g\xrightarrow{e}f\xrightarrow{g}e.
$$
Both have sign bits $0,1,1,0$, guarded effect $e\mapsto e$ on exactly $\{e\}$ and total permutation $T_e$. For two calls with distinct endpoints, the intermediate nonzero state is unique, and each edge determines its actor. Equal endpoints require a repeated actor, with distinct guarded domains for different actors. Three calls are therefore minimal within the plane for equal nonempty guarded effects.

For a physical receipt require the alternatives $f,g$ to merge publicly to $e$ by one common word. Add a comparison pair $h,t$ orthogonal to the plane. Starting blank privately, use actors $g+t$ then $f+t+h$. Outputs are $e+t$ and $e+t+h$. The bit read by $t$ records the alternative. Since $B(f,g)=1$, the private outputs must compare. Rank two is sharp. One actor cannot produce both independent prescribed displacements.

## 5. Sign entropy and exact plane history counts

Fix a nonempty closed effective path of $n$ calls from $e$ and its complete sign trace, including final zero. Let $r$ count zeros at times $0,\ldots,n-1$. Zeros are isolated, giving $r$ runs of ones. Each such run starts at either $f$ or $g$, then alternates until returning to $e$. Each choice determines every actor on its excursion. Thus $2^r$ spellings give this trace. They all give the same total permutation, because each plane turn transposes two nonzero states, and the product fixes $e$ with parity given by $n$.

The domain is a singleton exactly when two or more distinct actors occur. The first different actor after a constant prefix cuts the initial two-point domain in half, because that prefix permutes the two points and the new actor misses one. Further calls retain $e$. Constant words occur only for the alternating trace $2r=n$, where there are two. Consequently
$$
 H_{\rm empirical}=h_2(r/n),\qquad
 \#\{\text{spellings given trace and guarded origin }\{e\}\}
    =2^r-2\,\mathbf1_{2r=n}.
$$
At maximal empirical sign entropy and $r\ge3$, the exact receipt still needs $r$ bits, with the unique origin and both final effects disclosed. One first-state label per excursion suffices. At balance and $r=2$ one bit suffices, and at $r=1$ no singleton-domain path exists.

## 6. Checks

Run `bash verify.sh` here for all closed plane paths through length twelve, all even-length binary words through ten, the original 4,382 rows and every active intervention and inverse. Run `bash verify.sh --full` with the prepared `WORKDIR` from [the study ledger](../Replay.md). The native evaluator passes 34 judgments and each isolated reversal fails at the expected index. [The independent reader](independent.log) agrees with zero skips. The archival certificate command exits 2 on its missing `StandardComplexity` import. Lean 4.36.0 checks scratch copies dropping only the unused import, with fatal warnings and no admitted proofs. The [driver](native.py) compares every named profile and read to direct calculations. Arbitrary-length arguments are written proofs.

## 7. What if repeating the actor must also undo the exterior?

[Relational Origin 13](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a7ea8a68/new/relational-origin/REPORT-13.md) distinguishes forward involutions from reversible recording with a separately designated inverse. Here impose the strict requirement that each actual letter on the **entire** system is an involution. Do not require different letters to commute upstairs. At even length $2l$ the two-letter packet words of section 2 then give at most
$$
 l+\mathbf1_{\{l\bmod2=d\}}
$$
distinct reduced classes given the effect, where $d=0$ means identity and $d=1$ means $T_bT_a$. This formula is for nonempty guarded-effect classes.

Cancel adjacent equal letters. The result is empty or a power of $ab$ or $ba$. Encode it by a signed exponent $j\in[-l,l]$. Its parity is $d$. Every nonzero such exponent is attainable by padding with repeated letters. At zero use $aabb$ and pad when $l\ge2$. Each nonempty power uses both actors, so the exact domain requirement is preserved in the original word. Zero at $l=1$ has no qualifying word. A reversible counter starting at zero and mapping $j$ to $-j$ on $a$, $1-j$ on $b$, retains exactly the signed exponent after even length. Reduction modulo $2l+1$ works over this horizon. These are two involutive permutations on an explicitly supplied exterior, without a claim of native implementation. This attains the class count. If the lifts must also commute, only one class remains given the effect.

The [direct test](../strict.py) checks through fourteen calls. At eight calls and identity there are 126 exact-domain words and just five strict classes. The 68 words with exponent zero require seven additional bits for exact spelling even after the strict record. Under the strict law they cannot be stored by any further extension that also cancels every adjacent repeat. This is a loss of past occurrences even when the visible process is reversible.
