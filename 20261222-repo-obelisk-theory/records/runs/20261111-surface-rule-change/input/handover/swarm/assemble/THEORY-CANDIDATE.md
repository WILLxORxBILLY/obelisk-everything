# Theory candidate: the surface, the cast, the medium, the loop and the interior's store

Agent-written, 2026-11-11, by the assembler of the validation swarm. This is a candidate, laid out
so that it can be read and taken up one claim at a time. **Nothing in it is adopted.** Adoption is
the owner's alone. Wherever a sentence quotes the owner it is verbatim and in quotation marks;
every other sentence is an agent's.

**What it is built from.** Seventeen first-wave packages (p01 to p17), each with an independent
check, and four joining pieces (j1 a synthetic test world, j2 the register of hypotheses, j3 the
tensions and a candidate core, j4 the statements ready for formal proof), each also checked. All
of them were read in full before this was written. Where a checker corrected a statement, the
corrected statement is the one used here. Anything a checker did not confirm is placed under
conjecture (Part 4, column 4; Part 6) or under "did not hold as stated" (Part 5), never as
established.

**Where the full proofs and scripts are.** Every package is a folder under

  `SW = /private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/`

as `SW/pNN-name/RESULT.md` (the statement and proof), `SW/pNN-name/verify/VERIFY.md` (the check and
its corrections), and the scripts beside them. Every script is run as
`cd <its folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`.
The folders: p01-surface-rule, p02-cast-geometry, p03-wave-energy, p04-medium, p05-narrow-end,
p06-loop-threshold, p07-soft-hard, p08-far-from-equilibrium, p09-combustion, p10-work-and-stirring,
p11-apex-and-rim, p12-sources-combustion, p13-sources-surface, p14-sources-nonequilibrium,
p15-sources-sign-blind, p16-order-test, p17-record-reconciliation, j1-test-world, j2-hypotheses,
j3-tensions, j4-lean-ready.

**Corrections applied by the main session, 2026-11-11.** After the final reader's pass (`SW/completeness/COMPLETENESS.md`), Part 1 was corrected at 21 places where its plain words claimed more than the checked core in Part 2. Parts 2 to 6 are as the assembler wrote them; the reader's remaining notes on them (sections B to F of that file) are not yet applied. The assembler's original is kept beside this file as `THEORY-CANDIDATE.before-corrections.md`. Note: Part 2 names the cast law "L3"; that is the assembler's label and has nothing to do with the third level, which is on hold.

**How to read it.** Part 1 is plain words with pictures in words and no labels. Part 2 is the exact
core with every theorem in dependency order. Part 3 is the register of testable hypotheses. Part 4
gives the standing of each of the session's numbered claims in four columns that are kept apart.
Part 5 lists what did not hold as first stated and what replaces it. Part 6 lists what is open, with
the single cheapest next test for each.

**Labels used in Parts 2 to 6.** [OWNER] verbatim words; [APPROVED] the approved theory text with
file and line; [PROVED] a complete proof exists in the package named, and its checker re-derived it;
[COMPUTED] a saved script produced it and the checker reproduced it (by re-run and, where stated, by
a different method); [SOURCE] a published source that a package and its checker opened says it;
[MEMORY] recalled, not checked; [INFERENCE] reasoning, including every reading of the owner's words.
[MEMORY] and [INFERENCE] are never presented as established.

**Settled points kept throughout.** The cone's shape is fixed (45 degrees, A at height 1, base
radius 1); only what is inside can change. There is no cylinder. The earlier angle test from A is
out; the third level is on hold; the lines on residual space and density are left as they are.
What activation means is settled and given from outside; nothing here defines, measures or
computes it, and the combustion threshold is called "the barrier". Whether a cast may land on
"nothing" is open by the owner's word ("i don't yet want to impose any rule on whether the cast
from expressionspace onto the cone can't land on "nothing""); such cases are listed, never ruled on.

---

# Part 1. In plain words

## 1.1 Two fields that touch only at the surface

**The picture.** Inside the cone is factspace; outside is expressionspace. Your question was "so
we're treating the interior and exterior of the A cone as two fields meeting at the surface yes?"
The work takes that as its starting picture: the inside has its own field, the outside has its
own, and the only place they touch is the cone's surface. Everything the outside learns about the
inside, it learns there.

**Before and after.** Before: the candidate formal encodings already in the repository let the
inside act on a place outside directly, through space, the way a lamp lights a room. After (the
picture here): a place outside feels the inside only through the patch of surface it is in contact
with. Two different insides that put the same values on the surface are, from outside, the same
inside.

**What this means.** There is always a large amount of inner detail that the outside cannot see.
On a grid of places it is most of it, given the way the agents laid the inside out as a grid: the inside has far more numbers than the surface,
and the surface is all that is passed on.

**Standing.** The picture is yours, as a question. That "invisible inner detail always exists" is
proved once a surface-only coupling is assumed. That the repository's existing field encodings
would have to change to honour the picture is a reading of those files, checked.

## 1.2 The surface rule: nothing is made at the surface

**Your rule, in your words:** "whatever energy the cone doesn't reflect, it absorbs. and absorbed
energy is work that then changes the interior structure".

**Picture.** Ten units of energy arrive at a patch of surface that has little supporting structure
beneath it. It sends back two and takes in eight. Those eight are work done on the structure
beneath, which grows. Later the same ten units arrive at the same patch, now with more structure;
it sends back eight and takes in two. Nothing is created or lost at the surface itself: what
arrives is exactly what is sent back plus what is taken in.

**What was found.**
- The rule closes into one energy book for the whole system, provided the stretch between a place
  and the surface (the medium) and the inside are booked too. Then the total changes only by what
  is supplied from outside minus what is lost on the way or spent inside. (Proved; checked by a
  second method.)
- A system that is not fed never gains energy. A fed system grows no faster than its feed: no
  runaway. A bound that holds for all time is guaranteed if, in addition, losses keep up with the feed once the store is large enough; that this is the only way was not shown. (Proved.)
- The rule at the surface alone does not stop runaway: if the stretch between place and surface
  delivered more than was sent, energy would grow without limit even with a perfect surface. So the
  whole book matters, not the surface line alone. (Computed: a medium that delivers 1.5 times what
  is sent grows from 47 to over 5,000 in ten time units.)
- The other assistant's "bargain" (its formula for how places trade energy) runs away as written
  once the shared payoff beats the cost. Read honestly, its boost from the interior's field is the
  share the surface sends back. Under your rule that share can never exceed one, and then, provided the medium also delivers no more than was sent, the bargain can never run away. Reading the boost as the share sent back is the agents' reading, not something proved about your rule. (Proved; computed on 66 places: as written, the total grows from 33 to
  2.4 × 10^14 by t = 60; under the rule, it settles near 10.4.)
- The minimum that "supporting structure beneath a patch" has to be, for the rule to make sense:
  one amount per patch, measured as energy held there, and a rule turning that amount into a share
  sent back between none and all. (A reasoned minimum: an inference, not a theorem.)
- If the share sent back rises smoothly with the structure, and each unit of work taken in builds the same amount of structure, a patch under steady lighting settles at one structure, the same from any start, and more-lit patches end harder. (Proved. Section 1.7 gives the case where this fails.)
- The other assistant's "energy caught at a height is proportional to the surface area there
  divided by the square of the departure" creates energy at small departures (it gives 625 times
  what was sent at a departure of 0.001). The corrected form, the share of directions that hit the
  patch, never exceeds one. (Proved and computed.)

**The physics sources say** the split "arrives = returned + absorbed + passed through" holds for any surface that stores nothing while it is measured, by energy conservation alone. But they also say what is absorbed is first
heat; only a part changes structure, and only past a process's own threshold. So "taken in" is
booked in full, and only some of it becomes lasting structure. (Sources opened and checked.)

**A further tie the sources suggest.** For an ordinary surface near balance, a patch that absorbs
well also lets out well, in equal measure. If that held here, a soft patch would be the one through
which the inside's own field leaves most easily. Under that tie the other assistant's "pressure" picture becomes
exact: the store beneath a patch grows exactly when what arrives from outside exceeds what arrives
from beneath, whatever the patch's hardness; hardness only sets the speed. (Proved under the tie.
Whether the tie holds for a surface held far from balance is open.)

## 1.3 The cast: straight down, straight across

**Your law:** "there is only the law that the points in expressionspace are cones which must cast a
90 degree angle straight down and straight across to reach two points on the cone".

**Picture.** A place sits outside the cone at height 0.6 and distance 0.7 from the axis. Its arm
straight down lands on the surface at height 0.3; its arm straight across lands at height 0.6. Both
arms are 0.3 long. The surface between heights 0.3 and 0.6, in the place's own direction around
the axis, is the strip it lights.

