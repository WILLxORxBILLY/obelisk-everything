# Independent Rust check of the unary count extraction

Run in this directory with Rust 1.90 and locked crates. Keep the build outside the source tree.

~~~sh
export CARGO_TARGET_DIR="$(mktemp -d)"
cargo test --quiet --locked --release
cargo build --quiet --locked --release
bin="$CARGO_TARGET_DIR/release/unary29"
"$bin" panel | diff panel.log -
"$bin" direct 2 -2 2 -2
"$bin" pad 7 3 3 3
"$bin" exact 19 5 5 7 7 9 9
"$bin" mod 31 9 11 11 11 11 11 11 11 13
~~~

A positive CLI integer denotes an initially enabled actor, a negative one an initially disabled actor with its absolute quota. Zero contributes no event. These decimal arguments are a convenience for finite tests. Every payment still takes one step. The all-size theorem uses unary inputs.

Two separate recurrences are implemented in [main.rs](src/main.rs).

* `direct` chooses a currently enabled actor, consumes one payment and flips every other actor's bit. An identical residual state with multiplicity k contributes k choices. For the original ABCD bank this gives 44.
* The placement network counts injections into m pairs of alternating slots. A site can remain empty. A matching actor consumes one request and alternates its own next requested slot. All other requests remain unchanged. Because every transition decreases total remaining requests by one, in-place updates in reverse breadth-first order cannot double-spend a slot. A completed placement can skip the entire remainder. The state space can grow very quickly.
* `pad m` prepends no clock or special slots. It compares the placement count times both factorials of unused slots with the literal count of the bank extended by exactly that many distinct one-request actors of the corresponding initial types. Tests compare 239 such cases on two signed inputs from −3 through 3 and all feasible m through six.
* `exact p` computes every C value through rp, then takes the whole forward difference of order rp over integers. It compares the result modulo p both with the Lucas sum from the r+1 spaced values and with a small separate enumeration of unordered partitions into triples of labelled indices. Requiring each recursive block to contain the first remaining label removes block order.
* `mod p` makes the same comparison using modular placement arithmetic and the spaced Lucas sum. No division by a padding factorial is performed modulo p.

The reference test checks all nonempty subsets of the original actors for the stated spacing condition before using a block formula. Whenever the subset's total quota has residue at most 2r modulo p, the cardinality must equal three times the floor of its quota divided by p. The tester rejects the unspaced bank 1,3,5 at p=7. It requires an odd prime p with 2r less than p−1. It checks only banks of 3r nonempty streams with sum r(p+2).

For the odd positive inputs the predicted residue of the forward difference is the labelled triple count times r! × (3/4)^r modulo p. Mixed controls use the ordered path contribution −σ(a)σ(c)(−1)^c/8 for left endpoint a and right endpoint c, where σ is the starting sign and the exponent is the right endpoint's quota. The two orientations have the same centre. The three-way identification loses its top degree when the contrast is summed over both types. Summing all six ordered paths gives 3/4 when all three quotas are odd and all starts positive. The tests check 360 one-block instances at five primes including mixed signs and even quotas.

[panel.log](panel.log) contains the original integer results. At p=19 the six actors 5,5,5,9,9,9 have positive forward difference but zero residue. The neighbouring six-actor input 5,5,7,7,9,9 has four partitions and residue 14. The nine actors of quota seven give 280 partitions and residue 1. The last row uses a 319,096-state modular network. Its intermediate spaced value at 62 pairs is 26 modulo 31. The last value alone would give 13 instead of the verified 28.

This is finite verification. The replay caps the placement graph at 800,000 states, 150 pairs and three blocks for the partition controls. It gives no polynomial time estimate for the explicit recurrence and makes no claim to generate physical labels or an issuer.
