# 22.3 · The effect that moves the hub

The occupied target always returns to 128 on a completed play. A literal product central up to its grouped squares acts trivially by conjugation. There is a third legitimate meaning of effect. Replay the ordered grade transvections $T_a(y)=y+B(y,a)a$ on an arbitrary probe input. Either omit the refused instruction or include its transvection. It fixes the occupied input there, but can act on another input. Specify this convention in advance. No counterfactual probe is available inside the acquisition.

## Star formula

Write the shifted letters $a_i=h_i+z$. On input $y$ put zero at a hub and $B(y,a_i)$ at the five leaves. At each attempted transvection exchange the hub with its addressed leaf, even when their bits agree. The current comparisons are leaf XOR hub, by induction since a hit toggles exactly the other comparisons. The coefficient of each letter in the total increment is its leaf's initial XOR final bit. Indeed that leaf changes just when its own increment is made. This works for an arbitrary probe and for either convention.

On input 128 exactly A,C start occupied on every admitted shift. The hub alternates on hits and stays empty at the refusal. Signed parity $P$ equals exchange of the two occupied tokens. To see this, order the leaves alphabetically followed by the hub. Moving an occupied token to or from leaf $i$ crosses the occupied higher leaves. The initial occupancy terms cancel since every multiplicity is even. What remains counts all earlier higher letters, hence inversions. The E exchange moves two empty tokens and contributes nothing to this calculation.

**One character reads the formal sign from either complete map.** Put $r=A+E=64$. Then
$$
 B(r,F_z r)=P\oplus e,\qquad e=[\text{include the refused transvection}].
$$
In the probe lift initially only A,E have bit one. At the end the token in leaf A is from A or C by the 128 experiment. The bit change there is $P$. Without the E transvection E never changes. With it the hub just before E holds a token outside A,C and different from E. Hence leaf E changes by one and is untouched thereafter. Pairing the increment with $r$ reads precisely these two coefficients. Orthogonality to $z$ makes this proof uniform. The displayed pair gives probe images 39 and 64 without E, 32 and 71 with E, at zero shift. Access to such a map would defeat an assertion of identical through effects. It conveys no independently inserted central sign.

## Exact price of asking for the map

Let $\pi$ be the resulting permutation of the six places. If it fixes the hub then $F_z=F_0$. Otherwise let leaf $i$ supply the final hub token and let leaf $j$ receive the initial hub token. Write $d=B(y,z)$. Then
$$
 (F_z+F_0)y=d\,h_j+(B(y,h_i)+d)z .
$$
Indeed the initial shift adds $d$ on every leaf. Its contribution to the leaf differences cancels except at $j$. The parity of all leaf differences is the hub change, by conservation. This proves the formula including the fixed-hub case. Choose $y\in W$ pairing to one with $h_i$. The difference on this input is exactly $z$. Thus for each known word **all** eight maps are distinct precisely when the hub moves. This is a structural test, independent of the particular list sizes.

Let $r_e$ count such words among $n$. Keep the main questions including membership. For a fixed-hub word there are two numerical answers, and for a moving-hub word eight. Each supports both enacted signs, and there is one abort. The least terminal alphabet is
$$
1+2[2(n-r_e)+8r_e]=1+4n+12r_e .
$$

| Words | Movers without / with E | Ordinary | With full map without / with E | Exact shift on completion |
|---|---:|---:|---:|---:|
| 2 | 1 / 1 | 9 | 21 / 21 | 33 |
| 16 | 8 / 8 | 65 | 161 / 161 | 257 |
| 44 | 16 / 20 | 177 | 369 / 417 | 705 |

These are actual supports, [checked on all eight basis vectors](effect.py). Four additional words move the hub only if E is replayed. For example ABBACDDC has identity permutation without E but swaps E and the hub with it. The genuine map alone has 6 or 8 distinct values for 16 words and 6 or 13 for 44. The single probe character does not resolve order.

Attainment with additional paid reads is constructive. After decoding $w$ while the bank remains installed, skip fixed-hub words if only the map is added. Otherwise reread $u$ and the slot-1 comparison to $\widehat B$. Their XOR plus one gives the tag. Retain $u$, read $t$ and the tag-selected third basis bit. Convert the three bits bijectively to $z$ for this tag. Clear the tag with one more slot-1 comparison. Choose a named $h$ for which $B(h+z,2)$ and $B(h+z,13)$ differ. A and B have opposite differences before displacement, so one works. XOR with the known U value to recover the tag. Clear the redundant membership bit by testing the stored displacement. This costs at most five additional adaptive probes, with a tag bit during conversion. Compress the feasible endpoints by an injective relabeling. Ask for $z$ always by the same construction on every completed history. The terminal minima are exact. The five-probe increment is an upper bound, with no optimality claim for this stronger challenge. An early miss still asks only for restored abort.
