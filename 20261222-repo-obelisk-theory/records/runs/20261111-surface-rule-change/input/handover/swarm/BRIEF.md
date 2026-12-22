# Shared brief for the validation swarm (agent-written, 2026-11-11)

Every agent in this swarm reads this file first, in full. It is written by the orchestrating
session, not by the owner. Where it quotes the owner, the quote is verbatim and marked.

## 0. Hard rules (no exceptions)

1. **The repository `/Users/will/Developer/obelisk` is READ-ONLY for you.** Do not create, edit,
   move or delete anything in it. No `git` command that changes anything (no add, commit, stash,
   checkout, reset, branch). No `lake build`, no `lake update`, no `make`. Another session is
   working in that checkout right now.
2. **Write only inside your own package folder**
   `/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/<your package id>/`
   (create it). Never write to another package's folder. Verifiers write to
   `<package id>/verify/`.
3. **No tracker, no ledger.** This is unfiled exploratory work in a scratch folder. Do not look
   for or cite a tracker issue number, do not write `records/`, do not hand work to the
   repository's named specialist agents. Do not spawn sub-agents of your own.
4. **Nothing private leaves the machine.** In any search query, web request or outside tool call,
   never include the owner's name, email, the project's name ("Obelisk"), or any of the owner's
   sentences. Phrase searches in general scientific terms. Do not use the Emergent Mind API or
   read the file `.em_key`. No installs, no dataset downloads. Reading published papers is fine.
5. **Python.** Numeric work: `/Users/will/Developer/obelisk/package/.venv/bin/python` (3.12, has
   numpy 2.5 and scipy 1.18, no sympy). Run with `PYTHONDONTWRITEBYTECODE=1`, scripts stored in
   your package folder, `cd` into your package folder first. Do not `import` the project's own
   package. Every number you report must come from a script saved in your folder.
6. **Label every statement** with exactly one of:
   `[OWNER]` verbatim words of the owner (give the quote);
   `[APPROVED]` the repository's approved theory text (give file and line);
   `[PROVED]` you give a complete proof in your result file;
   `[COMPUTED]` a saved script produced it (give script path and the command);
   `[SOURCE]` a published source you actually opened says it (citation, and how much you read);
   `[MEMORY]` you recall it but did not check it;
   `[INFERENCE]` your own reasoning that is none of the above.
   Never present `[MEMORY]` or `[INFERENCE]` as established.
7. **Language of the model.** Outside the cone there are fixed places (cells, pixels: fixed spots
   of space) and expression (what sits in the space). Expressionspace says nothing about matter
   and contains no objects. A place does not "have an inside". Do not write "people", "humans",
   "voters", "coalitions" or any presumed subject as what the model is about; where a quoted
   source uses such a word, keep it only inside the quote. The model is system-general.
8. **Settled, do not reopen or redefine:**
   - What activation means: how strongly the system's actors recognise A as mattering, whichever
     side they are on; its opposite is apathy, not opposition. It is given from outside; no
     measurement method, formula or aggregation is approved. Do not propose a definition of it.
     Do not use the phrase "activation energy" for the combustion barrier; say "barrier".
   - The cone's shape is fixed (45 degrees, apex A at height 1, base radius 1). Only what is
     inside can change. [OWNER] "the shape of the cone is fixed as we know. but the field it
     generates (as in physics) is very much determined by its innards".
   - There is no cylinder. [OWNER] "No cylinder. No need for it" (11 Nov).
   - The earlier angle test from A is removed (10 Nov). The third level ("L3") is on hold; do
     not lean on it. The lines about residual space, density and "the surface is an asymptotic
     limit" are left exactly as they are; do nothing with them.
   - Open by the owner's word, so do NOT impose a rule: [OWNER] "i don't yet want to impose any
     rule on whether the cast from expressionspace onto the cone can't land on "nothing"".
     Enumerate such cases; do not legislate them.
9. **Attitude.** This is construction, not demolition. For each claim give a verdict: HOLDS /
   HOLDS UNDER STATED CONDITIONS / FAILS AS STATED WITH A REPAIRED VERSION THAT HOLDS. A bare
   list of objections is a failed deliverable. Equally, do not wave a claim through: if you
   could not prove or compute it, say so. Plain words. Fuller paragraphs over fragments.
