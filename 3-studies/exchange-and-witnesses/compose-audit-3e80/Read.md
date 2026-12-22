# Which comparisons compose?

The supplied [D4](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) is a judgment about a record. [D7](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) separates that judgment from input, other and paid change. [F10](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F10/text.md) counts 1 at zero changes. The source of 1 matters when restricting the grammar to supplied probes.

## Preservation under substitution

For a fixed bank of available probes, a record recovers every expression iff it recovers every probe. Necessity follows by choosing input expressions. Sufficiency follows by structural induction since equality is preserved by XOR and multiplication. See [Strict.lean](Strict.lean). This applies to values. To preserve future actions check permissions and successor records separately, as in Joint.obl. A decoder or a source name does not grant new operational access.

## Exact test on four cases

[Joint.obl](Joint.obl) extends the earlier view audit. In order 0,A,B,A+B the two comparisons are 0011 and 0101. Their product is 0001 and its XOR with the first input is 0010. Both are recovered by the pair. XOR and even an optional constant cannot produce a column of odd parity here. One shared change suffices for both, by directly forming their product once and reusing it. The same count holds without a constant. This is a shared circuit count. Separate formula trees can duplicate the product.

[Constants.obl](Constants.obl) asks build to synthesize 1111 from the same two columns. It passes at budget zero. The stricter grammar without an available one cannot do this even with change because the first case has both inputs zero. This is a convention boundary. See the affine decomposition in [engine.rs](../fundamental-9d56c052/rust/src/engine.rs) and the complemented inputs in [Joint.lean](Joint.lean) at w_25_2.

## Scope

Run bash check.sh in this directory. The script replays and certifies Joint and the linked session's Local, Seven and Nine using the existing candidate binary. Constants is a runtime control. Strict is checked directly. The generated compile statements check displayed class counts, coverage and reuse. They do not by themselves prove general compiler minimality or a hardware implementation. No operational authority or internal scheduling is inferred from the prescribed Seven and Nine turns.
