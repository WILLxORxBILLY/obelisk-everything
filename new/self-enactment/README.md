# Can a distinction enact itself?

**A distinction determines exactly how to exchange its two positive ends. Applying the same turn to the distinction itself leaves it fixed.** The static primitives still permit no performance. Even the stronger demand that every positive distinction contribute every round admits a beginningless solution.

[Interactive laboratory](Lab.html) · [Reproducible archive](Obelisk-Self-Enactment.zip) · [Source ledger and handoff](HANDOFF.md) · [Clean replay](Replay.txt)

| Attack | Result |
|---|---|
| [Self-referential firing](FEEDBACK.md) | On a positive contact the only single-bit rule with a unique active equilibrium commands activity even at silent input. Tested 16 scalar truth tables and 1,024 feedback networks. |
| [All distinctions simultaneously](COLLECTIVE.md) | Add all exchange increments on the original cube and the response is its own adjacency matrix. Every grade changes. Every contact survives. The second application restores the entire bank. |
| [All distinctions in sequence](SERIAL.md) | Two symmetric net products among 479,001,600 schedules. No invariant order even after commuting steps are identified. Recomputing current actors gives two verified 24-step periodic histories. |

![Native exchange and self-trigger laboratory](Preview.png)

## The exact native action

Strip out performed evidence, event counters, a starting chart, time evolution and a chosen order. Let a and b be distinct profiles, s = other(a,b) = a+b, and B the alternating comparison form over the binary field. The original turn is Tₛ(x) = x + B(s,x)s. Bilinearity and self-silence imply

    B(s,s) = 0                     Tₛ(s) = s
    B(s,a) = B(s,b) = B(a,b)
    B(a,b) = 1  ⇒  Tₛ(a) = b, Tₛ(b) = a
    B(a,b) = 0  ⇒  Tₛ(a) = a, Tₛ(b) = b.

For a positive pair the actor mapping a to b by one turn is unique. Indeed b+a = B(u,a)u ≠ 0 forces u = b+a. The distinction carries its own exchange map. It has no hot contact with itself. These are about values when applied. In particular the exchange preserves the distinction exactly.

This recovers and extends the two-end reading of [F18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e6e76344e8571d0040ebc1e24617973f3619bcb5/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). No novelty is claimed for transvection identities.

## Native formulation and falsification

[native.py](native.py) acquires the eight-port form with the original Rust evaluator and the historical profile convention in [source.py](../physical-bridge/source.py). The cube is a static test object. No historical preparation is claimed. The rows separate all 256 grades. [Ends.obl](data/Ends.obl) checks self-silence, fixed sum and both endpoints for all 28 unordered pairs including cold controls. [AskTurns.obl](data/AskTurns.obl) acquires the full maps of the 12 hot distinctions via 768 native force judgements. Decoding against the separating rows gives [the actual maps](data/turns.json). [Edges.obl](data/Edges.obl) and opposite verdict controls check this acquisition.

Following the [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bf8554b3575d9fd3a58b436213f76febf75fe90/algorithm-20261223/ALGORITHM.md#L1338), X contains two expansions per pair, S reads contact and computed exchange, T asks whether that exchange was issued. One expansion issues none. The other issues this exchange if positive. These are alternative interpretations of performed action, never evidence that the positive one happened. [Issue.obl](data/Issue.obl) derives exchanges = read(0) at zero change cost. It refutes covers for issuance and refutes forcing either issuance answer on positive pairs. The result on cold pairs is a control restricted to this menu.

The conditional value law still holds when the performed relation is empty. In fact every static term has the same value after this change, by induction on terms. A valid line retains two ends. The empty expansion keeps positive pairs. The empty trace ε is allowed under the syntax of F20. Thus static enrichment cannot by itself establish a performed token unless it changes the interpretation of a premise.

## Reproduce

Extract the archive without flattening its directories. In self-enactment run these commands using the versions in [Replay.txt](Replay.txt). The Swift compiler can be supplied via SWIFTC. Cargo needs the locked dependencies cached or accessible.

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 lab.py
```

The script builds the Rust and Swift evaluators in a fresh temporary directory, checks the Lean axiom log, runs C++20 and Python, and compares all data files byte for byte. The inner manifest covers the study, evaluator sources, runner and Core. [Outer manifest](SHA256SUMS) includes the ZIP. The optional python3 bundle.py rebuilds the archive on the tested Python/zlib configuration. Historical links resolve in the repository.

Lab.html is offline and contains the acquired maps. Select a response, move the step slider, then change both entries of a proposed self-trigger. Python Playwright with Chromium can run ui_test.py on a copy. That test rewrites the screenshot.
