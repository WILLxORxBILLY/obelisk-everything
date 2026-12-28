# Knowing how to recover a maker and actually returning it

[Makers.obl](Makers.obl) checks two operations on six states. In both, the product together with either input determines the other input. Reversing a **fixed** pair changes the product. Only the first operation always recovers the first input by multiplying the second input by the product.

The example supplies three meanings and a two-element fibre over each. These six states belong to one triple of meanings. They are different from the six unsigned points of [SixGaps](../../six/native/SixGaps.obl). Products are specified only between **different meanings**. No same-meaning multiplication, group completion, sign convention, or instruction to execute a return follows from this input.

## The two tables

Write the first input as $x=(i,e)$ and the second as $y=(j,f)$. A product has the remaining meaning $k$ and bit

$$x*y=(k,e\oplus f\oplus c_{ij}).$$

| Table | XY | YZ | ZX | YX | ZY | XZ | Successful $y*(x*y)=x$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| q | 0 | 0 | 0 | 1 | 1 | 1 | 24 of 24 |
| t | 0 | 0 | 1 | 1 | 1 | 0 | 8 of 24 |

Given $y$ and $x*y$, take the remaining meaning $i$ and recover $e$ by XORing the output bit with $f$ and $c_{ij}$. The opposite recovery is symmetric. Since $c_{ji}=1\oplus c_{ij}$, exchanging the same two inputs changes the output bit. If both inputs are unknown, a different assignment of their bits can hide the order. In both tables $X_0*Y_0=Y_1*X_0=Z_0$.

Reusing the very same operation gives

$$y*(x*y)=(i,e\oplus c_{ij}\oplus c_{jk}).$$

This requires equality of consecutive constants to return $x$. In table t, $Y_0*Z_0=X_0$ but $Z_0*X_0=Y_1$. The first maker is recoverable, yet the closing product returns the other state over its meaning.

## How the native computation works

The coordinate readings for $X,Y,Z$ are $10,01,11$. A separate probe pair supplies and reads the extra bit. For input coordinates $(a,b),(c,d)$ the output coordinates are $(a\oplus c,b\oplus d)$. The two biases in the program are

$$c^t_{ij}=bc\oplus bd,\qquad c^q_{ij}=bc\oplus bd\oplus ac.$$

The program uses only comparisons and the existing bit operations for these columns. The second product applies the same expressions to the second maker and the first product. Table t's error bit equals $c$, so an extra XOR corrects it. This correction is a separate decoder. The [certificate](Makers.cert.lean) checks the concrete columns, collisions, recoveries and force judgments.

## Independent checks

[The replay](replay_makers.py) starts from all $16^2$ pairs of truth tables for each unordered pair of meanings. Both recovery directions require unequal entries across each row and each column. Reversing the operands must change the result for each assignment of the bits. Exactly two possibilities remain per pair. All eight combinations give recoveries in both directions. Only 000 and 111 return all inputs. Each of the other six returns eight of the 24 ordered inputs. No statistical weights enter these counts.

Finally, the replay compares all 24 products and closing products in each displayed table with real words from [TwoLifts](../../six/native/TwoLifts.obl). The bit 1 negates the chosen representative. For q use $X=qL$, $Y=qR$, $Z=qLR$. For t use $X=dL$, $Y=dLR$, $Z=dR$. In particular the control has an associative completion in the dihedral model. Its unequal-pair table lacks universal cyclic return even with that completion.

Run `python3 -IB replay_makers.py "$KERNEL" "$BINARY"` with the same inputs as [the earlier signed replay](../../six/native/WORDS.md). The [log](replay_makers.log) records the 19 judgments, 19 reversed controls and 24 Lean dependency reports. The standard isolation step removes only the unused StandardComplexity import.