**What was found (all proved, with numerical checks).**
- The down arm reaches the cone only if the place is no farther from the axis than the base
  radius; the across arm only if the place is not above A. When both land, both arms have the same
  length (the place's distance beyond the surface, "departure" in the approved text).
- The two arms are equal only because the cone is at 45 degrees; at any other angle they differ by
  a fixed ratio.
- If a place casts along every direction inside its right angle, it lights exactly its strip; its
  shortest ray hits the surface at the middle of the strip, at the foot of the perpendicular.
- A surface point is lit by every place higher up and farther out, in its own direction: a
  quarter-plane with its corner at the point.
- Two places share surface only if they face the same direction around the axis. Places in
  different directions never meet at the surface (A itself is the only exception, and it is not a
  place's to light under the approved domain). So places in different directions can affect each
  other only through the inside.
- A mirror at the 45-degree surface turns "down" into "out" and "across" into "up". So under mirror
  reflection the light that comes back to a place is mostly other places' light; its own light
  comes back only from the foot of the perpendicular (if it casts the whole angle), or never (if it
  casts only its two arms). "A place gets back from exactly the strip it lights" holds only for a
  return that is not a mirror: one that retraces the arms, or is diffuse, or is smeared.
- Under the approved domain (places below height 1), no place reads the surface value at A itself.
  Every other surface value can be recovered from what the places read.
- Casts that miss the cone (a place farther out than the base radius, or above A) are listed with
  what four different conventions would imply; no convention is chosen. Which one is chosen decides,
  for instance, whether the wide end receives from everything far out or from almost nothing.

**A reading, offered.** If "down" and "across" are taken as the two directions light travels, the
right-angle cast is exactly the classical formula for waves on a line: the value at a place is fixed
by the surface data on its whole strip (half the two end values plus the surface's rate of change
summed along the strip), and on a grid the rule is "the corner opposite equals the sum of the two
neighbours minus the near corner", exactly, with no approximation. It is proved that the strip is exactly where everything that could have reached the place meets the surface, on the convention that paths end when they reach the axis or the base. Whether the cast is a wave law at all is a choice, not
forced.

## 1.4 The medium between a place and the surface

**Two candidates, neither chosen.** Removal: some of what is sent is lost on the way, more for a
longer cast. Smearing: everything arrives, but heading changes on the way blur where on the strip
it lands.

**Picture.** A place 16 steps from the surface sends 100 units. Under removal at 5 percent per step
about 45 arrive, all on the two cast points. Under smearing with a one-in-ten chance of switching
heading per step, all 100 arrive, but only 21 on the two cast points, the rest spread over the strip.

**What was found.**
- Under smearing, everything arrives after exactly as many steps as the cast is long, and always
  inside the strip. With no switching it is the right-angle cast exactly. (Proved.)
- The share landing on the two cast points is exactly (1 − switching chance) raised to (cast length
  − 1). (Proved.) The session's figures 73, 21 and 0.1 percent are this.
- When both act, they multiply: removal dims, smearing blurs, and the two separate cleanly. (Proved.)
- **A clean test tells them apart:** for places at several cast lengths with equal, known emission,
  record the total over each whole strip and the share on its two ends. The first falls with cast
  length only under removal; the second only under smearing. Both are straight lines on a log scale.
  In synthetic trials this named the medium correctly in 599 of 600 worlds. Watching only the two
  cast points cannot tell them apart. (Proved and computed.)
- More switching does not always smear more: blur, measured as how evenly arrivals spread over the strip, is greatest at two or three switches over the cast (two other measures of blur keep rising or falling throughout); much more switching makes the walk go straight in along the surface's normal and land in the
  middle again. (Computed; the ends of the range proved.)
- Fine surface detail fades faster with distance than coarse detail under smearing, up to a ceiling;
  under removal all detail fades at the same rate. (Proved.)
- A physical scattering medium also sends some energy back toward the place; then the far-side total
  falls roughly as one over the distance. That is a third signature, between "holds" and "falls
  exponentially". (Computed; sources say the same test is how scattering and absorption are
  separated in practice.)

**Your sentence on distance:** "the further away from the cone all else equal the more work it
takes to counteract diffusion before the light reaches the surface". It holds for delivering a sharp
arrival, under any medium. It holds for the total arriving under removal. Under pure smearing, for a
place whose strip lies wholly on the cone, the total arrives whatever the distance; so "harder" there
means "harder to land sharply", not "harder to land at all". For places farther out than the base
radius the answer depends on the open question of casts that land on "nothing". (Proved.)

## 1.5 The narrow end near A

**Your words:** "less surface area meaning that all else equal a light cone (or whatever) must be
less departed from it to generate the same reflection of energy back into expressionspace. far out
"coalitions" or whatever will therefore not naturally land on much constitutive "work" being done".

**What was found.**
- Under the bare cast alone this does not hold: a place just below A lands half its cast near A at
  any departure, however far out. Narrowness protects nothing by itself. (Proved.)
- It holds once the medium spreads each arm a little (a beam rather than a line): the return from a
  band near A falls as the band's area over the square of the distance, and the distance needed for a
  given return shrinks as the square root of the remaining depth below A (computed exponent 0.508,
  against 0.5 predicted). This holds under stated conditions (a place at the band's height, a beam wider than the band, to leading order). The general condition: no medium may pile a fixed share of a far place's cast onto an arbitrarily small target. What that proves is a ceiling on how far out a place can be for a given return, not the exact distance. (Proved in that form.)
- "A small area concentrates energy" (the other assistant) and your point that far-out places land little there are
  both true, of different things. Seen per unit of surface, the whole population of places converges
  on A, because every across arm aims at the axis; under the bare cast the density near A grows
  without bound, under any spreading it stays finite. Seen as one far place's total, the narrow end
  starves in proportion to its area. Seen per unit of height (the whole ring), everything near A
  tends to zero. (Proved; computed.)
- Measured by how strongly the outside reads each surface height, both ends of the cone are weak under a smearing medium, not only the narrow end: the rim is then as weakly read as A. Under the bare cast every surface height has the same number of readers. (Proved; computed.)
- If equal power reaches each height, the narrow end hardens sooner and more cheaply, in proportion
  to its remaining depth. (Proved.)

## 1.6 The loop and when a pattern switches on

**Picture.** Each place's emission depends on what comes back to it from its strip. A pattern
switches on when the loop's gain passes a threshold set by how strips overlap. The first pattern to
switch on is the whole plane moving together; the second sets the top against the bottom.

**What was found.**
- The session's figures (276 places; second-to-first ratios 0.251 and 0.595) reproduce exactly and
  were identified: 0.251 is the equal-weight case, with an exact formula whose limit is one quarter;
  0.595 is the "each place spreads one unit over its strip" case, whose limit is about 0.606. (Proved; computed by two methods.) All these figures leave out places farther from the axis than the base radius or above A, which is one of four possible readings of casts that miss the cone.
- With a response that saturates, a lasting pattern exists exactly when the gain at zero, times the
  overlap's largest value, exceeds one; it is then unique and positive everywhere within one direction around the axis; each direction has its own, since directions do not couple through the surface. If the inside
  drives the surface at all, there is no sharp switching-on: the state rises smoothly. (Proved.)
- **Opening the door into the interior raises the threshold, it does not lower it.** Taking more in
  at any patch can only push the switch-on point up. It can come down below the mirror's only if the
  inside gives back more than it took in, out of its store, and only while the store lasts. In the
  energy-honest form, a pattern switches on only if places send out more than they receive back,
  that is, only under a supply. (Proved; checked in the synthetic world in 12 of 12 cases.)
- Through the surface alone, directions never couple; only the inside can join different directions.
  Taking in can only cut couplings; returning through the inside can only add them. (Proved.)
- Below the switch-on point, the response to a small push grows without bound as the switch-on point
  nears. (Proved; computed in the synthetic world with slope −0.90 against −1.)

## 1.7 Soft surface, hard surface

**Your words, with your own caution:** "the cone absorbs the energy and gives very little back in
return ... doing "work" on a region of the cone that is as yet not replete with supporting structure
may be a catalyst for changing that supporting structure somehow. i really do not know how and do not
want to make leaps that are quacky".

**What was found.**
- At a soft patch the outside must send more for the same return, and the surplus is exactly what
  the patch takes in. If the outside insists on a fixed return while the patch hardens, everything it
  paid beyond what it got back went into the structure, exactly. (Proved.)
- With the simplest build law (structure grows in proportion to work taken in), more-lit patches end
  harder, soft patches change fastest, and there is no hysteresis. (Proved; computed in the synthetic
  world: rank correlation 1.000 in 18 of 18 runs, which is forced by the law.)
- Your "catalyst" has two exact versions. Either structure helps build more structure, or work leaves
  a trace that speeds later building. Both give a lag, then a rapid rise; the softest patches then
  lag rather than lead. Plain building is the opposite of a catalyst: past work slows later change.
  (Proved; computed.)
- **A curve of structure over time can never show a catalyst by itself.** Plain building under an
  outside that sends more as its return grows gives exactly the same curve as the first catalyst
  version. Only structure gained per unit of work taken in can tell them apart. (Proved: the two laws
  are algebraically identical.)
- A catalyst of the second kind (structure helping structure strongly enough) can make a hardening
  patch two-stable, with hysteresis: it stays soft as the light rises, then jumps hard; it stays hard
  as the light falls, then jumps soft. The window exists exactly when the seed yield is below 1/27 of
  the full yield. (Proved; computed.)
- In nature both directions occur: some surfaces harden under absorbed energy and limit themselves
  (crystallising films), others soften and run away (ageing snow, retreating ice), with the tipping
  and hysteresis known from climate models. (Sources opened; the published models reproduced.)
- Hardening does not spread along the surface as a front unless the build law reinforces itself and
  structure seeps between neighbouring patches; lighting that varies along the surface can make a
  sweep that only looks like a front. A cut in the surface stops a true front and does not stop a
  sweep. (Proved; computed.)

## 1.8 Combustion: the barrier, the burn, the narrow end

**Your words:** "almost like there is a threshold beyond which factspace becomes combustible".

**Picture.** Stored structure sits behind a barrier. A piece shifted past the barrier releases
energy; if the released energy shifts the neighbours faster than it leaks away through the surface,
the release travels as a front through the inside, leaves through the surface as a surge, and leaves
spent structure behind.

**What was found.**
- The threshold is real, but it is not "one piece gives out more than it took to shift it": every
  releasing event does that. It is a balance of rates: release beating loss, in a region or in a
  kernel larger than a critical size. With no loss, a front runs exactly when what a burnt region
  releases exceeds the level its neighbours need; with loss, the condition tightens by a definite
  amount. (Proved; sources agree.)
- The release law must be of threshold type for your sentence to hold: with a release that needs no
  threshold, any seed, however small, spreads. (Proved; sources.)
- A slice's threshold rises toward A in proportion to its surface-to-volume ratio, which is 2√2
  divided by the remaining depth below A: combustibility is easiest at the wide, material end.
  (Proved.)
- A burn lit at the base does not fade gradually as it climbs; it runs and stops at a definite
  height. With weak surface loss, in one model it reaches A (because the narrowing carries heat
  upward, faster near A); in another model with a smooth barrier it never reaches A and leaves an
  intact cap, which in that world even gains structure as released energy comes back round the loop.
  Which happens depends on the form of the barrier. (Computed in two models; open which form.)
- Under even stirring from outside, the narrow end near A reaches its barrier first, because
  arrival per unit of surface area is largest there; in the synthetic world the burn then starts at A and,
  above a critical stirring, runs all the way down. So "a burn catches at the wide end" depends on
  where the push is. (Computed.)
- **Preheating does not lower the barrier.** Smeared energy from far out raises the background, so a
  smaller concentrated push suffices; enough smeared energy ignites the region by itself with no push
  at all. (Proved in two models; sources agree.) So "far places only stir" fails once their smeared
  arrival lifts a region past the barrier.

## 1.9 Charge and discharge: your "pulsating envelope"

**Your words:** "a pulsating envelope that is in some sort of equillibrium until it's very evidently
not".

**What was found.**
- Building structure by absorbed work and burning it are two terms of one balance on one store.
  Over any steady state or repeating cycle, what leaves through the surface equals what was taken in,
  less what the inside spent. So what absorbed work builds is what a burn later releases. (Proved for
  one patch; the reading "this joins your two images" is the agents'.)
- With steady supply there are three regimes, decided by one sign: steady below a window, repeated
  slow build and sudden release inside it, steady burning above it. (Proved for one patch; the
  absence of a coexisting cycle is only sampled.) The textbook oscillator of this kind is described the same way in the one secondary source opened, which gives no equations. (Source, qualitative only.)
- Inside the window each cycle shows a long quiet build with a slowly rising glow, then a surge;
  surges are nearly the same size whatever the supply; the period shortens as supply grows. After a
  surge the patch is soft and takes in almost everything that arrives, which recharges it. (Computed, in a patch model and in the synthetic world at one setting of its build constant. At a setting ten times larger the world did not cycle, and in between it depended on the random seed.)
- With steady supply that can always store onto an empty patch, there is never a permanent burn-out.
  (Proved.)
- Whether the pulse is regular depends on how evenly patches rebuild: narrow rebuilding times give
  surges that fire together; broad ones give releases of every size with no period. (Sources;
  computed; a regular period under narrow spread was not robust across random seeds.)
- The quiet phase is a state held by supply, not a thermodynamic equilibrium. Your "equilibrium" fits
  best the regime in which the patch rests until a push big enough sets off one full excursion.
  (Reading.)

## 1.10 Held away from rest, and what "rest" is

**Your words:** "i'm positive that its all gradients all the time".

**What was found.**
- A closed system whose every flow is matched by its reverse always settles. With no field held, it settles to sameness. With a field held
  fixed, it settles to a patterned state that carries no flow: patterned, but still at rest. So a
  fixed field does not hold the outside away from rest; it shapes the rest. (Proved; matches existing
  candidate Lean.)
- Being held away from rest needs either a steady supply with somewhere for energy to go, or a drive
  that runs one way round loops. The surface's taking-in is such a sink. (Proved.)
- A one-place record cannot show it; two linked places can: their fluctuations become lopsided in
  time, one tending to lead the other, and the lean measures the net flow between them. (Proved;
  computed.)
- The other assistant's bargain is a roll-downhill-to-rest rule; such a rule can never pulse. A pulse
  needs a slow structure with a law of its own. (Proved.)
- Your sentence "seeking a low energy state is actually the tendency towards being WITHIN the cast of
  a cone that is sharing the same space" and "the lowest state is patternless" are both true: the
  first relative to a held field (the cost of expressing at a place falls by exactly the shared cast
  it is in), the second with nothing held. The field needs a budget; without supply, sameness returns.
  (Mathematics proved; the reading of your sentence is the agents'.)
- Wobble of a total over many independent units is about one over the square root of their number;
  near a switch-on point it is larger, and slower only when almost nothing drives the loop directly; in the synthetic world, with a standing drive, the slowing did not appear. (Proved; computed.)
- The phrase "equilibrium ... which is apathy" was dropped by every package that met it: activation is
  given from outside, and nothing here measures it.

## 1.11 Two readings, kept apart

**Energy from A.** Read depth below A as energy and distance across as momentum. Then inside the cone
is stored energy, the surface is light, outside is exchange. Two contributions landing on the surface
build something inside in proportion to how far apart they are around the axis: opposite directions
build the most, one direction builds none. A single place, or anything confined to one direction,
carries no stored energy. This is one way to put your "consider that the A cone interior is its
foundation of energy equivalence and that it has that in common with any cone-like pattern observed
in expressionspace" into exact form. (The mathematics is proved. The reading is six separate choices,
none forced by the cone. It gives meaning to measures from A that you said to keep without meaning.)

**Two light directions, not one.** The wave reading of the cast makes the arms the light directions;
the energy reading makes the surface the light direction. They are the same plane turned 45 degrees,
two structures, not rivals; each statement has to say which it uses.

## 1.12 The tip and the rim

Published results: a penetrable obstacle with a cone tip always scatters an incoming wave; a source
that is silent outside must vanish at its corners and edges. Carried into an elliptic (potential-like)
inside-to-outside law, this means: the outside fixes the inside's value exactly at A, and at the rim if
the base is open or reflecting. Under a right-angle law inside, it need not. So whether A must show
outside depends on the inside's law, not on the geometry. (Sources opened. The deduction for the elliptic case rests on one step of a source's proof that neither the agent nor its checker verified. The carry-over to the model's own interior law is open. The session's earlier attribution, that fine inner detail reaches only near places and coarse detail far ones, is in neither paper and is dropped as an attribution.)

## 1.13 A test on real records that needs only "which came before which"

From the order of records alone (each record says what it builds on), a frozen test can tell whether
that order looks like points spread evenly in a round cone of one time and two space directions. The
first statement of this test ("dimension near three and one time-like, two space-like directions")
accepted a three-faceted cone every time; the repaired battery adds a held-out prediction contest
between a round and a faceted cone. On fresh synthetic worlds it supported a true round cone 28 of 30
times, refuted a faceted cone 28 of 30 times, and refuted every random or wrong-dimension order (120 of
120). Missing links are its main risk. A support would rest mostly on the dimension checks and the round-versus-faceted contest; the two checks of "one time, two space directions" did little of the rejecting. Three steps of the design are written but not yet coded. A support would say something about the order's shape only, nothing about energy or activation. (Computed; sources opened.)

## 1.14 What the work predicts, in short

1. No runaway: a system's energy never grows faster than its metered feed.
2. Two straight lines in cast length name the medium; the two cast points alone never can.
3. Taking in more at the surface never lowers the point at which a pattern switches on; a large drop
   below the mirror's means the inside is releasing from its store.
4. Places in different directions do not affect each other except through the inside.
5. Only structure gained per unit of work taken in can show a catalyst.
6. A burn stops at a definite height, not by fading; preheating shrinks the push needed and can
   ignite on its own.
7. Under steady supply, cycles of slow build and sudden release appear only in a window of supply,
   with near-fixed surge size and a period that shortens with supply.
8. Being held away from rest shows as lopsided-in-time fluctuations between two linked places.
9. Under even stirring the narrow end near A reaches its barrier first.
10. A round-cone order in derivation records can be supported or refuted by a frozen test.

---

# Part 2. The exact core

## 2.1 Definitions

All are [INFERENCE] (agent encodings) unless marked. Coordinates: height h, distance from the axis r,
direction θ; depth below A, D = 1 − h.

- **D1 Geometry** [APPROVED and settled]. Cone surface Σ: r = 1 − h, 0 ≤ h ≤ 1; apex A at h = 1;
  factspace inside (r < 1 − h), expressionspace outside. Places are fixed spots outside; the approved
  cell domain is height < 1 ([APPROVED] `theory/CURRENT-POSITION.md` line 27, "The cell domain is
  height < 1"). Departure d = r − (1 − h) = r + h − 1 ([APPROVED] same file, line 61). A point below
  the base (h < 0) is outside the solid cone and both arms miss (p02 verify correction).
- **D2 Cast** (reading of [OWNER] W1). In the half-plane of its direction θ, a place x = (r, h) has a
  down arm {(r, h − t)} and an across arm {(r − t, h): 0 ≤ t ≤ r}. Its strip S(x) is the surface between
  heights 1 − r and h in direction θ. Optional readings: (R-wedge) it casts along every direction in its
  right angle; (R-mirror) reflection at Σ is specular. Casts that miss are enumerated with four
  conventions (nothing, extend, clamp, law-only), none chosen (p02 P9).
- **D3 Medium.** Inward kernel K(x,s) ≥ 0 supported on S(x), k_x = Σ_s K(x,s) ≤ 1 (the medium budget);
  return kernel K̂(s,x) ≥ 0 with Σ_x K̂(s,x) ≤ 1. Candidate members (none adopted): removal k_x = e^{−γd};
  the two-cast walk (switching chance a per step, no switch before the first step); both; a back-scattering
  medium.
- **D4 Surface split** (the owner's rule in words, [OWNER] W20; the ρ form is the other assistant's).
  At patch s, with I_s arriving from outside and Ψ_s arriving from beneath:
  (out, in) = [[ρ_s, τ_s], [1 − ρ_s, 1 − τ_s]] · (I_s, Ψ_s), ρ_s, τ_s in [0,1]. Sent back R_s = ρ_s I_s;
  taken in A_s = (1 − ρ_s) I_s; the inside's field leaving Φ_s = τ_s Ψ_s. Members: τ = 1 (p01's
  candidate) or τ = 1 − ρ (reciprocal surface, p13).
- **D5 Interior store.** σ_s ≥ 0, energy held as structure beneath s; ρ_s = r(σ_s) with r continuous,
  non-decreasing, values in [0,1]; the inside's output through s vanishes when σ_s = 0 (p01 STRUCT, with
  continuity added by p13 verify).
- **D6 Places.** u_x ≥ 0 energy held; emission e_x ≥ 0, debited from the place, e_x = 0 when u_x = 0.

## 2.2 The laws (candidate, one balance and named closures)

- **L1 Balance** (p01, j3 CL1). du_x/dt = P_x − e_x + back_x − D_x, back_x = Σ_s K̂(s,x) out_s;
  dσ_s/dt = in_s − Ψ_s − D_s; P ≥ 0 supply, D ≥ 0 dissipation (zero at zero stock); zero-sum
  redistribution among places or among patches allowed.
- **L2 The surface rule** = D4 inside L1.
- **L3 The cast** = D2 (W1 read as a law of where arrivals can land).
- **L4 The medium** = a choice of K in D3.
- **L5 The loop** (thread-E form, agent-written): e = g(T e + f), T the round-trip operator from places
  through the surface back to places, g a response with g(0) = 0, f the inside's drive.
- **L6 The interior's stored structure with its barrier** (p09, agent-written): stored σ and released
  mobile u inside; release past a barrier. Two members: the latch (release once u has reached u*) and
  the smooth barrier (release rate κ exp(B(1/u_a − 1/u))). Build from work taken in: dσ/dt = b(σ) − release.

Closure families each claim names (none is in the core): K-med (medium), K-resp (response g), K-build
(how taken-in energy splits into lasting structure and dissipation), K-rel (barrier-gated release), K-τ
(τ = 1 or 1 − ρ). Readings kept outside the core: the wave reading, the energy reading, the free-energy
work measure (j3 C, with the corrections of j3 verify: p01 run B2 is not a model of D5 because its ρ
depends on I; T4(a) needs K-τ = 1; the normalised loop bound needs a passive linear interior).

## 2.3 Theorems in dependency order

Each item: statement, label, where the complete proof is, and the checker's correction if any.

### A. Geometry (D1, D2 only)

- **G1 Landing.** For a place on or outside the cone, the down arm meets Σ iff r ≤ 1, at (r, 1 − r);
  the across arm iff 0 ≤ h ≤ 1, at (1 − h, h). [PROVED] p02 P1; numerics 16,826 random 3-D places, zero
  disagreements (p02 verify).
- **G2 Equal arms.** Each arm that lands has length d = r + h − 1; when both land, d ≤ h. [PROVED] p02 P1.
  Already in Lean: `RightAngleLaw.arms_equal`, `arm_eq_departure`, `law_bound` (read, built per the
  repository record; not rebuilt).
- **G3 Only at 45°.** For a cone of half-angle a (a counterfactual), down length = cot(a) × across length
  at every outside point. [PROVED] p02 P2.
- **G4 Strip.** Under (R-wedge) the rays land exactly on S(x), at height h − d/(1 + tan ψ); shortest ray
  d/√2 at ψ = 45°, landing at h − d/2. [PROVED] p02 P3; j4 gives a trigonometry-free proof.
- **G5 Receiving quarter-plane.** A surface point s = (ρ, 1 − ρ, θ), ρ > 0, is lit exactly by places with
  r ≥ ρ, h ≥ 1 − ρ in its half-plane; with both arms landing, a rectangle of area ρ(1 − ρ). [PROVED] p02 P4.
  Uniform-in-space places: profile ρ(1 − ρ²)/2, maximal at ρ = 1/√3 (height 0.4226) [PROVED; COMPUTED
  p02 verify]. Ring-weighted feeding area (1 − (1 − t)²)(1 − t)/2 [PROVED, COMPUTED p17 P-R3].
- **G6 Mirror swap.** At Σ \ {A}, R(a e_r + b e_z + c e_θ) = −b e_r − a e_z + c e_θ; down → out, across → up.
  [PROVED] p02 P5; p07 P07-12.
- **G7 Return under a mirror (repaired S3f).** Reflected light reaches x from exactly S(x) under
  (R-wedge); it is mostly other places' light (from the swapped line); x's own light returns only from the
  foot at height h − d/2; under two arms only, x receives reflected light only at its two cast points and
  never its own unless d = 0. [PROVED] p02 P6; exact 3-D back-tracing in p02 verify; p17 S3(g).
- **G8 Directions (R14).** For places with h ≤ 1, strips in different directions meet at most at A, and at
  A only for h = 1; in the approved domain they are disjoint. [PROVED] p02 P7; j4 draft `cells_disjoint`.
  Correction (p02 verify): places above A share A under convention (N), and if wedge rays are not stopped at
  the axis, places with h > 1 + r also light the opposite generator θ + π.
- **G9 Bridge (R13).** r² − (1 − h)² = d(d + 2(1 − h)) for all real r, h; with σ = √(r² − D²), σ² =
  d(d + 2D) iff r ≥ |D|. [PROVED] p02 P8. In Lean: `WedgeLorentz.place_sep_sq`. It is an identity: it gives
  neither quantity a meaning.
- **G10 Apex unread.** On the lattice with places below height 1 and the sharp cast (also removal and
  smearing), no reading depends on the surface value at A; every other surface value is recoverable for
  N ≥ 3. [PROVED] p11 P4; exact rational row reduction in p11 verify.
- **G11 Slice ratio.** Lateral area per unit height over volume per unit height of the slice at height h is
  2√2/(1 − h). [PROVED] p12 P1; p17 P-R7.
- **G12 Diamond in the cone.** Every interval between two related points inside A's solid cone is a full
  causal diamond lying inside the cone. [PROVED] p16 R12-b; correction (p16 verify): conditional uniformity
  of its points holds exactly only for an interval chosen without reference to the points.

### B. The wave reading (a reading; choose η = 2 dr dh and the law φ_rh = 0)

- **W1 d'Alembert.** φ(p) = ½[f(ξ_dn) + f(ξ_ac)] + ½ ∫ over the strip of the transverse rate; the cast
  points are the ends of d'Alembert's interval; the value depends on the whole strip, not on the two cast
  points alone. [PROVED] p03 S4.2; correction of p17's two-point wording by p17 verify.
- **W2 Lattice rule.** φ(i+1,j+1) = φ(i+1,j) + φ(i,j+1) − φ(i,j) iff φ = F(i) + G(j); exact at lattice
  points; equals the Courant-number-one leapfrog. [PROVED] p03 S4.4. Mirror form φ(p) + φ(p*) = sum of the
  end values only if the field inside A obeys the same rule (p03 verify).
- **W3 Domain of dependence.** In the open quadrant, with causal curves ending at the axis or base, the law
  region {r ≤ 1, h ≤ 1, r + h ≥ 1} is exactly the domain of dependence of the surface; p's past meets Σ in
  its strip. [PROVED] p03 S4.1 with p03 verify's convention.
- **W4 Per-direction planes.** No non-degenerate 3-D Lorentz metric confines past cones to a meridian; the
  confinement comes from the field law having no θ derivative. [PROVED] p03 S4.5 as corrected.
- **W5 Not Fourier duals.** The emission and energy pictures are one plane carrying two Lorentz forms
  related by a 45° turn: G(Rv) = η(v). [PROVED] p03 F2 (E is conjugate to τ/2, p03 verify).
- **W6 Telegraph.** Under the two-cast walk nothing lands outside the strip; in frequency space, after the
  overall decay is removed, the content sits on a space-like shell (|Ω| ≤ |k| after folding near π).
  [PROVED] p03 F4–F5 as corrected.

### C. The energy reading (a reading; six choices, none forced)

- **E1 Kinematics.** With K = (E, P) from A, E = D, G = E² − |P|²: inside time-like, surface null,
  outside space-like; G(k1 + k2) = 2E1E2(1 − cos α); a sum of null vectors is inside iff at least two
  directions differ; rest energy is super-additive. [PROVED] p03 S5.1.
- **E2 One place.** A place is space-like; its two landings are null with energies r and 1 − h; their
  difference is d and the squared separation is r² − D². [PROVED] p03 S5.3.
- **E3 Energy equivalence (W12 formulated).** Under the Lorentz group of G fixing A (not "the cone's
  symmetry group": dilations also preserve the unbounded cone and boosts do not preserve the cut cone, p03
  verify), two interior vectors are equivalent iff their rest energies match; a pattern is equivalent to a
  point of A's interior iff 0 < M(K) ≤ 1; rest energy belongs to patterns, never to a place; a sum lies in
  the drawn cone iff D1 + D2 ≤ 1. [PROVED] p03 W12, p17 P-S5.

### D. The medium (D3)

- **M1 Arrival.** Every two-cast walker arrives after exactly d steps, inside the strip. [PROVED] p04 Lemma 1.
- **M2 Closed form and cast-point share.** P(K = 0) + P(K = d) = (1 − a)^{d−1} for any split; full closed
  form by run counting. [PROVED] p04 Prop 1, Cor 1; exact enumeration in p04 verify.
- **M3 Moments.** Var K = d(1 − a)/(4a) + O(1) for the even split. [PROVED] p04 Prop 2 (exact values sit a
  constant below: 26.28 against 36 at d = 16, a = 0.1).
- **M4 Continuum.** Telegraph law ∂_tt p + 2β ∂_t p = ∂_xx p; atoms e^{−λ}/2, Bessel density. [PROVED] p04
  Prop 3 (the Gaussian large-λ shape is [MEMORY]).
- **M5 Factorisation.** With removal the same for both headings, arrival = e^{−γd} × the walk law. [PROVED]
  p04 Prop 4.
- **M6 What is conserved.** Smearing keeps the amount; heading imbalance decays as (1 − 2a)^{t−1}; the two
  heading totals are each conserved iff a = 0 or the split is even (p04 verify correction); the sum of
  squares never rises. [PROVED] p04 Prop 5.
- **M7 Two straight lines (T6).** ln(total arrival) has slope −γ, ln(cast-point share) slope ln(1 − a);
  cast-point records alone confound smearing at a with removal at γ* = −ln(1 − a). [PROVED] p04 Prop 6.
- **M8 Smoothing never raises work.** For any convex φ with φ(0) = 0, a doubly stochastic smoothing does
  not raise Σ φ(arrival); the heading-resolved walk is such a smoothing at every step. Counted by cell only,
  work can rise by at most ln 2. [PROVED] p10 Thm 1, Thm 2, Cor 2.1.
- **M9 Emission to register against a per-cell barrier b.** e*(d) = b e^{γd}/max_k P(k); 2b e^{γd} under
  removal; ~ b√(2πd(1 − a)/(4a)) under smearing (asymptote [MEMORY], numerically confirmed). [PROVED] p10
  Prop 5 for the condition.
- **M10 R9 repaired.** For a strip wholly on the cone (r ≤ 1): emission for a given total arrival is T* e^{γd}
  under removal or both, and T* (independent of d) under pure smearing; for r > 1 it depends on how the share
  past the base is counted. [PROVED] p04 E7 as corrected by p04 verify.
- **M11 Fade rates.** Removal: envelope rate γ for every fineness; smearing: κ(ξ) rises like
  ξ²(1 − a)/(8a), ceiling −ln(1 − 2a)/2; continuum β − √(β² − q²/4). [PROVED] p11 P6 (envelope reading,
  p11 verify).

### E. The surface ledger (L1 with D3–D6)

- **S1 Ledger.** dE/dt = Σ P − [medium losses in and out + Σ D_x + Σ D_s], every bracketed term ≥ 0.
  [PROVED] p01 P1; ledger closes to ≤ 3.3e−13 by an adaptive integrator (p01 verify).
- **S2 Ceilings.** (a) Closed: E(t) ≤ E(0). (b) Supplied: E(t) ≤ E(0) + P̄t. (c) If losses ≥ P̄ whenever
  E ≥ E1, then E(t) ≤ max(E(0), E1); Loss ≥ δE is one sufficient form. (d) Intensities alone bounded if
  the round-trip return fraction stays below one. [PROVED] p01 P2–P4 with p01 verify's correction of (c).
  Non-negativity invariance is [MEMORY].
- **S3 The bargain.** As written it runs away iff λ_max(G) > c (rate (λ_max − c)/2 at least); it equals the
  ledger's place flow with ρ_s = k̃_s Φ_s/c; if k_x ≤ 1 and every lit ρ_s ≤ 1 then λ_max(G) ≤ c and every
  trajectory is bounded for every T ≥ 0. [PROVED] p01 P5–P7 with the medium-budget condition added (p01
  verify); j4 gives a spectral-free proof, which needs c ≥ 0 stated (j4 verify).
- **S4 T3.** The bargain's return per patch is linear in I; Φ_A acts as a reflectivity; a return larger
  than arrival is conserving only as release from the store and is then bounded by E(0). [PROVED] p01 T3 as
  corrected.
- **S5 T4, the pressure states.** J = (1 − ρ)I − τΨ. With τ = 1: sign(J) = sign(I − Φ) for all I iff ρ = 0
  (when Φ > 0). With τ = 1 − ρ: J = (1 − ρ)(I − Ψ), so the three states are exactly sign(I − Ψ) for every
  ρ < 1. [PROVED] p01 T4, j3 J1; exact agreement under τ = 1 for random draws 3/2 − ln 2 = 80.685% (j3
  verify). Identifying "pressure balance" with sign(J) is [INFERENCE].
- **S6 Both kinds of work bounded by arrival.** Every upper bound on arrival bounds both sent back and taken
  in. [PROVED] p05 N7.
- **S7 Solid-angle repair of 3(d).** The share of a place's directions hitting a patch is ≤ 1 (≤ ½ for a
  flat patch). [PROVED] p01 C3.

