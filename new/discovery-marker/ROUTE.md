# Commit a raw request, including silence and denial

[Construction and verifier](route.py) · [Counts](route/price.json) · [No extra bit](route/rank0.json) · [With transported bit](route/rank1.json) · [Original handler][host]

Every emitted net is a fixed sequence of binary other and change, with free constants and named reuse. Inputs are the ten original pins, three request bits (0 through 4 offer the corresponding port, 5 asks for pop, 6 and 7 are reserved), and optionally the accumulator. This coding is a declared interface. There is no branch, table read, decoded request, marker pulse or permission bit among the inputs. Outputs in little-endian order are the 47 current answer bits, a success bit, the next ten pins, five one-hot committed letter bits, a successful-pop bit and optionally the next accumulator. Every rejection leaves all stored bits unchanged and emits no commit pulse. Unused keys have zero current answer and stay fixed.

The logical interface covers the archived prefix controller. It does not model the host's physical bank, release, sign faults, twist or diagnosis machinery. The letter codes in the wire format identify connectors. The cut is derived from the behaviour of their edges, without sorting role names. [History](HISTORY.md) explains why the carrier can be updated with one new product. The static answer already contains the terminal flag and gated sign, so that separate register is optional and costs one extra state bit when included.

| Version | 47 answers | Request indicators | Successful pulses | Pop demultiplexing | Code update | Optional carry | Total with carry |
|---|---:|---:|---:|---:|---:|---:|---:|
| Archived | 1163 | 4 | 6 | 4 | 35 | 1 | 1213 |
| Previous split | 254 | 4 | 6 | 4 | 35 | 1 | 304 |
| Slice rank | 208 | 4 | 6 | 4 | 35 | 1 | 258 |

## Why the dispatcher works

Form all eight request indicators by splitting cells and recovering the last child by XOR at each stage. Gate each valid request with its own permission. A successful pop has a three-bit last-letter field b,c,d. Multiply the pulse by each of b,c,d and the first result by c. Since only codes 0 through 4 occur, the five disjoint pop pulses follow by XOR. Their sums with the forward pulses give the committed letter signals. The grade update XORs in the corresponding grade delta, recovered from the archived pairing and tested on every edge. The E delta is zero. For history bit i, gate the difference between each proposed code and the old value by its success pulse. Test all edges to drop identically zero differences. Only the highest bit of the marker offer is constant across that move. No such reduction is presumed on a future controller.

The orientation circuit reuses the letter pulses, the current linear reading and one undo pulse. It does not pay a new correction product. The verifier independently follows the archived links, then compares every bit on every key and opcode with both settings of the accumulator, including the wrong initial polarity. With that bit present this covers 16,384 rows per net, including 96 successful silent steps, 2,776 denied live requests and 12,688 unused-key requests. Without it the tests cover 8,192 rows per net. Agreement of each transition proves agreement for arbitrary streams by induction, starting from a valid prefix and the specified initial bit. The library of three static circuits is held fixed across these tests.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B route.py tensor
diff -r route "$tmp"
```

Use the same pinned environment as [tensor](TENSOR.md). CPython 3.12.14, exit 0. The same added dispatcher was compiled for all three references. These are prices for straight-line logic, independent of scalar CPU time.

[host]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/compiler/gate.in#L1-L67
