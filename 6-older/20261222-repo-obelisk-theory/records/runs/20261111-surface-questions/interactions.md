# How the three choices bear on one another

> **Tracker #161** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #161.

Agent-written 2026-11-11 by the worker session on branch `claude/activation-l2-answer-0de6a4`. Tracker: pending. Nothing here is adopted and nothing is recommended. Each point is either a direct consequence of a Lean theorem in the eight conjecture records (named), or an elementary step from one (marked "not in Lean"), or a worked example (`coupled_example.py`, output in `coupled_example.out`). The records are read at commit `49b1d6c8` of branch `claude/session-e13cf057-20261111`.

The three questions were put as separate choices: the medium (C-042), the surface's memory (C-045), what it takes to light a patch (C-044). They are not independent. Four places where one choice changes what another means:

## 1. Memory does not need a patch that softens, once the light depends on what comes back

**What is proved.** C-045 item 3 (`second_rest_needs_softening`, `rest_unique_of_mild_softening`): a patch whose share sent back never falls as its store grows has exactly one resting state. In the Lean statements the light `I` is a fixed real number. The theorem is about one patch under a light that does not respond to it.

**What the loop adds.** C-044 has places sending in response to what comes back to them. Then the light on a patch is not fixed: a harder patch sends back more, the places answer by sending more, more arrives, and the patch hardens further. That is a self-reinforcing circle made entirely of hardening.

**Worked example (exact; not in Lean; re-derived by the reviewer).** One place, one patch. The patch follows C-045 item 1 exactly: rate of change of ρ = κ·I·(1 − ρ) − λ·ρ, where ρ is the share sent back. The place sends e = γ·b/(1 + b) in answer to what comes back, b = ρ·e, and the light is I = e. That response is of the record's class once it is extended by its value at zero for negative b (as `hypHard` is in `InteriorStore.lean`). With γ = 3, κ = 1, λ = 3/4 there are three resting states:

| State | e | ρ | Kind |
|---|---|---|---|
| silent | 0 | 0 | reached from low starts |
| middle | 1/2 | 2/5 | the divide |
| lit | 3/2 | 2/3 | reached from high starts |

Both non-zero states satisfy both equations exactly in rational arithmetic. Sixteen runs from different starts end at the silent state or the lit state and nowhere else. The same patch under a fixed light ends at one level from every start, as C-045 item 1 says. In general the two extra states exist when γ > 1 and (γ − 1)² > 4λ/κ.

**What the example assumes beyond the two records.** (a) The light on the patch is what the one place sends: the medium delivers everything, and everything sent back returns to the sender. (b) The place is supplied from outside with exactly what the patch takes in, (1 − ρ)·e: none when silent, 0.3 at the divide, 0.5 when lit. So the supply follows the state. The lit state is a steady channel from the outside supply through the place and the patch into the store, where it is lost; nothing is created at the surface, so C-040's ledger holds. (c) C-044's loop is an equation for a resting state; the example adds a rule for how e changes in time (it relaxes toward g(ρ·e)). The three states and their kinds do not depend on how fast that is compared with the patch (the reviewer checked ratios of 0.05, 1 and 20; the middle state is a saddle at each). Which start ends where does depend on it: the start ρ = 0.5, e = 0.3 ends silent at ratios 0.05 and 1 and lit at 20, the script's value.

**What makes the memory.** The amount taken in, (1 − ρ)·e, rises with the store over a range, because the light rises with the store. That is the same self-reinforcing condition as C-045 item 3, with the light doing what a softening share would do.

**What follows, and what does not.** The sentence "dependence on history needs a patch that softens somewhere as it fills" holds for a patch under a light that ignores it. It does not hold for the patch and the places together. So whether the inside keeps a memory is not settled by hardening against softening alone; it also turns on whether places answer what comes back with enough gain. The example needs places supplied from outside (the lit state sends 3/2 and gets back 1), which C-040 allows; in a closed system nothing is sustained (C-040 item 3). It is one example with one response law; it shows the general sentence fails, and establishes nothing about which case holds.

## 2. Whether distance costs anything under pure smearing depends on how the surface answers

**What is proved.** C-042 item 4: smearing keeps the total. C-042 item 5 (`smoothing_never_raises`): a smearing step never raises the sum of a convex cost; in particular work against a threshold (`walk_barrier_work_antitone`).

**The elementary step (not in Lean).** The same theorem applied to the negative of a concave function gives the mirror: a smearing step never lowers the sum of a concave response. And for a response in exact proportion the sum does not change at all, because the total is kept.

**What follows.** Under smearing with no removal:

| How a patch answers what arrives | Effect of distance |
|---|---|
| in proportion | none: a far place does exactly as much as a near one |
| only past a threshold (convex) | a far place does less: its arrival is spread below the threshold |
| less and less as more arrives (saturating, concave) | a far place does no less, and can do more: spread thin, it avoids saturation |

So "does distance cost?" is not answered by the medium alone. Removal makes distance cost whatever the surface does. Smearing makes distance cost only if the surface has a threshold. Limit: the proved inequality is for sums counted by place and heading. Counted by place alone (what a patch receives) nothing general is proved; the record's entropy bound there covers one cost function only. For a switching chance above 1/2 the direction can reverse: the reviewer's exact case is a = 9/10, an even split and a threshold of 1/4, where threshold work rises from 0.5 to 0.65 between d = 1 and d = 2, and a saturating response falls. For a ≤ 1/2 no reversal was found in the cases the reviewer tried, and none is proved. A response that is first steep and then levels off is neither convex nor concave and is not covered.

## 3. Hardening moves the switch-on point over time

