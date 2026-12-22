# G. Design theory, engineering practice, and research organized around a purpose

Date 2026-11-26. Lens: how designers, engineers and research organizations have handled the
question "does the general unit meet its particular context before, after, or while it is
assembled into an applied whole?" and what their stated purpose forced.

Contract followed: forks, then seams. No recommendation. No ranking of poles.

## How to read the source marks

- `[read]` I fetched the primary text, or a solid secondary text, and read the passage. Where the
  fetch tool could not parse a PDF, I extracted the text locally and read it directly.
- `[summary]` I have only a search-result summary.
- `[memory]` I did not find it today. Treat as unverified.

Sources not reached today, so their claims are second-hand here: Mankins's 1995 white paper
(I read NASA's later definitions table instead), Arthur 1989 and David 1985 (read through
Puffert's encyclopedia article), Dorst and Cross 2001, Begley and Ellis 2012, Butler 2008,
Contopoulos-Ioannidis 2003, the SEI report on CelsiusTech, Schön 1983.

---

## Fork 1. Is the unit defined by its context, or does it stand behind an interface?

**Plain statement.** Either a thing has no good form apart from the particular situation it must
fit, or a thing can be made well on its own terms and joined to a situation through a boundary.

**Pole A: context defines the problem.** "There is no good unit in general. Good means the
absence of specific misfits with one situation. Until you name the situation you have nothing
to judge by."
- Alexander, *Notes on the Synthesis of Form* (1964). Design is an ensemble of form and
  context. Fit is defined negatively, as the absence of misfits. His examples are concrete: a
  kitchen hard to clean, a front door one cannot find. `[read, via Gabriel 2023, who quotes the
  book at length: https://arxiv.org/pdf/2302.12087]`
- Rittel and Webber (1973). For a "wicked" problem (their word for planning problems with no
  agreed formulation) the information needed to understand the problem depends on one's idea
  for solving it. They say one cannot "first understand, then solve". They name the phased
  systems approach of the military and space programs as the thing that fails here.
  `[read: https://urbanpolicy.net/wp-content/uploads/2015/06/Rittel-Webber_1973_DilemmasInAGeneralTheoryOfPlanning.pdf]`

**Pole B: the unit stands behind an interface.** "A well made thing has an inside and an
outside. If the boundary holds, the inside can be built, tested and replaced without knowing
the whole outside. That is the only way anything complex gets finished."
- Simon, *The Sciences of the Artificial*. An artifact is an interface between an inner and an
  outer environment. `[read, Wikipedia summary only: https://en.wikipedia.org/wiki/The_Sciences_of_the_Artificial]`
- Simon, "The Architecture of Complexity" (1962). Two watchmakers each build watches of 1,000
  parts and are interrupted often. Tempus builds each watch in one piece and loses all his work
  at every interruption. Hora builds stable sub-assemblies of ten. With a one in a hundred
  chance of interruption per part, Tempus takes about four thousand times as long. Simon's
  general claim: in a "nearly decomposable" system the links inside a part are much stronger
  than the links between parts, so parts can be treated as independent to a first
  approximation. `[read: https://faculty.sites.iastate.edu/tesfatsi/archive/tesfatsi/ArchitectureOfComplexity.HSimon1962.pdf]`

**What each buys and gives up.**
- A buys fit. It gives up reuse: a unit shaped by one context has no standing in another. It
  also gives up a stopping point. Rittel and Webber say such problems have no stopping rule.
- B buys finished, stable, reusable parts and survival of interruption. It gives up whatever
  crosses the boundary. Simon's own model only works when cross-links are weak. Where they are
  strong, the part passes its own tests and the whole still fails.

**Who chose which, and what happened.**
- Alexander chose a formal version of B on top of A: list the misfits, then split them by
  computation into independent groups arranged as a tree, and design each group separately.
  He reversed it twice. In "A City is Not a Tree" (1965) he said real structures overlap, and a
  tree forbids any piece of one unit from touching another unit except through the whole. In
  the 1971 preface he said the formal route to independent diagrams was "quite unnecessary",
  that the diagrams can be developed piecemeal out of experience, and that he rejected design
  methods as a field because studying designing apart from practising it was "absurd". He kept
  the diagrams. He dropped the method and the claim of clean independence.
  `[read, quoted in Gabriel 2023, Appendix E: https://arxiv.org/pdf/2302.12087]`
- Gabriel's own finding (2023): he tried to reproduce Alexander's decomposition by program and
  failed, then traced five internal programs in which Alexander himself met errors and
  setbacks. So the reversal followed a failed attempt to compute independence. `[read, same source]`
- Rittel and Webber did not reverse. Their paper is still the standard objection to phased
  planning. `[read]`

**Observable test.** Take one finished unit and ask: can it be judged good or bad with no
situation named? If yes, the design is on B. If the judgement cannot be made until a situation
is given, it is on A. Second test: when two units are joined, do failures appear that neither
unit's own checks could have shown? If often, the cross-links are not weak and B's assumption
does not hold for this material.

**True either/or?** No. Two hybrids exist and each has its own cost.
1. Alexander's later position: units (his "patterns") are built one at a time from experience
   of real situations, and they overlap. Cost that neither pole has: no unit is ever fully
   independent and no unit is ever fully fitted, so there is no clean test for either.
2. Co-evolution. Design researchers report that working designers develop the problem and the
   solution together until an idea bridges them (Dorst and Cross 2001, a study of nine
   industrial designers). `[summary: https://oro.open.ac.uk/3278]` Cost: there is no moment at
   which the problem statement is fixed, so nothing can be handed to someone else as "the
   requirement".

**Bearing on the brief.** The nine settled tags describe one unit with "any system" in view.
That is B's posture held with A's vocabulary (indexable, localizable: able to be tied, not yet
tied). The fork asks whether "able to be tied" can be judged without a tie ever being made.

---

## Fork 2. One common platform bound late to several uses, or a unit built for one use

**Plain statement.** Either build one general base and attach it to each use near the end, or
build for one use from the start.

**Pole A: common platform, late binding.** "Most of the work is the same across uses. Do it
once. Leave the differences as settings that are fixed per customer at the end."

**Pole B: purpose-built.** "The uses pull the design in different directions from the first
day. A base that serves all of them serves none of them well, and the shared part shrinks as
each use asserts itself."

**Who chose which, and what happened.**
- TFX / F-111 (pole A, reversed). In 1961 the US Secretary of Defense ordered one aircraft for
  the Air Force and the Navy. The design with more shared parts won the contract in 1962. The
  Navy version was cancelled in 1968 for weight and performance problems after seven test
  aircraft. Unit cost rose from about 4.5 to 6 million dollars by 1965 and the planned buy was
  cut by more than half. The Air Force version served until the 1990s and did well in the 1991
  Gulf War, with heavy maintenance cost. `[read: https://en.wikipedia.org/wiki/General_Dynamics_F-111_Aardvark]`
- What was salvaged from that failure was components, not the platform: the Navy's next
  fighter (F-14) took the swing wing idea, engines, radar and missile developed for the
  cancelled version. `[read, same source]`
- Air Combat Fighter, early 1970s (pole A, split). Began with a goal of 100 percent shared
  design. Ended as two aircraft with zero shared design, the F-16 and the F/A-18.
  `[read: RAND MG-1225, 2013, Summary p. xviii, https://www.rand.org/pubs/monographs/MG1225.html]`
- Joint Strike Fighter / F-35 (pole A, still running). Goal of 80 percent shared design across
  three variants. RAND (2013): nine years after the formal start, historical joint aircraft
  programs had grown in acquisition cost by 65 percent on average against 24 percent for
  single-service programs. The most a perfect two-service joint program could save in
  acquisition was about 20 percent, less than the extra growth. RAND estimated the joint
  fighter's life-cycle cost at 37 to 65 percent above three separate programs, having started
  16 percent below. RAND also found a recurring 2,000 to 3,000 pound weight penalty whenever a
  land-based design was changed to share a base with a carrier design. `[read, same source]`
  The program head said in March 2016 the variants shared about 20 to 25 percent.
  `[read: https://www.airandspaceforces.com/split-the-line]` The stated original goal of 70 to
  90 percent in his Senate testimony is `[summary]`.
- CelsiusTech Ship System 2000, Sweden, from the mid-1980s (pole A, held). A family of naval
  command systems built as a product line. Each module carries 3,000 to 5,000 parameters set
  per customer. The reused unit is a whole pre-integrated function, so the integration and
  testing are reused too. A strict layered design hides hardware and network from applications.
  `[read: Bass, Clements, Kazman, ch. 15, https://people.ece.ubc.ca/matei/EECE417/BASS/ch15lev1sec3.html]`
  Later systems in the family showed large schedule reductions. `[summary]` Reuse figures of
  70 to 80 percent are `[memory]`.

**What each buys and gives up.**
- A buys doing the common work once and reusing the integration. It gives up fit at the points
  where the uses truly differ. In the aircraft cases the thing lost was either the shared part
  itself (it shrank from 80 or 100 percent to 25 or zero) or a partner (the Navy left).
- B buys fit and a simpler program. It gives up the saving. RAND's ceiling for that saving is
  about 20 percent of acquisition cost in the ideal case.

**Observable test.** Count the requirements on which the intended uses disagree at the
physical or logical boundary of the shared base (carrier landing loads are the aircraft
example). Then look at the trend of the shared fraction over time. If it falls with each
revision, the design is drifting from A to B whatever it is called. In the naval software case
the differences were held in thousands of parameters and the shared fraction did not fall.

**True either/or?** No. The hybrid is shared components without a shared platform (the F-14
route). Cost that neither pole has: integration is paid again for every use, and nothing forces
the components to stay the same across uses over time.

**What the cases do not show.** The aircraft cases all had users who could each veto. The
naval case had one maker deciding for all customers. The cases cannot separate "late binding
fails" from "late binding fails when each context has its own owner".

---

## Fork 3. Where on the ladder the unit first meets its environment, and who carries it there

**Plain statement.** A staged ladder says when a unit must first be tried under conditions like
those of use. The fork is how late that can be, and whether the maker or the user does it.

**The ladder, as written.** NASA's Technology Readiness Levels, conceived in 1974 by Sadin,
formally defined in 1989 with seven levels, extended to nine by Mankins in 1995.
`[read: https://en.wikipedia.org/wiki/Technology_readiness_level]` NASA's definitions table (2010):
`[read: https://www.nasa.gov/wp-content/uploads/2017/12/458490main_trl_definitions.pdf]`

| Level | Short definition | What the table says about context |
|---|---|---|
| 1 | Basic principles observed | none |
| 2 | Concept or application formulated | a practical application is identified but is "speculative" |
| 3 | Proof of concept | analysis places the technology "in an appropriate context" |
| 4 | Component validated in a laboratory | low fidelity; test conditions are defined "relative to the final operating environment" |
| 5 | Component validated in a relevant environment | medium fidelity; run in a "simulated operational environment" with "realistic support elements" |
| 6 | System or subsystem prototype demonstrated | high fidelity prototype under critical environmental conditions |
| 7 | System prototype in an operational environment | the actual environment and platform |
| 8 | Actual system qualified | final configuration |
| 9 | Actual system proven in operation | mission use |

**Answer to the task question.** The component is first tested in a relevant environment at
level 5. Two things follow from the table that a quick reading misses. First, the use is named
at level 2, before any hardware exists. Second, at level 4 the laboratory test conditions are
already defined by reference to the final environment. So on this ladder context is *named*
first, *defines the tests* second, is *simulated* third and is *real* last. It is never absent.
Why level 5 and not earlier: the table gives the mechanism, not a reason. Level 5 is the first
level with other realistic elements attached to the component. Before that there is nothing
for an environment to act on except the bare function. That reading is mine, not a quoted
rationale; Mankins's own text was not reached.

**Comparison with the folder sequence in the brief.** Head agent's sequence: germs,
conceptual, formal, foundational, system, works. On the ladder, "facing a system" is not a late
step. It is present from level 2 as a named use and it tightens at every level. The ladder has
no level at which a fixed record is introduced. The environment is not a stage on the ladder.
It is the thing each stage is measured against, at rising fidelity.

**The well documented gap.**
- Technologies often fail between levels 5 and 7. `[read, Wikipedia TRL page]`
- US General Accounting Office, 1999. Defense research organizations traditionally stopped at
  about level 5. They held about 20 percent of research and development money, spread over
  thousands of projects averaging under a million dollars. Weapon programs held about 79
  percent. So the only way to fund a half-ready technology was to put it inside a program.
  `[read: https://www.govinfo.gov/content/pkg/GAOREPORTS-NSIAD-99-162/html/GAOREPORTS-NSIAD-99-162.htm]`
- Same report, Table 2.1. A helicopter program that took in technologies at levels 3 to 5 had
  101 percent cost growth and 120 percent schedule slip (the report notes other causes too). A
  munition program with technologies at levels 2 to 3 had 88 percent and 62 percent. A
  commercial satellite with its new technology at level 6, and a car with new technologies at
  level 8, had none. `[read, same source]`
- Same report. Leading commercial firms mostly required level 8 before a technology could
  enter a product. Space firms accepted level 6. The product manager could refuse. One car
  maker's vehicle team refused night vision at level 8 because it missed cost targets. One
  firm held back a fuel cell at level 7 or above. `[read, same source]`
- The US defense department adopted a relevant-environment requirement before product
  development in its May 2003 policy. `[read: https://www.gao.gov/products/nsiad-99-162]`

**Pole A: the maker carries the unit all the way to a realistic trial before anyone builds on
it.** "Do not let a whole be assembled from parts that have only worked alone."
- Buys: wholes that meet cost and schedule.
- Gives up: novelty at the moment of use, and some technologies outright. The firms in the
  report shelved working technology. It also needs someone to pay for the middle levels, and
  in the defense case nobody was funded to.

**Pole B: the user pulls the half-ready unit into a real whole, and the whole finishes it.**
"Nothing is learned about fitness for use until there is a use. The applied whole is the only
test rig that matters, and it is the only place the money is."
- Buys: the unit is shaped by real demands, and it gets funded.
- Gives up: the whole's cost and schedule. The program manager must invent and integrate at
  once. The report's phrase is that he must "pull double duty".

**The same fork in software process.**
- The V-model (systems engineering) fixes a description of the users' needs and operating
  environment first, then derives requirements, then design. Every later test must trace back
  to a requirement. `[read: https://en.wikipedia.org/wiki/V-model]`
- Boehm (1988) did not reject that order. He said it is correct when its assumptions hold
  (requirements known and stable) and hazardous when they do not. His spiral model repeats a
  cycle: weigh the stakeholders' aims, compare alternatives, resolve the largest risk, get
  commitment for the next cycle. The amount of up-front fixing is set by risk.
  `[read: https://en.wikipedia.org/wiki/Spiral_model ; the 1988 paper itself was not reachable]`

**Observable test.** Find the first point at which a unit is run with other realistic units
attached, under conditions like use. Then ask who paid for that run and who could refuse the
result. If the maker paid and the user could refuse, the design is on A. If the first such run
happens inside the applied whole, it is on B.

**True either/or?** No. Boehm's hybrid: decide per unit by risk. Cost that neither pole has:
somebody must judge risk for each unit, each cycle. That is a standing act of adjudication,
which the brief says the founder has left open on purpose.

---

## Fork 4. Is the fixed record a stage that mature units arrive at, or an axis every stage reads?

**Plain statement.** Either the unedited record comes after the units mature, as the next step,
or it stands to the side and every step consults it.

**What this field has built, both ways.**

*As an axis (read at every step, written by a separate rule).*
- Architecture decision records. Nygard (2011): each significant decision is a short numbered
  file with context, decision, status and consequences. When a decision is reversed the old
  file is not edited or deleted. It is marked superseded and points to its replacement. Numbers
  are never reused. His reason: a newcomer without the rationale can only accept a past
  decision blindly or reverse it blindly. `[read: https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions]`
  This matches the founder's "either superseded or they rule" closely. In Nygard's scheme the
  log sits beside the code and is consulted at any change, at any level.
- The V-model's statement of needs and operating environment. Written first. Every later
  element must trace to it. `[read, V-model page]`
- The spiral's stakeholder aims, re-read at the start of every cycle. `[read, spiral page]`

*As a stage (a handoff point between two kinds of work).*
- The research-to-program handoff in the GAO report. Technology leaves the research
  organization at level 6 and the program at level 7. Gatekeepers sit at the boundary.
  `[read, GAO 1999]`
- Bush's 1945 scheme as Stokes describes it: basic research, then applied research, then
  development, then production. Each hands to the next. `[read: Stokes, "Completing the Bush
  Model", https://users.dcc.uchile.cl/~cgutierr/cursos/INV/Stokes.pdf]`

**What each buys and gives up.**
- Stage buys a clear order and a clear owner at each step. It gives up early contact. The
  cases above show the cost: the gap between levels 5 and 7, and the translation gap in
  medicine (Fork 5).
- Axis buys early contact for every unit, including the least mature. It gives up the simple
  ordering. An axis cannot be "the folder after foundational", because germs read it too. It
  also raises a question a stage does not: by what rule does something get *into* the record,
  since that rule is no longer "it matured through the stages".

**Who reversed.** US biomedical research ran the stage form for decades and added a body for
the gap in December 2011 (Fork 5c). The US defense department moved the realistic trial
earlier in 2003. Alexander moved from deriving units from a fixed list of requirements to
building them from experience of built things (Fork 1). Each reversal moved contact with the
particular earlier. I found no reversal in the other direction in this field. That is an
observation about what I found, not a ranking: the cases are all ones where use was the
purpose.

**Observable tests.**
1. Can the least mature unit cite the record? If yes, the record is an axis in practice.
2. Does the content of the record change what counts as passing an *earlier* stage? On the
   NASA ladder it does (level 4 tests are defined by the final environment). If yes, axis.
3. Does anything enter the record by a route other than maturing through the stages? The
   brief lists the founder's verbatim words, prior art and cases. None of those matured
   through germs, conceptual, formal. If so, the record is not fed by the sequence, whatever
   position it is drawn in.
4. Is the record ever written to by the applied whole (cases: "times where conflict resolved")?
   If yes, it sits downstream of works as well as upstream, which a linear stage cannot do.

**True either/or?** No. The hybrid is: axis for reading, stage for writing. Everything may
read the record at any time, and a unit's own output may enter it only at a late point.
Cost that neither pole has: two different rules about one folder, and the entry rule becomes a
verdict on the unit. The brief says adjudication between expressions is deliberately open.

---

## Fork 5. What the whole is for, and what that forces

Each sub-fork has the form: if the whole is for X, context is bound at time T, and Y is given
up. Each is tied to an organization that chose X.

### 5a. For understanding. Context bound last, by someone else. Given up: capture of the use.

- Bush, *Science, the Endless Frontier* (1945), chapter 3: basic research is done "without
  thought of practical ends" and is the "pacemaker" of technical progress. Chapter 6: research
  suffers when put in competition with operations. `[read: https://www.govinfo.gov/content/pkg/GOVPUB-PR32_400-e7966ee70a4f7b47f862431c9776f727/html/GOVPUB-PR32_400-e7966ee70a4f7b47f862431c9776f727.htm]`
  The sharper line that applied research always drives out pure is attributed to Bush by
  Stokes; I did not find it in the part of the report I read. `[read in Stokes; unverified in Bush]`
- What was lived with. In medicine: of 101 papers from 1979 to 1983 in top basic science
  journals that clearly promised a clinical application, 27 had reached a published randomized
  trial by 2003, five were licensed, one was in wide use. Involvement of industry in the
  original paper was the strongest predictor of later clinical testing.
  `[summary of Contopoulos-Ioannidis et al. 2003: https://pubmed.ncbi.nlm.nih.gov/12731504/]`
  The head of the US National Institutes of Health wrote in 2011 that target to approval took
  about 13 years with a failure rate above 95 percent. `[summary: https://www.nih.gov/sites/default/files/about-nih/nih-director/articles/collins/reengineering-translational-science.pdf]`
  An industrial laboratory reported confirming 6 of 53 landmark preclinical studies.
  `[summary of Begley and Ellis 2012: https://pubmed.ncbi.nlm.nih.gov/22460880/]`
- Stokes's point about what was lost: the third element of Bush's vision, that the nation
  funding the basic science would capture the technical return, came into question.
  `[read, Stokes]`
- What this pole kept. Critics of the later shift toward translation point to drugs that came
  from basic research with no use in view. `[read: https://en.wikipedia.org/wiki/Translational_research]`

### 5b. For one named system. Context bound from the first day. Given up: what that system does not want.

- Bell Laboratories served the Bell telephone system. Devices had to last decades in the
  network. The laboratory developed most of the underlying technology for the integrated
  circuit and did not pursue it. Its head of electronic technology judged that reliability
  would fall as components per chip rose, stopped work on large-scale integration in the early
  1960s, and declined metal-oxide devices in 1961 though the laboratory had pioneered them.
  Outsiders proved the yield argument wrong. A colleague estimated the cost at two or three
  years. The article adds that his earlier correct calls (silicon in 1955) meant his view went
  unchallenged. `[read: https://spectrum.ieee.org/how-bell-labs-missed-the-microchip]`
- Bought: decades of devices that fit their context exactly. Given up: the thing the context
  had no need for. Also given up, on this account: internal challenge to a conviction that had
  been right before.

### 5c. For a stated mission with a novel use. Context bound at program start by one empowered person. Given up: understanding as a goal, and the last step to users.

- The defense research agency's model. Heilmeier's questions (he directed the agency 1975 to
  1977) are asked before work starts: what are you trying to do, in plain words; how is it done
  now; what is new; who cares; risks; cost; time; and what are the mid-term and final "exams".
  `[read: https://www.darpa.mil/about/heilmeier-catechism]`
- Azoulay, Fuchs, Goldstein and Kearney (2018). The model fits mission-motivated work on a
  young technology where the path to users is blocked. It does not fit work whose sub-goals
  cannot be measured; they name "blue sky" research and the goal of understanding the brain.
  They place it outside Pasteur's quadrant (defined in 5f) because fundamental understanding
  is not itself a goal. They report that formal evaluation is close to impossible, since
  results are rare and far apart. And they report that handing results to users remains a
  major problem: the energy agency's dedicated team for this was judged by a national academy
  committee in 2017 to need reconceiving. `[read: https://www.nber.org/papers/w24674.pdf]`
- US medicine moved part way to this pole. The National Center for Advancing Translational
  Sciences was established on 23 December 2011. `[read, Translational research page]`

### 5d. For a product people buy. Context bound late, and only to finished units. Given up: being first, and some working technology.

- The commercial firms in the GAO report (Fork 3). Level 8 before a product may use it. The
  product owner may refuse. Technologies that work are shelved when they miss cost.
  `[read, GAO 1999]`

### 5e. For several users at once. Context bound early to all of them together. Given up: either the shared part or one of the users.

- The joint aircraft programs (Fork 2). `[read, RAND 2013]`

### 5f. For understanding and use together. Context shapes the question from the start. Given up: disputed.

- Stokes (1997). Two separate questions: is the work a quest for fundamental understanding,
  and does it have considerations of use? Bohr yes and no. Edison no and yes. Pasteur yes and
  yes. Stokes says the mature Pasteur never did a study that was not applied while he remade a
  field of science. His rival picture to the linear model is two "loosely coupled"
  trajectories, understanding and know-how, each sometimes strongly influencing the other in
  either direction. `[read, Stokes]`
- The cost is where the field disagrees. Bush's side says use pressure displaces the pure
  work. Stokes names no cost. A later commentator notes Stokes did not tell everyone to aim
  for that quadrant. `[summary: https://www.cmu.edu/dietrich/psychology/pdf/klahr/learning-sciences-research-and-pasteurs-quadrant.pdf]`
  Azoulay and co-authors found the energy mission agency's awards produced patents at a higher
  rate and publications at the same or a higher rate than comparable awards. `[read, NBER w24674]`
  That is one data point against the displacement claim, in one agency.

**Observable test for which purpose a design is actually on.** Ask what counts as an exam, who
sets it, and when. No exam named: 5a. Exam is "does the one system accept it": 5b. Exam set at
the start by a person with authority to stop the work: 5c. Exam is "will the product owner
take it": 5d. Several owners each with a veto: 5e.

**True either/or?** The purposes can be mixed inside one organization only by giving different
parts different purposes. Bell had research, systems engineering and development groups
`[memory]`. The cost of that mix is the handoff between the parts, which is Fork 3 again.

---

## Fork 6. The founder's own example: a model in an abstract space, use in ordinary space and time

**Plain statement.** Either the abstract model is built freely and its fit to the world is
found afterward, or the mathematics is chosen and changed to fit what is measured, or the
concepts are nothing more than the measuring operations.

**Pole A: build freely; the fit is found, and is unexplained.**
- Wigner (1960). Mathematical concepts are invented for skilful manipulation and elegance, not
  to describe the world. Physics then picks from that stock. Complex numbers are not suggested
  by experience, yet quantum mechanics needs a complex Hilbert space almost by necessity. He
  says we do not understand why this works, calls it a gift we neither understand nor deserve,
  and draws the consequence: accurate prediction may not show that a theory is true or the
  only one. `[read: https://math.dartmouth.edu/~matc/MathDrama/reading/Wigner.html]`
- Buys: the full power of structures nobody would have built for the application. Gives up:
  any account of why the bridge holds, and so any assurance of where it will stop holding.

**Pole B: the fit is made, by selection.**
- Hamming (1980). Four partial explanations. We see what we look for. We select the kind of
  mathematics to fit: scalars failed for forces, so vectors, then tensors. Science answers few
  questions. Evolution shaped our thinking. His own coding work uses arithmetic in which one
  plus one is zero, so the same mathematics does not work everywhere. His verdict: the four
  together are not enough. `[read: https://math.dartmouth.edu/~matc/MathDrama/reading/Hamming.html]`
- Box: every model is an approximation; the live question is whether it is useful.
  `[read, summary page only: https://en.wikipedia.org/wiki/All_models_are_wrong]`
- Buys: an explanation of the bridge and a habit of changing the model when it misfits. Gives
  up: generality, and by Hamming's own admission the explanation is incomplete.

**Pole C: the concept is the operation.**
- Bridgman (1927). A concept means no more than the set of operations by which it is measured.
  Length by ruler, by light travel time and by microscope are strictly different concepts.
  Critics: this splits science into endless concepts (Hempel); meaning is more than a
  measuring method; Einstein rejected the demand. What survives, per Chang: grounding in
  operations is a sound way to *extend* a concept into a new domain.
  `[read: https://plato.stanford.edu/entries/operationalism/]`
- Buys: every term is tied to something done in ordinary space and time. Gives up: unity. The
  abstract model as one object disappears.

**Observable test.** When the model and a measurement disagree, what changes? Under A, nothing
in the model's construction rules; one looks for a different application. Under B, the
mathematics. Under C, there was never a model apart from the measurement.

**True either/or?** Working physics is a hybrid: abstract structure plus stated rules linking
some of its terms to operations. Cost that neither A nor C has: the linking rules are a third
thing that belongs to neither the model nor the laboratory, and somebody has to own them.
In the brief's terms that third thing is neither a unit nor a work.

---

## Fork 7. What makes a founding choice last

**Plain statement.** Either a choice lasts because it is costly to undo, or it lasts because
its stated reason still holds. These come apart, and the evidence on the first is disputed.

**Pole A: durability comes from coupling.**
- David (1985) and Arthur (1989), as reported by Puffert. A standard locks in when three
  things hold: parts that must match each other, growing returns to using the common choice,
  and investment that is hard to reverse. Small early events can then decide the outcome, and
  an inferior one is possible. `[read: https://eh.net/encyclopedia/path-dependence/]`
- Rittel and Webber: every implemented solution to a planning problem leaves traces that
  cannot be undone. `[read]`
- Buys: a choice that stays put without anyone defending it. Gives up: any link between
  lasting and being right.

**Pole B: durability comes from merit that can be checked.**
- Liebowitz and Margolis (1990; 1996). The claim that a better keyboard lost rests on a 1944
  navy study run by the rival layout's own patent holder, with uneven scoring. A mid-1950s
  government study found retraining never paid back. Later studies found differences of a few
  percent. Their conclusion: the standard lasted because no rival was enough better.
  `[read: https://reason.com/1996/06/01/typing-errors/]`
- Buys: lasting choices are good ones. Gives up: nothing, if true. Puffert says it is not
  settled: an independent estimate still puts the rival about 10 percent better, and proponents
  reply that the cases turn on limited foresight, which the critics' test excludes. `[read, Puffert]`

**Practices built on each reading.**
- Sort decisions by reversibility. A 2015 shareholder letter separates one-way doors (decide
  slowly) from two-way doors (decide fast). It says large organizations wrongly use the slow
  process on reversible choices and get slowness and less invention.
  `[read: https://www.sec.gov/Archives/edgar/data/1018724/000119312516530910/d168744dex991.htm]`
- Record the reason with the choice (Nygard, Fork 4). The record is what lets a later person
  tell "the reason still holds" from "nobody remembers". `[read]`
- Chesterton (1929): do not remove a fence until you know why it was put up.
  `[read: https://en.wikipedia.org/wiki/Wikipedia:Chesterton%27s_fence]`

**Evidence on conviction itself.**
- Staw (1976). Students who were personally responsible for an initial decision that went
  badly committed the most further resources to it. `[read, summary page: https://en.wikipedia.org/wiki/Escalation_of_commitment]`
- Bell Laboratories (5b). A conviction grounded in purpose and reinforced by past success went
  unchallenged while wrong. `[read]`
- Alexander. A founding method publicly rejected by its author seven years on, after his own
  attempts to make it work failed. The field built on the method carried on without him.
  `[read, Gabriel]`

**Observable test.** When the choice is challenged, what is the defence? "It would cost too
much to change" is A. "The stated reason still holds, and here it is" is B. If no reason was
recorded the test cannot be run, and the choice is on A by default.

**True either/or?** No. The hybrid is a choice made deliberately hard to reverse *and* recorded
with its reason and with the conditions under which it should be reopened. Cost that neither
pole has: the reopening conditions must be written at the moment of least knowledge, and
writing them invites the relitigation the lock was meant to prevent.

**Bearing on the founder's phrase.** "Humility plus conviction on purpose" as the basis for
holding a choice "in perpetuity" is a B claim (the reason is the purpose). The cases show both
outcomes for conviction on purpose: decades of fit (Bell's network) and a missed technology
(same laboratory, same conviction). This field has no measure that tells the two apart in
advance. See seam 6.

---

## Seams

Each is stated so that one could say what evidence would settle it.

1. **Why level 5.** The ladder puts the first relevant-environment test at level 5, and I can
   report what happens there but not a sourced reason for that placement. Settled by: Mankins
   (1995) or Sadin's earlier papers stating the rationale; or a comparison of programs that
   ran environment tests at level 3 or 4 against ones that waited.

2. **Does late binding fail, or does late binding with many owners fail?** The aircraft cases
   (many owners with vetoes) lost their shared base. The naval software case (one owner) kept
   it. Settled by: a shared-platform program with several independent owners that held its
   shared fraction, or a single-owner product line that lost it. I did not find either.

3. **Stage or axis has no accepted test in this field.** Engineers draw requirements as the
   first stage and also trace every later step to them, without saying which they mean.
   Settled, for a given design, by tests 1 to 4 in Fork 4. Not settled in general: nobody
   appears to have compared outcomes of a record kept as a handoff against one kept as a
   standing reference.

4. **Does use pressure drive out understanding?** Bush's side says yes. Stokes's cases say no.
   One agency's patent and publication counts say no. Settled by: matched comparison, over
   decades, of fundamental results from use-inspired and use-free programs. Azoulay and
   co-authors say such evaluation is close to impossible because the results that matter are
   rare.

5. **Is the bridge from abstract model to ordinary space found or built?** Wigner says it is
   unexplained. Hamming says selection explains part and admits the rest is open. Settled by:
   nothing currently proposed. A narrower version can be settled for one model: list which of
   its terms have a stated measuring operation and which do not, and watch which kind fails
   first in application.

6. **Is path dependence real when the losing option was truly better?** Liebowitz and Margolis
   say no clear case exists. Puffert says the question turns on foresight and that the overall
   importance cannot yet be assessed. Settled by: one well-measured case where the rejected
   option was better, known to be better at the time, and affordable to switch to.

7. **What separates a durable conviction from an escalated one, before the outcome is known?**
   Staw shows responsibility for a choice raises further commitment to it when it fails. The
   Bell case shows purpose-grounded conviction doing harm. No source found gives a forward
   test. Settled by: studies of founding choices recorded with reasons and reopening
   conditions, followed long enough to compare with ones recorded without.

8. **Whether problems of this kind are "wicked" in Rittel and Webber's sense.** Their argument
   that application cannot come after was made for social planning, where every attempt
   leaves traces. They explicitly exempt mathematics, chess and mechanical design, where runs
   can be repeated without penalty. A research repository has features of both: text can be
   re-run, founding choices cannot. Settled by: checking, for this design, which decisions
   leave traces that cannot be undone.

9. **Applied mathematics: pure mathematics plus an application, or a separate activity?** I
   did not reach good sources. Box's line and Hamming's second point lean toward "separate".
   Wigner leans toward "the same stock, drawn on". Unsourced beyond that. Settled by: reading
   the modelling literature directly; not done here.

10. **Source conflicts found today.** NASA's 2010 table labels level 6 "operational
    environment" in the short definition and "relevant environment" in the description; other
    listings say "relevant" for level 6. The GAO table's layout is jumbled in the public text;
    the helicopter figures (101, 120) appear only in the table and the munition figures (88,
    62) appear in table and text. A search summary swapped them. I used the report's own text.