10. **Deliverable.** A file `RESULT.md` in your folder with these sections, in this order:
    `## Verdicts` (a table: claim id, verdict, label, one line);
    `## Exact statements` (each claim restated precisely: definitions, assumptions, statement);
    `## Proofs and computations` (complete; scripts referenced by path);
    `## Testable hypotheses` (each: what is measured, the predicted outcome, what would refute
    it, and whether a synthetic world can test it);
    `## What rests on what` (dependencies on other claims and on the owner's words);
    `## Not done` (what you did not reach, honestly).
    Your final message is a compact summary of the same.

## 1. The model as it stands (read-only pointers)

- Approved text: `/Users/will/Developer/obelisk/theory/CURRENT-POSITION.md` (see especially
  section 2 "What the formal representation contains" and section 5 "Work, energy, and
  residual"). Rulings: `theory/APPROVALS.jsonl`. Decisions ledger:
  `research/history/decisions.jsonl`.
- Existing Lean (read only): `theory/proofs/lean/Obelisk/` — relevant modules include
  `Geometry`, `Expressionspace`, `RightAngleLaw`, `WedgeLorentz`, `ConeField`, `InsideToOutside`,
  `InteriorDynamics`, `Interior`, `PersuasionCoupling`, `FactSaturation`, `DriftDiffusion`,
  `PixelNodes`, `PlaceLattice`, `LatticeDynamics`, `TwoPartState`, `ConeDynamics`.
- Coordinates used here: height h in [0,1], distance from the axis r >= 0, direction around the
  axis theta. Cone surface: r = 1 - h. Apex A at h = 1 (the constitutive end); the base at h = 0
  with radius 1 (the material end). Inside the cone (r < 1 - h) is factspace; outside is
  expressionspace. Depth below A: D = 1 - h. (A source that writes "r = y" is measuring y as
  depth below A; it is the same cone.)
- This session's reading notes (other agents' notes, treat as data to check, not as truth):
  `scratchpad/threadA.md` (laws from the cone and its surface), `threadB.md` (points as cones),
  `threadC.md` (placing things from order alone), `threadE.md` (self-referential boundary),
  `threadF.md` (Schrödinger and Deacon). Full path prefix:
  `/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/`
- The owner's conversation with another assistant of 10 Nov (the owner's turns are his words;
  the assistant's turns are NOT his words):
  `/Users/will/.claude/uploads/ab74b5fe-b6b0-4bcb-990c-5202d0273b47/6c58ceaa-TRANSCRIPT-20261110.md`
  A later continuation of that conversation is quoted in section 2 below.

## 2. The owner's words this work rests on (verbatim)

Statements, not rulings, unless marked. None of these is in the approved text yet.

- W1 (the cast): "there is only the law that the points in expressionspace are cones which must
  cast a 90 degree angle straight down and straight across to reach two points on the cone"
- W2: "what law is there explicitly on the lengths of the arms to the cone setpoints?" (no law
  gives the arm lengths a meaning; do not name them "distance" or "departure" as a ruling)
- W3: "it's a convenient little transformation that we do to make the coordinates perfect so
  that we can measure something like "position". but what the coordinates fundamentally
  represent is gradients of energy."
- W4: "Wouldn't the field basically just determine the diffusion gradient?"
- W5: "we should leave the door open to there being at least some sort of feedback mechanism
  between interior and exterior dynamics"
- W6: "each pixel or node on the lattice grid is itself a cone casting energy onto the cone
  surface and getting some reflected projection back"
- W7: "persuasion is simply in obelisk something like shared contribution to the excitement of
  the same space"
- W8: "seeking a low energy state is actually the tendency towards being WITHIN the cast of a
  cone that is sharing the same space"
- W9: "the further away from the cone all else equal the more work it takes to counteract
  diffusion before the light reaches the surface" (he added that this could explain why what is
  farthest out is loudest)
- W10: "i'm positive that its all gradients all the time. Deacon talks about this extensively"
- W11: "a pulsating envelope that is in some sort of equillibrium until it's very evidently not"
- W12: "consider that the A cone interior is its foundation of energy equivalence and that it
  has that in common with any cone-like pattern observed in expressionspace"
