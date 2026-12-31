# 05 · The full memory versus leakage frontier at the first eight-dimensional obstruction

**Theorem 18.6.** For two commands, payload dimension three and sign error at most $1/3$, the least worst matched leakage at one intermediate cut is
$$
 \begin{array}{c|c}
 \text{dimension at the cut}&\text{least leakage}\\ \hline
 \le7&\text{infeasible}\\
 8&(6-\sqrt3)/8\\
 \ge9&1/2 .
 \end{array}
$$
Thus the exact penalty at width eight is $(2-\sqrt3)/8$, about 0.033494. For a common cap at every intermediate cut, the total prices are $15+8L$ or $15+9L$ according to that boundary. This includes a reference external to the payload as in Chapter 04. No dephased source, inaccessible ensemble selector or dimension assumption on a numerical search enters the proof.

## Rigidity from trace equality

Write $E$ for the wrong-plus effect and $I-E$ for wrong-minus. The two six-spaces $H_s$ share at least four dimensions. Trace of the two compressed wrong effects totals at most $4\cdot3/3=4$ by the four command bounds. On the intersection they already sum to identity. Equality forces precisely four shared dimensions $H$, each command error operator exactly $I/3$, and zero errors on each orthogonal remainder $H_s\ominus H$. These remainders are orthogonal to one another since $E$ takes eigenvalues zero and one on them. Thus $H$ reduces $E$.

Write $Q_s$ for the corresponding wrong effect on $H$. For the two command embeddings $V_{sj}$ define $R_{sj}=Q_s^{1/2}P_H V_{sj}$. Then
$$
 R_{sj}^*R_{sj}=I_3/3,\qquad \sum_j R_{sj}R_{sj}^*=Q_s .
$$
The four rank-three projections $3R_{sj}R_{sj}^*$ sum to $3I_4$. Their missing lines therefore form an orthonormal basis (the four complementary rank-one projections sum to identity). Let $A$ be the plane missing from the two plus charts, meaning the **span of their two missing lines**, and $B$ its orthogonal complement. The eigenvalues of $Q_+$ on $A,B$ are respectively $1/3,2/3$, reversed for $Q_-$. This follows on the actual receiver. No symmetry ansatz was imposed.

## A singular-value obstruction

Set $Z_s=(V_{s1}+V_{s2})/\sqrt2$ and denote the two low-error components by $M=P_A Z_+$ and $S=P_B Z_-$, the high-error components by $N=P_B Z_+$ and $R=P_A Z_-$. These are two-by-three matrices in orthonormal coordinates. Thus
$$
                     C=Z_+^* Z_-=M^*R+N^*S .
$$
The following spectral constraints are forced:
$$
  s(M)=(a,\sqrt{1-a^2}),\qquad s_1(N)\le1,\qquad s_2(N)\le a .
$$
Here singular values decrease. For $S,R$ the same relations hold with $a$ replaced by $d$.

Indeed on $A$ each plus embedding has exactly one nonzero unit row on its own line, the other plus line omitted. Call the two row directions on the input $v_1^*,v_2^*$. Hence $MM^*$ has diagonal $1/2$ and off-diagonal of magnitude $|\langle v_1,v_2\rangle|/2$. On $B$ the two embeddings are $U_1/\sqrt2,U_2/\sqrt2$ for coisometries with initial planes $v_j^\perp$. This follows by multiplying the two range projections above by $Q_+^{-1/2}$ on both sides. The two planes in dimension three have a shared line, and the other principal cosine is $|\langle v_1,v_2\rangle|$ (projecting between the planes in the span of the normals). Thus $U_1U_2^*$ has those two singular values, including the coincident-plane case. Since $N=(U_1+U_2)/2$, the smallest eigenvalue of $NN^*=(I+\Re(U_1U_2^*))/2$ is at most $(1+|\langle v_1,v_2\rangle|)/2=a^2$, by testing a smallest right singular vector. Here $\Re$ means Hermitian part.

Let $c=\lambda_{\min}(\Re C)$. Suppose $c>\sqrt3/2$. Then $s_3(C)\ge c$. Put $X=M^*R$, $Y=N^*S$. Both have rank at most two, so testing the kernel of the other forces $s_1(X),s_1(Y)\ge c$. Hence $a,d\ge c$. By exterior squares, or the two-dimensional area formula on the intermediate plane,
$$
 s_1(X)s_2(X)\le a\sqrt{1-a^2}\,d,\qquad
 s_1(Y)s_2(Y)\le a\,d\sqrt{1-d^2}.
$$
Removing the top singular term of each leaves a rank-at-most-two approximant to $C$ with error at most $s_2(X)+s_2(Y)$. Therefore
$$
 c^2\le ad\left(\sqrt{1-a^2}+\sqrt{1-d^2}\right)
       \le 2c^2\sqrt{1-c^2}<c^2.
