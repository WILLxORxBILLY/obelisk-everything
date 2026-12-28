# Turn 23

User node: `c5dcf3e5-88b6-4505-85e6-a721035f7afd`
When: 2026-11-13 05:38 PM CT

## Shown in the chat

### User · `c5dcf3e5-88b6-4505-85e6-a721035f7afd` · 2026-11-13 05:38 PM CT

one more tangent to computational biology and its implications: bioelectricity. Look into Michael Levin's work. delayed gratification in bubble sort algos. single cell goal directedness. memory and cognition without anything other that metabolism!!

### Assistant · `3fcdbe19-a193-4799-803e-45469a8d51dd` · 2026-11-13 05:39 PM CT · text

I’ll trace Levin’s experimental work on bioelectric pattern memory and single-cell problem solving, then examine the bubble-sort/delayed-gratification claim. I’ll distinguish demonstrated biological capabilities from broader claims about cognition, and connect the results to our minimal-rule world models.

### Tool · `a790a1ac-91f2-48b7-8b5f-0d37f66db222` · 2026-11-13 05:39 PM CT

The output of this plugin was redacted.

### Tool · `031ef905-eb32-412e-8496-a4ed466981cd` · 2026-11-13 05:39 PM CT

The output of this plugin was redacted.

### Assistant · `2899d525-482c-452c-b645-87583a2462e6` · 2026-11-13 05:39 PM CT · text

_[empty]_

### Tool · `0eb02b38-fa1f-432e-a5c1-5d8209af52c9` · 2026-11-13 05:39 PM CT

The output of this plugin was redacted.

### Tool · `15591165-9458-419f-8bcb-3c15683d3ec2` · 2026-11-13 05:39 PM CT

The output of this plugin was redacted.

### Assistant · `ecc60c0e-947f-4cf0-9568-1487ac7226d1` · 2026-11-13 05:39 PM CT · text

_[empty]_

### Tool · `8726ce15-5176-4027-9566-d9e2b73577d2` · 2026-11-13 05:39 PM CT

The output of this plugin was redacted.

### Assistant · `e526ec0c-9880-45f6-aa70-cf5a04180a68` · 2026-11-13 05:39 PM CT · thoughts

I’m preparing a response about planarian regeneration and memory, using relevant scientific imagery and emphasizing the distinction between established findings, experimental results, and newer related research.

Planned visual research

### Assistant · `b83a50fa-a057-40c2-842d-a1861bf3677a` · 2026-11-13 05:39 PM CT · text

_[empty]_

### Tool · `6dd54ab4-48a7-4e7b-8797-3111460798b0` · 2026-11-13 05:39 PM CT

The output of this plugin was redacted.

### Assistant · `5f052124-9789-474c-b298-59c85b80bda2` · 2026-11-13 05:40 PM CT · thoughts

Searched 10 websites

### Assistant · `b2880565-08a5-4c12-b326-10263031455a` · 2026-11-13 05:40 PM CT · reasoning_recap

Worked for 1m 50s

### Assistant · `1aa5710f-cb2b-4394-8a2a-c20e21c40d12` · 2026-11-13 05:39 PM CT · text

# Michael Levin: Cognition before brains, memory without neurons, and intelligence emerging from metabolism

**Michael Levin's research may be one of the most important pieces we've been missing in our discussion of bottom-up modeling.**

Wolfram demonstrates that simple computational rules can produce extraordinary complexity. Levin pushes the question further:

**Can systems with no brain, no neurons, no centralized controller, and no explicit representation of their ultimate objective nevertheless exhibit memory, adaptive problem-solving, and goal-directed behavior?**

There is now substantial experimental evidence that biological systems can exhibit several of these capabilities. The more ambitious claim—that they represent a continuous spectrum of cognition extending from cells to human minds—is Levin's research framework, not an established consensus.

Three connections stand out:

1. **Computation can be distributed throughout living matter**, not confined to a nervous system.
2. **Memory can reside in the dynamical state of a system**, rather than in a specialized memory organ or explicit stored instructions.
3. **Collective goals can emerge from interacting components whose individual objectives are much simpler** than the behavior of the whole.

The implications for our proposed minimal-rule social universes are substantial.

## 1. Bioelectricity: The body's information-processing substrate

<row align="start" gap={3}>
  <AsyncImage query="Michael Levin Tufts bioelectric pattern voltage dye fluorescent frog embryo cells developmental bioelectricity research" aspectRatio="4:5" maxWidth="148px"/>
  <box flex="1" gap={1}>
    Living cells maintain electrical potentials across their membranes using ion channels, transporters, and metabolically powered pumps.

    When cells couple through gap junctions, they can exchange electrical and chemical signals. These interactions can coordinate developmental behavior across tissues.

    Levin argues that these networks function as a form of distributed information processing, helping cells achieve large-scale anatomical outcomes. <Cite refs={["turn252016search7","turn252016search4"]}/>
  </box>
