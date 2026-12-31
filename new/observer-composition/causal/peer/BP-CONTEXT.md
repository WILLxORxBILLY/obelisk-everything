# A reversible 19-bit joint calibration record

[Compiler](src/context.rs) · [Exhaustive test](tests/context.rs) · [Typed circuit](src/typed.rs)

Pack receives the 15 measured upper-triangle bits of a binary alternating comparison $B$ on six disclosed axes and the six singleton readings $Q(e_i)$ of a quadratic chart with this polar form. Order the entries by increasing $i$, then increasing $j>i$. All fields are little-endian. Symmetry and zero diagonal are built into this convention. The verifier checks nondegeneracy and the plus sign. Receipt authenticity still belongs to acquisition.

Expand takes 19 bits and recovers all 21 input bits. Both commands have a separate validity bit and zero all data on refusal. Pack and Expand are read operations, retaining the submitted input. Their response registers can be uncomputed by reversing the program while retaining the inputs. The standard adjacent law (bits 0, 9, 14) with zero singleton chart has code **zero**, a successful address. In a consuming extension, explicitly guard erasure of the original data by success. Otherwise a refused Pack followed by an unconditional erasing Expand on a blank destination would change the original.

## The pivot digits

Choose the first remaining axis $a$ and the first partner $b$ hitting it. A zero row certifies singularity. Record the row against the remaining axes including the partner as a nonzero number $R$. Its least set bit identifies the partner. In original order on axes other than $a,b$, record the column $C$ of $b$. Write $r_i=B(a,v_i)$ and $c_i=B(b,v_i)$ for those axes. Delete the pivot bit from $R$ to get the $r_i$. Project to the orthogonal complement by replacing each $v_i$ with $v'_i=v_i+r_i b+c_i a$. The basis change is invertible and nondegeneracy reduces to the smaller form. Polarization gives

$$
 B'_{ij}=B_{ij}+r_i c_j+r_j c_i,\qquad
 Q(v'_i)=Q(v_i)+r_i Q(b)+c_i Q(a)+r_i c_i.
$$

Reapplying the corrections with unchanged pivot data recovers the original entries. Restore the partner at the position determined by $R$. The last two axes have to hit and need no law digit. Thus $(R_1,C_1,R_2,C_2)$ have $31,16,7,4$ independent choices, respectively, with row indices starting at one and column indices starting at zero.

Read the chart on the three successive pivot pairs, first pair in the low bits. The Gauss sum per pair equals $2(-1)^{Q(a)Q(b)}$ by the four assignments. Orthogonality multiplies these factors. The plus sign requires even parity of the three paired products. At $j$ pairs the even and odd pattern counts are $(4^j+2^j)/2$ and $(4^j-2^j)/2$, since leading patterns 00, 01, 10 preserve parity and 11 flips it. There are 36 accepted six-bit patterns.

Let $d$ be the rank among accepted patterns in increasing numerical order, starting at zero. Scan pairs from high to low. With $j$ lower pairs remaining, let $W$ count suffixes of the required parity. The first three pair digits each command $W$ positions. A digit $v$ contributes $vW$ to the rank, and only 11 flips the remaining parity requirement. Decode by comparing to $W,2W,3W$ and subtract the selected offset. Even $W=0$ gives the forced final digit 11. No chart table is required.

The complete address is
$$
 64\big(36(7(R_1-1)+(R_2-1))+d\big)+4C_1+C_2.
$$
Its range is precisely $[0,499968)$. Expand uses restoring division by 36 and 7 on the high field. Bypassing two low bits in the first division gives odd-divisor windows of five and four bits, respectively. Prefix tests and multiplexers transport the pivot indices, with the inverse recovering the original named coordinates.

## The memory claim

An arbitrary named fresh-load verdict determines $Q(x)$ for each nonzero $x$ when allowed on all names. Together these determine $B$ by polarization. Thus a repeatable service with no remaining specimen or side information must distinguish all $13888\cdot36=499968$ contexts. Exactly 19 bits suffice. Keeping independent fields for a law number and a compatible chart number takes 14 and 6 bits. Supplying the decoded calibration to the processor costs 21 temporary input rails when the compact record is retained.

Let $K=26,050,010,246,996$ include the fresh values and the distinct blank. For $m$ arbitrary independent packet banks sharing one reusable calibration there are $499968 K^m$ possibilities. Separate them by the load and recursive split demands. A global index obtained by appending radix-$K$ digits to the calibration number meets the logarithmic counting bound with additional indexing work. At one bank the exact count is 13,024,171,523,170,096,128. Joint storage through one, two and three banks takes 64, 109 and 153 bits, respectively, versus 64, 109 and 154 with separate fields. These are capacities for arbitrary banks. They need not be tight for a legal-only correlated pair or a prescribed blank. If the physical reference's extra bit in [Origin 31](peers/O31) must be restored and both lifts remain possible for each context, double these populations.

## Circuit verification

Pack uses 218 products and 381 XORs with peak 35 live Boolean intermediates. Expand uses 433 products and 876 XORs with peak 37. These are source costs before reversible lowering. The same elimination takes cubic Boolean work in general even rank $r$, with an additional $O(r^4)$ bit-operation upper bound for ordinary mixed-radix arithmetic on $O(r)$ digits of $O(r)$ bits each.

The independent test evaluates the original polynomials on every coordinate vector, detects the radical directly, projects full basis vectors and counts chart outputs to check the plus sign. All 2,097,152 Pack submissions are compared to the reference. Their accepted results fill the stated interval without collisions. All 524,288 Expand submissions are then checked against the independent inverse, including every padded code. Only the test builds a complete inverse table.