- W13: "expresssionspace says nothign about matter"
- W14 (the bar for anything entering the model): "the bar for inclusion is just whether there's
  a hypothesis and whether that's testable"
- W15 (10 Nov, on the skeleton in section 3): "beautiful. exactly what i had in mind actually.
  now it's just a matter of the literal physics and maths to make it all work."
- W16 (10 Nov): "yeah so i think what is really needed is a rule about the surface, where the
  two fields meet, how they are tied together and things like this."
- W17 (10 Nov, tentative, his own caution kept): "i see this as almost where the cone surface
  exhibiting very little... idk reflection of energy back into the expressionspace? like the
  cone absorbs the energy and gives very little back in return, making the coalition have to do
  more work to exude more energy back onto the space than if the interior had a lot of
  supporting structure. importantly in these terms it matters what level of the A cone we're
  talking about. lower towards material there is more surface area for that energy to either be
  absorbed or reflective. on the more constitutive end less surface area. a potential kicker is
  however that, idk how, but like doing "work" on a region of the cone that is as yet not
  replete with supporting structure may be a catalyst for changing that supporting structure
  somehow. i really do not know how and do not want to make leaps that are quacky"
- W18 (10 Nov): "i was just thinking in terms of less surface area meaning that all else equal a
  light cone (or whatever) must be less departed from it to generate the same reflection of
  energy back into expressionspace. far out "coalitions" or whatever will therefore not
  naturally land on much constitutive "work" being done -- whether that means work being done
  to the constitutive end interior, or work being reflected back into the expressionspace."
- W19 (11 Nov, to this session): "so we're treating the interior and exterior of the A cone as
  two fields meeting at the surface yes?"
- W20 (11 Nov, to this session): "i think, just broadly speaking, the "rule" would be something
  like a tie in to the conservation of energy: whatever energy the cone doesn't reflect, it
  absorbs. and absorbed energy is work that then changes the interior structure"
- W21 (11 Nov, to this session): "almost like there is a threshold beyond which factspace
  becomes combustible"

## 3. The other assistant's skeleton (NOT the owner's words; the owner liked the picture, W15)

Fixed places x = (r_x, h_x, theta_x) outside the cone, each with an intensity u(x,t) >= 0. A
transfer weight K(x,s) = footprint(x,s) * exp(-gamma * d(x,s)) from place x to surface point s.
At each surface point two things meet: Phi_A(s,t), the field sent out by the interior beneath s,
and I(s,t) = sum over x of K(x,s) u(x,t), the combined cast from outside. A "bargain"
F[u] = (c/2) sum u^2 - (1/2) sum_s Phi_A(s) I(s)^2 + T sum u ln u, with du/dt = -grad F, and a
two-way coupling: when I(s) crosses a threshold it enters and changes the interior, shifting
Phi_A. Later in the same conversation the assistant proposed (a) a "pressure balance" at the
surface with three states (I = Phi_A balanced; Phi_A > I interior leads; I > Phi_A exterior
leads and pushes in), (b) a conservation line I + Phi_A = R + T, (c) after W17, the form
reflected = rho * I, absorbed = (1 - rho) * I with rho the supporting structure beneath the
patch, absorbed work raising rho, and (d) "energy caught at a height is proportional to the
surface area there divided by the square of the departure".

## 4. The inventory: what this session found, and its standing

### The spine (everything else rests on these)

- **S1. Two fields meet only at the surface.** The interior's field and the outside's expression
  field touch nowhere else; all the outside knows of the inside it gets at the surface. Basis:
  W19, W6, W15. Standing: the owner's picture; not yet a formal statement.