</row>

This is not merely a metaphor. Changing electrical signaling can change what anatomical structures regenerate.

### The two-headed planarian experiment

<AsyncImage ref="turn252016image0" aspectRatio="4:3" fit="contain"/>
<caption>Experimental comparison of normal and bioelectrically altered planarian regeneration, reproduced in a 2025 review of non-neural cognition.</caption>

Normally, a planarian flatworm regenerates the correct head-to-tail anatomy after injury.

Levin's laboratory demonstrated that temporarily disrupting electrical communication between cells could cause a worm fragment to regenerate with **two heads**.

Even more strikingly, descendants of the altered body configuration could continue regenerating the two-headed anatomy after subsequent amputations in ordinary water, without repeating the original treatment.

The underlying DNA sequence had not been deliberately rewritten to specify two heads. <Cite ref="turn279725search3"/>

This suggests the existence of a persistent, distributed physiological state governing anatomical outcomes.

The important idea isn't simply that cells communicate electrically.

**It's that a tissue can maintain information about the anatomical configuration it tends to reconstruct, and that this information can be experimentally altered.**

Levin calls this *pattern memory*.

The experiments demonstrate a persistent change in regenerative behavior; the full molecular encoding of that persistence remains an active research question.

## 2. The bubble-sort experiment: Delayed gratification without a planner

This is arguably the most conceptually provocative experiment for our discussion.

In <Link url="https://doi.org/10.1177/10597123241269740" title="Classical sorting algorithms as a model of morphogenesis"/>, Taining Zhang, Adam Goldstein, and Michael Levin modified familiar sorting algorithms.

Instead of a central program controlling an entire array, each element executed a local sorting policy.

They also introduced broken or frozen elements that prevented some operations.

<box border radius="xl" padding={3} gap={2}>
  <text weight="medium">How ordinary bubble sort works</text>
  <text color="secondary" size="xs">Step through a simple sorting operation. Levin's experiment extended conventional sorting by giving elements distributed control and introducing defects.</text>
  <LearningViz type_id="BUBBLE_SORT"/>
</box>

What the researchers found was that a system could temporarily become **less sorted**, then eventually achieve a better configuration.

They quantified this as *delayed gratification*: temporarily moving away from a measurable goal before subsequently approaching it.

Crucially, the elements were not explicitly instructed to perform long-term planning. The behavior arose from the dynamics of local sorting policies interacting with obstacles.

The paper also reported that certain sorting approaches were more robust under defects when implemented through distributed control. <Cite ref="turn880705view0"/>

This is a behavioral criterion, not evidence that an algorithm consciously anticipates future rewards. Indeed, the researchers explicitly caution that accidental backtracking alone doesn't establish adaptive problem-solving.

But it demonstrates something conceptually important:

**A system can display behavior that is usefully characterized at a higher level than the instructions carried by any single component.**

That directly reinforces your earlier intuition about minimizing microscopic rule freedom.

## 3. A single cell can learn—and retain memory across division

This is no longer just Levin's theoretical proposition.

A particularly relevant 2026 study in *Current Biology*, led by Deepa H. Rajan and colleagues, examined the single-celled organism <Entity category="animal" value="Stentor coeruleus" disambig="single-celled ciliate protist"/>.

<AsyncImage query="Stentor coeruleus trumpet shaped single cell organism microscope microscopy" aspectRatio="16:9"/>

*Stentor* contracts when mechanically disturbed. After repeated harmless stimulation, it progressively stops contracting.

This is **habituation**, a basic form of learning.

The researchers found that:

- Calcium signaling and protein phosphorylation contribute to learning and memory.
- Blocking protein synthesis actually accelerated habituation and prolonged retention, contrary to familiar patterns in many animals.
- Some aspects of the habituated state could be transmitted to daughter cells following cell division.

These observations provide direct evidence of learning-like cellular memory without neurons, synapses, or a brain. <Cite refs={["turn279725search0","turn279725search6"]}/>

This result is not from Levin's laboratory, but it independently supports the broader field of basal cognition that Levin advocates.

### Does this mean metabolism alone is sufficient?

Here's the important qualification.

**A cell's ordinary physiological machinery can support memory without a specialized nervous system. But metabolism alone, in the narrow sense of energy-producing reactions, has not been demonstrated to be sufficient for all the claimed capabilities.**

The cell also possesses receptors, membrane potentials, signaling networks, enzymes, regulatory feedback, and changing molecular states.

These mechanisms are what allow experiences to have persistent consequences.

So the strongest defensible statement is:

**Learning and memory can emerge from ordinary cellular physiology rather than requiring specialized neural architecture.**

The notion that all metabolism is inherently cognitive is much more controversial.

## 4. Levin's bigger idea: Cognition as navigation through problem spaces

Levin proposes that cognition should be investigated through the ability to pursue goals in different *problem spaces*.

A human navigates physical and conceptual spaces.

A cell maintains a viable physiological state.

A tissue repairs a damaged anatomical structure.

A developing organism constructs a body.

These need not be the same kind of intelligence, but they may share some organizational principles.

| System | Relevant problem space | Observable goal-like behavior |
|---|---|---|
| Single cell | Physiological states | Maintain viable internal conditions |
| *Stentor* | Stimulus–response states | Adjust responses after repeated stimulation |
| Regenerating tissue | Anatomical configurations | Restore a target morphology after injury |
| Collective cells | Multicellular arrangements | Coordinate growth, differentiation, and repair |
| Organism with a brain | Behavioral and cognitive states | Learn, plan, and pursue extended goals |

This is closely connected to Levin's concept of a **cognitive light cone**: the spatial and temporal extent of the goals a system can effectively pursue.

His hypothesis is that coupling many locally competent units can increase the scale of the goals that become possible. <Cite refs={["turn544910search1","turn252016search0"]}/>

And there's an experimentally interesting illustration: *Anthrobots*, constructed from ordinary human airway cells, self-organize into motile multicellular forms and have demonstrated effects on repair in laboratory neural-tissue preparations. Their assembly was not dictated by an externally inserted genetic control program. <Cite ref="turn279725search5"/>

Again, that is not proof of human-like cognition. It is evidence that biological materials possess capacities for collective reorganization that their ordinary cellular roles do not fully reveal.

## 5. The most important mathematical implication: Memory can be a dynamical attractor

This brings us back to the mathematics of our toy universes.

Imagine each unit contains a very small internal state, such as a voltage \(V_i\). Its evolution depends on its own physiology and its neighbors:

\[
C_i\frac{dV_i}{dt}
=
-I_{\mathrm{ion}}(V_i,\mathbf q_i)
+\sum_jg_{ij}(V_j-V_i)
\]

Here, \(C_i\) is membrane capacitance, \(I_{\mathrm{ion}}\) represents ionic currents governed by internal cellular variables \(\mathbf q_i\), and \(g_{ij}\) is the electrical coupling between cells.

With appropriate nonlinear ion-channel dynamics and feedback, the network may support multiple stable or metastable configurations.

<box border radius="xl" padding={3} gap={2}>
  <text weight="medium">Conceptual attractor landscape</text>
  <svg viewBox="0 0 340 170" width="100%">
    <path d="M12 25 C46 25 48 135 97 135 C148 135 149 49 170 49 C191 49 203 135 250 135 C293 135 300 23 328 23" fill="none" stroke="#0D9488" strokeWidth="3.5" strokeLinecap="round"/>
    <circle cx="97" cy="135" r="7" fill="#0D9488"/>
    <circle cx="250" cy="135" r="7" fill="#D97706"/>
    <circle cx="136" cy="81" r="6" fill="#64748b"/>
    <path d="M136 81 Q122 99 107 123" stroke="#64748b" strokeWidth="1.7" strokeDasharray="4 4" fill="none"/>
    <path d="M107 116 L107 123 L114 120" stroke="#64748b" strokeWidth="1.5" fill="none"/>
    <text x="96" y="155" fill="currentColor" fontSize="11" textAnchor="middle">State A</text>
    <text x="250" y="155" fill="currentColor" fontSize="11" textAnchor="middle">State B</text>
    <text x="171" y="27" fill="currentColor" fontSize="10" textAnchor="middle">Transition barrier</text>
  </svg>
  <caption>Illustrative potential landscape with two attractors. Not a measured bioelectric potential or a literal energy landscape for all cellular networks.</caption>
</box>

A system in one attractor can return toward that configuration after a moderate disturbance.

A sufficiently strong perturbation might switch it into another attractor, where it subsequently remains.

This gives a candidate mechanism for persistent memory:

- The system's state encodes information about its history.
- Feedback helps preserve that state.
- Future behavior depends on which attractor the system occupies.
- A temporary intervention can potentially produce a long-lasting change.

The attractor interpretation is useful, but it is not a complete explanation of the two-headed planarian experiments.

**This is the crucial connection to computational irreducibility:** a microscopic system can contain complicated dynamics, yet its collective behavior may be described by a small number of stable attractors and transitions between them.

## 6. Where Levin and Wolfram converge—and differ