**What is proved.** C-044 item 7 (`top_mono`, `onset_rises`): a surface that sends back less needs more gain to switch a pattern on. C-045 item 2: under hardening, more light gives a larger store and a larger share sent back.

**What follows (direct).** Under hardening, a surface that has taken in more sends back more, so the gain needed to switch on falls as the store grows. A loop that is silent on a fresh surface can switch on later with no change in its own places if the patch is lit meanwhile by something else (other places, or a drive from inside) and the leading pattern reaches that patch (the condition of `top_strict`). Lit only by the silent loop it stays silent, since a silent loop sends no light and an unlit patch does not harden. Under softening the reverse: a pattern can go out as the surface fills. This is the mechanism behind point 1, and it gives a test that needs no measure of the inside: whether the level of sending at which a pattern first appears drifts down or up with accumulated accepted work.

## 4. The medium decides whether the whole stays bounded; the surface line does not

**What is proved.** C-040 item 6: conservation at the surface bounds nothing by itself. C-040 item 5: the total is bounded for all time if losses keep up with supply.

**What follows (direct).** A medium that only smears loses nothing, so with any outside supply the bound of item 5 has to come from the places or the stores dissipating. A medium that removes is itself a loss proportional to what is cast. So question 1 is also the question of where, if anywhere, the system's losses sit.

## 5. A caution carried from Will's own correction of an outside tool

In the thread he shared (`Picture a lattice of fixed places around a single.md`, not in the repository) he typed to that tool: "Tell me where I said “objects” and why you imposed that into the space" (not in the ledger; not checkable from the repository). The tool answered that it had imposed a transported substance, conservation between places, and thermodynamic constraints. Two of the eight records carry assumptions of that kind and say so in their own limits: C-046 moves expression along links between places and conserves it; C-042 describes what is sent as travelling in steps. His surface sentence itself speaks of energy and of conservation at the surface, not between places. Any source read in the sweeps that treats what is sent as particles is to be restated as a statement about intensity at fixed places, or marked as resting on transport.

## 6. Two pasted proposals on memory as inertial mass (read against the record)

Will pasted two blocks into this session on 2026-11-11 with the words "few more things worth putting in front of you:" (not in the ledger; not checkable from the repository). They read as output of an outside tool, not his own sentences; nothing in them is recorded as his statement. They are held as leads. What they propose, in short: a unit's history gives it inertial mass (the denser its past record near a spot, the harder it is to move its cast from there, with a cost growing as mass times distance squared); the stored record is itself the memory; the gap between what a unit casts and what is inside the cone measures concealment; and groupings form wherever casts overlap on the surface.

**Where they do not fit the record as it stands.**

- **A cast cannot be moved.** A place's two cast points are fixed by where the place is (C-041 item 1), and a cell is "a fixed place" (W-090). "Dragging the cast to a new patch" needs units that move, which he ruled out. In fixed-place terms the only thing that can change is how much each place sends and how each patch answers.
- **The cylinder.** The second block rests on an outer cylinder. His ruling: "No cylinder. No need for it" (W-092).
- **Human-only terms.** Both blocks speak of people, opinions and one application's message store. His ruling: "nothing in the theory requires human domain" (W-083). An application's data cannot supply the theory's definitions.
- **Who absorbs.** In the blocks the unit absorbs a push and loses it as heat. In his surface sentence it is the cone that reflects or absorbs (ledger `dec-20261111-d4e1903d-l1133`; in the approved text by W-095).
- **Where the memory sits.** The blocks put history in the outside unit. His surface sentence puts the lasting change inside: "absorbed energy is work that then changes the interior structure" (ledger `dec-20261111-d4e1903d-l1133`; in the approved text by W-095). His earlier statement to another tool, recorded as not a ruling, also has it inside: "definitely cell memory." (ledger `dec-20261108-09-gemini-thread-his-statements`). It answered that tool's question whether new content in an inner cell overwrites the old or accumulates like memory, which followed his own question of where new facts are contained. So it also bears on the second half of question 2, lasting or leaking. Whether places outside also keep a history is not said anywhere in the record.
- **The concealment gap.** It needs the inside to be known. C-047 item 2 proves that readings at finitely many outside places do not determine the inside, and no measure of the interior's structure is selected. As written it is a proposed measure with no stated test.

**What survives, restated in the record's own terms.**

- **It is the hardening case with no leak, placed at the sender.** A record that is kept for ever is a store that never decays. So "the stored record is the memory" is one definite answer to the second half of question 2 (does what was taken in last or leak away): it lasts. What follows depends on the law. C-045 item 2 needs a positive loss rate for its single resting level; under that law with no loss the store can grow without limit, and its size carries the whole past. Under item 1's law with no loss, every lit patch ends fully hard whatever its past, so the past is erased, and resistance only ever rises.
- **Mass is not the same as never moving.** Inertia makes a response slow; any push still moves a heavy thing in the end. "Shatters against it and never moves" needs a threshold below which nothing moves at all, which is pinning, and that is question 3's threshold in another place. The two leave different traces (whether the lag shrinks when the push is applied slowly; whether there is a smallest push that does anything). Added to the memory sweep as section G1.
- **Sender or receiver.** Whether accumulated history sits with what sends or with what receives is a separate, testable distinction (swap fresh senders onto an aged surface and the reverse). Added to the memory sweep as section G2.
- **Groupings by shared cast** are already fixed by the geometry: C-041 items 4 and 5 prove which places reach a patch, and that places in different directions, below the height of A, share none. With fixed places that structure does not rewire; what can change is how much each sharing place sends, and how sharply it arrives (question 1).

Nothing here is adopted, and no formula from the blocks is carried forward.
