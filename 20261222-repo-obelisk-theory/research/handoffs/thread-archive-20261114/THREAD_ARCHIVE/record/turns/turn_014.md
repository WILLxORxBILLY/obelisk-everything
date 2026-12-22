# Turn 14

User node: `a8f7e983-1166-464d-9fb3-295f403c6b31`
When: 2026-11-13 02:05 PM CT

## Shown in the chat

### User · `a8f7e983-1166-464d-9fb3-295f403c6b31` · 2026-11-13 02:05 PM CT

okay but there's this emergent math school called non-invertible symmetries that to my understanding kind of allow classical geometry to port across fields in a way? not saying that right but help me out

### Assistant · `af118b52-07de-40e4-84ac-5a50ec5038cd` · 2026-11-13 02:06 PM CT · text

I’ll check the recent non-invertible symmetry literature and connect it to your portable-universe idea, distinguishing what can transfer between theories from what can remain invariant.

### Assistant · `da4daf8c-3a0a-4237-9cfd-ac9b1dacb475` · 2026-11-13 02:06 PM CT · text

_[empty]_

### Tool · `0a97902c-70dd-4ce0-8a5b-59f346cc3a46` · 2026-11-13 02:06 PM CT

The output of this plugin was redacted.

### Tool · `dd61e003-bef6-4801-86fe-f1978ab9ee75` · 2026-11-13 02:06 PM CT

The output of this plugin was redacted.

### Assistant · `cc730b22-9464-4b4e-801c-9a6af744b640` · 2026-11-13 02:06 PM CT · text

_[empty]_

### Tool · `76cf248b-f958-4e1f-96ba-9025471d03dc` · 2026-11-13 02:06 PM CT

The output of this plugin was redacted.

### Assistant · `88cf88ab-a22f-4ced-bacb-ca7a94b2caf1` · 2026-11-13 02:06 PM CT · thoughts

I’m checking recent work on Maxwell theory and categorical symmetries. The key distinction is that noninvertible defects transport observables and constraints, not coordinates themselves; lattice implementations remain separate from continuum structure.

I’m aiming for a concise but substantial answer with examples and current scholarship. I’ll affirm the intuition while separating geometric portability from defect-based transport, and I’ll use a simple conceptual diagram if it helps.

Clarified and refined the explanation of categorical portability

### Assistant · `1c867871-8a84-44a6-b07c-08eeae34c62a` · 2026-11-13 02:06 PM CT · thoughts

Searched 12 websites

### Assistant · `829dae98-36fd-4e0c-975b-94654c7a2785` · 2026-11-13 02:06 PM CT · reasoning_recap

Worked for 44s

### Assistant · `cd2a8b5c-804e-4f1f-ad18-7a52ee0d1836` · 2026-11-13 02:06 PM CT · text

**Yes—you're pointing toward one of the more consequential developments in modern mathematical physics.** And I think it meaningfully changes how we should think about your portable toy universe.

Your intuition is close, but the key is not that non-invertible symmetries let *classical geometry* move freely between fields.

It's that **different quantum field theories can be related by mathematical structures that preserve certain relationships and observables, even when the transformations are not reversible.**

That is considerably more general than ordinary symmetry.

## 1. What makes non-invertible symmetry so different?

Traditionally, a symmetry is a reversible operation.

Rotate a square 90 degrees, then rotate it back. You recover the original square.

Mathematically:

\[
g^{-1}g=1
\]

But modern quantum field theory recognizes symmetry-like structures that **do not possess such inverses**.

A famous example comes from the two-dimensional Ising model. Its Kramers–Wannier duality defect satisfies:

\[
\boxed{\mathcal D\otimes\mathcal D
=\mathbf 1\oplus\eta}
\]

Here:

- \(\mathcal D\) is a duality defect.
- \(\mathbf 1\) is the identity defect.
- \(\eta\) represents the ordinary spin-flip symmetry.
- \(\oplus\) means the composition contains multiple sectors.

Applying the duality defect twice doesn't simply return the identity. It produces a richer structure.

This is one reason ordinary group theory is insufficient and **fusion categories and higher categories** become important. <Cite refs={["turn648302search0","turn648302search2"]}/>

## 2. Why this is relevant to your universe

Previously, we described your portable universe using three ingredients:

- A lattice or geometric substrate.
- Gauge connections relating local descriptions.
- Transformations preserving physical invariants.

Non-invertible symmetry introduces a fourth idea: **topological interfaces between different theories.**

