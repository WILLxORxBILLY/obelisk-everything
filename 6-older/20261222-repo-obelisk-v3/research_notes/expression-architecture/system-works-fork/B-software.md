# B. Software and systems engineering: forks on the system / works question

Researcher lens: software and systems engineering. Date 2026-11-26.
Contract followed: forks, then seams. No recommendation. No ranking of poles.

Source marks: `[read]` = I read the primary or a solid secondary text this session.
`[summary]` = search-result summary only. `[memory]` = not checked; do not treat as fact.

Terms used once and defined here:
- **Binding** = tying a general thing to a particular (a value, a version, a machine, a use).
- **Binding time** = the moment that happens: when the thing is built, when it is released, or
  while it runs.
- **Artifact** = the built thing you can copy and install.
- **Closure** = an artifact together with everything it depends on, all the way down.

The founder's example has two poles. In this field they have names. "An installable codebase is
uncolorized" is the *late binding* position. "It will fail if not designed with color in mind" is
the *fit to use* position. The field has not merged them. It has five separate forks, below.

---

## Fork 1. When the particulars get tied on

**Plain name.** Do the particulars go in before the whole is assembled, at the moment it is
assembled, or only while it runs?

This field has three positions, not two. That is the direct answer to "some third arrangement".

**Pole A: tie them in first. The particulars are inputs to the build.**
A holder would say: "A thing with its context left out is not yet a definite thing. Fix every
input, then name the result by its inputs."

**Pole B: build the general thing clean. Tie the particulars on in a separate, later step that
makes a new named whole.**
A holder would say: "The same build must serve every deploy. What varies between deploys never
goes in the code. Joining the two is its own step and gets its own record."

**Pole C: tie them on while it runs.**
A holder would say: "We cannot know the particulars until the moment of use, and we must be able
to change them without rebuilding."

**What each buys and gives up.**

- A buys: the whole is reproducible and self-contained. Two different contexts give two
  different named things that can sit side by side. A gives up: any change to any particular
  makes a new thing and forces every dependent to be rebuilt. You cannot patch in place.
- B buys: one build, many deploys; the build can be published without leaking anything
  particular. B gives up: the build alone is not something that "works". Only build-plus-config
  works, and nothing checks that a given config suits a given build until they meet.
- C buys: fastest change, no rebuild. C gives up: the running thing is no longer described by any
  fixed record. Dead paths stay callable. The number of possible states multiplies.

**Who chose which, and what happened.**

- **A: Nix (Dolstra, de Jonge, Visser, 2004).** Each component is stored under a name that is a
  hash of all its build inputs. Deployment always ships closures, because a set that is not
  closed is not safe to deploy. The authors extend this to whole server set-ups: the server's
  configuration file and keys are themselves components, so a server configuration is
  "self-contained" and can be rolled back. They state what stays outside: mutable state such as
  the databases the server writes. They also state a limit: nothing stops an undeclared
  dependency on something outside the store. `[read]`
  https://edolstra.github.io/pubs/nspfssd-lisa2004-final.pdf
- **A's known price, and a partial retreat.** GNU Guix, which uses the same model, added
  "grafts": a way to swap a fixed library into already-built dependents without rebuilding them,
  because rebuilding everything after one security fix was too slow. A graft breaks the rule that
  the name equals the inputs. `[memory]` (manual page refused the fetch; not verified)
  https://guix.gnu.org/manual/devel/en/html_node/Security-Updates.html
- **A's definition problem.** The Reproducible Builds project defines reproducible as: given the
  same source, environment and instructions, anyone gets "bit-by-bit identical" output. But it
  leaves the list of "relevant attributes" of the environment to whoever makes the claim.
  So A does not remove the question "which particulars count"; it moves it to the claimant.
  `[read]` https://reproducible-builds.org/docs/definition/
- **B: The Twelve-Factor App (Heroku; written about 2011 `[memory]` for the date).** Config is
  whatever is "likely to vary between deploys". It must be strictly separate from code. The test:
  could the codebase be made open source right now with nothing compromised? Then a second page
  gives the order: *build* turns code into a bundle; *release* joins a build with a deploy's
  config; *run* executes a release. Releases are an "append-only ledger"; each has a unique ID and
  cannot be changed, only followed by a new one. Note what this is: the binding step itself
  produces the unedited record. Note also the carve-out: config that does *not* vary between
  deploys (how modules are wired) is to stay in the code. `[read]`
  https://12factor.net/config and https://12factor.net/build-release-run
