# Native check of the 225 joint values

[Gates.obl](Gates.obl) evaluates all 215 pairs of additions in [the certificate](../Data.lean) on the unmodified five-name comparison model. It spells out each operand by its value, so it can check the additions independently. Its two lists of outputs are the left and right columns. Every row must give the expected answers at all five seeds. The ten `force` judgments each check a full 215-bit column. Expected columns are test data.

The source header of the archived run mentions `ten.py`. The included generator is [gates.py](gates.py), which compares the generated input to both checked files, decodes each native output by its five replies, excludes zero, and verifies in order that both operands have been reached before using them. Each result must be new and agree with both XOR sums. The resulting 225 different pairs exhaust the possibilities. [FiveSpace.checked](../FiveSpace.lean) independently proves the implication from this finite type of certificate to availability in the joint run.

The native language checks the actual gates and readouts. The proof of an infinite sequence uses Lean. The machines are never instructed to evaluate a joint comparison. The [log](gates.log) records ten judgments, ten reversed controls and 21 Lean dependency reports. See [the common exporter limitation](../INDEX.md#native-checks).