### F. The loop (L5)

- **F1 Overlap operator.** M = Ks W R Ksᵀ, block-diagonal by direction; within a direction irreducible;
  Perron pattern one-signed. [PROVED] p06 P3(i), P5 (Perron–Frobenius used as standard; its elementary
  symmetric case proved in p01 verify).
- **F2 Exact uniform lattice.** λ_n = (N + 1)/(4N sin²(nπ/(2N + 2))), λ2/λ1 = 1/(4cos²(π/(2N + 2))) =
  0.251074 at N = 23, limit ¼; continuum eigenfunctions sin(nπt), values 1/(n²π²). [PROVED] p06 P2.
- **F3 Switching on.** With g continuous, nondecreasing, bounded, g(0) = 0, g(y)/y strictly decreasing, f = 0:
  a nonzero fixed point exists iff g'(0)·λ1 > 1, and it is then unique, positive and globally attracting
  from positive starts; with f > 0 somewhere there is one positive state for every gain. For a non-symmetric
  loop operator the onset is 1/(spectral radius); uniqueness and positivity need irreducibility. [PROVED]
  p06 P4 with p06 verify's corrections; j4 gives a no-switch proof needing only a positive left vector.
- **F4 Taking in raises the threshold (T2(i)).** If ρ ≤ ρ' pointwise, every characteristic value of M_ρ is ≤
  that of M_ρ'; strictly for λ1 if ρ' > 0 everywhere and ρ ≠ ρ'. [PROVED] p06 P6.