- **B's critics.** Later practitioners report that environment variables are global state, are
  hard to audit, are untyped strings, and leak. A 2022 retrospective hosted by the CNCF calls the
  factor partly obsolete while still using it for simple values. These are opinion pieces, not
  studies. `[summary]` https://www.cncf.io/blog/2022/04/28/twelve-factor-app-anno-2022/
- **B's long-run cost: the config grows into a second program.** Google's engineers, looking
  back over a decade of Borg (2016), say configuration became the "catch-all" for everything the
  system did not yet do, and that configuration languages drift toward being full programming
  languages. Their words for the result: the kind of "inscrutable" configuration-is-code people
  were trying to avoid by removing hard-coded values in the first place. `[read]`
  https://queue.acm.org/detail.cfm?id=2898444
  The older name for the limit case is the "inner-platform effect" (Papadimoulis, 2006): a system
  made so customizable that it becomes a poor copy of the platform it was built on, and only a
  programmer can change it. `[read]` https://thedailywtf.com/articles/The_Inner-Platform_Effect
- **C: Knight Capital, 1 August 2012.** The SEC's findings: new order-routing code "repurposed" a
  flag that had once switched on an old function ("Power Peg"), unused since 2003 but still
  present and callable. In 2005 a counting function the old code relied on had been moved, and
  the old code was not retested. A technician did not copy the new code to one of eight servers.
  No second person reviewed the deployment and no written procedure required it. On the day, the
  flag reached the eighth server and ran the old code. Staff then removed the new code from the
  seven correct servers, which made those run the old code too. Loss: over $460 million in about
  45 minutes. Every part was "correct" under some configuration; the configuration as deployed
  was described by no record. `[read]` https://www.sec.gov/litigation/admin/2013/34-70694.pdf
- **C's practitioners agree on the cost.** Hodgson's standard article on feature flags (2016-17)
  treats flags as inventory with a carrying cost, warns of a "combinatoric explosion" of states,
  and cites Knight as the cautionary case. `[read]`
  https://martinfowler.com/articles/feature-toggles.html
  Google's SRE workbook says a configuration change is riskier than a code change because one
  option can alter behaviour sharply and often has no tests. `[read]`
  https://sre.google/workbook/configuration-design/
- **A reversal on the unit/whole line: Rust's Cargo, 2023.** A lockfile records the exact
  versions a build used. The old guidance: applications commit their lockfile (bound), libraries
  do not (left unbound, so they are always tested against the newest dependencies). On
  29 August 2023 the Cargo team dropped the distinction and suggested committing it as a starting
  point for everyone. Reasons given: without the record, history could not be bisected and
  contributors got unreliable test runs. They still ask for regular testing against the latest.
  So a community that bound only the applied whole moved toward binding the unit too, and
  kept a separate job to do what unbound units used to do for free. `[read]`
  https://blog.rust-lang.org/2023/08/29/committing-lockfiles/

**How to tell which pole a design is on.** Change one particular (a cited record, an input, an
end use). Ask: does the thing's name or ID change?
- New name for the unit itself: Pole A.
- Unit keeps its name; a new numbered whole is minted: Pole B.
- Nothing is renamed; behaviour just changes: Pole C.

**Is it a true either/or?** No. The field's worked-out hybrid is *staging* (partial evaluation).
A program's inputs are split into those known early ("static") and those known late ("dynamic").
A specializer runs the early part ahead of time and leaves a smaller "residual program" for the
late part. Futamura (1971, in English 1983) showed that doing this to an interpreter gives a
compiled program, and doing it to the specializer gives a compiler. `[read, secondary]`
https://en.wikipedia.org/wiki/Partial_evaluation (Jones, Gomard and Sestoft 1993 is the standard
book; I could not fetch it: `[memory]` for any claim about its contents.)
What the hybrid costs that no pole costs: someone must decide, input by input, which side of the
line it is on, and write the unit so the split is clean. That is exactly the settled tag
`parameterizable` ("fixed and varying parts are separated"). So the hybrid's bill is already
being paid at `formal/`; what it does not settle is *who supplies the fixed part and when*.

**Purpose that forces a pole (stated as conditions, not advice).**
If the whole must be reproducible by a stranger later, A is forced and in-place repair is lost.
If one unit must serve contexts not yet known, B is forced and "the unit works" stops being a
claim anyone can check. If the context can only be known at the moment of use, C is forced and
the fixed record no longer describes what ran.

