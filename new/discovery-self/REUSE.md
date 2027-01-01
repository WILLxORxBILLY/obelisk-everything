# What does comparison have to preserve to reuse itself?

[Lean](Reuse.lean) · [Native test](reuse/Fusion.obl) · [Counts](reuse/result.json) · [Exhaustion](reuse.py)

The [author's D6 amendment][D6] explicitly separates a law of execution from autonomous selection. [F22] distinguishes existence of a law realizing queries from the claim that every query necessarily enacts itself. We test these separately. No imperative to execute is read into the semantic rules.

## Remove the external demand

[F2] itself entails a nonconstant comparison column. A positive D(a,b) and self-silence give different answers at b and a to the same [F3] query. A retained comparison capable of making that distinction must therefore be nonconstant. A separately supplied view can still ignore it. Even a machine with a single idle state can coexist with the comparison algebra if never required to report the comparison. Requiring the residual structure itself to satisfy F2 rules out a singleton. It does not yet give a particular interface.

Pass to the generated [F7] meanings and [F8] pairing B. The pairing separates distinct profiles by evaluation on original anchors. Use these hypotheses on a reusable record R.

* A merger cannot identify a positive pair. This holds whenever positive comparisons must remain positive in a self-silent image. Negative answers need not be preserved.
* A merger remains a merger under the permitted substitutions x ↦ x+a of [F4]. This is substitutivity for the contexts under consideration. These contexts are mathematical arguments, without a time order or an instruction to execute them.

## Exact continuation boundary

Let H be the span of the permitted offsets. On a finite separating space the two requirements force R injective **iff H is the whole space**.

If R(x)=R(y), then B(x,y)=0. Applying the same assumption after a translation by h gives

    0 = B(x+h,y+h) = B(x,y) + B(x+y,h).

Thus x+y belongs to the orthogonal complement of H. Full span implies x=y. The [Lean proof](Reuse.lean) handles all translations and derives equality on every comparison even without separation.

Conversely take a nonzero d orthogonal to H for a proper H. Identify h with h+d for every h in H, leaving all other classes singletons. These disjoint pairs (possibly listed twice) are silent and translations permute the pairs. So a proper span never suffices. At rank r exactly r independent translation directions suffice. Every such record then needs at least 2^r labels or r fixed-width bits, attained by the profiles. The original anchors already span by definition. Which basis or temporal schedule to use remains undetermined.

There is a dual exact condition. With every translation available, preserving a subset E of positive pairs forces injectivity iff E includes every nonzero difference. One tested pair with a given difference forbids every merger of that difference by translation. If a difference d is absent, quotient by {0,d}. Each nonzero d occurs by separation, choosing u with B(u,d)=1 and the pair u,u+d. Thus the minimum witness set has 2^r−1 positive pairs. These are costs of two different tests of faithfulness.

## Native replay

On the [F5] plane all 15 partitions were checked for each of the eight subsets of nonzero directions. There are 4 sound partitions without translation, 2 for any single direction and 1 for every spanning set. This yields majority on the three direction-availability bits. Native force, covers, change and derive check the cases. Swift repair finds three tied two-direction tests distinguishing the diagonal from initially silent distinct pairs. Symmetric probes cannot distinguish order.

Use the [pinned build](../force-discovery/build.sh), with the same Git objects as the [earlier run](../discovery-demand/README.md). From this directory

```bash
export LEAN_PATH="$build" CORE="$build/finite" OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
lean Reuse.lean | diff -u Reuse.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B reuse.py
diff -r reuse "$tmp"
```

Exit 0 on Lean 4.15.0 and CPython 3.12.14. Propext only, no sorry. The native Rust engine uses the pinned v8 stand-in for Space and receipts. The finite check and the mathematical converse are separate from the Lean implication.
[F2]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md
[F3]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md
[F4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md
[F5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md
[F7]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md
[F8]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md
[D6]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md
[F22]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md