<box border radius="xl" padding={3} gap={2}>
  <grid columns={2} gap={2}>
    <grid-item>
      <box background="surface-secondary" radius="lg" padding={3} align="center" justify="center" height="100%" gap={1}>
        **Theory A**
        <text color="secondary" size="xs" textAlign="center">Fields, geometry, dynamics</text>
      </box>
    </grid-item>
    <grid-item>
      <box background="surface-secondary" radius="lg" padding={3} align="center" justify="center" height="100%" gap={1}>
        **Theory B**
        <text color="secondary" size="xs" textAlign="center">Different variables or formulation</text>
      </box>
    </grid-item>
  </grid>
  <row justify="center" align="center" gap={2}>
    <icon name="arrow-down-left" color="tertiary"/>
    <box border radius="md" padding={2} align="center" gap={1} flex="1">
      **Topological interface**
      <text color="secondary" size="xs" textAlign="center">Relates operators and selected physical structures</text>
    </box>
    <icon name="arrow-down-right" color="tertiary"/>
  </row>
  <box background="rgba(13,148,136,0.07)" radius="lg" padding={3} gap={1} align="center">
    **Shared mathematical information**
    <text size="xs" color="secondary" textAlign="center">Symmetry constraints · Operator relationships · Topological data</text>
  </box>
  <caption>Theories may be related by an interface without being identical or fully recoverable from one another.</caption>
</box>

A topological interface can sometimes be moved through spacetime without changing relevant correlation functions, provided it does not cross operator insertions or other obstructions.

The remarkable point is that an interface may connect different descriptions or even distinct theories without providing an invertible equivalence.

In 2024, researchers developed a systematic framework for these connections in two-dimensional quantum field theory, using generalized gauging, interfaces, and fusion categories. <Cite ref="turn648302search2"/>

## 3. The connection to electromagnetism is real

This is particularly relevant because **Maxwell theory itself has non-invertible symmetry structures**.

Ordinary source-free Maxwell theory possesses electric–magnetic duality, which relates electromagnetic field strengths and their Hodge duals:

\[
F\longleftrightarrow \star F
\]

In four-dimensional Lorentzian spacetime, the Hodge star maps electromagnetic 2-forms back into 2-forms.

But newer research shows that when one also considers gauging, topological defects, and the theory's extended operators, a richer non-invertible structure emerges.

Three particularly relevant results:

<box gap={3}>
  <box gap={1}>
    **2022 — Non-invertible duality in 3+1 dimensions**

    <text color="secondary" size="xs">Choi, Córdova, Hsin, Lam and Shao</text>

    Demonstrated duality defects in Maxwell theory in both continuum and lattice formulations.

    <Link url="https://doi.org/10.1103/PhysRevD.105.125016" title="Read the paper"/>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **2025 — Non-invertible electromagnetic self-duality**

    <text color="secondary" size="xs">Elise Paznokas</text>

    Constructed non-invertible SO(2) symmetry structures in four-dimensional Maxwell theory using continuous gauging and a symmetry topological field theory.

    <Link url="https://doi.org/10.1007/JHEP06(2025)014" title="Read the paper"/>
  </box>
  <divider color="subtle"/>
  <box gap={1}>
    **2026 — Higher structure of non-invertible symmetries**

    <text color="secondary" size="xs">Seolhwa Kim, Orr Sela and Zhengdi Sun</text>

    Investigated not just individual defects and fusion rules, but the higher structure of networks of defects, including non-invertible duality and triality structures in four-dimensional Maxwell theory.

    <Link url="https://doi.org/10.1007/JHEP05(2026)120" title="Read the paper"/>
  </box>
</box>

The last paper is especially relevant to your question: it concerns how networks of transformations fit together consistently, rather than merely identifying a symmetry operation. <Cite refs={["turn786845search9","turn786845search2","turn786845search1"]}/>

## 4. The bigger breakthrough: perhaps your portable unit shouldn't be a lattice at all

Here is where I would revise our previous architecture.

A lattice is an excellent *computational representation* of a universe.

But it may not be the correct fundamental object to make portable.

Instead, consider representing the universe as an object in a mathematical category, with relationships between theories represented by morphisms or more general interfaces.

Then:

| Original concept | More general formulation |
|---|---|
| Lattice | One representation of an underlying theory |
| Gauge transformation | Equivalence between local field descriptions |
| Non-invertible interface | Potentially non-reversible relationship between theories |
| Fusion category | Rules for composing defects and transformations |
| Symmetry TQFT (SymTFT) | Framework encoding generalized symmetry information |
| Dimensional reduction | Construction relating higher- and lower-dimensional theories |

