# Two consecutive erasures with only an exterior Bell reading

[Theorem and physical contract](ERASE.md) · [Circuit generator, exact simulation and scorer](erase_circuit.py) · [OpenQASM 2 fixtures](erase-fixtures/) · [Native grade synthesis](erase.py)

Can a 16-level input survive two independent acts of complete grade randomization? The experiment checks the surviving information using one output bit. **No intermediate reading on the complement is required.** The compiler shows explicit examples of what a device might do internally. Those example encoders and decoders are outside the two protected windows.

## Procedure and physical assumptions

1. Prepare four Bell pairs between the isolated reference R on wires 0–3 and data S on 4–7. The example device uses E on 8–11, initialized to zero. It swaps S with E. Its input is now stored in E.
2. Choose x and y **independently** and uniformly among all 256 native grades, including zero. Apply Jₓ on the first handle, then B_y = U(J_y⊗I)U† on the second handle. No device action occurs between the two windows. Keep both choices private, including setting-dependent timing, instruction feeds and detector information. Individual unconditional grade words can omit their common scalar. The controlled J₁ inside U keeps its relative sign.
3. The example device applies U† and swaps S and E back. In a test of a real device its encoder and decoder must be fixed independently of the settings. The tester need not know the device's U. The supplier is allowed to know its own fixed orientation.
4. Undo Bell preparation, mask the eight detector wires by private bit flips, then read R and S only. Accept exactly when the recorded eight bits equal the mask. With no mask, accept only zero.

The five barriers delimit four intervals, in order encoder, first erasure, second erasure, decoder. An apparatus would issue the two native randomizations at the actual handles. Sending a provider the entire schedule in advance would fail the isolation premise. The simulator cannot establish the physical placement, an upper bound on the specimen size or the lack of another memory channel.

## Exact controls

| Fixture | Internal realization | Mean Bell pass f |
|---|---|---:|
| [Same](erase-fixtures/same.qasm) | U=I | 1 |
| [Split](erase-fixtures/split.qasm) | U exchanges S and E | 1/256 |
| [Hidden twist](erase-fixtures/twist.qasm) | U applies J₁ to S on the upper setting of E bit 0 | 1/2 |
| [Partial twist](erase-fixtures/partial.qasm) | Both low bits of E must be one | 5/8 |
| [Moved](erase-fixtures/moved.qasm) | Encoder and first handle move with the half twist | 1 |
| [Bare](erase-fixtures/bare.qasm) | Eight wires, no spare, independent choices | 1/256 |
| [Reused](erase-fixtures/reused.qasm) | Eight wires, no spare, y=x | 1 |

The files use x=1,y=2 except the reused example with x=y=1. They have no detector mask. The table averages over the stated ensembles. The moved control changes the actual first handle to U(Jₓ⊗I)U† and applies U after storage. Both tested handles now agree. The pass cannot establish that the first one stayed fixed relative to the old material cut. The reused control directly falsifies the dimension inference if independence is dropped. The polar phase of Jₓ² has no effect on this Bell reading.

**Reduction verifying the twelve-wire ensembles.** After storage the state is a Bell pair on RE times a fixed vector on S. After the two randomizations and U† in the decoder the operator on SE simplifies to

    (J_y⊗I) U† (Jₓ⊗I).

The J_y acts on a discarded register after the final swap. The x word sends the zero vector of the computational basis to one of 16 basis vectors up to scalar. This reduces the 65,536 settings to 16 input representatives per arrangement. In the moved control cancelling conjugations give the same reduction with U=I. In the split case R is now maximally mixed and independent of the recovered data, so every unmasked Bell outcome has probability 1/256.

For the twist controls each computational component j of E leaves on S one of two orthogonal states. Indeed J₁ has nonzero bit-flip mask 12. If the enabled fraction is r, projecting onto the initial Bell pair therefore gives probability (1−r)²+r². Full inverse Bell readout yields only 0 and 1 equally for the half twist. The quarter twist returns 0 with probability 5/8 and each of 1, 2, 3 with probability 1/8 by summing the four two-bit characters. These are the same hidden choices that pass **all** cross signs in [Mixer](MIXER-CIRCUIT.md). For bare controls the returned label is x+y in binary grade addition, so the independent experiment passes only when x=y.

The replay parses all seven fixtures and 3,072 individual setting windows in context. It checks all 4,096 computational-basis columns of the grade operations, the 16 full input representatives of each twelve-wire arrangement, and both bare-word controls. It uses exact integer amplitudes with a shared power-of-two squared denominator. No hardware data are included.

## Run and score

~~~sh
python3 -B erase_circuit.py
python3 -B erase_circuit.py --new /tmp/erase-plan --kind same --shots 100
python3 -B erase_circuit.py --score /tmp/erase-plan --csv observations.csv --alpha 1/20 --allow 0
~~~

Choose an unused private directory. The CSV header is `trial,out`. Include exactly one row per scheduled trial from zero in order. Write result[7] through result[0] as eight binary digits or `lost`. Losses never count as passes. Set an a priori allowance on the excess conditional pass probability from implementation error. Zero is the ideal model.

For n fixed trials and k passes, invert the exact binomial upper tail at level α. Round the success-probability lower limit down on a 24-bit dyadic grid and subtract the allowance, clipping at zero. This gives a conservative one-sided limit L on f under fixed independent trials. More generally it rejects any uniform conditional success cap below L when that cap and the allowance hold given all previous outcomes. The latter statement cannot certify stationarity or the same physical object across runs.

Apply the [two-erasure theorem](ERASE.md) under its separate premises.

* With no extra interstage link and an m-dimensional complement remaining after complete first erasure, the dimension bound is m≥max(1,⌈16√L⌉).
* Under the fixed m=16 equal-size model the tracial overlap obeys p≥[1+max(0,256L−1)²/255]/256. An unbounded external memory invalidates this interpretation. For a stationary device these two deductions from the same lower limit require no extra tail allocation when both premises hold.

At α=1/20 and zero allowance, 24 of 24 passes suffice to exclude m≤15 by this test, whereas 23 of 23 do not. Indeed (225/256)²⁴ < 1/20 < (225/256)²³. For 100 of 100 the conservative limits exceed 0.97048 for f and 0.94184 for p in the equal-size model. These are prospective thresholds.
