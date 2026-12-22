## F10. Ordinary logic emerges

| Operation   | Obelisk                          | Changes |
| ----------- | -------------------------------- | ------- |
| FALSE       | `[x,x]`                          | 0       |
| TRUE        | `1`                              | 0       |
| NOT         | `[1,x]`                          | 0       |
| XOR         | `[x,y]`                          | 0       |
| AND         | `x*y`                            | 1       |
| OR          | `[[x,y],x*y]`                    | 1       |
| NAND        | `[1,x*y]`                        | 1       |
| Equality    | `[1,[x,y]]`                      | 0       |
| Implication | `[1,x*[1,y]]`                    | 1       |
| Conditional | `[b,c*[a,b]]` (a if c=1, else b) | 1       |

These are pure expressions. A conditional over destructive actions needs separate execution semantics (A1).

**Verified (session cell 20):** all ten rows match their truth tables exhaustively. Every nonlinear row costs exactly 1, consistent with cell 7.