$$
For the middle inequality the expression decreases in each variable on $[c,1]$. For example its $a$ derivative divided by $d$ is $\sqrt{1-a^2}+\sqrt{1-d^2}-a^2/\sqrt{1-a^2}<0$ in the interior. This contradiction bounds $c$. The matched survival operator is $(I+\Re C)/4$, proving the lower bound.

## An explicit extremizer

Choose orthonormal coordinates $A_1,A_2,B_1,B_2$ and two private directions for each sign. Put $A_\pm=(A_1\pm A_2)/\sqrt2$ and similarly for $B$. On $A,B$ use the forced effects and recognize private signs sharply. Let $x,y,z$ be an orthonormal input triple, $a=\sqrt3/2$ and $t=1/2$. For the two plus commands index $i=1,2$ by $\eta=1,-1$ respectively. Put
$$
 v_i=ax+\eta t z,\qquad n_i=-\eta t x+a z .
$$
With private plus directions $p,q$, map the input basis $(v_i,y,n_i)$ to
$$
        \left(A_i,\quad (B_++\eta p)/\sqrt2,\quad (B_-+\eta q)/\sqrt2\right).
$$
For minus interchange $x,y$ and $A,B$ and take the other private pair. Each command is isometric. Within each sign the command ranges are orthogonal. Each error operator is $I/3$. On the shared part the plus centroid maps $x,y,z$ to $a A_+,B_+,t A_-+a B_-$, and the minus centroid interchanges $x,y$ and $A,B$. Their cross matrix is $\operatorname{diag}(a,a,2at)=aI$. Hence worst matched survival is exactly $(2+\sqrt3)/8$, even on entangled payloads. [Exact matrices](certificates/extremal.json) and [the radical check](extremal.py) include the common sign test and return maps. This also shows why the simple width-eight realization in Chapter 04, which has a zero eigenvalue of matched survival, is far from optimal at that width.
## The information actually borrowed

Choose the four names uniformly and a maximally mixed payload independent of the name. This law is for information accounting only. At equality in the width-eight trace bound the two conditional apparatus states are the normalized projections onto the six-spaces. They commute, agree on the four-space and have mutually orthogonal remainders. Measuring these three summands identifies the sign on mass $1/3$ and gives no information on $2/3$. Thus the accessible **sign** information and the sign Holevo quantity are exactly $1/3$ bit. This measurement is a diagnostic for the mixed law. Randomizing its ambiguous output need not meet the original per-payload requirement, which uses $E$.

The joint-name Holevo quantity is $4/3$ bits. Indeed conditional on the sign the two commands give orthogonal outputs, contributing one bit. The mean memory has eigenvalues $1/6$ four times and $1/12$ four times. Each conditional name has entropy $\log_2 3$. Thus a truthful later sign supplies exactly the missing **$2/3$ bit of classical-quantum conditional entropy**, enabling two sharp bits at the deadline. No claim of accessible joint-name information equal to its Holevo bound is needed.
**Different challenge, exact different value.** At the same optimal eight-dimensional apparatus demand the whole historical pair on interruption, with adversarial payload. The best worst-case success is **$16/25$**, strictly smaller than sign success $2/3$.

Each of the four command images has a unit low-error line entirely in $H$ and two orthonormal directions of the form $(h_i+p_i)/\sqrt2$ with $h_i$ in the high-error plane and $p_i$ private. This follows from the row Grams above. Within a sign align the high rows of the second command with the first by choosing its own input coordinates. Orthogonality forces the private rows then to be opposite. Thus for each high direction the two commands use $(h_i\pm p_i)/\sqrt2$. The adversary may use different payload bases per command.

Suppose four naming effects guarantee probability $u$. On the four low lines, assigned to four distinct effects, the sum of correct probabilities is at least $4u$. They form an orthonormal basis of $H$. The sum of the corresponding high-plane diagonal terms of the four effects is therefore at most $4(1-u)$, since each effect's low line lies perpendicular to its own high plane. The private terms sum to at most four. Apply the triangle inequality to the stacked eight square roots of high-trial outcome probabilities, splitting the shared and private inputs. Then
$$
                 8u\le\tfrac12\left(\sqrt{4(1-u)}+2\right)^2,
                 \qquad u\le16/25 .
$$
To attain, each effect has weight $u$ on its low line and two rank-one terms with vectors $(\sqrt{1-u}\,h_i\pm p_i)/\sqrt2$ on its high and private coordinates. Summing over the two commands cancels cross terms. The two signs interchange low and high planes so the four effects sum to identity. Their correct compressions have diagonal $u,(1+\sqrt{1-u})^2/4,(1+\sqrt{1-u})^2/4$ and no off-diagonal terms. At $u=16/25$ these agree for every payload. This proves a game value for a **different terminal measurement**. It need not be jointly measurable with the sign interrupt.