- **S2. The surface rule: conservation.** At every surface patch, what arrives = what is sent
  back + what is taken in; what is taken in is work that changes the interior's structure.
  Basis: W20, W17. Candidate form: sent back = rho * arriving, taken in = (1 - rho) * arriving,
  rho in [0,1] set by the supporting structure beneath the patch (the form is the other
  assistant's, section 3c). Standing: the owner's rule in words; the form is a candidate.
- **S3. The cast geometry.** Under W1, a place at (r,h) outside the cone sends one arm straight
  down, landing on the surface at height 1 - r, and one straight across, landing at height h.
  Both arms have length d = r + h - 1, equal only because the cone is at 45 degrees. The place
  lights the strip of surface between heights 1 - r and h, in its own direction theta. Each
  surface point receives from a 90 degree wedge (everything higher and farther out). A place
  gets back from exactly the strip it lights. Mirror reflection at the 45 degree surface turns
  "down" into "out" and "across" into "up". Two places share surface only if they have the same
  theta. Standing: checked by arithmetic in this session; partly in Lean already
  (`RightAngleLaw.lean`, as an agent's candidate encoding).
- **S4. The cast rule is the wave equation's solution formula.** If "down" and "across" are the
  two light directions, the right-angle rule is d'Alembert's formula, and on a lattice it is
  exactly phi(i+1,j+1) = phi(i+1,j) + phi(i,j+1) - phi(i,j). Standing: algebra checked.
- **S5. The energy reading of the cone.** With depth below A read as energy and distance across
  as momentum (light speed 1): inside the cone is stored (rest) energy, the surface is light,
  outside is exchange only. Two contributions on the surface add up to something inside, with
  m^2 = 2 E1 E2 (1 - cos angle between them): opposite directions build the most interior, the
  same direction builds none. Basis for W12. Standing: checked against textbook sources; it is a
  reading (an identification), not yet a claim the model makes.
- **S6. The medium between a place and the surface.** Two candidates. (a) Removal: the amount
  arriving falls as exp(-gamma d) (section 3). (b) Smearing, the "two-cast walk": each place
  holds an amount heading down and an amount heading across; each step moves one cell and
  switches direction with chance a; everything arrives after exactly d steps, somewhere inside
  the strip; a = 0 is the right-angle rule exactly. Computed for a = 0.1: at d = 4, 73% lands on
  the two cast points and 27% in the middle half; d = 16, 21% and 52%; d = 64, 0.1% and 84%.
  They differ testably: under removal the total arriving drops with d; under smearing the total
  holds and only the sharpness drops. Standing: (b) computed once; neither adopted.
- **S7. The loop and its threshold.** Each place's emission depends on what comes back from the
  strip it lights: e = g(M e + what the interior sends), with M the overlap of strips (geometry
  only). A pattern switches on when the loop gain passes a threshold set by M's largest
  characteristic value. Computed on 276 cells with two weightings: first pattern has the whole
  plane moving together, centred at half height; second pattern sets the top against the bottom;
  ratio of second to first value 0.251 and 0.595. An unreviewed sketch says opening the door
  into the interior lowers the threshold. Standing: computed once at one size; sketch unchecked.
- **S8. The frame: held far from equilibrium.** Equilibrium is expression diffused to sameness,
  which is apathy. Diffusion needs no force. The cone's field holds expressionspace away from
  equilibrium; staying away takes a steady supply and somewhere for disorder to go. A regularity
  over n units wobbles by about 1/sqrt(n). A pattern lives on a push from outside and ends with
  it; an agent is two linked processes each supplying the other's conditions, with a target of
  its own. Basis: W10, W4, W9; Schrödinger "What Is Life?" and Deacon & García-Valdecasas 2023
  read by an agent (`threadF.md`); Deacon's "Incomplete Nature" was NOT reached.

### What follows (the candidate advances)

- **R1. A ceiling.** Under S2 a patch never sends back more than arrives, so the bargain of
  section 3 (which as written lets intensity grow without limit once the shared payoff beats the
  cost) becomes bounded. Standing: argued, not proved.
- **R2. Soft surface, hard surface.** Where little structure lies beneath a patch, the surface
  takes in most and sends back little, so the outside must work harder there; where structure
  is replete it sends back most. Work taken in at a soft patch changes (builds) the structure
  beneath it, so soft patches are where the interior gets reworked, and they harden. Basis: W17,
  W20; section 3c. Standing: the owner's tentative words plus a candidate form.
- **R3. The narrow constitutive end.** Near A there is little surface. All else equal a place
  must be less departed to get the same return from it, and what is far out lands little work
  there of either kind (taken in or sent back). Basis: W18, W17. Standing: the owner's words;
  not yet derived from S3 and S6. (Under S3 alone a far place at height h still lands its
  across arm at height h, so the claim needs S6 or the surface-area argument to hold.)
- **R4. The loop closes, and the interior has a budget.** Work taken in changes the innards; the
  innards set the field; the field shapes what the outside does; the outside sends energy back.
  The interior gives out field and takes in work. Claimed to have the shape of Deacon's linked
  pair. Standing: inference.
- **R5. Work versus stirring.** Concentrated arrivals can rearrange structure; smeared arrivals
  only stir (warm) it. With S6(b), places near the surface do the restructuring and far places
  mostly stir, however hard they emit. Standing: inference from physics recalled from memory.
- **R6. Combustion.** [W21] Structure holds stored energy (S5). It sits behind a barrier. Past a
  threshold, a piece of structure gives out more than it took to shift it, and the surplus
  shifts its neighbours: a front runs through the interior, stored structure leaves through the
  surface as a surge of expression, and what is left is more settled, with a weaker field.
  Standing: the owner's image plus physics recalled from memory.
- **R7. Where a burn can run.** Energy released near A escapes through the nearby surface (the
  surface-to-volume ratio of a slice at height h is 2*sqrt(2)/(1 - h), unbounded toward A), so a
  burn catches at the wide material end and dies as it climbs toward A. Standing: the ratio is
  arithmetic; the quenching claim is from memory.
- **R8. Preheating.** Smeared energy from far out cannot rearrange structure but lowers the
  barrier, so it makes ignition by a concentrated nearby push easier. Standing: inference.
- **R9. Far out must emit harder to register.** Basis: W9; S6. Standing: supported by the S6(b)
  numbers; not formalised.
- **R10. Charge and discharge.** (New, joins R2 and R6.) Work taken in is stored as structure;
  stored structure past a threshold is combustible; a burn releases it and resets the patch. A
  cycle of slow build and sudden release would be W11's "pulsating envelope". Standing:
  conjecture, untested.
- **R11. The apex and the rim always show outside.** Published results: a cone's tip always
  scatters; a source must vanish at corners and edges to be silent outside. Fine interior detail
  reaches only the near field, coarse detail the far field. Standing: read from papers
  (Elschner & Hu 2016, arXiv 1603.05186; Blåsten 2018, arXiv 1803.10917) for wave problems; the
  carry-over to this model is inference.
- **R12. An order-only test on real records.** From "which came before which" alone one can
  recover a cone structure: dimension estimates near 3, and a signature of one time-like and two
  space-like directions against a random-order baseline. Standing: procedure from the
  literature (`threadC.md`); never run on this model.
- **R13. The bridge.** s^2 = r^2 - (1 - h)^2 = d (d + 2 (1 - h)) links the cast length d to the
  separation already in the Lean (`WedgeLorentz.lean`, `sep`). Standing: algebra checked.
- **R14. Sharing is overlap on the same strip.** Two places affect each other only through
  surface they both light (W7), which under S3 means only places in the same direction theta.
  Standing: follows from S3; the wider reading of W7 ("the same space") is the owner's.

### Tensions to resolve constructively (give the reading under which both sides hold)

- T1. Work taken in BUILDS structure (R2) and a burn CONSUMES structure (R6). One account, two
  regimes? R10 is the proposed join.
- T2. Does opening the door (taking in at the surface) raise or lower the loop's threshold (S7)?
- T3. Section 3's payoff "boosted by Phi_A times I" against conservation (S2): what is the
  conserving version, and does R2 survive it?
- T4. Section 3's "pressure balance" (I against Phi_A) against the owner's rule with rho.
- T5. Near A: "a small area concentrates energy" (section 3) against R3 (far out lands little).
- T6. Removal against smearing (S6): one, the other, or both, and what tells them apart.
- T7. The bargain as a roll-downhill-to-rest functional against S8 (held away from rest).
- T8. W8 ("low energy" = within a shared cast) against S8 (the lowest state is patternless).

### Withdrawn in this session (do not revive)

"A place's cone has an inside"; "each place is both fact and expression"; nesting of cones; any
attribution to the owner of a worry about models that close on themselves (his words: "all the
most profound breakthroughs reveal a paradox"; self-reference is expected); a third option
"lost at the surface".