| Question | Wolfram's emphasis | Levin's emphasis |
|---|---|---|
| Can minimal rules produce complexity? | Yes; computational systems provide demonstrations | Yes; local processes generate organized living structures |
| Can higher-level behaviors surprise us? | Computational irreducibility and emergence | Unexpected competencies and adaptive problem-solving |
| Where does memory reside? | Computational state and history | Physiological, bioelectric, biochemical, and multicellular states |
| Why does a system behave toward an outcome? | Consequences of rules and initial conditions | Goal-directed regulation, feedback, adaptation, and evolution |
| What makes higher-level organization possible? | Computational organization and interactions | Coupling, cooperation, shared physiological regulation |

The key difference is that Levin is particularly interested in **the transition from complexity to competency**.

A cellular automaton generating a complicated pattern is one thing.

A system that restores an organized state after unexpected damage is doing something more specific: exhibiting robust regulation around a target condition.

This is why the distinction between *self-organization* and *homeostatic problem-solving* matters.

### A particularly relevant 2026 development

Levin and collaborators published <Link url="https://doi.org/10.1098/rsta.2025.0011" title="Topological constraints on self-organization in locally interacting systems"/> in May 2026.

The paper investigates how graph structure constrains the ability of interacting components to maintain collective order. It uses models including the Potts model and hierarchical networks.

Its significance for our discussion is that **not every arrangement of simple interacting units can sustain the same kind of emergent organization**. The topology and scaling of interactions matter, not just the local rules. <Cite ref="turn880705search0"/>

Another 2025 paper by Manicka and Levin, <Link url="https://doi.org/10.1016/j.xcrp.2025.102865" title="Field-mediated bioelectric basis of morphogenetic prepatterning"/>, investigates how electrostatic-field feedback can enhance complex patterns in bioelectric networks. This is a modeling result connecting local electrical interactions to collective organization. <Cite ref="turn544910search0"/>

These findings bring topology, fields, and bottom-up computation together in a more concrete way than merely comparing organisms with computers.

## 7. What this changes about our proposed research architecture

I would no longer think of the most primitive agent as merely something that obeys a rule.

I would investigate a slightly richer minimal unit:

\[
\boxed{
\text{Unit}
=
\text{State}
+
\text{Local dynamics}
+
\text{Coupling}
+
\text{Energy throughput}
}
\]

Its current state carries information about its history. Its rules determine how that state changes. Coupling allows collective organization. Energy throughput sustains nonequilibrium behavior.

We would not necessarily have to install explicit beliefs, preferences, plans, or higher-level goals.

Instead, the research question becomes whether these properties can arise functionally from the dynamics.

<box gap={2}>
  <box border radius="lg" padding={3} align="center" gap={1}>
    **Minimal local units**
    <text color="secondary" size="xs" textAlign="center">Small internal state · Local feedback · Energy use</text>
  </box>
  <row justify="center"><icon name="arrow-down" color="tertiary"/></row>
  <box background="surface-secondary" radius="lg" padding={3} align="center" gap={1}>
    **Coupled networks**
    <text color="secondary" size="xs" textAlign="center">Communication · Topology · Collective feedback</text>
  </box>
  <row justify="center"><icon name="arrow-down" color="tertiary"/></row>
  <box background="surface-secondary" radius="lg" padding={3} align="center" gap={1}>
    **Emergent attractors and regulation**
    <text color="secondary" size="xs" textAlign="center">Memory · Stability · Recovery · Reorganization</text>
  </box>
  <row justify="center"><icon name="arrow-down" color="tertiary"/></row>
  <box border radius="lg" padding={3} align="center" gap={1}>
    **Measurable competencies**
    <text color="secondary" size="xs" textAlign="center">Adaptive behavior · Collective goals · Error correction</text>
  </box>
</box>

This offers a very concrete experimental agenda: hold local rules constant, vary coupling topology and physiological memory, and measure which collective competencies appear.

It also provides an independent way to investigate the broader sociophysics question. Perhaps some social phenomena are better characterized not as the summation of individual preferences, but as **collective regulatory processes with persistent states, historical memory, and recovery mechanisms**.

That is a hypothesis worth testing, not an automatic analogy between cells and people.

## 8. The deepest implication

I think Levin adds something consequential to the direction we've been exploring:

**The primitive units of a complex system may need neither rich internal intelligence nor explicit representations of collective objectives to support adaptive collective behavior.**

Moreover, the information controlling the collective outcome may reside in the organization's dynamic state rather than its fixed instructions.

That suggests we should distinguish four sources of complexity:

- **Rules:** What local constituents can do.
- **Architecture:** How the constituents are coupled.
- **State and memory:** What the system retains from its history.
- **Environment:** What constraints, energy, and disturbances it encounters.

We should not attribute everything to the complexity of agent-level instructions.

For our proposed world models, I'd now make one research question central:

**How little internal computational sophistication can each unit possess while still supporting collective memory, error correction, persistent goals, and adaptive behavior?**

That's closer to Levin's research program than simply generating intricate cellular automata.

And the most radical possibility is that the emergence of collective competency—not visual complexity alone—could be a measurable bridge between computational biology, social systems, and artificial intelligence.

Which aspect should we investigate more deeply: <FollowUp value="Minimal cognition" query="Investigate the mathematical and experimental minimum requirements for memory, goal-directedness, and adaptive problem-solving without neurons, focusing on metabolic and bioelectric systems."/> or <FollowUp value="Collective intelligence" query="Connect Michael Levin's bioelectric collective intelligence, Wolfram's computational irreducibility, and sociohydrodynamics into a rigorous bottom-up modeling and prediction framework."/>?

Image: `record/images/t023_22.jpg` — With living robots, scientists unlock cells' power to heal

Image: `record/images/t023_23.jpg` — Stentor coeruleus micrograph

Image: `record/images/t023_24.jpg` — Cognition all the way down 2.0: neuroscience beyond neurons in the diverse intelligence era | Synthese | Springer Nature Link

## In the record, not shown

### assistant · `3ab84cf0-c143-4ca4-a091-6776b72bb246` · 2026-11-13 05:39 PM CT · model_editable_context

_[empty]_

### system · `a565138b-f6b2-45e6-8bf2-250cfd0da3c3` · 2026-11-13 05:39 PM CT · text

_[empty]_

### system · `1169b42a-bb23-4c06-8ab3-63617346ef6c` · 2026-11-13 05:39 PM CT · text

_[empty]_

### tool · `45e24390-bcd0-4401-9df0-f4fee229be3c` · 2026-11-13 05:39 PM CT · text

The output of this plugin was redacted.

### tool · `32c6b79d-a5cb-4956-95f3-48701b0c0910` · 2026-11-13 05:39 PM CT · text

The output of this plugin was redacted.

### assistant · `db916db0-40bd-4956-ba37-d41ff31937cf` · 2026-11-13 05:39 PM CT · text

# Michael Levin: Cognition before brains, memory without neurons, and intelligence emerging from metabolism

**Michael Levin's research may be one of the most important pieces we've been missing in our discussion of bottom-up modeling.**

Wolfram demonstrates that simple computational rules can produce extraordinary complexity. Levin pushes the question further:

**Can systems with no brain, no neurons, no centralized controller, and no explicit representation of their ultimate objective nevertheless exhibit memory, adaptive problem-solving, and goal-directed behavior?**

There is now substantial experimental evidence that biological systems can exhibit several of these capabilities. The more ambitious claim—that they represent a continuous spectrum of cognition extending from cells to human minds—is Levin's research framework, not an established consensus.

Three connections stand out:

1. **Computation can be distributed throughout living matter**, not confined to a nervous system.
2. **Memory can reside in the dynamical state of a system**, rather than in a specialized memory organ or explicit stored instructions.
3. **Collective goals can emerge from interacting components whose individual objectives are much simpler** than the behavior of the whole.

The implications for our proposed minimal-rule social universes are substantial.

## 1. Bioelectricity: The body's information-processing substrate

<row align="start" gap={3}>
  <AsyncImage query="Michael Levin Tufts bioelectric pattern voltage dye fluorescent frog embryo cells developmental bioelectricity research" aspectRatio="4:5" maxWidth="148px"/>
  <box flex="1" gap={1}>
    Living cells maintain electrical potentials across their membranes using ion channels, transporters, and metabolically powered pumps.

    When cells couple through gap junctions, they can exchange electrical and chemical signals. These interactions can coordinate developmental behavior across tissues.

    Levin argues that these networks function as a form of distributed information processing, helping cells achieve large-scale anatomical outcomes. <Cite refs={["turn252016search7","turn252016search4"]}/>
  </box>
</row>

This is not merely a metaphor. Changing electrical signaling can change what anatomical structures regenerate.

### The two-headed planarian experiment

<AsyncImage ref="turn252016image0" aspectRatio="4:3" fit="contain"/>
<caption>Experimental comparison of normal and bioelectrically altered planarian regeneration, reproduced in a 2025 review of non-neural cognition.</caption>

Normally, a planarian flatworm regenerates the correct head-to-tail anatomy after injury.

Levin's laboratory demonstrated that temporarily disrupting electrical communication between cells could cause a worm fragment to regenerate with **two heads**.

Even more strikingly, descendants of the altered body configuration could continue regenerating the two-headed anatomy after subsequent amputations in ordinary water, without repeating the original treatment.

The underlying DNA sequence had not been deliberately rewritten to specify two heads. <Cite ref="turn279725search3"/>