- **F5 Normalised round trip (T2, j3 J2).** With conserving medium and return normalised at each patch,
  T_B = K̂ᵀ B Kᵀ has spectral radius ≤ max_x k_x ≤ 1 for any passive interior, and ≤ max k_x · max ρ when
  nothing taken in returns (Γ = 0); switch-on needs a place gain ≥ 1, i.e. a supply or a store-paid
  release. [PROVED] j3 P2 with j3 verify's correction of the verdict row. p06's π²/8 drop below the mirror
  for a passive interior is a property of its un-normalised weightings [PROVED p06 P6(ii); COMPUTED].
- **F6 Merge and split.** Taking in can only delete couplings; return through the interior can only add
  them; across directions only the interior can couple. [PROVED] p06 P6(iii)(a). Within one direction under
  product-form weightings the n-th pattern has n − 1 sign changes (final Sturm step [MEMORY], numerically
  confirmed); this does not carry over to the normalised T, whose place weight is non-product (j3 verify).
- **F7 Response below threshold.** Response along the first pattern g/(1 − gλ1); fluctuation variance along
  pattern k σ²/(1 − g²λ_k²). [PROVED] p15 P5–P6.

### G. Soft and hard (K-build)

- **H1 Return price.** Return R needs arrival R/ρ; the surplus R(1 − ρ)/ρ equals what is taken in. [PROVED]
  p07 P07-1.
- **H2 Bookkeeping.** ρ(t) − ρ(0) = κ∫y(ρ)W − λ∫ρ; under plain building the total work to harden from ρ0 is
  (1 − ρ0)/κ however large the light. [PROVED] p07 P07-2.
- **H3 Rest states.** Plain saturation with loss: one globally stable rest κI/(κI + λ). Self-reinforcing
  yield ε + ρ, ε > 0: exactly one rest state in (0, 1], globally attracting (p07 verify correction).
  Cooperative yield ε + ρ²: folds where 2r³ − r² + ε = 0; a two-state window exists iff 0 < ε < 1/27; at
  ε = 0.01 the window is [3.8397, 5.5953] in flux. [PROVED] p07 P07-3 with the fold condition proved in p07
  verify.
- **H4 Softest first.** At equal flux and constant yield, the softer patch has the larger rate of increase,
  and is faster in size whenever both lie below the rest state; under a self-reinforcing yield the least
  structured lag. [PROVED] p07 P07-4 as corrected.
- **H5 No front for plain laws; minimum speed for self-reinforcing ones.** Plain laws: no travelling front.
  Self-reinforcing with lateral seepage D: speed ≥ 2√(D(κI − λ)) (that a front runs at exactly this speed is
  [MEMORY], numerically confirmed). Cooperative front stalls at flux 4.1284 (equal-area rule, p07 verify).
  [PROVED] p07 P07-5.
- **H6 Constant-return demand.** Time [G(ρ1) − G(ρ0)]/(κR), G(x) = −ln(1 − x) − x; total surplus = (ρ1 −
  ρ0)/κ. [PROVED] p07 P07-8.
- **H7 The confound.** Plain saturation with emission I0 + βρ is identical to the self-reinforcing law with
  κI → β, ε = I0/β. [PROVED] p07 verify.