---

## Fork 2. Who calls whom

**Plain name.** Does the applied whole reach for the fixed things when it wants them, or do the
fixed things hold the frame and call the units?

**Pole A: library.** "The unit is called. It does its work and hands control back. The caller
supplies the context."

**Pole B: framework.** "The frame already knows the shape of the whole. You supply pieces and
the frame decides when to run them."

Fowler (2005) gives the standard statement: with a library your code calls it; with a framework
it calls you, and that inversion is what makes a framework a framework. He quotes Johnson and
Foote on frameworks as "extensible skeletons". `[read]`
https://martinfowler.com/bliki/InversionOfControl.html

**What each buys and gives up.**
- Library buys: units combine freely; any number can sit in one whole. Gives up: every whole must
  rebuild the sequencing and the conventions itself; nothing guarantees two wholes agree.
- Framework buys: the common shape is written once and enforced. Gives up: control over when your
  piece runs, and the ability to live inside a second frame. A piece written for one frame is
  shaped by it.

**Who chose which, and what happened.**
- **Garlan, Allen and Ockerbloom, "Architectural Mismatch" (IEEE Software, Nov 1995).** The
  authors built a design tool (Aesop) from four existing, well-used parts: an object database, a
  user-interface toolkit, an event-broadcast system, and a remote-procedure-call generator. They
  expected to just put them together. It took two years and nearly five person-years to get a
  first prototype, and it was huge and slow. Their diagnosis: each part carried unstated
  assumptions about the whole it would live in. The sharpest: three of the four each assumed it
  held the main loop of control, and the three loops were incompatible. They had to
  reverse-engineer one loop and modify it. Each part worked in isolation and had been reused
  before. `[read]` https://john.cs.olemiss.edu/~hcc/csci555/notes/localcopy/ArchitecturalMismatch.pdf
  The same authors wrote in 2009 that reuse was "still" this hard. `[summary]`
  https://repository.upenn.edu/library_papers/68
- This is the cleanest documented case of the founder's second pole seen from the other side:
  each component was designed with a context in mind, and that is *why* it could not be combined.
  The color was there. It was just not written down, and each part had a different one.

**How to tell.** Find the entry point and the main loop. Ask who owns them. Then ask: can two of
these things be used in one whole without changing either? If yes, library. If no, framework.

**Is it a true either/or?** At any one boundary, yes: one side calls the other. Garlan and
colleagues list hybrids: write each part's assumptions down; build big parts from small
independent ones; add bridging wrappers. Cost of the hybrid that neither pole pays: the
assumptions become a second artifact that must be kept true, and wrappers add a layer whose only
job is to hide a disagreement.

**Purpose that forces a pole.** If many wholes must agree with each other, a frame is forced, and
the units lose independence. If units must stay usable by wholes nobody has thought of, the
library form is forced, and agreement between wholes is no longer guaranteed by anything.

Applied to the two folders: the fork is whether `system/` is the frame that calls expressions
(precedence decides when and how each is used), or a shelf that `works/` reaches into.

---

## Fork 3. Shape the unit for any use, or for the use in hand

**Plain name.** Is a unit designed so that it does not know its use, or so that it fits its use?

**Pole A: keep the unit ignorant of its use.**
"Each unit hides one decision that might change. The use is exactly such a decision."

**Pole B: fit the unit to the use you actually have.**
"You cannot predict the uses. A generality built on a guess costs more than building twice."

**What each buys and gives up.**
- A buys: the unit survives a change of use. A gives up: speed and directness now, and (see
  Fork 4) any claim that the unit works, since "works" needs a use.
- B buys: it works here, soon, simply. B gives up: fitness anywhere else, and often the knowledge
  of *where* else it would fail, because the fit was never written down.

**Who chose which, and what happened.**

- **A, the founding text: Parnas (1972).** He splits the same small program two ways. One follows
  the steps of processing. The other gives each module one design decision to hide. He argues the
  second survives change and that starting from the flowchart is "almost always incorrect". He
  also names the price himself: done naively, the second is "much less efficient", and to get the
  efficiency back you need a tool that writes the code as if modules were separate but assembles
  it another way. That tool is Fork 1's hybrid. `[read]`
  https://wstomv.win.tue.nl/edu/2ip30/references/criteria_for_modularization.pdf
