# 7. A blind charge test with sharp work, read and restoration bounds

There is a second way out of the timing problem. **If access is one-sided, the program can create its own discrepancy starting from equal unknown grades.** This works even if both sites have finished the same pulse. It uses no cross-site latency estimate.

## 7.1. Access and decision

Two input handles either name one current resident or name independent residents holding the same unknown grade $v$. A request at the right handle acts there, and an independent left is held fixed. In the shared case both handles always read the same current version. Between turns the only observation allowed is the relative comparison of the two current operands. No other intervention occurs. The challenge actors are fixed, charged and independently held. The compiler knows the chart but receives no coordinate of the input as a control bit.

Here are simultaneous optima in dimension $n=2m$ admitting an orthogonal decomposition into $m$ hot planes. The one-read charged lower bound below uses $m\ge3$. Both E and U satisfy it.

| Launch promise | Forward turns | Relative reads | Boolean products | Total turns with grade return |
|---|---:|---:|---:|---:|
| Charged, one read | $n$ | 1 | 0 | $2n$ |
| Arbitrary nonzero | $n$ | $m$ | $m-1$ | $2n$ |
| Charged E or U | 8 | 1 | 0 | 16 |
| Nonzero E or U | 8 | 4 | 3 | 16 |

The cost model counts applications of fixed actors to the right, including silent applications. It permits repetition and arbitrary ordering. Boolean products count the final straight-line decision on the relative scalar outputs with free affine logic. For the arbitrary nonzero lower bounds on reads and turn counts, one may even choose the next operation adaptively on prior relative readings. A direct cross-write of an unknown input, a signed readout, or an independent absolute-value tap is outside this particular price theorem.

## 7.2. From native closure to a single hot comparison

On plane $i$ take a positive charged pair $a_i,b_i$. Let $W_i=T_{b_i}T_{a_i}$. The two turns cycle its three nonzero grades and fix zero. They fix every other plane. Write $v=\sum_i v_i$ in this decomposition, $d_i=[v_i\ne0]$, and $W=W_m\cdots W_1$. Then
$$B(v,W_j\cdots W_1v)=\bigoplus_{i\le j}d_i,\qquad B(v,Wv)=q(v).$$
Indeed on each completed plane a nonzero grade has changed to a different nonzero grade and contributes one. Every unfinished plane compares with itself. Charge is one on each nonzero plane grade and adds over orthogonal planes.

* A shared resident always produces zero. A split charged resident returns one after the last pair. The interaction itself is now hot if an additional turn of left on right is offered. The positive comparison proves the conditional effect of that turn, not its invocation.
* For arbitrary nonzero $v$, take the OR of the prefix readings. They cannot all be zero because successive XOR differences recover the $d_i$. Reverse the right turns in reverse order. Actual alias handling throughout restoration gives the original value in either installation.
* Zero remains zero under every such test. A split implementation allowed to apply the same challenge also to the left gives identically zero for every launch. The access distinction is indispensable. Merely writing two names in source cannot certify it.

[blind.py](blind.py) constructs a positive-product closure using the verified form and re-reads eight native comparisons for each of 120 returned charged actors. The successive closure sizes are $8,20,68,120$ in E and $8,28,76,120$ in U. From these signatures the program selects a hot pair orthogonal to all previously selected actors, preferring fewer new nodes in the recorded production graph. The local construction succeeds on both banks. Requiring mutual orthogonality and checking the resulting Gram matrix certifies independence. In general the theorem takes a certified decomposition. It does not promise that every input has one, nor that insisting on a cheap next pair will solve general synthesis.

| Bank | Four ordered pairs, in E coordinates | Positive products selected |
|---|---|---:|
| E | (1,2) (64,128) (73,134) (97,146) | 16 |
| U | (7,16) (14,128) (43,146) (77,148) | 14 |

These preparation numbers are upper bounds. Discovery separately constructs 112 products per bank and takes 960 comparisons to label them and the roots. The launch enumeration in [BlindE.obl](native/BlindE.obl) and [BlindU.obl](native/BlindU.obl) generates independent test inputs using `other`. Every row receives the identical fixed word, and every return is checked on all eight original probes. Arithmetic verification obtains charge independently from the ten-case witness. The shared branch uses self-comparison. Swift finite repair on the resulting two-hypothesis columns selects only the fourth read on the 240 charged cases, and all four on the 510 nonzero cases. Losing just one prefix leaves respectively 9, 9, 9 or 3 nonzero grades with no positive reading. The native code also checks `derive`, `covers` and forced and failed implications. The proof does not require the physical runtime to enumerate any launch.

## 7.3. Why eight turns really are necessary with one charged read

Let $F$ be the right-side word up to the sole relative comparison. On split inputs, $f(v)=B(v,Fv)$ is a polynomial of degree at most two with zero constant. Any successful test must satisfy $f(v)=1$ on every charged grade, since zero is the shared reply.

