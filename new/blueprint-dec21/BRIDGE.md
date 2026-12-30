# From a visible link to a native continuation

The example uses the **reconstructed** four-letter cost-two model of [the independent test](FOUR.md). [Exchange](src/exchange.rs) checks a single owner transposition between two words, computes the change of frame and exports the optional left and right intervals. The test compares this API to the permutation oracle over all 3,240 pairs. `append` feeds the polynomial decoder. `uniform` advances an exact record. `joint` combines sector alternatives into one mask with a supplied mode transition and weight.

### Run the bridge

Run from this directory. The last command uses the scratch binary from [the replay](README.md). No program writes into the source tree.

```sh
d=$(mktemp -d)
export CARGO_TARGET_DIR="$d/target"
cargo build --locked --release --example bridge
b="$CARGO_TARGET_DIR/release/examples/bridge"
"$b" prepare > "$d/kept.json"
"$b" resume < "$d/kept.json" > "$d/branches.json"
python3 native/consumer.py < "$d/branches.json" > "$d/Bridge.obl"
cmp "$d/Bridge.obl" native/Bridge.obl
"$b" enact 1
/tmp/dec21-check/target/debug/obelisk-lang run "$d/Bridge.obl"
```

### What is supplied

The visible route is 1101 → 1102 → 1101. In a sector of eight half-sites, the change at the last letter forces both its halves. The adjacent 0 permits three possible lengths of extension. In site order, the three normalized masks for ranks 0, 1, 2 are 00001111, 00000111, 00000011. Reversing this link admits the same masks.

Three fresh sectors admit 27 tuples. For the correlated test supply **only** (j,2−j,j) and give ranks j=0,1,2 integer weights 2,0,3. Keep only paths with A[4]=0 at the halfway point. That excludes rank zero. With independent sectors, B[5]=1 is open. In the correlated case, B's rank must be zero or one, so B[5]=1 is forced. Both possible A ranks are still retained, including the zero-weight rank. The [saved checkpoint](evidence/kept.json) includes the current mode and normalized hidden state. Its interface identifies the visible endpoint and the ordering convention.

### What follows from the input

| Supplied return operation | Return paths / all paths | Return mass / total | Force for exact home |
|---|---:|---:|---|
| Reapply retained tuple with factor 1 | 2/2 | 3/3 | Is |
| Draw a fresh correlated tuple with original weights | 2/6 | 9/15 | Both |

The [second process](examples/bridge.rs) needs only the bytes and the declared return operation. It discharges the remembered mode on return. The [two output diagrams](evidence/branches.json) give a pair of numbers at each word. [consumer.py](native/consumer.py) compiles each output bit into a native circuit. At a node with low and high continuations L,H the circuit computes `other(L,change(x,other(L,H)))`. All 24 hidden sites are inputs. The emitter rejects leaves that exceed the fixture’s two count bits and four mass bits. This cap applies only to this native demonstration.

The independent oracle uses raw masks and ordered pairs of ranks. [Bridge.obl](native/Bridge.obl) checks all 12 output bits for the two branches over every combination of the six sites that can vary on return plus an outside negative control. It also checks Force and refutes recovery of support from parity. The native program computes over 65 cases, not every 24-bit word. Native counts here are per output word. The Rust record computes the global sums.

The explicit `enact 1` command supplies a particular rank. Rank one is reachable and satisfies the halfway observation even though it has weight zero. Neither the support update nor the supplied weights issue an instruction to enact it.
