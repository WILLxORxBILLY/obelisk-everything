# 2 · An intrinsic signed action from F19

## Model and sharp threshold

Use one ordered tuple of n occupied profiles from one active comparison plane. A generator is a **fixed positive word** of adjacent F19 crossings on this tuple, admitting the equal case. There are no external colours, freely permuted wires, intermediate comparisons driving the letter, or hidden classical controller registers. At the cut allow all internal pair comparisons. A representation may be restricted to an invariant set of these records, even followed by a stable quotient. We require the indicated group as distinct actions, with the relations holding as actions on the retained records. A kernel on unused states is permitted. This makes the lower bound a statement about group sections. It does not bound a Boolean table interpreter or several registers with a shared controller.

| Action visible internally | Minimum places | Witness |
|---|---:|---|
| One involution on comparison records | 3 | P |
| Quaternion group | 4 | P,Q and a fourth place |
| Two involutions with central opposite orders, dihedral order 8 | 5 | U,V below |
| Quaternion group with independent central involution | **6** | even subgroup below |
| Four anticommuting involutions with distinguished z | **6** | full construction below |

## Construction

Take profiles A,B with actual comparison one. The nonzero profiles A,B,A+B are distinct and pairwise positive by alternation and bilinearity. Label them 0,1,2 temporarily in $\mathbb F_3$. The first label is active. F18 fixes an equal input and gives the third colour on distinct inputs. Thus F19 on two active slots is
$$ (a,b)\mapsto(2a-b,a). $$
It has order three. Every permutation of the three names is affine. The complete F8 table is the partition by equality, so it determines exactly the adjacent differences up to a simultaneous ±, including a separate zero. All future fixed crossings respect this quotient. A retained original endpoint would change the model.

Use the December 18 [three-place calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/exchange-and-witnesses/encounter-to-closure-dec18/Bridge.md). A triple has total $a=x-y+z$ and row $X=(u,v)=(x-y,y-z)$, with inverse $(a+v,a-u+v,a-u)$. Left and right crossings L,R fix a and act by $(u,v+u)$ and $(u-v,v)$. Chronological products give
$$P=LRR=\begin{pmatrix}2&1\\1&1\end{pmatrix},\quad Q=RRL=\begin{pmatrix}1&1\\1&2\end{pmatrix},\quad K=LRL=PQ=\begin{pmatrix}0&1\\2&0\end{pmatrix}.$$
All square to $D=-I$, with $QP=-K$. The eight signed matrices act regularly on nonzero rows since each nonidentity either equals D or squares to D. Alone a triple loses D, although P exchanges the internal equality patterns of 001 and its all-distinct image. A fourth slot differing from the total orients the row by the difference of total and fourth colour. This realizes the quaternion action.

**Two moving triples.** Use totals a,b and rows X,Y. If $\delta=a-b\ne0$, the record determines exactly $(X/\delta,Y/\delta)$. Indeed coordinate changes scale all differences by the same factor, and normalization to totals 1,0 is unique. A simultaneous negation of both rows is now visible whenever at least one is nonzero. With equal totals it is always invisible by global reflection. The offset is a conserved relation at instruction boundaries. No endpoint need be held out of the action.

To exchange rows by crossings alone use zero-based letters
$$B=234123012,\qquad S=B^3D_{right}.$$
B passes the last, middle, then first left colour across the right block. The three reflections compose to reflection about a. Hence totals become $(2a-b,a)=(a+\delta,b+\delta)$ and rows become $(-Y,X)$. Cubing restores the totals and gives $(Y,-X)$. D on the second triple gives pure exchange. D costs six positive crossings and S costs 33. Generate
$$h_q:(X,Y)\mapsto(Yq^{-1},Xq),\qquad q\in\{I,P,Q,K\}.$$
Apply q to the first triple, its inverse to the second, then S. Reversing a word and doubling each letter implements its inverse. The four costs are 33,42,42,42. These are upper bounds. Each generator squares to identity. Distinct pairs anticommute up to $z:(X,Y)\mapsto(-X,-Y)$ because the relative quaternion has square D. On the two rows the chronological volume $t=h_I h_P h_Q h_K$ is $(D,I)$ by multiplication. Therefore the even action consists exactly of $(q,±q)$ for all eight quaternions. Indeed $h_I h_P,h_I h_Q$ project onto quaternion generators, their squares are z and t supplies the independent flip. The odd coset exchanges the planes. There are 32 distinct transformations on the records with nonzero offset, saturating the ordered-subset presentation. These equations hold on raw tuples too.

![Two moving triples](carrier.svg)

## Sharp readout

Use the seed $A,A,B\mid B,B,A$ (001110). Its rows are both nonzero and opposite. The even action is free. For the centre, the comparisons at zero-based pairs (0,5) and (2,3) read the first and second flips. In order $1,z,t,zt$ the results are 00,11,10,01. Thus two binary tests resolve the centre. Their XOR locates $T=\{t,zt\}$. For membership alone apply letters 2,1 then test **equality** at (1,5). Substituting the four rows gives 0,0,1,1. Reverse the two crossings to restore. Zero answers cannot decide a nonconstant task. On this seed no bare pair or pair after one crossing suffices, by checking the 15 pairs on the six possible preparations. One test at (0,5) suffices for a returned sign in $\{1,z\}$.

With an arbitrary even word the five fixed pairs (0,4), (0,5), (1,4), (2,3), (2,4) separate all 16 possibilities. Without centrality, pairs (0,1), (0,5), (2,3) decide membership in T by matching the two accepting rows. [six.py](six.py) checks both tables and minimizes decision depth by recursion on the two answer fibres. For these bare pairs three is optimal for membership.