**Rigidity.** A degree-at-most-two Boolean function $g$ vanishing at zero and all charged grades vanishes identically here. On each single plane all nonzero inputs are charged, so its plane terms vanish. Only bilinear cross terms $g_{ij}$ remain. Take any three different planes and nonzero $u,v,w$ in them. Their sum is charged, hence
$$g_{ij}(u,v)+g_{ik}(u,w)+g_{jk}(v,w)=0.$$
Sum over the three nonzero $w$. Their vector sum is zero and three is odd. This forces $g_{ij}(u,v)=0$ for every pair. Bilinearity covers the zero arguments. Apply this to $g=f+q$. Thus **every successful one-read word realizes the same quadratic charge on the entire space**, including the unpromised inputs. The Rust replay also checks rank 36 of the restrictions of the 36 nonconstant square-free monomials up to degree two on the 120 charged launches.

Polarizing $B(v,Fv)=q(v)$ and using preservation of $B$ gives
$$ B(u,(F+F^{-1})v)=B(u,v),\quad F^2+F+I=0. $$
Nondegeneracy gives the operator equality. Conversely the operator identity alone fixes the polar form, and here $F$ also preserves charge. Indeed $F^2v=v+Fv$ implies $q(v)=q(F^2v)=B(v,Fv)$. Thus the forced operator class is exactly the fixed-point-free order-three isometries in this word model. It is stronger than the single numerical answer on a panel.

No nonzero vector is fixed. Since the image of $F-I$ lies in the span of the turn actors, at least $n$ actors counted with multiplicity are required. The inverse needs at least as many. Even if subsequent actions depend on the response, the shared branch must restore every charged input, which spans the space. Its suffix must realize $F^{-1}$. This proves the first line of the table.

## 7.4. Arbitrary nonzero input, including adaptive challengers

Follow the all-silent shared branch until decision. Every prefix word is then fixed. Each of its $r$ relative observations $f_j$ is quadratic or lower in the launch. To exclude every nonzero split, the product $\prod_j(1+f_j)$ must equal the indicator of zero. In square-free Boolean coordinates that indicator is $\prod_{i=1}^n(1+v_i)$ and has degree $n$. Thus $2r\ge n$. This elementary degree argument is the Boolean special case of the polynomial method behind Chevalley–Warning. Similarly a fixed straight-line output using $h$ Boolean products on any number of quadratic readings has degree at most $2(h+1)$ by reverse substitution. Distinguishing nonzero from zero demands degree $n$, so $h\ge m-1$. A running OR of the $m$ comparisons achieves it.

The actors on the silent branch up to decision must span the entire space. Otherwise any nonzero grade orthogonal to their span stays fixed and follows the same branch. Hence there are at least $n$ forward turns. **A closed challenge needs at least twice that work even if it tries to restore along the way.** For the complete silent-branch program of length $k$ let $A$ have its $k$ actors as columns and $J$ be the matrix of $B$. The successive hit coefficients $h$ obey
$$h_i=B(a_i,v)+\sum_{j<i}B(a_i,a_j)h_j,\qquad h=M A^\mathsf{T}Jv,$$
where $M$ is invertible unit lower triangular. Restoration on the shared branch gives $A M A^\mathsf{T}J=0$ on every launch and hence as a matrix. The $n$-dimensional image of $M A^\mathsf{T}J$ lies in the $(k-n)$-dimensional kernel of $A$. Therefore $k\ge2n$. The construction meets all three bounds simultaneously.

For a supplied basis of hot planes, checking its Gram and charge data is polynomial, $O(n^3)$ bit operations by elementary matrix multiplication. With precomputed actor covectors an update is a dot product and possible XOR costing $O(n)$ bit operations. The forward word and reversal cost $O(n^2)$, including the relative readings if the untouched left covector is prepared once. Store $O(n^2)$ actor and form bits, two $n$-bit operand grades, a running answer, an index of $O(\log n)$ bits and linear scratch. In-place reversible implementation of the final Boolean OR would need its own workspace and uncomputation. Our accounting gives a straight-line decision on measured bits. It makes no claim of erasing those bits reversibly at no cost.

## 7.5. What if the only allowed evidence comes after grade restoration?

Under the **additional existing signed lift as a represented calculation**, use the same forward word on a charged launch, let the current left act twice on the current right, then undo the fixed turns with their signed inverses. When shared, both turns are self-silent. When split, the left hits twice, restoring the grade and toggling exactly one sign because $\eta(v,v)=1$. The inverse fixed word commutes with this central toggle. This is a uniform $2n+2$-turn implementation in the signed model, sharp within this one-challenge, doubled-live-turn, inverse-word architecture by §7.3. Its inverse uses the opposite turn directions in reverse order. A sign comparison needs a retained initial sign or an equivalent coherent reference. An unknown final sign alone has both possible values in both cases.

[Rust](rust/blind.rs) checks every grade and both initial signs on both banks. [Lean](lean/Blind.lean) proves the hot-plane identity, arbitrary-list propagation, restoration and the Boolean double-sign cancellation. The rank, degree and linear-operator converses are written proofs. The native grade programs make no conversion from a Profile into an authenticated SignedWord. A device exposing only grades after restoration cannot see this signed receipt. This is a conditional representation result, with no silent extension of the interpreter.