- **A, in networks: Saltzer, Reed and Clark (1984).** Some functions can be done "completely and
  correctly" only with the knowledge of the application at the ends, so the shared lower layer
  should not try. Their example of a fitted function harming a second use: a layer that
  guarantees every bit by resending helps file transfer and damages live voice, which needs
  steady timing more than perfect bits. Then they turn it again: for *stored* voice the answer
  flips. They conclude the argument is "not an absolute rule" and that one must take care to
  identify the ends. `[read]`
  https://web.mit.edu/Saltzer/www/publications/endtoend/endtoend.pdf
- **B: Fowler on YAGNI (2015).** Do not build for a presumed need. He names four costs of doing
  so: build, delay, carry, repair. He states the condition under which the advice holds: the code
  must be cheap to change later (tests, refactoring, continuous delivery); without those, he says
  the practice becomes harmful. `[read]` https://martinfowler.com/bliki/Yagni.html
- **B: Metz, "The Wrong Abstraction" (2016).** Duplication is cheaper than the wrong general
  form. The failure story: a shared form almost fits a new case, so someone adds a parameter and
  a branch, and repeats until nobody understands it. Her repair: copy the general form back into
  each user and delete what that user does not need. `[read]`
  https://sandimetz.com/blog/2016/1/20/the-wrong-abstraction
- **B: Gabriel, "Worse Is Better" (1989-91).** A design that is simple to build and only about
  half right spreads, gets used, and is then improved toward ninety percent; the complete,
  correct design arrives late and needs better machines. `[read]`
  https://www.dreamsongs.com/RiseOfWorseIsBetter.html
- **B failing: Ariane 5, 4 June 1996.** The inertial reference unit was reused from Ariane 4.
  A function that only makes sense on the ground kept running after lift-off, as Ariane 4 had
  required; the Board says it "served no purpose" on Ariane 5. A number tied to sideways speed
  grew about five times faster than on Ariane 4 and overflowed a conversion that had been left
  unguarded on the reasoning that it was physically limited. That reasoning was not recorded in
  the code. Both units shut down. The Board found that Ariane 5 trajectory data had been left out
  of the unit's requirements, so it was never tested against the new flight. The unit was fitted
  to one use and carried into another as if it were general. Board's rule afterward: restrictions
  on use must be made explicit. `[read]` https://www.di.unito.it/~damiani/ariane5rep.html
- **A failing: the inner-platform case (2006)** in Fork 1. A system made general enough for users
  to reshape it needed a programmer to add one field. `[read]`
- **A reversal with numbers: Mozilla, 1998.** Netscape's browser was built inside one firm for
  one product. MacCormack, Rusnak and Baldwin measured it: a change to one file could reach about
  17% of the others. After release as open source in March 1998, the core team rebuilt it in the
  fall "to make it more modular" for outside contributors; the figure fell to about 3%, and file
  count from 2333 to 1508. The authors found no evidence the result worked worse, and conclude
  the tight form had not been required by the job. They also say they cannot tell whether the
  first form came from how the team was organized or from the architects' choice. `[read]`
  https://www.hbs.edu/ris/Publication%20Files/05-016.pdf

**How to tell.** Read the unit's own statement of itself. Does it name the range it was built
for and the uses it excludes? If it names none and has had one user, it is on B while presenting
as A. That is the Ariane position. A second test from Twelve-Factor: could you publish the unit
with nothing particular in it?

**Is it a true either/or?** There is a hybrid: build fitted, generalize on the second or third
real use (the "Rule of Three", `[memory]` for its attribution to Roberts via Fowler). What it
costs that neither pole costs: it needs the unit to be *editable* after it is in use. Fowler says
so directly. A store of things that "aren't edited anymore" removes the condition the hybrid
rests on. In such a store the hybrid turns into: write a second, more general unit and supersede
the first. That is Metz's repair, done by replacement instead of by editing.

**Purpose that forces a pole.** If the point is use in the world now, B is forced, and each unit
silently carries a context. If the point is a stock of units that outlive their first use, A is
forced, and no unit can be said to work until Fork 4 is answered.

---

## Fork 4. Where "it works" is claimed

**Plain name.** Is "works" a property a unit can have, or only a property of a configured whole?

**Pole A: a unit can be shown correct, given a written list of what it assumes.**
"We prove the unit against its specification. The assumptions are listed. Check the list and the
guarantee transfers."