This suggests the existence of a persistent, distributed physiological state governing anatomical outcomes.

The important idea isn't simply that cells communicate electrically.

**It's that a tissue can maintain information about the anatomical configuration it tends to reconstruct, and that this information can be experimentally altered.**

Levin calls this *pattern memory*.

The experiments demonstrate a persistent change in regenerative behavior; the full molecular encoding of that persistence remains an active research question.

## 2. The bubble-sort experiment: Delayed gratification without a planner

This is arguably the most conceptually provocative experiment for our discussion.

In <Link url="https://doi.org/10.1177/10597123241269740" title="Classical sorting algorithms as a model of morphogenesis"/>, Taining Zhang, Adam Goldstein, and Michael Levin modified familiar sorting algorithms.

Instead of a central program controlling an entire array, each element executed a local sorting policy.

They also introduced broken or frozen elements that prevented some operations.

<box border radius="xl" padding={3} gap={2}>
  <text weight="medium">How ordinary bubble sort works</text>
  <text color="secondary" size="xs">Step through a simple sorting operation. Levin's experiment extended conventional sorting by giving elements distributed control and introducing defects.</text>
  <LearningViz type_id="BUBBLE_SORT"/>
</box>

What the researchers found was that a system could temporarily become **less sorted**, then eventually achieve a better configuration.

They quantified this as *delayed gratification*: temporarily moving away from a measurable goal before subsequently approaching it.

Crucially, the elements were not explicitly instructed to perform long-term planning. The behavior arose from the dynamics of local sorting policies interacting with obstacles.

The paper also reported that certain sorting approaches were more robust under defects when implemented through distributed control. <Cite ref="turn880705view0"/>

This is a behavioral criterion, not evidence that an algorithm consciously anticipates future rewards. Indeed, the researchers explicitly caution that accidental backtracking alone doesn't establish adaptive problem-solving.

But it demonstrates something conceptually important:

**A system can display behavior that is usefully characterized at a higher level than the instructions carried by any single component.**

That directly reinforces your earlier intuition about minimizing microscopic rule freedom.



### assistant · `508ae812-4884-4338-8bf6-8b04565e3cd5` · 2026-11-13 05:40 PM CT · text

## 3. A single cell can learn—and retain memory across division

This is no longer just Levin's theoretical proposition.

A particularly relevant 2026 study in *Current Biology*, led by Deepa H. Rajan and colleagues, examined the single-celled organism <Entity category="animal" value="Stentor coeruleus" disambig="single-celled ciliate protist"/>.

<AsyncImage query="Stentor coeruleus trumpet shaped single cell organism microscope microscopy" aspectRatio="16:9"/>

*Stentor* contracts when mechanically disturbed. After repeated harmless stimulation, it progressively stops contracting.

This is **habituation**, a basic form of learning.

The researchers found that:

- Calcium signaling and protein phosphorylation contribute to learning and memory.
- Blocking protein synthesis actually accelerated habituation and prolonged retention, contrary to familiar patterns in many animals.
- Some aspects of the habituated state could be transmitted to daughter cells following cell division.

These observations provide direct evidence of learning-like cellular memory without neurons, synapses, or a brain. <Cite refs={["turn279725search0","turn279725search6"]}/>

This result is not from Levin's laboratory, but it independently supports the broader field of basal cognition that Levin advocates.

### Does this mean metabolism alone is sufficient?

Here's the important qualification.

**A cell's ordinary physiological machinery can support memory without a specialized nervous system. But metabolism alone, in the narrow sense of energy-producing reactions, has not been demonstrated to be sufficient for all the claimed capabilities.**

The cell also possesses receptors, membrane potentials, signaling networks, enzymes, regulatory feedback, and changing molecular states.

These mechanisms are what allow experiences to have persistent consequences.

So the strongest defensible statement is:

**Learning and memory can emerge from ordinary cellular physiology rather than requiring specialized neural architecture.**

The notion that all metabolism is inherently cognitive is much more controversial.

## 4. Levin's bigger idea: Cognition as navigation through problem spaces

Levin proposes that cognition should be investigated through the ability to pursue goals in different *problem spaces*.

A human navigates physical and conceptual spaces.

A cell maintains a viable physiological state.

A tissue repairs a damaged anatomical structure.

A developing organism constructs a body.

These need not be the same kind of intelligence, but they may share some organizational principles.

| System | Relevant problem space | Observable goal-like behavior |
|---|---|---|
| Single cell | Physiological states | Maintain viable internal conditions |
| *Stentor* | Stimulus–response states | Adjust responses after repeated stimulation |
| Regenerating tissue | Anatomical configurations | Restore a target morphology after injury |
| Collective cells | Multicellular arrangements | Coordinate growth, differentiation, and repair |
| Organism with a brain | Behavioral and cognitive states | Learn, plan, and pursue extended goals |

