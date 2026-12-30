# A native width control

[Full theorem](../../WIDTH.md) · [Widest.obl](Widest.obl) · [Finite replay](verify.log) · [Raw certificate receipt](exports.log)

The 16 addresses $a,b,c,d$ are the signs of four unit clauses in the [fixed codebook construction](../../Signs.lean). Let
$$
i=a+bc,\quad j=b+id,\quad u=c+ij,\quad v=d+ju
$$
in binary arithmetic. The fixed chart forces $(i,j)$ as prefix and one extra variable is free. [width.py](width.py) builds the four units and 32 guard clauses and checks all 128 assignments per formula. The 16 model rows count formulas once each.

The width-two record $(u,v)$ uses four successive paid changes. Each update of one coordinate by a function of the other three is reversible. Consequently every record contains every answer exactly once. All 16 native force tests check this. The free width-three projection $(a,b,c)$ has a missing answer at each record. Eight more judgments check those omissions. This demonstrates the boundary for specific panels. Here the panel computing $(i,j)$ directly can already destroy full support. The universal lower bounds in the study concern other tables whose existence is proved by counting.

For a fixed partition into four groups of four rows the absence of a full record has exactly $232^4$ possible answer tables out of $4^{16}$. The script exhausts all 256 colorings of one group, then multiplies the independent counts. It also checks the sufficient integer inequalities in [WIDTH.md](../../WIDTH.md).

Run with the [pinned binary, dictionary and Lean environment](../README.md#reproduction-and-scope). The first command checks the saved payload, filtered certificate, axiom report and 28 individual reversals. With the independent [replacement dependency](../../../standard/README.md#unedited-native-certificates) on `LEAN_PATH`, the raw export passes unedited.

```sh
set -eo pipefail
python3 -IB width.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
/path/to/obelisk-lang certify Widest.obl /tmp/Widest.lean
sha256sum /tmp/Widest.lean
```