**Pole B: only the assembled whole, in its real setting, can be said to work.**
"A unit's correctness says nothing until it meets its neighbours and its inputs. Test the whole."

**What each buys and gives up.**
- A buys: a guarantee that can be carried to a new whole without redoing it. A gives up:
  everything outside the list. And the list is written by people.
- B buys: a claim about the thing that will actually run. B gives up: transfer. The claim is
  about this whole, in this state, and is void when anything in it changes.

**Who chose which, and what happened.**
- **A at its strongest: the seL4 operating-system kernel.** It has a machine-checked proof that
  the code does what its specification says. The project publishes what the proof assumes and
  does not cover: several hundred lines of assembly, the boot code, correct hardware, memory
  devices that can write behind the processor's back, and timing leaks. `[read]`
  https://sel4.systems/Verification/assumptions.html
  The telling detail: the proof holds for *named configurations*. The project lists them as
  specific configuration files per processor family, and the properties proved differ between
  them. One family has the full set; another has only the code-level proof. Variants are marked
  as still in progress. `[read]`
  https://docs.sel4.systems/projects/sel4/verified-configurations.html
  So even the best-verified unit in the field is verified as a configured thing. "Uncolorized and
  proven" is not a state it has.
- **B stated by an inquiry: Ariane 5.** The Board's recommendations include closed-loop tests of
  the whole with as much real equipment as possible, and the view that software should be
  "assumed to be faulty" until shown otherwise. A 1992 decision had left the real units out of
  the whole-system simulation; the Board says including them could have caught the fault.
  `[read]` (same URL as above)
- **A's leak: Hyrum's Law (Wright, Google).** With enough users, every observable behaviour of a
  unit gets depended on by somebody, whatever the written contract says. So use itself adds to
  the unit's obligations, unrecorded. `[read]` https://www.hyrumslaw.com/
- **Knight (Fork 1)** is a pure B case: seven servers correct, one stale; no unit-level check
  could see it. `[read]`

**How to tell.** Change one setting of the surrounding whole. Ask whether the "works" claim is
still considered standing, or is considered void until redone. Standing: Pole A. Void: Pole B.
A second test: is there a written list of assumptions attached to the unit, and does anything
check the list when the unit is placed?

**Is it a true either/or?** The hybrid is "assume and guarantee": the unit carries its proof and
its assumption list; placing it in a whole means discharging each assumption there. What it
costs that neither pole costs: the assumption list becomes the weakest part and is the one part
nobody proves. Ariane's unguarded number was exactly an assumption that was reasoned about, was
wrong, and was not visible to reviewers.

**Purpose that forces a pole.** If `works/` means "what works, in the system's current state",
that is Pole B's wording, and then nothing upstream can carry the word. If upstream units are
meant to bear weight on their own (the current reading of `foundational/`), that is Pole A, and
it needs an assumption list per unit and something that checks it at placement.

---

## Fork 5. The unedited record: last stage, or base everything reads

**Plain name.** Is the fixed record somewhere things arrive, or the ground everything else is
computed from?

**Pole A: a stage. Things earn their way into the record.**
"A thing is recorded as settled after it has matured. The record is the top of a ladder."

**Pole B: an axis. Everything is in the record from the start; current state is read off it.**
"The record is the only truth. What we call the present state is a view computed from it and can
be thrown away and rebuilt."

**What each buys and gives up.**
- A buys: the record is small and carries standing; being in it means something. A gives up: the
  history of how things got there, and any way to rebuild the present from the record alone.
- B buys: rebuild, audit, "what did we believe on date X". B gives up: being in the record means
  nothing about quality; the meaning of old entries depends on today's reading rules; and
  everything outside that the record once touched cannot be replayed.

**Who chose which, and what happened.**