This is closely connected to Levin's concept of a **cognitive light cone**: the spatial and temporal extent of the goals a system can effectively pursue.

His hypothesis is that coupling many locally competent units can increase the scale of the goals that become possible. <Cite refs={["turn544910search1","turn252016search0"]}/>

And there's an experimentally interesting illustration: *Anthrobots*, constructed from ordinary human airway cells, self-organize into motile multicellular forms and have demonstrated effects on repair in laboratory neural-tissue preparations. Their assembly was not dictated by an externally inserted genetic control program. <Cite ref="turn279725search5"/>

Again, that is not proof of human-like cognition. It is evidence that biological materials possess capacities for collective reorganization that their ordinary cellular roles do not fully reveal.

## 5. The most important mathematical implication: Memory can be a dynamical attractor

This brings us back to the mathematics of our toy universes.

Imagine each unit contains a very small internal state, such as a voltage \(V_i\). Its evolution depends on its own physiology and its neighbors:

\[
C_i\frac{dV_i}{dt}
=
-I_{\mathrm{ion}}(V_i,\mathbf q_i)
+\sum_jg_{ij}(V_j-V_i)
\]

Here, \(C_i\) is membrane capacitance, \(I_{\mathrm{ion}}\) represents ionic currents governed by internal cellular variables \(\mathbf q_i\), and \(g_{ij}\) is the electrical coupling between cells.

With appropriate nonlinear ion-channel dynamics and feedback, the network may support multiple stable or metastable configurations.

<box border radius="xl" padding={3} gap={2}>
  <text weight="medium">Conceptual attractor landscape</text>
  <svg viewBox="0 0 340 170" width="100%">
    <path d="M12 25 C46 25 48 135 97 135 C148 135 149 49 170 49 C191 49 203 135 250 135 C293 135 300 23 328 23" fill="none" stroke="#0D9488" strokeWidth="3.5" strokeLinecap="round"/>
    <circle cx="97" cy="135" r="7" fill="#0D9488"/>
    <circle cx="250" cy="135" r="7" fill="#D97706"/>
    <circle cx="136" cy="81" r="6" fill="#64748b"/>
    <path d="M136 81 Q122 99 107 123" stroke="#64748b" strokeWidth="1.7" strokeDasharray="4 4" fill="none"/>
    <path d="M107 116 L107 123 L114 120" stroke="#64748b" strokeWidth="1.5" fill="none"/>
    <text x="96" y="155" fill="currentColor" fontSize="11" textAnchor="middle">State A</text>
    <text x="250" y="155" fill="currentColor" fontSize="11" textAnchor="middle">State B</text>
    <text x="171" y="27" fill="currentColor" fontSize="10" textAnchor="middle">Transition barrier</text>
  </svg>
  <caption>Illustrative potential landscape with two attractors. Not a measured bioelectric potential or a literal energy landscape for all cellular networks.</caption>
</box>

A system in one attractor can return toward that configuration after a moderate disturbance.

A sufficiently strong perturbation might switch it into another attractor, where it subsequently remains.

This gives a candidate mechanism for persistent memory:

- The system's state encodes information about its history.
- Feedback helps preserve that state.
- Future behavior depends on which attractor the system occupies.
- A temporary intervention can potentially produce a long-lasting change.

The attractor interpretation is useful, but it is not a complete explanation of the two-headed planarian experiments.

**This is the crucial connection to computational irreducibility:** a microscopic system can contain complicated dynamics, yet its collective behavior may be described by a small number of stable attractors and transitions between them.



### assistant · `3a7def7e-e201-41cf-b6c8-834c47ede8b1` · 2026-11-13 05:40 PM CT · text

## 6. Where Levin and Wolfram converge—and differ

| Question | Wolfram's emphasis | Levin's emphasis |
|---|---|---|
| Can minimal rules produce complexity? | Yes; computational systems provide demonstrations | Yes; local processes generate organized living structures |
| Can higher-level behaviors surprise us? | Computational irreducibility and emergence | Unexpected competencies and adaptive problem-solving |
| Where does memory reside? | Computational state and history | Physiological, bioelectric, biochemical, and multicellular states |
| Why does a system behave toward an outcome? | Consequences of rules and initial conditions | Goal-directed regulation, feedback, adaptation, and evolution |
| What makes higher-level organization possible? | Computational organization and interactions | Coupling, cooperation, shared physiological regulation |

The key difference is that Levin is particularly interested in **the transition from complexity to competency**.

A cellular automaton generating a complicated pattern is one thing.

A system that restores an organized state after unexpected damage is doing something more specific: exhibiting robust regulation around a target condition.

