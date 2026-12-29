# All four outcomes in one reversible reading

[Twelve.obl](Twelve.obl) uses just the two original profile ports. Every active ordered construction has the remaining meaning. Read its two bits from the children $(u,a)$ and $(v,b)$ as

$$
(u+v+e,\ a+b+u+v).
$$

The sums are modulo two. The orientation bit $e$ is zero for XY, YZ, ZX and one in reverse. The program computes the needed orientations by native word multiplication against the inverse of the output representative, using $q_X=iX$, $q_Y=iZ$, $q_Z=q_Xq_Y$. The bits read the construction. Only the profile enters the comparison and turn.

Take the leaves $x=X_{00}$ and $y=Y_{10}$.

| Target | Direct | Longer | Relative word sign of both |
|---|---|---|---|
| x | $x*y=Z_{11}$ | $x*(x*(y*x))=Z_{10}$ | positive |
| y | $y*x=Z_{01}$ | $y*(y*(x*y))=Z_{00}$ | negative |

For these seeds the original sign is the middle bit plus the offset 0,1,1 on X,Y,Z respectively. The offsets add on each active product. Reversing any product toggles just its middle bit, giving a fixed opposite for each reading. The two tests above instead separate readings with the **same** middle bit.

The eight native rows vary the middle bits of the two leaves, with both last bits zero. Consecutive rows test the X and Y order. The columns `leftBits` and `rightBits` encode the input bits by I and Y, read by comparison with X.

| Seed middle bits X,Y | First equality fails | Second equality fails |
|---|---|---|
| 00 | yes | no |
| 01 | yes | yes |
| 10 | no | no |
| 11 | no | yes |

## What the finite checks establish

[TwelveRows.lean](TwelveRows.lean) matches all four native stages of each row and checks the starting signs, profile turns and full signed projection. All 96 active ordered pairs generate all twelve readings through depth three. Either maker can be recovered given the other and the answer. Every left or right turn on an active input has exact period four. These conclusions concern this reading. They impose no seed carrying assumption.

Every permutation of the meanings lifts to an automorphism of the active table. Add the permutation parity to every middle bit. Add any three bits of even total parity to the last bit according to the original meaning. This gives 24 distinct lifts, transitive on the twelve readings. These exhaust the automorphisms. An automorphism is determined by its action on the generating pair $X_{00},Y_{10}$ and must take that pair to another pair where both equalities fail. The bridge checks that each of the four patterns occurs on exactly 24 pairs. The upper bound follows directly from these finite facts.

## Replay

Use Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean`, and the archived Rust executable.

```sh
python3 -IB -u twelve.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](twelve.log) records 13 satisfied judgments and all 13 single reversals rejected at their changed indices. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only the unused import. It checks the [certificate](Twelve.cert.lean), the bridge and their 33 and 9 axiom reports respectively. The replay compares the recorded files byte for byte.
