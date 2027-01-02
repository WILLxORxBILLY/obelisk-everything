# A sharp obstruction to selecting a single exchange

## Any size, no temporal assumptions

Let V be a nondegenerate binary alternating space and H a finite group acting faithfully by linear isometries. Ask for a function a(x) of every nonzero target with B(x,a(x))=1 and a(hx)=h a(x). Its values may initially be arbitrary profiles. A single hot answer y=turn(a(x),x) is equivalent data, since a(x)=x+y.

**Such a function exists if and only if |H| is odd.**

* If the order is even, pairing inverses leaves a nonidentity involution h. Pick v moved by h and let x=v+hv. This is nonzero and fixed by h. For every h-fixed actor a, B(x,a)=B(v,a)+B(v,h⁻¹a)=0. Equivariance would force a(x) to be just such an actor.
* If the order is odd, take one representative x per orbit and any hot y. The stabilizer Hₓ has odd order. The XOR of the translates of y under Hₓ is fixed by Hₓ and still hot on x by odd parity. Transport this actor to the orbit. This proves existence, without choosing a canonical selector among all valid selectors. The XOR in this argument is a mathematical witness for the unrestricted profile space. It does not combine changes. For the restricted production bank the cube uses a separate enumeration.

With only the alternating space and no marked ports, even one target x≠0 admits no intrinsic hot choice under all isometries. Tₓ itself is a symmetry fixing x and it moves every actor hot on x. The physical meaning of requiring this symmetry must be stated. Printed names or additional structure may break it.

## Sharp price of a reusable hint

Take a fixed transitive hint alphabet carried with the chart. A hint selected before knowing the target leaves a subgroup H of chart symmetries and costs |G|/|H| distinct versions. A law on a chosen hint extends to all its translates exactly when it respects H. Thus the smallest number of versions for unrestricted hot values is the group order divided by its largest odd subgroup order. This is an orbit size, before any cost to install, encode, read or act on the hint.

The cube has 48 automorphisms. The largest odd subgroup has order three, acting by a cyclic rotation around a body diagonal. The exact minimum is **16 versions**, or four bits at fixed length. A marked vertex plus cyclic orientation of its three neighbours realizes this stabilizer. Native positive production attains the same price. At depth three the C₃-stabilizer test succeeds on every nonzero input. [Hint.obl](data/Hint.obl) checks one such map on all 255 inputs. The formula for each selected value has an arbitrary expression representative. Its value is equivariant, while its literal code may not be.

## Value versus an ordered expression

Suppose instead one demands an equivariant **literal rooted ordered expression** for an actor built from named ports by produce and/or other. The term may also mention the fixed target. No hidden port-indexed constants, lookup table or simultaneous operation are allowed. If the tree is fixed by a symmetry, every named leaf in it is fixed individually. A hot result requires at least one named leaf hot on x, by bilinearity and the fact that cold produce returns zero. Conversely a hot fixed port suffices, and for the strict produce-only root convention the double production recovers the port with a hot partner. For this last convention one may use the target x as that partner.

For an independent port basis any nontrivial residual permutation group H has a nonsingleton orbit O of ports. Nondegeneracy gives a unique target with comparison vector the indicator of O. It is H-fixed, and all its hot ports are moved by H. Thus a reusable hint supporting literal ordered actor terms at every target must remove **all** residual symmetry. A full labelling relative to the cube's 48 automorphisms attains this. The sharp price is **48 versions**, or six bits at fixed length. This bound does not apply to terms modulo identities, including the commuting case in [Single](SINGLE.md).

## Exhaustive anonymous counts

For a fixed target the minimum equivariant orbit size of the chosen actor equals the smallest Hₓ-orbit among hot candidates. A singleton gives an anonymous choice. The same calculation with hot anchors gives the ordered expression cost under the named-leaf convention. [choice.py](choice.py) enumerates the 48 maps by exact permutation tests and records an explicit choice on each successful orbit. [Price.obl](data/Price.obl) synthesizes the existence tests from raw comparison bits and refutes the proposed implications. [Anonymous.obl](data/Anonymous.obl) checks every selected exchange.

| Actor menu | Nonzero targets with a moving actor | Targets admitting a symmetry-respecting value choice |
|---|---:|---:|
| Depth 1 | 254 | 120 |
| Depth 2 | 255 | 152 |
| Depth 3 or higher | 255 | 160 |
| Every nonzero profile allowed | 255 | 160 |
| Named hot anchor | 255 | 152 |

The eight inputs where a hot actor value can be chosen but no invariant ordered term exists are **exactly the original eight ports**. A fixed value means an equivariant choice exists. It does not mean that there is just one such value. For example there are two produced choices at each original port. The 95 remaining targets cannot select an actor even from unrestricted values without more structure.

[Per-target ledger](data/choice.json). The enumeration checks at most 255 targets × 255 actors × 48 symmetry images per menu after at most 8! permutation trials. The all-size proof needs no search. The convention treats the group as relabelling the entire input. A hint that changes with each target and a fixed reusable hint are different resources.