This is why the distinction between *self-organization* and *homeostatic problem-solving* matters.

### A particularly relevant 2026 development

Levin and collaborators published <Link url="https://doi.org/10.1098/rsta.2025.0011" title="Topological constraints on self-organization in locally interacting systems"/> in May 2026.

The paper investigates how graph structure constrains the ability of interacting components to maintain collective order. It uses models including the Potts model and hierarchical networks.

Its significance for our discussion is that **not every arrangement of simple interacting units can sustain the same kind of emergent organization**. The topology and scaling of interactions matter, not just the local rules. <Cite ref="turn880705search0"/>

Another 2025 paper by Manicka and Levin, <Link url="https://doi.org/10.1016/j.xcrp.2025.102865" title="Field-mediated bioelectric basis of morphogenetic prepatterning"/>, investigates how electrostatic-field feedback can enhance complex patterns in bioelectric networks. This is a modeling result connecting local electrical interactions to collective organization. <Cite ref="turn544910search0"/>

These findings bring topology, fields, and bottom-up computation together in a more concrete way than merely comparing organisms with computers.

## 7. What this changes about our proposed research architecture

I would no longer think of the most primitive agent as merely something that obeys a rule.

I would investigate a slightly richer minimal unit:

\[
\boxed{
\text{Unit}
=
\text{State}
+
\text{Local dynamics}
+
\text{Coupling}
+
\text{Energy throughput}
}
\]

Its current state carries information about its history. Its rules determine how that state changes. Coupling allows collective organization. Energy throughput sustains nonequilibrium behavior.

We would not necessarily have to install explicit beliefs, preferences, plans, or higher-level goals.

Instead, the research question becomes whether these properties can arise functionally from the dynamics.

<box gap={2}>
  <box border radius="lg" padding={3} align="center" gap={1}>
    **Minimal local units**
    <text color="secondary" size="xs" textAlign="center">Small internal state · Local feedback · Energy use</text>
  </box>
  <row justify="center"><icon name="arrow-down" color="tertiary"/></row>
  <box background="surface-secondary" radius="lg" padding={3} align="center" gap={1}>
    **Coupled networks**
    <text color="secondary" size="xs" textAlign="center">Communication · Topology · Collective feedback</text>
  </box>
  <row justify="center"><icon name="arrow-down" color="tertiary"/></row>
  <box background="surface-secondary" radius="lg" padding={3} align="center" gap={1}>
    **Emergent attractors and regulation**
    <text color="secondary" size="xs" textAlign="center">Memory · Stability · Recovery · Reorganization</text>
  </box>
  <row justify="center"><icon name="arrow-down" color="tertiary"/></row>
  <box border radius="lg" padding={3} align="center" gap={1}>
    **Measurable competencies**
    <text color="secondary" size="xs" textAlign="center">Adaptive behavior · Collective goals · Error correction</text>
  </box>
</box>

This offers a very concrete experimental agenda: hold local rules constant, vary coupling topology and physiological memory, and measure which collective competencies appear.

It also provides an independent way to investigate the broader sociophysics question. Perhaps some social phenomena are better characterized not as the summation of individual preferences, but as **collective regulatory processes with persistent states, historical memory, and recovery mechanisms**.

That is a hypothesis worth testing, not an automatic analogy between cells and people.

## 8. The deepest implication

I think Levin adds something consequential to the direction we've been exploring:

**The primitive units of a complex system may need neither rich internal intelligence nor explicit representations of collective objectives to support adaptive collective behavior.**

Moreover, the information controlling the collective outcome may reside in the organization's dynamic state rather than its fixed instructions.

That suggests we should distinguish four sources of complexity:

- **Rules:** What local constituents can do.
- **Architecture:** How the constituents are coupled.
- **State and memory:** What the system retains from its history.
- **Environment:** What constraints, energy, and disturbances it encounters.

We should not attribute everything to the complexity of agent-level instructions.

For our proposed world models, I'd now make one research question central:

**How little internal computational sophistication can each unit possess while still supporting collective memory, error correction, persistent goals, and adaptive behavior?**

That's closer to Levin's research program than simply generating intricate cellular automata.

And the most radical possibility is that the emergence of collective competency—not visual complexity alone—could be a measurable bridge between computational biology, social systems, and artificial intelligence.

Which aspect should we investigate more deeply: <FollowUp value="Minimal cognition" query="Investigate the mathematical and experimental minimum requirements for memory, goal-directedness, and adaptive problem-solving without neurons, focusing on metabolic and bioelectric systems."/> or <FollowUp value="Collective intelligence" query="Connect Michael Levin's bioelectric collective intelligence, Wolfram's computational irreducibility, and sociohydrodynamics into a rigorous bottom-up modeling and prediction framework."/>?