**Five is optimal even allowing crossing preprocessing of each comparison, on any one free even seed of this construction.** A free orbit requires nonzero offset and two nonzero rows. Otherwise z or one flip disappears. The first equality after any crossing word is affine on the two rows since totals are fixed. Its values test
$$c+f(Xq)±g(Yq)=0$$
for two linear forms. If one vanishes the equality count is 0,16,4 or 6. Otherwise each row runs through all eight nonzero vectors. Let A count the zeros of $c+f$, so A is 2 or 3. There are two zeros of g, at opposite q. Let J count simultaneous zeros. Both signs work at joint zeros, one at a pair of nonzeros and none elsewhere. The total is $6-A+3J$. For c zero, J is 0 or 2. For c nonzero, J is 0 or 1. No first test splits 8 against 8 as a depth-four binary tree would require. The fixed five attain the bound.

One seed cannot name all 32 actions. For nonzero offset this follows from the 16-state orbit argument in [1](Price.md), since every nonzero row pair is fixed by a nontrivial involution. For two nonzero rows use the unique quaternion taking X to Y and the associated signed exchange. With one nonzero row use a volume flip. With zero offset z is invisible. A second probe 001000 has a different stabilizer from 001110, so the two records together separate all 32. Repeating an unknown instruction on the second probe is extra access. It is unnecessary for the mark or a sign comparison.

## Proof that smaller registers fail

On column differences $d_j=x_j-x_{j+1}$, crossing j adds $d_j$ to the next difference and subtracts it from the previous, where present. For two places the record never changes. For three the group lies in $SL_2(3)/\{±I\}$ of order 12. For four it fixes the functional $d_0+d_2$ and has determinant one. Thus it lies in a group of order $9\cdot24$ with Sylow 2-subgroup quaternion (the shears' quaternion matrices on the kernel). The full record quotient can only reduce this group. No dihedral order-eight section is possible. At five take
$$U=0010021321,\qquad V=0010210321.$$
Each squares to minus identity on differences, and UV has order four projectively. This is direct multiplication by the stated updates, also checked on all 243 tuples. The two involutions generate the dihedral group. Input 00010 separates UV and VU at pair (0,1). This witness concerns records, since its squares can change raw colours.

At five places the difference updates are $d\mapsto d+J e_j d_j$ for the four-dimensional skew tridiagonal J with entries −1 immediately above and +1 below the diagonal. Its determinant is one. Substitution preserves the alternating form with matrix $J^{-1}$. The record action therefore lies in $PSp_4(3)$, since only scalar matrices preserve every line (test basis vectors and pair sums). We prove that **no subgroup has $G=Q_8\times C_2$ as a quotient**.

Counting symplectic bases gives order $80\cdot27\cdot8\cdot3/2=25920$ projectively. Split into two symplectic planes. Quaternion actions on each and plane exchange give a Sylow 2-subgroup
$$W=((Q_8\times Q_8)/\langle(-1,-1)\rangle)\rtimes C_2$$
of order 64. Call the base N, and $c=[(-1,1)]$. The centre of W is exactly $\langle c\rangle$ by commuting with each plane. A 2-group quotient is already covered by a Sylow subgroup of its domain, by taking 2-parts of orders. Up to conjugacy it therefore suffices to consider $S\le W$ mapping onto G.

If c is absent or killed, the image of $S\cap N$ is elementary abelian of index at most two since $N/\langle c\rangle$ is elementary abelian. G has just four elements squaring to identity. This is impossible. If $|S|=64$, any nontrivial normal kernel meets the centre by conjugation orbit counting, also impossible.

If $|S|=32$, the kernel is generated by a central involution d of S other than c. Outside N its conjugation on $N/\langle c\rangle$ exchanges the two planes, fixing only four classes. Its centralizer in W then has size at most 16. Inside N it has representatives $(a,b)$ with both quaternion entries noncentral by its square. Its centralizer inside N has size 16 since the commutation sign is a nonzero linear functional. Thus $S\cap N$ is this entire centralizer. Choose j,k anticommuting with a,b respectively. Both $(a,1)$ and $(j,k)$ belong to it. The latter squares to identity and their commutator is c, so the quotient has a noncentral involution. G has none.

Finally suppose G embeds in $PSp_4(3)$. Lift its quaternion generators and independent central involution to I,J,T in $Sp_4(3)$ and write Z for the commutator of I and J. Both squares $I^2,J^2$ are ±Z, so Z commutes with I,J. Since $I^2$ commutes with J, $Z^2=1$. It is nonscalar. Its two orthogonal eigenspaces must be nondegenerate planes. On the negative plane I,J anticommute and both square to minus identity, since the only involutions in $SL_2(3)$ are scalar. Thus both square to identity on the positive plane and are scalar there. T commutes with Z by commuting projectively with I and hence literally with its square. It preserves the planes. Its commutation signs with I,J must be positive on the scalar plane, hence globally. On the negative plane their common centralizer consists of scalars, since the centralizer algebra of I is spanned by 1,I and J reverses I. T is therefore ±identity there, and $T^2$ scalar implies it squares to identity on the other plane too. This makes T scalar on both planes, representing only 1 or the class of Z, a contradiction. This handles $|S|=16$ and completes the lower bound. The full group contains G, so is excluded too. ∎

[sections.py](sections.py) independently enumerates 225 subgroups of W and all 47 index-16 normal pairs within them. None has the requisite involutions. This threshold is for a single active-plane crossing register with no external colour. It says nothing against adding ordinary memory or using a larger comparison plane.
