# The rebuilt law as an activation field: simulation result

Agent-written 2026-11-09 (CST).

**What was run.** The plan is `FIELD-SIMULATION-PLAN.md`; its sha256 (8f4a7a48…bc7e) was checked just before the run.
- The law is in `py/field_law.py`, with 5 invariant tests in `py/test_field_law.py`, all passing.
- The run is `py/field_sim.py`, at 11:13:33 CST, once.
- Outputs are in `field-run/`: `evaluation.json`, the histories, and the picture `field-waves.png`.
- No data were used and nothing was fitted.

## 1. The declared result

| Criterion | Run | Result | Numbers |
|---|---|---|---|
| F1, one turn round the loop | C1 (directed field) | **Passes** | First arrivals: outer 11, input 15, inner 21, output 27. Still turning in all quadrants at moments 58 to 82. |
| | C3 (directed, with load) | **Passes** | The same arrivals; sustained |
| | C2 (undirected) | Fails, as declared | Arrivals: output 14 before input 15. The two waves meet at inner and die after two rounds. |
| | P1 (phase walk, symmetric start) | Fails, as declared | Arrivals: output 13, input 14, inner 19 |
| | P2 (phase walk, chiral start) | **Fails, against the declared expectation** | The same arrivals as P1 |
| F2, countermovement after attention | C1 | **Passes**, as expected by construction | The movement first fires at 11 and the counter at 13; 298 counter firings in all |
| F3, more persistence under load | C1 against C3 | **Fails** | p(C3) = 0.618 is not greater than p(C1) = 0.650 |
| F2 and F3 | P | Not expressible, as declared | The closed unitary walk has no load, no fading and no second species |
| Sanity | all | Holds | No activity in any run without a trigger. P's norm is kept to 1.2×10⁻¹⁵ and nothing leaves its light cone. |

## 2. What the results mean, including where the plan was wrong

**1. The directed field turns the loop and keeps turning (C1, C3).**
- Activation travels round the compass in loop order, one cell per moment, and goes on lapping: re-entry round the order.
- That is "waves of activation", with no dots and over fixed cells. It is in the left panel of `field-waves.png`.
- It holds by the construction of the chiral term, as W2 proved: without it (C2) the two waves meet and die.

**2. The countermovement follows attention (F2).**
- The counter rises only from movement content newly read in the order, so it cannot fire first. That is by construction.
- What the run adds is that it does reach threshold, and that it rides one cell behind the movement on every lap.
- In the first lap a counter front also runs against the loop. It is driven by the movement's deposits arriving from the other side, not by its own coupling, and it dies where it meets the forward front.

**3. F3 fails because the plan's arithmetic was wrong, not because of the law.**
- The plan said that fatigue under an unloaded wave "approaches φ/(1 − 0.99²⁴) ≈ 0.70", which is above the margin of 0.6, so the wave would fade.
- But the fatigue that matters is the value just before each firing, after a full lap of decay. That is φ·0.786/0.214 ≈ 0.55, which is below 0.6.
- So the unloaded wave never fades in 300 moments, the load has nothing left to add, and F3 fails. The declared result stands.
- **Exploration after the run, labelled as such** (`field-run/EXPLORATION-fatigue.json`). With φ = 0.2, the pre-firing fatigue is 0.73:
  - the unloaded wave fades at moment 226;
  - the loaded wave persists;
  - p rises from 0.545 to 0.628.
- So the mechanism, load sustaining a wave that would otherwise fade, works as the structure says. Whether real surges fade is a question for data. The record points both ways:
  - activity stayed raised after 2020 (PROOF-DYNAMICS §12);
  - persistence rose with background tension (exploratory, §13).

**4. The phase walk does not turn the loop, even when started chiral (P2), and the plan's expectation was wrong.**
- The mass term in the walk's coin mixes the two directions every step. So a packet started moving one way still sends a front the other way, and arrival order is set by light-cone fronts in both directions.
- With a mass, direction is not something a start can impose.
- W1 found that the order's enclosed flux picks a direction only for waves that settle into low modes. A closed unitary walk never settles.
- So the phase family as specified cannot turn the loop from a local trigger, and cannot express load or a counter species. To be a contender it needs an open-system form, with gain, loss and settling. That form is not built here.

**5. An effect the plan did not foresee: the order's record can re-ignite the movement (C2).**
- After the two waves of C2 die at inner, a second pair starts from outer at about moment 36.
- The cause is the retarded reading of the order. Deposits emitted while a front moves at the speed of influence all arrive together, so up to 13 units are newly read in one moment.
- Through the order's drive (κ_E = 0.05 per unit), that crosses the threshold again at outer.
- This is the order acting on reality at first order (R8): its accumulated record, arriving all at once, lights the movement again. It needs no new term.
- [READING] It is a candidate mechanism for re-ignition after quiet. Not tested.

**6. A quirk of the declared quadrants.**
- Outer spans cells 21 to 2, so it is centred half a cell off 0°.
- Output therefore starts at distance 3 from the trigger, while input starts at distance 4. That is why the symmetric runs show output one moment before input, rather than a tie.
- It does not change any pass or fail. The plan fixed the definition, and it stays as written.

## 3. Where the law stands

- **The classical directed field is now a working law.**
  - It has waves and clusters of activation over fixed cells, at a strict speed per moment.
  - It reads the order only as the record arrives.
  - It turns the loop and keeps turning.
  - Its countermovement follows the movement.
  - Load keeps alive a wave that would otherwise fade, once fatigue is set so that unloaded waves do fade.
  - Its direction comes from the chiral term, as W2 proved.
- **The phase family, as specified, is not yet a contender.** It needs an open-system form before it can be compared on these facts.
- **What was put in by construction, and is therefore not evidence:** the loop's direction (the chiral term), the counter's lag (the reaction mechanism), and the role of load (the fatigue setting).
- **What only data can decide:**
  - whether real activation runs round the compass in loop order from wherever a trigger lands (W4's turning test);
  - whether surges fade without load;
  - which way activation travels along depth.
- **What the data tests need.** Coding of the inner quadrant, new episodes, and his go-ahead on downloads (BG-2).

## 4. Files

- `FIELD-SIMULATION-PLAN.md` and `FIELD-SIMULATION-PLAN.sha256`: the frozen plan.
- `py/field_law.py`, `py/test_field_law.py` and `py/field_sim.py`.
- `field-run/evaluation.json`, `field-run/C-histories.json` and `field-run/P-histories.json`.
- `field-run/EXPLORATION-fatigue.json`: labelled exploration.
- `field-run/field-waves.png`.

## 5. Added 2026-11-09 (agent-written): the law as a Markov chain

This run's law is the zero-noise limit of a Markov chain over the same cells, with a proved error bound. The symmetric coupling is its gradient (energy) part. The chiral term is its circulating part, and the only source of direction. See `MOTION-INTEGRATION.md`. This run's declared result is unchanged.