- **H8 More-lit ends harder.** With ρ = σ/(σ + σ_h), output φσ, constant I: unique globally attracting σ*
  increasing in I. [PROVED] p01 R2-check. General form: ds/dt = k(1 − r(s))I − λs with r continuous and
  non-decreasing has one rest state, globally attracting; a second stable state needs kI sup(−r') > λ
  (softening). [PROVED] p13 R2-c with continuity (p13 verify). Hysteresis under hardening needs a yield
  that rises with structure (j3 verify, X19).

### H. The interior's store, barrier and burn (L6)

- **B1 Front.** In one dimension with loss rate λ and release over push Λ = Qσ0/u*, a travelling front
  exists iff √Λ ≥ 1 + √(2λ/k); no loss: c = √(Dk(Λ − 1)), exists iff Λ > 1; speed at the limit
  c_q = √(Dk)·√(2(√Λ − 1)/(√Λ + 1)). [PROVED] p09 P1; shooting and a second PDE scheme in p09 verify.
- **B2 Threshold kinetics.** Bistable release has a critical seed and front speed √(Dk/2)(1 − 2a); KPP
  release has no threshold and speed 2√(Dr). [PROVED] p12 P2; [SOURCE] van Saarloos 2003.
- **B3 Ignition of a slice (W21).** Smooth barrier: stored structure is combustible exactly when σ > σ_c =
  λ(u_c − u_a)/(Q w(u_c)), u_c = (B − √(B² − 4Bu_a))/2, needing B > 4u_a; σ_c ∝ λ ∝ 1/(1 − h) in the
  surface-to-volume regime. [PROVED] p09 P5. Semenov criterion δ_c = 1/e. [PROVED] p12 P6; [SOURCE].
- **B4 Narrowing.** Along the axis the narrowing acts as a drift toward A at speed 2D/(1 − h); the passive
  tip solution is I1(z)/z. [PROVED] p09 P3.
- **B5 Lumped self-sustainment height.** In the lumped-slice approximation a self-sustained front exists at h
  iff λ(1 − h) ≤ (k/2)(√Λ − 1)²; h_q is a lower estimate of where a base-lit burn stops, not a bound.
  [PROVED given numerically checked monotonicity] p09 P2 as corrected.
- **B6 Smaller regions are harder to ignite.** δ*(Ω1) ≥ δ*(Ω2) for Ω1 ⊂ Ω2. [PROVED] p12 P1b.
- **B7 Stall with surface loss (slab-averaged).** A burning state exists iff k ≤ (1 − a)²/4; the front stops
  at k* = 2(1 + a)²/9 − a; with no surface loss it reaches A. [PROVED] p12 P3.
- **B8 Preheating, latch barrier.** Steady stirring s below λu* is exactly a lowering of the gap to u* − s/λ;
  stirring alone never crosses; the critical push scales by (u* − u0) with Λ' = Λ/(1 − u0/u*); a quenching
  medium becomes burnable from u0/u* ≥ 1 − Λ/(1 + √(2ℓ))². [PROVED] p10 Thm 6(a)–(d), front condition
  re-derived independently in p10 verify.
- **B9 Preheating, smooth barrier.** Push threshold W0(z) − W_{−1}(z), z = −δe^s, ~ 2√(2(s_c − s)); barrier
  ΔU ~ (4√2/3)(s_c − s)^{3/2}. [PROVED] p10 Thm 7.
- **B10 Charge and discharge (one patch).** <F> = Q<b> on any equilibrium or periodic orbit; constant build:
  one equilibrium, trace > 0 gives cycles (Poincaré–Bendixson), trace < 0 gives a locally attracting steady
  state; no burn-out if b(0) > 0; with b(0) = 0 the burnt-out state is stable iff b'(0) < w(u_a). [PROVED]
  p09 P6 as corrected. With dissipation, <F> = <A> − <D_int>. [PROVED] j3 P4.
- **B11 Stored available work.** ΔF ≤ W; stored available work rises by at most W − ΔF_eq, and by at most W
  over a cycle. [PROVED] p14 A5 as corrected by p14 verify (counterexample to the uncorrected form).
- **B12 Gradient flows cannot pulse.** A C¹ gradient flow has no non-constant periodic orbit; bounded runs
  approach rest, unbounded runs diverge. [PROVED] p14 A2 as corrected.
- **B13 Sal'nikov Hopf condition.** Instability iff G = μ/(1 + εμ)² − 1 > 0 and γ < G/f(μ); determinant > 0.
  [PROVED] p12 P4.

### I. Held away from rest (p08 recast)

- **N1 Bargain relaxes.** dF/dt = −|∇F|²; if c > q1 one rest state, reached from everywhere, zero net flow;
  if c < q1 it runs away from far enough along the top mode, and a metastable rest exists for large T (in
  the one-mode reduction iff T > q1 − c). [PROVED] p08 P1 with p08 verify and j3 verify.
- **N2 Recast steady state.** Supply s_i, loss λ_i, balanced moves: unique positive steady state; σ ≥ 0;
  σ = 0 iff s_i/(λ_iπ_i) is constant iff every cycle through the reservoir has zero affinity. [PROVED] p08
  P4; the formula equals the exact stochastic entropy production (p08 verify).
- **N3 Detection.** C_ij(τ) − C_ji(τ) vanishes at rest; its initial slope is the net flow. [PROVED] p08 P5;
  Gillespie check in p08 verify.
- **N4 Static field.** With balanced rates exp(β(Φ_j − Φ_i)/2) the rest state is ∝ exp(βΦ) with zero current;
  held away needs supply with a sink, or a drive unbalanced around loops (a directed 4-cycle carries 0.25 per
  link with no supply). [PROVED] p17 P-S8 as corrected by p17 verify.
- **N5 Wobble.** Independent units: a region's total is Poisson; relative wobble 1/√N for N expected units;
  near a loop threshold the mode variance is multiplied by λ/(λ − gμ). [PROVED] p08 P6.
- **N6 Entropy balance.** A steady state that is not equilibrium exports entropy at the rate it produces it.
  [PROVED] p14 A1 (strict positivity from the pairwise Markov form).
- **N7 Diffusive reach.** Fick plus an ideal dilute potential: dissipation k_B J ln[c0/(c0 − Jd/D)], reach
  D c0/J. [PROVED under those assumptions] p14 A4; using a material chemical potential for expression is an
  added assumption against [OWNER] W13 "expresssionspace says nothign about matter".

### J. The apex and the rim (elliptic interior law, a chosen family)

- **R1 Invisible class.** Under an elliptic interior-to-outside law posed in all space (base open), two
  interiors give the same outside field iff they differ by L v with v vanishing with its normal derivative
  on the lateral surface and the base. [PROVED] p11 P1 as corrected.
- **R2 Apex value fixed.** With Hölder sources and the law posed all around A, the outside fixes the source
  value at A. [PROVED from [SOURCE] Elschner–Hu Cor. A.1] p11 P2.
- **R3 Rim value fixed** if the base is open or reflecting; with no rule at the floor the forward problem is
  ill-posed; zero floor open. [PROVED from [SOURCE] Blåsten Prop. 3.3] p11 P3 as corrected.
- **R4 Rank count.** Any linear interior-to-surface map on the N-lattice has an invisible class of dimension
  ≥ N(N + 1)/2 − (N + 1) per direction. [PROVED] p11 C1'.

### K. Order-only test

- **O1** For n points uniform in a 2+1 diamond, the related fraction is r(3) = 8/35; the three-faceted (product)
  order has related fraction ¼ (Myrheim–Meyer reads 2.889) and chain ratio 0.4444 against 0.4375. [PROVED]
  p16 R12-c(i)–(ii); "counting cannot tell them apart at modest sizes" is computed, not proved (p16 verify).

## 2.4 Computed results (each reproduced by its checker; script named)

| result | value | script |
|---|---|---|
| Bargain runaway and conserving cap | growth rate 0.5000 at 1.5Φ*; capped versions settle at 10.40–10.45 | `p01/ledger.py` |
| Medium over-delivering 1.5× | E 46.84 → 5383 by t = 10 | `p01/ledger.py` (B6) |
| Session table of S6 | 0.729/0.271, 0.2059/0.5217, 0.0013/0.8378 (inclusive middle half; strict 0.091, 0.414, 0.809) | `p04/walk.py` |
| Medium identification | 60/60 (p04), 599/600 (p04 verify), 120/120 (j1) | `p04/t6.py`, `j1/experiments.py e2` |
| Loop ratios at N = 23 | uniform 0.25107, area 0.2316, atten 0.4791, footprint 0.5948, ring 0.2160; limits 0.25, 0.2315, 0.4671, 0.606, 0.2160 | `p06/run_s7.py`, `p06/convergence.py` |
| Approved domain (253 places) | ratio 0.25117; normalised mirror radius 1.000000000000; λ2/λ1 = 0.7355 | `j3/j3_loop_normalised.py` |
| Equal-return distance near A | slope 0.508 (root-found); d* ≈ 0.8(1 − h)/β | `p05/verify/v_beam.py` |
| Near-A density | two-arm (R² + D²)/(4√2 D); strip limit R/√2; feeding 1/(2√2) | `j3/j3_narrow_end.py` |
| Burn reach on the cone (latch) | reaches A at β ≤ 0.0707 (D = 0.01), ≤ 0.15 (D = 0.1); else 0.32–0.93 | `p09/reach_scan.py` |
| Stall heights (slab) | 0.9525, 0.8861, 0.7701 vs 0.9529, 0.8821, 0.7643 | `p12/s4_cone_climb.py` |
| Cone ignition (Gelfand) | δ_c ≈ 12.3 (lossy base), 5.69 (insulated) | `p12/verify/v3_cone_salnikov.py` |
| Charge-discharge window (λ = 1) | 0.1323 < μ < 1.0043 | `p09/charge_discharge.py`, `p09/verify` |
| Far place stirs, near pushes | critical burst ratio 1, 0.750, 0.501, 0.251, 0.101 | `p10/ignition.py` |
| FitzHugh–Nagumo | Hopf at 0.33128, subcritical; bistable band 0.3245–0.3313 | `p14/verify/fhn_bistability.py` |
| Wobble at a threshold | exponent −0.259 (critical) vs −0.496 | `p14/schlogl_fluctuations.py` |
| Mutual-necessity window (toy) | 0.25 ≲ P < 2.5 | `p08/verify/v3_r4.py` |
| Order test, fresh seeds | round 28/1/1; graded 30/0/0; 20% links missing 9/11/10; faceted 1/1/28; nulls 0/0/30 | `p16/final_rule_confirm.py` |
| Test world ledger | residual ≤ 1e−11 in 24/24 worlds | `j1/experiments.py e1` |
| Test world onset | at the linear prediction within 2% in 60/60 | `j1/experiments.py e3` |
| Test world cycles (q_b = 10) | steady / cycles (P0 0.012–0.030) / steady burning; period ∝ build^−1.16 | `j1/experiments.py e7` |
| Test world burn (smooth barrier) | apex bin never burns (0/60); cap gains structure | `j1/experiments.py e6`, `j1/verify/v3_burn.py` |
| Test world even stirring | apex bins fully burned first at f = 0.95; above P_c the burn runs down | `j1/verify/v5b_cycles_preheat.py` |

---

# Part 3. Register of testable hypotheses

The full register is `SW/j2-hypotheses/RESULT.md` (72 entries, each with measure, prediction,
refutation, what it does not show and its basis), as corrected by `SW/j2-hypotheses/verify/VERIFY.md`.
It is condensed here, one line each. Grade: G0 a construction check (a theorem; only code can fail it);
G1 a synthetic world with a rival rule can fail it; G2 real records could test it under a declared
mapping (the approved text requires one and none exists, [APPROVED] `CURRENT-POSITION.md` lines 239,
241); G3 a frozen design for records now. "R" marks entries that tell rival versions apart. Corrections
applied: eight entries (B7, D3, D4, D5, D6, D7, H2, H8) are G2 by their own text, so 24 entries could use
real records (23 at G2, 1 at G3); D11 needs the start at the far boundary; p05's "both kinds of work
alike" and p17's "no fall of return fraction without a release" are added (A7, I15). Every rival test
is offered as a test, never with a pick.

| id | statement (short) | prediction | refuted by | grade |
|---|---|---|---|---|
| A1 | energy grows no faster than metered supply | E(t) − E(0) ≤ ∫ supply | sustained growth beyond supply | G2 |
| A2 | bargain runaway needs a reflectivity above one | runaway only if some ρ_s > 1 (k ≤ 1) | runaway with all ρ ≤ 1 | G0 |
| A3 | store grows only when taken in exceeds what leaves from beneath | outside pushes in only if I > Φ/(1 − ρ) | growth with (1 − ρ)I < Φ, no lateral inflow | G1 |
| A4 | a surge is paid from the store; mean outflux = Q × mean build | excess ≤ store drop | excess with no matching drop | G2 |
| A5 | return price and hardening under steady light | returned/arriving = ρ; more-lit settle harder | steady ρ falling as arrival rises | G1 |
| A6 R | reciprocity: out-coupling = 1 − ρ | 0.9, 0.5, 0.1 at ρ = 0.1, 0.5, 0.9 | both high or both low at a patch | G2 |
| A7 | both kinds of work alike near A at equal ρ | same dependence on d and h | differing dependence | G0 |
| B1 R | receiving profile by landing convention | ρ(1 − ρ); ρ(1 − ρ²)/2 peak at 0.4226; ρ(R − ρ) under (N) | another profile | G0/G1 |
| B2 R | no coupling between directions except through the interior (or A) | zero cross-direction response | any response with interior shut | G2 |
| B3 R | own light returns only at the foot (mirror) | height h − d/2; never with two arms | own return elsewhere | G1 |
| B4 | arm partners; 45° fingerprint | cot a ratio (counterfactual) | mismatch | G0 |
| B5 R | separability: wave law vs diffusion law | mixed difference ≈ noise (wave); ~0.65 (diffusion) | large statistic in a "wave" world | G2 |
| B6 | nothing lands outside the strip; strip is the domain of dependence | none outside | an arrival outside | G0/G1 |
| B7 R | spectral support: arm-null vs surface-null | support on k_r k_h = 0 | support along the surface | G2 |
| C1 | direction spread builds interior (energy reading) | m² = 2E1E2(1 − cos φ) | single-direction deposition | G0 |
| C2 R | order-only cone test (frozen) | SUPPORT for a round 2+1 order | REFUTATION with power check passing | G3 |
| D1 R | which medium: two straight lines | slopes −γ and ln(1 − a) | bending lines; arrivals outside strip or off time d | G2 |
| D2 | cast points alone cannot decide | ratio 1/(1 − a) at every d | separation with free emission | G1 |
| D3 | sharpness falls as a persistent walk | end masses (1 − a)^{d−1}; variance linear in d | no end masses; nonlinear variance | G2 |
| D4 R | fineness fingerprint | κ = γ (removal); ceiling 0.1116 per cell (smearing, a = 0.1) | another κ(q) shape | G2 |
| D5 R | finest readable wavelength ~ 4.4√d (smearing) | 7.5, 12.75, 19.5 ... 71.25 cells at d = 4 ... 256 | another growth law | G2 |
| D6 R | spectral signature of one lit place | k = 0 kept; space-like shell | mismatched a from shell and spikes | G2 |
| D7 | most smearing at a few switches | entropy peak at a·d ≈ 1.5–3.3 | entropy rising with a throughout | G2 |
| D8 R | emission needed to register | sharp: exponential; total: flat under smearing (r ≤ 1); cell: √d | flat sharp cost with a > 0 | G2 |
| D9 | heading-resolved work share never rises with d | non-increasing | a rise | G1 |
| D10 | finite reach under diffusion | d_max = Dc0/J | same flux at any distance | G1 |
| D11 | lingering before uptake (reversing walk, start at the far wall) | b/(vε) + βb²/v² (2, 4, 20) | deviation beyond sampling | G1 |
| E1 | area law near A (spreading) | equal-return distance ∝ √(1 − h), slope 0.508 | slope away from ½ | G1 |
| E2 R | arrival per unit surface near A by medium | 1/D (bare, removal); ~1/β cap; thin layer ~0.25/λ (smearing) | other shape | G1 |
| E3 R | largest share one place lands near A | flat ½ (bare); ~1/d² (spreading); exponential (removal, smearing) | wrong shape for a claimed medium | G1 |
| E4 | crossover departure | d* = c(β)(1 − h), c ≈ 0.8/β | non-linear in (1 − h) | G1 |
| E5 | both ends weakly read | apex and rim ~1/(2a) under smearing | another profile | G0/G1 |
| E6 | hardening time and work ∝ (1 − h) at equal power per height | both ∝ (1 − h) | flat or rising toward A | G1 |
| E7 | softness at the wide end raises the threshold more (area weighting) | wide-end softness costs more | equal effect | G1 |
| F1 | onset gain 1/λ1; response ~1/(1 − gλ1) | 2, 10, 100 at gλ1 = 0.5, 0.9, 0.99 | onset off by more than a few % | G1 |
| F2 R | second-pattern ratio names the weighting | λ1/λ2 = 4, ~1.65, ~2.14 | none of the candidates | G1 |
| F3 R | taking in raises the threshold; big drop needs release | never lower without return; ≤ π²/8 passive (un-normalised uniform) | lowering with no return | G1 |
| F4 | delayed onset under hardening | onset after a delay; never below the mirror | onset below the mirror | G1 |
| F5 R | sharp onset only with no interior drive | smooth rise with drive | sharp onset with drive | G1 |
| F6 | early warning before a switch | variance ∝ 1/(1 − gλ1); wobble exponent ~ −¼ at threshold | flat variance near threshold | G2 |
| F7 | sign-blind order in the loop | overlap → 0 with no drive | overlap bounded away from 0 | G0/G1 |
| G1 R | softest first (plain) or last (catalyst) | falling line vs hump | rising stretch at low structure (plain) | G1 |
| G2 R | yield per unit work: the catalyst test | flat (plain); rises with structure (K1); with recent work (K2) | flat in every bin (any catalyst) | G2 |
| G3 R | priming | advantage fading e^{−bτ} (K2 only) | no advantage (K2) | G1 |
| G4 R | hysteresis and the feedback's sign | one curve (hardening, constant yield); window iff ε < 1/27 (cooperative) | hysteresis with constant-yield hardening | G1 |
| G5 R | true front vs sweep: the gap test | a cut stops a true front only | a front crossing the cut | G1 |
| H1 R | lopsided-in-time cross-correlation | zero at rest; slope = net flow | symmetric when held away | G2 |
| H2 | removing supply ends a pattern | contrast decays to zero | persistence without supply | G2 |
| H3 | wobble counts units | 1/√N | over-dispersion far from threshold | G2 |
| H4 | minimum detectable size | n ≥ (z_α + z_β)²(m_p + m_b)/Δ² (30.9 in the example) | different crossover | G2 |
| H5 | a closed loop runs down | strictly to zero | persistence without supply | G0 |
| H6 R | window where only the coupled pair is lit | 0.25 ≲ P < 2.5 (toy) | no such window | G1 |
| H7 R | self-repair: linked pair vs feedback | return without retuning | return only with retuning | G1 |
| H8 R | what holds a state away | zero / toward surface / round the cycle | net current on a closed balanced lattice | G2 |
| H9 | pattern needs distance from rest and size | smooth profile below critical supply or size | pattern at arbitrarily weak supply | G1 |
| H10 | a held field gives patterned rest | ∝ exp(−V/T), zero current | uniform rest under a non-constant field | G0/G1 |
| I1 | front speed and abrupt stop | exists iff Λ ≥ (1 + √(2ℓ))²; never slower than c_q | fronts slowing to zero | G1 |
| I2 R | threshold vs no-threshold release | critical seed (threshold); every seed spreads (KPP) | a "threshold" law spreading from every seed | G1 |
| I3 R | where a base-lit burn stops: lossy vs reflecting | definite stall; A only if reflecting or weak loss | burn reaching A under strong loss | G1 |
| I4 | combustibility threshold rises toward A | σ_c ∝ 1/(1 − h) | not rising | G1 |
| I5 | the outside sees a burn climb | peak times ordered by strip height (slow spreading) | simultaneous or downward order | G2 |
| I6 | where runaway first starts | lower axis (lossy base) or base (insulated) | upper half without denser store | G1 |
| I7 | pulse statistics | period ~1/build; fixed surge size; precursor glow; <F> = Q<b> | surge size scaling with supply | G2 |
| I8 R | three regimes; excitable vs self-pulsing | one trace sign decides (locally); bistable band | pulses with negative trace | G1 |
| I9 | a burn softens the patch | ρ drops after a surge, sawtooth | ρ unchanged | G1 |
| I10 | permanent burn-out needs a seed rule or end of supply | never with storage onto an empty patch | burn-out under such supply | G1 |
| I11 R | preheating: latch (linear) vs smooth (square root) | push ∝ (1 − f); or 2√(2(s_c − s)) | push not falling with stirring | G1 |
| I12 | a smeared deposit needs more | flat below a crossover 0.5–0.9, then (u* − u0)·width | wide deposits igniting below that | G1 |
| I13 R | pulse regularity vs spread of rebuilding | synchrony (narrow); all sizes (broad) | sharp period under broad stochastic rebuilding | G2 |
| I14 R | no pulse from a pure roll-downhill law | no periodic orbit; pulses only with a slow structure | no cycles once ρ evolves | G0/G1 |
| I15 | under pure accretion the return fraction never falls without a release | no fall | a fall with no release event | G0 |
| J1 R | factorisation through the surface | same surface values give same readings | readings differ | G1 |
| J2 | apex value read by no place (approved domain) | no reading changes | a reading responding to A alone | G0 |
| J3 R | corner rigidity: elliptic vs right-angle interior law | elliptic: equal-reading pairs agree at A | an equal-reading pair differing at A (elliptic) | G1 |

**Added by the joining pieces (synthetic, G1).** From j3: the pressure states follow I − Ψ under a
reciprocal surface (disagreement ~19% under τ = 1); switching on needs a metered supply; near-A density
names the cast reading; hardening raises combustibility, σ_c ∝ (1 − ρ) (conjecture). From j1: the
narrow end ignites first under even casting (seen); critical slowing needs a near-zero standing drive
(not run); the second pattern's two sign changes signal supply heterogeneity (not run at zero
heterogeneity); no apex burn under a smooth barrier (cap grows with loss).

