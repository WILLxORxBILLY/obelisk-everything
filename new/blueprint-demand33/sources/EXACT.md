# Exact quotient with one pair of prefix vectors

Consider all 210 ways to split ten state bits into a four-bit position and a six-bit bank index, preserving increasing bit order. Require the live positions to be prefixes starting at zero in each bank. Compare the *sequences of complete residual rows* in each bank. Concatenate only distinct nonempty sequences after the zero label. Require every class to occur once. [Exactly one split survives](pilot3/cpu.json), with position mask **736**. This is uniqueness within the stated family only. The two equal live rows occur in equal singleton banks. No state numbers, idle command, active set, cut, identity field or list of duplicate rows is supplied to [quotient](lower.py).

The readout takes one pair of vector lookups for length and start. Within a live bank, label = start + position. Otherwise label = zero. The [pilot](third.py) tested selecting label zero up front (Early, Both) or suppressing the final residual after speculative lookup (Exact, Tree). The latter has an internal index and a validity mask, so it does not physically transmit just eight wires. Both forms implement the same abstract eight-bit quotient. The ordinary state key still supplies the identity XOR outside this interface. Tree and Both use three levels of binary request selection. A mux on bit b is other(u,change(b,other(u,v))).

| Implementation | Returns ns | Mixed ns |
|---|---:|---:|
| Direct47 | 15.41 | 15.41 |
| Direct53 | 15.94 | 15.69 |
| Merge | 14.32 | 14.50 |
| Exact | 14.70 | 14.20 |
| Early | 15.48 | 15.50 |
| Tree | **14.09** | **14.09** |
| Both | 15.70 | 15.66 |

[Paid run](ledger/pilot3.json) and [header](pilot3/logic.h). Five CPUs, one layout, 14 samples per stream per CPU. Replay under [pilot instructions](PILOT.md) using third.py and pilot3. Exit 0.