The object being ported would not be a fixed grid.

It would be a specified package of mathematical information: fields, interactions, symmetries, operator relations, and possibly topological data.

Different implementations might use different meshes, coordinate systems, or descriptions.

**This is the conceptual leap:** portability could be defined through compatible mathematical relationships rather than a universal coordinate system.

However, not every field theory admits the needed interfaces, and non-invertible symmetry does not guarantee that information survives dimensional reduction or a change of geometry.

## 5. SymTFT may be the most relevant development

One concept I would investigate particularly closely is the **symmetry topological field theory**, or SymTFT.

It provides a way to encode generalized symmetry information using a topological theory, often in one higher spacetime dimension.

Different boundary conditions can correspond to different quantum theories related through the same overarching symmetry structure.

This gives a rigorous setting for studying gauging, topological defects, anomalies, and relationships among theories.

It is not a universal representation of every physical property. In particular, a SymTFT generally does not encode the full local dynamics or metric-dependent physics of the boundary theory.

But it does suggest a way to separate a theory's symmetry architecture from its detailed dynamics. <Cite refs={["turn648302search1","turn648302search9"]}/>

For your project, that separation could be valuable.

## 6. What I would actually build

I would now conceive of the toy universe as having four distinct layers.

<box border radius="xl" padding={3} gap={2}>
  <box background="surface-secondary" padding={3} radius="lg" gap={1}>
    **I. Geometric foundation**
    <text color="secondary" size="sm">Manifold, topology, metric, dimension, causal structure</text>
  </box>
  <box background="surface-secondary" padding={3} radius="lg" gap={1}>
    **II. Field dynamics**
    <text color="secondary" size="sm">Maxwell, gauge fields, matter fields, actions and equations of motion</text>
  </box>
  <box background="surface-secondary" padding={3} radius="lg" gap={1}>
    **III. Categorical symmetry structure**
    <text color="secondary" size="sm">Generalized symmetries, topological defects, fusion rules, interfaces, dualities</text>
  </box>
  <box background="surface-secondary" padding={3} radius="lg" gap={1}>
    **IV. Computational representations**
    <text color="secondary" size="sm">Lattices, simplicial complexes, discretization, mapping and numerical tests</text>
  </box>
</box>

The first three define the mathematical theory and its relationships. The fourth determines how we compute with it.

Then we could ask whether two differently represented universes share a symmetry structure, whether an interface exists between them, and exactly which observables that interface preserves.

That is a much more rigorous target than requiring an electromagnetic gauge to make every universe portable.

## 7. The important limitation

There are three different things that must not be conflated:

**Gauge invariance** says different local descriptions may represent the same physical situation.

**Duality** relates two formulations or theories, sometimes in a physically equivalent way.

**Non-invertible symmetry** allows symmetry-like topological defects whose composition laws are more general than a group.

None implies that arbitrary classical geometry can be transplanted across different fields or dimensions.

And crucially, these theories are primarily developments in **quantum field theory**, even though classical field equations and geometric constructions can play central roles in their realizations.

---

### Where I think your intuition leads

The deepest version of your idea may be:

**A universe need not be defined fundamentally by its coordinates or discretization. It can be characterized by its mathematical structures and the lawful relationships connecting its possible representations.**

Non-invertible symmetries enlarge the kinds of relationships we can consider. Category theory supplies the language for organizing them. Differential geometry and topology define the underlying structures. Field theory supplies the dynamics.

This is not yet a general theory of portable universes, but it is a much stronger mathematical direction than trying to make the electromagnetic gauge alone perform that role.

The next question is whether we want the portable unit to preserve *physical dynamics* or just *abstract mathematical structure*. Those requirements lead to substantially different constructions.

Which should we investigate: <FollowUp value="Portable physics" query="Investigate how to construct a mathematically rigorous portable universe using non-invertible symmetries, topological interfaces, gauge fields, and SymTFT while preserving as much physical dynamics as possible."/> or <FollowUp value="Universal mathematical structure" query="Explore whether category theory, higher categories, non-invertible symmetries, topology, and functorial field theory can define a portable mathematical world independent of a particular geometry, lattice, or physical field."/>?

## In the record, not shown

### system · `7b1579b4-18d5-4865-aa2b-e8bd487c8a9b` · 2026-11-13 02:05 PM CT · text

_[empty]_