- **The RFC series does both, and keeps them apart.** This is the most useful finding in this
  lens. Two different properties:
  - *Unedited* is an axis. Once published, a document in the series is "not changed" (RFC 9280,
    2022, section 7.6). That holds for every document: standards, experiments, informational
    notes, April Fools' jokes. A correction is a new document with a new number. `[read]`
    https://www.rfc-editor.org/rfc/rfc9280.txt
  - *Standing* is a stage. RFC 2026 (1996) set a ladder: Proposed, Draft, full Standard, with
    Experimental, Informational and Historic off the ladder. A revised standard must climb again
    from the bottom; the old one is moved to Historic, not edited. `[read]`
    https://www.rfc-editor.org/rfc/rfc2026.txt
  - **The stage half was then cut back.** RFC 6410 (2011) reduced three rungs to two. Reason
    given: very few documents had moved up in the previous decade; most of the working Internet
    ran on documents still at the bottom rung; a required yearly review was not happening and
    nobody was harmed. `[read]` https://www.rfc-editor.org/rfc/rfc6410.txt
  - What this shows: "never edited" and "currently rules" are separable, were separated, and the
    ladder is the part that decayed. The founder's phrase "they are either superseded or they
    rule" is a *standing*, and standing is the part RFC practice keeps outside the document, in
    an index that does change.
- **A with a mutable corner: architecture decision records (Nygard, 2011).** One short file per
  decision: context, decision, status, consequences. If a decision is reversed, the old file is
  kept and marked superseded, with a pointer to its successor. He gives the reason: it is still
  relevant to know it *was* the decision. But the status line is edited in place. So the record
  is unedited except for the one field that says whether it rules. `[read]`
  https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions
- **B: event sourcing (Fowler, 2005).** Every change is stored as an event; present state is
  "purely derivable" from the log and can be discarded and rebuilt. Wrong events are not edited;
  they are reversed by later events and the log replayed. He lists the costs plainly: replay
  re-triggers messages to outside systems unless guarded; anything fetched from outside in the
  past may differ on replay; mixing bug fixes with time-dependent rules gets "very messy"; and
  adding the pattern late is hard, so the choice cannot be put off. `[read]`
  https://martinfowler.com/eaaDev/EventSourcing.html
  Kreps (2013) generalizes this to a whole organization: one ordered log that every system reads
  at its own pace. `[summary]` (original page returned not-found)
  https://engineering.linkedin.com/distributed-systems/log-what-every-software-engineer-should-know-about-real-time-datas-unifying
- **A-shaped by construction: Twelve-Factor releases and lockfiles.** A release is build plus
  config, numbered, never changed. A lockfile is written *after* versions are resolved. In both,
  the unedited record is an *output* of configuring a whole. It sits downstream of the applied
  thing, not upstream. `[read]` (URLs in Fork 1)
- **B at the level of versions: Semantic Versioning.** Rule 3: once a version is released its
  contents must not be modified; any change is a new version. An accidental breaking release is
  fixed by a further release, not by editing. This holds for version 0.0.1 as much as 5.0.0;
  immutability is not a mark of maturity. `[read]` https://semver.org/
- **A store that was editable and stopped: npm, March 2016.** An author removed a small widely
  used package; many builds broke. One week later the registry changed its rule: after 24 hours a
  published version cannot be removed by its author if others depend on it, and a removed version
  number can never be reused. Stated reason: one actor could do wide damage. A public store moved
  toward B after one incident. `[read]`
  https://blog.npmjs.org/post/141905368000/changes-to-npms-unpublish-policy

**How to tell. Three tests.**
1. Can an immature thing be in the record? If no, stage. If yes, axis.
2. Delete everything except the record. Can the present state be rebuilt? If yes, axis.
3. When something is superseded, what gets written? If the old entry is touched (a status line),
   it is a stage with a mutable corner. If only a new entry or an outside index is written, it is
   an axis.

**Is it a true either/or?** No, and the hybrid is the RFC arrangement: an axis for "unedited", a
separate and much smaller mechanism for "rules". What the hybrid costs that neither pole costs:
there are now two things to consult (the text and its standing), they can disagree, and the
standing index is a mutable object that someone must own. That owner is the adjudicator the
founder has deliberately left open. A pure stage hides that role inside "admission". A pure axis
has no such role at all, and so cannot say what rules.

**Purpose that forces a pole.** If the record's job is to be a benchmark things are tested
against, it must be small and carry standing: stage. If its job is to let a later session
rebuild why the present is what it is, everything must be in it from the first germ: axis. The
founder's list for the folder mixes both kinds: verbatim words and a ledger are axis-shaped
(nothing matured into them); "cases where conflict resolved" and prior art used as benchmark are
stage-shaped (they have standing).

---

## Cross-cut: the three arrangements for question 1

Stated without preference, with the case that shows each one's bill.

