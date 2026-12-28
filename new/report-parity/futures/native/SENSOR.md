# Four routes to one sign sensor

[Sensor.obl](Sensor.obl) uses the signed [Volume](../../makers/native/VOLUME.md) edges and the first zero, one, two or three actors of the sequence $+02,+03,+04$. Read the sign at 01 on arrival. Each entry below gives the bits for the positive and negative starting representatives in that order.

| Start | Actors applied | Volume | [Single switched pair](DISTANCE.md) |
|---|---|---|---|
| 01 | None | 0, 1 | 0, 1 |
| 12 | 02 | 0, 1 | 1, 0 |
| 13 | 02, 03 | 0, 1 | 0, 1 |
| 14 | 02, 03, 04 | 0, 1 | 0, 1 |

The program checks order quotients for the six encountered edge pairs. Silent turns hold the state fixed. In each nonempty route only the final actor is active. The [certificate](Sensor.cert.lean) checks both masks and the phase of each resulting word. The [Python replay](sensor.py) executes every step for both signs, checks first arrival at 01 and repeats the experiment with the pair 02,12 switched. That switch reverses the bits in the second row and preserves their distinction.

This check concerns the suffixes alone. Selection and minimality of the crossing tests are separate questions.

Run with Lean 4.36 and the same kernel and executable as [Futures](FUTURES.md).

~~~sh
python3 -IB sensor.py "$KERNEL" "$BINARY"
~~~

The [receipt](Sensor.json) contains five successful judgments. All five single reversals fail. Raw export exits 2 on the unavailable StandardComplexity module. The checked certificate omits only that unused import. See the [43 reports](Sensor.lean.log) and [replay log](sensor.log).