**Already run in the synthetic world (j1, as corrected by its checker):** A1 holds 24/24; D1, D2 hold;
F1 onset within 2% in 60/60; F3 (raise) 12/12; F5 holds; F1 response slope −0.90; E7 not settled (6/12
each way, per-bin weighting); F4 no onset below the mirror 0/8 but a delayed onset was not shown; G4 no
hysteresis under plain hardening; I3 reach falls with loss; I5 holds for slow spreading, fails or reverses
for fast spreading or weakest loss; I7 holds at q_b = 10; I8 three regimes at q_b = 10, none at q_b = 100;
I9 holds 22/23 cycling runs; I10 0/90 burn-outs; I13 synchrony 1.0; I11 direction holds, exponent 0.19 not
0.3–0.8; F6 fails with a 5% standing drive (no critical slowing because the drive keeps the loop far from
instability); B2 exact zero.

---

# Part 4. Standing of each claim, in four separate columns

Columns, never merged: (1) the owner's own words for it, verbatim, or "none"; (2) what is proved or
computed and independently confirmed (corrected statements only); (3) what is supported only by published
sources or by analogy; (4) what is conjecture. A claim's words in column 1 are statements, not rulings,
unless the brief marks one.

| claim | (1) owner's words | (2) proved or computed, confirmed | (3) sources or analogy only | (4) conjecture |
|---|---|---|---|---|
| S1 two fields meet only at the surface | "so we're treating the interior and exterior of the A cone as two fields meeting at the surface yes?" (a question); "each pixel or node on the lattice grid is itself a cone casting energy onto the cone surface and getting some reflected projection back"; "yeah so i think what is really needed is a rule about the surface, where the two fields meet, how they are tied together and things like this." | If coupling is through the surface only, an invisible class of inner detail always exists, of dimension at least N(N+1)/2 − (N+1) per direction on the lattice (G10, R4); the repository's existing field encodings act through space and would have to factor through surface values (p17, checked). | Elliptic-law results that the tip and edges always show (Elschner–Hu, Blåsten). | That the model's inside and outside are in fact coupled only at the surface; reconciliation with the earlier sentence "the edges never really meet" (two readings). |
| S2 the surface rule | "whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure"; W17 (tentative, "i really do not know how and do not want to make leaps that are quacky") | Whole-system ledger dE/dt = supply − losses, given the medium budget and booked interior (S1); the ρ form is one admissible case of the column-stochastic split; ceilings S2(a)–(d); bargain bounded under the rule (S3, S4); pressure states (S5); minimal structure = one energy per patch plus r: σ → [0,1]. | Energy balance R + A + T = 1 per channel; only part of absorbed energy becomes structure, past a threshold (Park et al.; Ricciarelli et al.; Hu et al.); Kirchhoff reciprocity (out-coupling = 1 − ρ) for linear, reciprocal, near-equilibrium surfaces. | That the model's surface is reciprocal (τ = 1 − ρ); which share of taken-in energy is durable (K-build); where the inside's produced entropy goes (three outlets enumerated). |
| S3 the cast geometry | "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone"; "what law is there explicitly on the lengths of the arms to the cone setpoints?" | G1–G8 with corrections: landing iff r ≤ 1 / 0 ≤ h ≤ 1; equal arms d; equal only at 45°; strip; quarter-plane; mirror swap; own light only at the foot (or never with two arms); directions disjoint for h ≤ 1; apex unread in the approved domain. | none | Which return the model has (mirror, retrace, diffuse); the 3-D "full solid 90-degree cone per place" reading (unworked; it would break R14); any rule for casts landing on "nothing" (left open by the owner). |
| S4 cast = wave solution formula | none | Under η = 2 dr dh and φ_rh = 0: d'Alembert with the strip as domain of dependence (value = half the end values plus half the transverse rate over the strip); exact lattice rule; per-θ confinement from the law (W1–W6). | none | That the cast is a wave law at all (a choice; diffusion is the rival, B5). |
| S5 energy reading | "consider that the A cone interior is its foundation of energy equivalence and that it has that in common with any cone-like pattern observed in expressionspace"; "what the coordinates fundamentally represent is gradients of energy." | Kinematics E1–E3 under the six choices: inside time-like, surface null; m² = 2E1E2(1 − cos α); a single place or one-direction pattern has no rest energy; equivalence with A's interior iff 0 < M ≤ 1 under the Lorentz group fixing A. | Textbook relativistic kinematics (proved here rather than cited). | That depth below A is energy (collides with the owner's word to keep measures from A without meaning, ledger line 202); that contributions add as vectors. |
| S6 the medium | "Wouldn't the field basically just determine the diffusion gradient?"; "the further away from the cone all else equal the more work it takes to counteract diffusion before the light reaches the surface" | Walk laws M1–M7; factorisation; two-line test identifies the medium (60/60, 599/600, 120/120); cast points alone confound; smearing maximal at a·d ≈ 1.5–3.3 (computed); fade rates M11. | Radiative transfer separates absorption and scattering by sharp part against totals (Blaney et al.; Xie et al.; Li et al.); back-scatter makes far-side totals fall ~1/d. | Which medium, if any (owner's call; no pick offered); any meaning for the arm length (W2). |
| S7 loop and threshold | none (the loop is built on "getting some reflected projection back") | 0.251 and 0.595 reproduced and identified; exact uniform lattice; switching iff g'(0)λ1 > 1, unique positive; no sharp onset with an interior drive; taking in raises the threshold; normalised radius ≤ 1 for passive interiors, so switch-on needs supply or store-paid release; directions decoupled; response diverges below onset (test world slope −0.90). | Prigogine: patterns need distance from equilibrium, nonlinearity and size (supports reading the threshold as loss of stability of the near-equilibrium branch). | That S7's threshold is that loss of stability ([INFERENCE]); which surface weighting the model means; critical slowing as an early warning (failed in the test world with a standing drive). |
| S8 held far from equilibrium | "i'm positive that its all gradients all the time. Deacon talks about this extensively"; "Wouldn't the field basically just determine the diffusion gradient?"; "a pulsating envelope that is in some sort of equillibrium until it's very evidently not" | A static field gives a patterned equilibrium, not sameness; held away needs supply plus sink or an unbalanced drive (N2, N4); detection by time-asymmetric cross-correlation (N3); entropy export (N6); wobble 1/√N for N units, larger near threshold (N5); gradient flows cannot pulse (B12). | Schrödinger (diffusion needs no force; 1/√n); Prigogine (dissipative structures, least dissipation, critical size); Deacon & García-Valdecasas (linked self-organising processes). | "Which is apathy" (dropped everywhere: activation is given from outside); that an agent is two linked processes (Deacon's thesis; a second agent definition beside approved line 35). |
| R1 a ceiling | none | Fails as stated (surface rule alone bounds nothing). Repaired: closed E ≤ E(0); supplied E ≤ E(0) + P̄t; uniform bound when losses match supply above some E1; the bargain bounded iff ρ ≤ 1 with k ≤ 1 (S2, S3); test world 24/24. | none | none beyond the open choice of loss law. |
| R2 soft and hard surface | "i see this as almost where the cone surface exhibiting very little... idk reflection of energy back into the expressionspace? like the cone absorbs the energy and gives very little back in return, making the coalition have to do more work ..." (tentative); "absorbed energy is work that then changes the interior structure" | Return price H1; bookkeeping H2; rest states H3; softest-first H4; more-lit ends harder H8 (unique attracting rest under constant yield, r continuous); confound H7 (only yield per unit work can show a catalyst); cooperative window iff ε < 1/27; test world rank correlation 1.000 (forced by the law). | Both signs occur in nature: self-limiting hardening (crystallising films), self-reinforcing softening (snow, ice albedo; Budyko and Daisyworld reproduced). | Which build law and which sign the model has; either catalyst version as the owner's meaning. |
| R3 the narrow constitutive end | "less surface area meaning that all else equal a light cone (or whatever) must be less departed from it to generate the same reflection of energy back into expressionspace. far out "coalitions" or whatever will therefore not naturally land on much constitutive "work" being done -- whether that means work being done to the constitutive end interior, or work being reflected back into the expressionspace."; "lower towards material there is more surface area for that energy to either be absorbed or reflective. on the more constitutive end less surface area." | Fails under the bare cast alone (N1); under removal the far-out half holds at every height alike and the near-A half fails in total (N2); holds under a spreading medium (area law, slope 0.508; d* ≈ 0.8(1 − h)/β exact by homothety); theorem form: bounded arrival density gives both halves for an upper envelope of departures (N5 corrected); concentration and starvation are different quantities (T5). | none | That the model's medium spreads (needed for R3 to hold). |
| R4 the loop closes; interior budget | "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics" | A closed loop runs down to zero (Lyapunov); stored available work ≤ W − ΔF_eq, ≤ W over a cycle (B11); toy with an independent outside supply and a threshold meets Deacon's C2, C4, C5, half of C1, and C3 only in its "prevents termination" half; window 0.25 ≲ P < 2.5. | Deacon & García-Valdecasas 2023 (criteria read in full); Deacon 2021; Logan's review (book only second-hand: "Incomplete Nature" was not reached). | That the loop has the shape of Deacon's linked pair (C3 "limiting" not met; C6 untested); that it is an agent (not without the owner's word, approved line 35). |
| R5 work versus stirring | none | Smoothing never raises convex work (M8); the work share depends only on d, a, γ, not on emission; the amount grows with emission and a far place does restructure past e*(d) (M9). | Excess free energy = kT × relative entropy (Holdijk et al., one passage; Esposito–Van den Broeck [MEMORY]). | "Far places only stir" in the model (fails as an amount; fails outright for threshold kinetics when smeared arrival lifts a region past the barrier). |
| R6 combustion | "almost like there is a threshold beyond which factspace becomes combustible" | Front iff √Λ ≥ 1 + √(2ℓ) (B1); threshold release needed (B2); ignition σ_c ∝ λ ∝ 1/(1 − h) (B3); a burn leaves spent structure and releases through the surface (energy balance 1e−12). | Semenov and Frank-Kamenetskii thermal explosion, premixed flames and quenching (Clavin; Kelly et al.; Yu & Chen; van Saarloos). | "What is left is more settled, with a weaker field" (the model's own claim; physics does not decide it); which barrier form (latch or smooth). |
| R7 where a burn can run | none (rests on W21 and "on the more constitutive end less surface area") | Slice ratio 2√2/(1 − h) (G11); a front stops at a definite height, does not fade (B7, B5 as a lower estimate); latch model: reaches A under weak loss; smooth-barrier test world: never reaches A, cap gains structure; under even stirring the narrow end burns first (j1). | Flame quenching distance between cold walls; adiabatic walls give no quenching (Kelly et al.; Clavin). | Which of the two burn outcomes the model has (barrier form); where surges start in the cycling regime (not measured). |
| R8 preheating | none | Fails as "lowers the barrier"; repaired: stirring lowers the gap (latch) or the potential barrier (smooth), not the barrier level; push threshold falls, linearly for wide pushes and faster for narrow ones; supra-threshold stirring ignites alone (B8, B9); composite 1, 0.750, 0.501, 0.251, 0.101. | Preheating raises the rate exp(−E/RT0), not E (Frank-Kamenetskii page via fetch); critical kernel shrinks with background (computed in p12). | The test-world exponent (0.19) against the latch and square-root laws: which barrier the model has. |
| R9 far out must emit harder | "the further away from the cone all else equal the more work it takes to counteract diffusion before the light reaches the surface" | Holds for sharp arrival under any medium and for total arrival under removal; fails for total arrival under pure smearing when r ≤ 1; for r > 1 depends on the open landing question (M10). | Diffusive transport costs more over longer paths (Fick; p14 A4 under an added material assumption). | "Loudest" as anything about activation (it is effort). |
| R10 charge and discharge | "a pulsating envelope that is in some sort of equillibrium until it's very evidently not" | One balance <F> = <A> − <D>; three regimes decided by one trace sign (locally); no burn-out with storage onto an empty patch (B10); test world: window of cycles at q_b = 10, period ∝ build^−1.16, near-fixed surge, sawtooth softening, synchrony 1.0. | Sal'nikov thermokinetic oscillator; relaxation oscillations (van der Pol via Ginoux–Letellier); forest-fire model (Clar–Drossel–Schwabl). | That this cycle is the owner's "pulsating envelope"; regularity of the period (seed-dependent). |
| R11 apex and rim show outside | none | Under an elliptic law posed all around A the outside fixes the inside's value at A; at the rim if the base is open or reflecting (R2, R3); under the cast, A is read by no place (G10); whether corners must show depends on the inside's law (computed with a right-angle interior law). | Elschner & Hu 2016 (tip always scatters a penetrable obstacle); Blåsten 2018 (silent sources vanish at corners and edges). | Carry-over to the model's own interior law; whether absorbing (complex) media are covered. |
| R12 order-only test | none | Naive version fails (accepts a faceted cone 30/30); frozen battery: round 28/1/1, faceted 1/1/28, nulls 0/0/30; missing links the main risk; three design steps written but not coded. | Clough & Evans 2016 (citation-space dimension; Lorentzian embedding), read in full. | Any outcome on real records (none run; candidate sets named; downloading needs the owner's permission). |
| R13 the bridge | none | Identity for all r, h (G9); already in Lean. As a hypothesis it fails the owner's bar: nothing can refute an identity; it enters as a tool. | none | none |
| R14 sharing is overlap on the same strip | "persuasion is simply in obelisk something like shared contribution to the excitement of the same space" | Through the surface, places in different directions never share (G8); only the inside can join directions (F6); test world: exactly zero cross-direction response without inner coupling. | none | The wider reading of "the same space"; tension with approved line 51 ("This is a placement, not a claim of independence"). |

---

# Part 5. What did not hold as stated, and what replaces it

Each line: the claim as first stated; why it failed; the repaired statement that holds. All repairs are
[PROVED] or [COMPUTED] and confirmed by a checker unless marked.

1. **R1 "under the surface rule a patch never sends back more than arrives, so the bargain becomes
   bounded."** The surface line alone bounds nothing (a medium delivering 1.5× blows up). Repair: with the
   whole ledger (medium budget, booked interior), a closed system is bounded by E(0), a supplied one grows
   at most linearly, and a uniform bound holds when losses at least match the supply above some E1.
2. **"Energy caught ∝ surface area / departure²" (section 3(d)).** Exceeds one at small departures. Repair:
   the solid-angle fraction, ≤ ½ for a flat patch.
3. **T3 "the cooperative return ΦI²/(1 + ΦI) equals the bargain's payoff at small I."** The bargain's
   return is linear in I. Repair: the cooperative form is a valid conserving return but a new model.
4. **T4 "pressure states coincide with the rule iff ρ = 0."** Needs Φ > 0. Repair: with τ = 1 they coincide
   iff ρ = 0 when Φ > 0; with a reciprocal surface (τ = 1 − ρ) they coincide exactly for every ρ < 1.
5. **S3 "a place gets back from exactly the strip it lights" (with mirror reflection).** Under a mirror with
   two arms, a place gets reflected light only at its two cast points, and it is others' light. Repair:
   three enumerated return readings (two-arm mirror; whole-angle mirror, own light only at the foot;
   retracing, diffuse or smeared, whole strip).
6. **S3 definition "on or outside = r ≥ 1 − h."** Misclassifies points below the base. Repair: a place is any
   point not in the solid cone; below the base neither arm lands.
7. **R14 exceptions above A.** More places share A under convention (N), and unstopped wedge rays reach the
   opposite generator for h > 1 + r. Repair: R14 holds as stated for h ≤ 1; above A the exceptions are
   enumerated.
8. **S4 (as restated in p17) "the value depends on data at the two cast points only."** Repair: on the whole
   strip (half the two end values plus half the transverse rate over the strip).
9. **S4 lattice mirror form.** Holds only if the field inside A obeys the same rule; under two separate
   fields its left side is undefined.
10. **S4 "the degenerate form confines casts to a meridian."** The θ direction is null for that form. Repair:
    the confinement comes from the field law having no θ derivatives.
11. **"The emission and energy pictures are Fourier duals."** Repair: one plane, two Lorentz forms related by
    a 45° turn.
12. **"Scattering moves wave content off the cone, but not inside it."** Repair: in position space nothing
    leaves the strip; in frequency space, after the decay factor, content sits on a space-like shell; the raw
    spectrum puts 3% to 44% strictly inside.
13. **W12 "under the cone's symmetry group."** Repair: under the Lorentz group of G fixing A; equivalence with
    A's interior iff 0 < M(K) ≤ 1.
14. **S6 "they differ testably: removal drops the total, smearing holds it."** Fails if only the cast points
    are watched (exact confound at γ* = −ln(1 − a)). Repair: record whole strips; two log-slopes.
15. **S6 "more switching smears more" (implicit).** Repair: smearing (entropy) peaks at a·d ≈ 1.5–3.3; three
    measures of smearing (share off the cast points, entropy, variance) disagree, and a claim must name its
    measure.
16. **S6 physical smearing is forward-only.** A physical medium also scatters back. Repair: three signatures —
    total holds (forward-only), falls ~1/d asymptotically (isotropic), falls exponentially (removal).
17. **p13's "the partially reflecting boundary is the transport form of S2 under S6(b)."** S6(b) has no
    backward heading. Repair: it holds for a walk that also retreats, confined by a far wall; under S6(b) the
    uptake is one-shot (1 − ρ).
18. **R9 "far out must emit harder" (in general).** Fails for total arrival under pure smearing for r ≤ 1.
    Repair: holds for sharp arrival under any medium and for total arrival under removal; the r > 1 case
    depends on the open landing question.
19. **R3 under the bare cast.** A place just below A lands half its cast near A at any departure. Repair:
    holds under a medium with bounded arrival density; the theorem is about an upper envelope of admissible
    departures (N5 as corrected).
20. **N4 "holds" and "slope 0.499".** Repair: holds under stated conditions (overspill regime, leading order);
    slope 0.508; formula underestimates by 1–4%; crossover d* = c(β)(1 − h) exactly.
21. **N6 "smearing layer of order 1/λ."** Repair: about 0.25/λ.
22. **S7d "opening the door lowers the threshold."** Repair: taking in raises it; it falls below the mirror
    only with interior return — by at most π²/8 for a passive interior in p06's un-normalised uniform
    weighting, not at all in the energy-normalised form; without bound only for a releasing interior.
23. **S7b "centred at half height only when the weighting is symmetric."** Repair: "if" only; the centre is
    at ½ whenever the effective weight w·ρ and the place factor are symmetric.
24. **T2 verdict "spectral radius ≤ max ρ for any passive interior."** Repair: ≤ max k_x ≤ 1 for any passive
    interior; ≤ max k_x · max ρ only when nothing taken in returns.
25. **p06's node-count results carried to the normalised operator.** Repair: monotonicity and the coupling
    graph carry over; node counts and order do not (non-product place weight).
26. **P07-4 "softest change first and fastest."** Repair: the softer patch has the larger rate of increase;
    faster in size when both lie below the rest state; under a self-reinforcing yield the softest lag.
27. **P07-5 "hardening spreads as a front."** Repair: only with a self-reinforcing law and lateral seepage;
    varying light can make a sweep that a cut does not stop.
28. **"Hysteresis needs softening."** Repair: holds under constant yield; a hardening patch with a yield that
    rises with structure can be bistable (window iff ε < 1/27).
29. **R2 "a smooth S-shaped curve shows a catalyst."** Repair: a structure-over-time record can never show it;
    only structure per unit work taken in can.
30. **R6 "a piece gives out more than it took to shift it" as the threshold.** Repair: a rate balance — release
    beating loss in a region or in a kernel above a critical size; with loss √Λ ≥ 1 + √(2ℓ); and the release
    must be of threshold type.
31. **R7 "a burn catches at the wide end and dies as it climbs."** Repair: a front stops at a definite height
    (does not fade); with weak loss and a latch barrier it reaches A; with a smooth barrier (test world) it never
    does; under even stirring the narrow end burns first. The lumped h_q is a lower estimate, not a bound.
32. **R8 "smeared energy cannot rearrange structure but lowers the barrier."** Repair: it raises the background
    (the barrier level is unchanged), shrinking the needed push; enough smeared energy ignites alone.
33. **R5 "far places mostly stir, however hard they emit."** Repair: the work share is low however hard they
    emit; the amount grows with emission and passes the barrier above e*(d) (√d under smearing, e^{γd} under
    removal); threshold kinetics can ignite from smeared arrival alone.
34. **p10 Theorem 6(e) "for pushes at least half a unit wide the critical amount is the local floor."** Repair:
    the crossover width is 0.5–0.9 depending on stirring and loss; for narrow pushes preheating lowers the
    threshold faster than linearly.
35. **R10's verdict "exactly: a steady state when the trace is negative."** Repair: locally attracting; no
    coexisting cycle found, not excluded. Window edges 0.1323 and 1.0043.
36. **T1 "this resolves the tension" stated as proved.** Repair: the identity <F> = <A> − <D> is proved for one
    patch; reading it as the join of building and burning is [INFERENCE].
37. **S8 "equilibrium is expression diffused to sameness, which is apathy."** Repair: equilibrium means every
    flow balances its reverse; with a static field it is patterned; "apathy" dropped (activation is given from
    outside).
38. **S8 "the cone's field holds expressionspace away from equilibrium."** Fails for any static field. Repair:
    held away needs supply with a sink (the surface's taking-in is one) or an unbalanced drive round loops.
39. **S8 "1/√n wobble" (p08's "fails").** The checker restored it: holds exactly for n independent units;
    over n places with mean m̄ it is 1/√(n m̄); larger near threshold.
40. **T7-a(iv) "if c < q1 there is no rest state at all."** Repair: F is unbounded below and far starts run
    away; a metastable rest exists for large enough T (in the one-mode reduction iff T > q1 − c).
41. **A2 "every run of the bargain settles."** Repair: no cycles; bounded runs settle; unbounded runs diverge.
42. **R4 "the closed loop has the shape of Deacon's linked pair."** Repair: a closed loop runs down; with an
    independent outside supply and a threshold, a toy meets three of six criteria plus halves of two, inside a
    window of supply; "limiting" is not met.
43. **R4b "stored available work ≤ absorbed work."** Repair: ≤ W − ΔF_eq; ≤ W over a cycle.
44. **R10b "narrow rebuilding gives a regular pulse."** Repair: it gives synchrony (all releases large); a regular
    period is seed-dependent.
45. **R10a FitzHugh–Nagumo "excitable for I < 0.33, self-pulsing above."** Repair: excitable for I ≲ 0.324,
    bistable 0.3245 ≲ I < 0.3313, self-pulsing above (subcritical Hopf).
46. **R12 as stated.** Accepts a three-faceted cone 30/30. Repair: the frozen battery with the round-versus-faceted
    prediction contest (fresh seeds: 28/30 support, 28/30 faceted refuted).
47. **R13 as a hypothesis.** An identity cannot be refuted. Repair: R13 is a tool, not a claim.
48. **j1 E3d "the second pattern sets top against bottom."** Under the sharp cast with ρ < 1 and 20% supply spread
    it had two sign changes in 6/60 configurations; holds for smearing, removal, and the mirror.
49. **j1 E6c "the outside sees the burn climb."** Fails or reverses when inner spreading is fast or loss weakest;
    holds for slow spreading.
50. **j1 E9 "wobble rises before a switch."** Fails with a 5% standing drive: the drive holds the loop far from
    instability.
51. **j1 E8 preheating size.** Direction holds; the push falls only to 0.54–0.57 at 95% stirring (exponent ~0.19).
52. **j1 E4 "delayed onset under hardening."** No onset below the mirror (0/8), but a delayed onset was not shown:
    expression rises as the surface hardens whether or not the threshold is crossed.
53. **j4 `bargain_quadratic_le` (draft Lean).** False with no patches and c < 0. Repair: add 0 ≤ c.
54. **j2 register counts.** Repair: 24 entries could use real records (23 under a mapping, 1 frozen design); R4 and
    R11 reach G2; two wave-1 hypotheses were missing and are added (A7, I15).
55. **p17 "most owner words this rests on are not in the record."** Out of date: the owner's sentences on the
    tied-together fields, on "expresssionspace says nothign about matter", on energy equivalence, on the
    conservation rule and on combustibility now sit as statements in uncommitted ledger rows 256–267; the
    sentences on reflected projection, persuasion, low energy, distance and diffusion, the pulsating envelope,
    the 10 Nov approval, the surface rule request, soft and hard surface and the narrow end are in no ledger row.

---

# Part 6. What remains open, and the single cheapest next test for each

Each test is the cheapest that could show the candidate wrong; none chooses for the owner. Where the test
would need something outside this scratch area (a download, a build in the repository), that is said.

| open item | cheapest next test |
|---|---|
| Which medium: removal, forward smearing, both, back-scatter (owner's call) | None decides it for the model without records; the cheapest discriminating step is the fineness test (D4) on one place per cast length in the synthetic world, which works with a free emission constant where the two-line test needs known emission. |
| Which return path: mirror (two arms or whole angle), retracing, diffuse | Rebuild the 276-place loop operator with the two-arm mirror return (G7) and compute its top value: if no place receives its own light, the loop may lose its threshold altogether, which would rule that reading in or out of S7 at once (a minutes-long linear-algebra run). |
| Is the surface reciprocal (τ = 1 − ρ) or not (τ = 1) | Run the pressure-state test (j3 hypothesis 1) in the j1 world, which already has a `kirchhoff` mode: sign agreement 100% against about 81%. |
| Does a base-lit burn reach A (latch: yes at weak loss; smooth barrier: never) | Re-run j1's E6 with the latch barrier in place of the smooth one (one change in `world.py`). |
| Where surges start in the cycling regime (wide end or narrow end) | Record the first bin to lose structure in each surge of j1's E7 runs (data already produced; one analysis pass). |
| Whether the cycle is a regular pulse on the model's own coupling | Run j1's E7 with per-bin spread in rebuilding (barrier or build rate drawn per bin) and measure the interval variation (I13). |
| Critical slowing before a switch | Re-run j1's E9 with the standing drive cut to 0.2% or below (j1 hypothesis 4). |
| Which build law (plain, structure-catalysed, trace-catalysed) | In the j1 world, log structure gained per unit work taken in, binned by structure (G2); flat bins refute both catalysts in that world. For the model itself no test exists without a measure of work taken in. |
| Deacon's "limiting" (C3) for the loop | Add to p08's toy a throttle by which hardened structure cuts the outside's draw on its own supply, and check whether the window survives with the supply kept well above zero. |
| Whether "a hardened patch is more combustible" (σ_c ∝ 1 − ρ under reciprocity) | j3 hypothesis 5 in the j1 world with `kirchhoff` mode: ignition threshold against ρ. |
| What the inside does with its produced entropy (three outlets enumerated) | Turn off the interior sink (δ_v = 0) in the j1 world and check whether any steady or periodic state survives (outlet (c) predicts none). |
| Which surface weighting the loop means (0.251, 0.595, normalised 0.736 ...) | Compute λ2/λ1 of the j1 world's own linearised loop at the dark state; it is a fifth candidate and shows whether weighting matters once the medium is booked. |
| The 3-D reading of "the points in expressionspace are cones" (a full solid cast per place) | Give each cast a small spread around the axis and compute whether the overlap matrix stays block-diagonal by direction (R14 predicts it does not). |
| Casts that land on "nothing" (r > 1, h > 1) — open by the owner's word | Recompute the loop's top value and ratio with r > 1 places included under each of the four conventions, side by side, choosing none. |
| R11 carry-over to the model's interior law | In a synthetic world with a right-angle interior law, search for two interiors with equal readings that differ next to A (register entry J3); one found refutes "A must show" for that law. |
| R12 on real records | First code the three written-but-uncoded design steps (cycle check, 200 positives, matched-null power check); then a run on a public citation set, which needs the owner's permission to download (prior: refutation on dimension, as published). |
| The full bargain's metastable rest | Scan T between 3 and 5 at c = 0.5 q1 with p08's `v1b_metastable.py` to locate the onset in the full model. |
| Two cycle types at the same supply (j1, q_b = 30) | Run the same seed from two starting states and see whether both cycle types persist (coexisting attractors). |
| Soft base against soft apex under area weighting (j1 E3e not tested) | Re-weight j1's return per unit area rather than per bin and repeat E3e. |
| Formal proof of the ready statements | Build the drafts `J4_04` (lattice wave) and `J4_09` (apex unread) in a scratch worktree, never the main checkout, with the one fix `0 ≤ c` in `J4_07`; this needs the owner's word, since it is a build. |
| Owner's sentences not in any ledger row | Not a test: bookkeeping for the session that keeps the record. |
| What "taken in" leaves as lasting structure (the K-build split) | In j1's world vary η (the durable share) and check whether the cycling window moves as the one-patch theory predicts. |
| Whether the near-A density diverges (bare cast) or stays finite (spreading) in the model | Nothing in the model fixes the medium; in the synthetic world, the density profile against depth (E2) names the cast reading. |