| Arrangement | Order | Where the unedited record sits | Case | The bill |
|---|---|---|---|---|
| Inputs first | color, then configure | upstream; it is an input | Nix 2004 | rebuild all dependents on any change; Guix grafts as retreat `[memory]` |
| Join as a step | build clean, then color *by* configuring | downstream; the join mints it | Twelve-Factor releases | the unit alone never "works"; config grows into a program (Borg 2016) |
| Record is the base | record first; wholes are views of it | underneath; all else derived | event sourcing 2005 | old entries re-read under new rules; outside world cannot be replayed |

Late binding at run time (Knight) is the fourth, and in it no record describes what ran.

---

## Seams

Each is something this field does not know or disputes, with what would settle it.

1. **Is there any unit that is truly free of its use once it has been used?** Twelve-Factor says
   yes, and gives a test (publishable with nothing particular in it). Hyrum's Law says no: use
   itself adds unwritten obligations. Garlan's parts passed the first test and failed on
   assumptions nobody had written. *Would settle it:* for a body of units, count the breakages
   caused by changes that kept the written contract. Near zero supports the first view.
   I found no such count. Hyrum's Law is offered as an observation, not a measurement.

2. **Can the points of future variation be named in advance?** Parnas's method starts from a
   list of decisions "likely to change". Fowler and Metz hold that the list cannot be trusted;
   Fowler leans on a study where about two in three features failed to improve their target.
   *Would settle it:* take designs with a recorded change-list, wait, and score predicted against
   actual change points. I found no such study in this pass.

3. **Does a proof about a unit ever survive a change of configuration without being redone?**
   seL4 proves named configurations one by one, and proves less for some than others. Whether a
   proof can be made once over a whole family of configurations at tolerable cost is open as far
   as the project's own pages show. *Would settle it:* a published proof parametric in the
   options that today are separate verified configurations.

4. **Do "unedited" and "rules" belong on the same object?** RFCs split them and the ladder half
   decayed (RFC 6410). Decision records keep them together and pay with one editable field. No
   source I read compares the two at small scale, where a separate standing index may cost more
   than it saves. *Would settle it:* error rates for "acted on a superseded record" under each
   scheme. Not found.

5. **Is configuration change more dangerous than unit change, and by how much?** Google's SRE
   workbook asserts it. Knight is one case. I read no rates. *Would settle it:* an incident set
   classified by whether the trigger was a change to a unit or to a binding. Such studies of
   misconfiguration exist `[memory]`; I did not read one and give no figure.

6. **Does structure follow the organization, or the architect?** Conway (1968) argues that
   dividing the work comes before the design exists and already rules out designs; he adds that
   the first design is "almost never" the best, so the division must stay changeable. `[read]`
   https://www.melconway.com/Home/Committees_Paper.html
   The Mozilla study says in 2006 that an empirical demonstration "remains elusive" and cannot
   separate the two causes in its own data. *Why it matters here:* a folder order is a division
   of work fixed before the works exist. *Would settle it:* the same design problem given to
   differently divided teams, structure measured after.

7. **In a record-as-base design, what happens to old entries when the reading rules change?**
   Fowler flags it as messy and gives no general answer. For verbatim human words the question is
   sharper than for bank events: the words stay fixed while what they are taken to mean moves.
   *Would settle it:* a worked system that replays an old log under revised rules and reports
   how often the derived state changed and whether anyone could tell which reading was meant.

8. **Does the staged hybrid (Fork 1) move the fork or dissolve it?** Partial evaluation splits
   early from late inputs cleanly inside one program. Whether that carries over to units made by
   people and models, where "which inputs are early" is itself contested, is not addressed by any
   source I read.

### What I could not read (so that nobody relies on it)

- Leveson and Turner on the Therac-25 (1993): the usual account is that software carried over
  from an earlier machine had been shielded there by hardware locks that the new machine dropped.
  Both copies I tried were scans or refused. `[memory]`. Not used above.
- Baldwin and Clark, *Design Rules* (2000): the distinction between visible rules fixed in
  advance and hidden choices inside a module. Known to me only through the Mozilla paper's
  citation and `[memory]`. Not used as evidence above.
- Kreps, "The Log" (2013): original page not found; `[summary]` only.
- Guix grafts: manual refused the fetch; `[memory]`.
- Jones, Gomard and Sestoft (1993): not fetched; the staging account rests on a secondary page.
- The Twelve-Factor date and authorship (Wiggins, about 2011): `[memory]`.
