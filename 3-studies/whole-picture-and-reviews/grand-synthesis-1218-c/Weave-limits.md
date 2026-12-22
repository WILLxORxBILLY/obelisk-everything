# When locally sufficient readings can share an experiment

The quaternion experiment gives a sharp distinction between acquiring a reading and being allowed to act on it. With the initial receiver code supplied, six contacts recover the unknown site and installed law. With no calibration, seven adaptive contacts are necessary and sufficient when the action is chosen before its current reply, and nine are necessary and sufficient when all actions are fixed. If the current receiver is available *before* the action, six contacts suffice even without calibration. Sharing one action across independent encounters can erase the adaptive advantage. There is an explicit 18-lane example in which nine contacts are optimal for the vector of laws, even with adaptive feedback from every lane.

## The contract and exact prices

There are 1,536 worlds `(r,s)`, with installed law mask `r` drawn from the selected 32 and initial site `s` drawn from 48 sites. G009's receiver-only future code `q = (a,b,c,d,z)` has 32 values. The map `(r,s) ↔ (q,s)` is a bijection. For every fixed `q`, 16 initial laws occur, each at three sites. At the current site the experiment emits `a=q[0]` and the supplemental marker `h(s)=(s//12)%2 XOR [s%3=0]`. Choosing `j∈{0,1,2}` gives
$$
 q'=\mathrm{go}(q,j),\qquad s'=\mathrm{move}(s,(j+1-2a)\bmod3).
$$
The initial reply counts as a contact. In an \(n\)-contact fixed experiment only the first \(n-1\) commands affect its transcript. The site and law targets below refer to their initial labels. There is one continuously evolving encounter, with neither reset nor an external reference other than the stated code or marker. [G009 and its proof interfaces](G/READ.md) · [Physical transition and fixture checks](lift.py) · [Marker and site transition](policy.py) · [Site permutation](design.py)

| Information available to choose a command | Recover installed law | Recover installed law and initial site |
|---|---:|---:|
| Initial code supplied, adaptive or a fixed actual command word chosen as a function of that code | 6 | 6 |
| Code initially unknown, use only earlier reply pairs | 7 | 7 |
| Code initially unknown, use the current receiver as well | 6 | 6 |
| Code initially unknown, identical actual command word for every run | 9 | 9 |

These are finite worst-case contact depths with arbitrary exact decoders. The conserved law bit \(K\), a full five-bit future code, G007's relative handedness diagnostic, and recovery of an actual law label are distinct targets. The earlier nine-contact *affine receiver-only* result concerns that earlier interface. The nine here holds even with a free decoder of both replies, with a stronger target and an extra marker. [Governor timeline](G/READ.md)

### Why the search certifies optimality

For one observed history, the set of possible current \((q,s)\) is a Cartesian product \(Q_h\times S_h\). Initially all 32 codes coexist with all 48 sites. A reply \((a,b)\) filters \(Q_h\) by the first code bit and \(S_h\) by the marker. On that branch both successor maps are independent permutations, because its \(a\) and the chosen \(j\) are fixed. The updated belief is again a product. Inverting the branch's moves recovers the initial site, and the label \(r\) is invariant. Upon stopping, exact joint recovery requires a singleton product. For law-only recovery a leaf is valid whenever every surviving pair gives the same installed law. A leaf with two codes cannot be law-constant, since at each surviving site the code-to-law map is injective. If a leaf has one code, the remaining lookup over sites tests constancy directly.

The minimax recurrence tries one command at the node and requires success on every nonempty reply branch. It is complete by induction on the remaining depth. The full-recovery bound \(\max(|Q_h|,|S_h|)\le2^n\) with \(n\) contacts left follows by fixing the other coordinate. At a fixed site, knowing the receiver sequence determines the whole marker sequence and the chosen commands. At a fixed code, the marker sequence determines the whole receiver sequence and the chosen commands. For law recovery the first bound remains and the second becomes \(\lceil |S_h|/3\rceil\le2^n\). The latter uses the maximum three-site law fibre at each code. The leaf checks in [policy.py](policy.py) and [law.py](law.py) implement these conditions. The uncalibrated negative case at six was independently recomputed over sets of physical pairs \((r,s)\), with neither Cartesian compression nor the cardinality pruning. It fails for either target. The same physical-state recurrence at depth five fails for each of the 32 calibrated law problems even when the command is chosen after both current replies. There is a simpler lower bound for calibrated *site* recovery: at a fixed initial code, five binary marker observations give at most 32 histories for 48 sites.

For a fixed word, let \(A_w(q)\) be the receiver sequence and \(D_w(q)\) its effective site-move word. Let \(H_D(s)\) be the marker sequence obtained along \(D\). The whole transcript is the interleaving of \(A_w(q)\) and \(H_{D_w(q)}(s)\). A collision of receiver words from two distinct codes already supplies different installed laws on a common site: the receiver sequences force identical site moves and hence identical marker sequences on that site. With distinct receiver words one checks the marker fibres inside each code. Evaluating the complete map on all worlds at each horizon gives the following counts.

| Contacts | Receiver collisions | Receiver code separated, installed law ambiguous | Full world separated |
|---|---:|---:|---:|
| 8 | 2,139 | 48 | 0 |
| 9 | 6,039 | 450 | 72 |

No word at these two horizons recovers just the law while leaving an initial-site collision. Fixed word `00010002` followed by the terminal read is one attaining schedule. A shorter successful word would remain successful upon padding, so the eight-contact exclusion covers lower depths. [Fixed certificate](certificate.py) · [Fixture and runnable schedule tree](codes.json) · [Law census and tree](law.log)

The supplied adaptive joint tree gives 256, 576 and 704 exact worlds at depths five, six and seven. The law tree gives 272, 584 and 640 distinct transcript leaves at those depths, totaling 1,496 for 1,536 worlds. The law counts refer to leaves, so one count can cover several worlds. The receipt code's three 512-world native batches check decoding inside each batch. The global Python distinctness or law-constancy checks are the evidence for cross-batch collisions. The JSON `census` field's value zero denotes a failed receiver-code screen. Exhaustive replay here evaluates raw transitions and global transcript buckets directly. [Joint replay code](certificate.py) · [Law replay code](law.py) · [Replay summary](certificate.log)

### The six-contact timing witness

Precommit to the five effective moves \(D=(0,1,0,1,1)\). At each of the first five contacts take the current receiver \(a\), choose \(j=(D_t-1+2a)\bmod3\), and obtain the next state. The actual command depends on the current receiver alone. With calibration, one can predict that receiver before seeing it and compile the five actual commands in advance. Without calibration, this is a permission to read the current receiver before choosing the command. It does not require the current marker to choose the command.

Under this choice, the six-marker sequence depends only on the initial site and separates all 48 sites. The six-receiver sequence depends only on the initial code and separates all 32 codes. The bijection then recovers both law and site. This simple witness works with neither a learned prior nor marker-driven feedback. For the early-receiver contract the strong five-contact lower bound above still applies, since the stronger five-contact problem with known code and both current replies available fails even for law recovery. Thus the operational deadline gap is exact.

## One shared command can remove the adaptive advantage

Consider independent lanes with independent unknown starts and laws, and a controller seeing the named reply pair from every lane. With separate commands per lane, replicate the single-lane adaptive policy. The worst-case depth is seven, as one lane alone with all other starts fixed cannot be learned in six. When the same \(j\) must go to every lane, the resulting controller has access to richer feedback and a smaller command alphabet.

**Finite broadcast theorem.** If a finite observation machine has a deterministic target and a set \(B\) of worlds such that every fixed \(n\)-contact word has a target-changing transcript collision involving at least one world from \(B\), then \(|B|\) independent lanes need more than \(n\) contacts under any common-command adaptive policy. Run that policy on the assignment listing every world in \(B\). Extend it by arbitrary commands if it stops early. Its completed command word is among the fixed words. Replace a colliding lane by the opposite world for that word. By induction each lane's reply is unchanged along the original branch, so every command and the final transcript is unchanged. The required target vector changes in the replaced lane. The argument permits arbitrary sharing of past replies and adaptive stopping. It applies to any number of lanes at least \(|B|\) by padding the assignment.

In this experiment the following 18 pairs \((q\text{ index},s)\), with indices from the lexicographic Boolean code order, meet the hypothesis at eight contacts for target \(r\).
$$
(0,1),(15,2),(27,4),(23,2),(29,2),(3,2),
(17,1),(5,1),(8,1),(9,0),(16,0),(7,0),
(11,2),(19,2),(1,1),(20,2),(24,2),(13,0).
$$
As the 18 worlds are added in order, the number of the \(3^7=2187\) words still requiring a witness drops through \(1328,791,513,333,219,152,104,73,51,35,25,19,13,9,6,3,1,0\). The fixed nine-contact word works simultaneously in every lane, so nine is sharp for both law and world recovery on this broadcast interface. Eighteen is the size of the exhibited witness. The least number of lanes with this behavior is undetermined here. This theorem depends on independent unknown worlds and one shared action before the current replies.

## Connections across the five reports

- **Governor and its inherited A history.** G009 identifies sufficient reversible predictor state for receiver-only continuations and proves the Latin lookup. The new experiment exposes the additional site labels through a declared marker, with two timing contracts giving different acquisition costs. G008 compiled an earlier receiver pulse using mixed writes. That construction supplies no physical implementation of this marker or of a current-receiver control hook. A027 already separates repair of individual merges from one tag that must survive every merge. A028's same-snapshot obstruction is the relevant concurrency precedent. In the broadcast witness every lane admits its own selector, while the common selector must serve all lanes. [A and G evidence](G/READ.md)
- **A Theorem.** The user's “the dualities emerge” survives as a claim about the construction under supplied comparison rules. T049's even-permutation example demonstrates that individual access does not grant all joint actions. T068–T073 make the corresponding point for permissions. T084's eventual-equality quotient describes what an injective factor of a deterministic law may retain. Here the per-branch dynamics is already reversible, yet observational fibres can remain nontrivial at short horizons. The obstruction comes from the acquisition schedule. [T049, T068–T073 and T084](T/READ.md)
- **Locate.** L122 closes the four-direction geometry on 24,576 charts and supplies a common moment correction for Boolean functions of a linear reading space of dimension at least 29 for the indicated remaining placements. That correction serves all three projected first moments, a genuine joint result. A causal operand lift must extend it to the raw common bank and the other equations. The local-versus-shared action gap above is a finite constructive example of the same quantifier hazard. It provides no new chart exclusions. [L122](L/READ.md)
- **P VS NP.** At P046 all-block rank witnesses can meet the tests on two finite families while the real gate bank must contain specific annihilator components at equality. The forced seven-column bank and legal pair condition \(2v\le b+6\) make the additional three-gate constraint inspectable. Likewise, passing each local controller test leaves a separate existence problem for one shared command policy. The relevant constraint here is exact action equality and the witness is a transcript splice. In P046 the shared object is a gate bank and the obstruction uses rank equality and pointwise product. No exchange of contact depth for paid AND count, or promotion of either finite theorem to unrestricted \(S_4\), follows. [P046 and scope](P/READ.md)
- **Rust and Lean feasibility.** R019's reversible feasibility criterion and R021's compiled preservation theorem are for an explicit legal continuation interface. R009–R010 show what can change when that interface expands to three live operands or arbitrary contexts. This example gives a concrete declaration requirement for a compiler or certificate: when a reply is available relative to the command, and whether the command is private to one lane or shared. State quotient, decoder, and legal scheduling proof are distinct obligations even on a small finite machine. This also respects R022's separation of affine representability from one common sequence of paid products. [R009–R010 and R019–R022](R/READ.md)

## Read-only reproduction

The snippets below use `python3 -B` from this folder and the pinned finite transition definitions. The first uses full physical beliefs and directly checks the stored trees. The second is the witness and a fixed-word splice verifier. The fixed sweep and calibrated distinction use the 1,536-world fixture, its indexed codes and exact transitions. No build, binary replay, or external file generation is required.

```python
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
from policy import h, step
import json

code = json.loads(Path("codes.json").read_text())
assert len(code["worlds"]) == 1536
all_worlds = tuple(sorted((r, s) for r, s, _ in code["worlds"]))
lookup = {(q, s): r for r, s, q in code["worlds"]}
assert len(lookup) == 1536
assert all(sorted(Counter(lookup[q, s] for s in range(48)).values())
           == [3] * 16 for q in range(32))

def reply(r, s):
    return (r >> (s // 3)) & 1, h(s)

@lru_cache(None)
def feasible(worlds, n, target_law, late):
    if (len({r for r, _ in worlds}) if target_law else len(worlds)) == 1:
        return True
    if n == 0:
        return False
    buckets = defaultdict(list)
    for r, s in worlds:
        buckets[reply(r, s)].append((r, s))

    def next_branch(bucket, j):
        successor = tuple(sorted((r, step(r, s, j)) for r, s in bucket))
        return feasible(successor, n - 1, target_law, late)

    if late:  # Gives the controller both current bits before choosing j.
        return all(any(next_branch(bucket, j) for j in range(3))
                   for bucket in buckets.values())
    return any(all(next_branch(bucket, j) for bucket in buckets.values())
               for j in range(3))

for law_only in (False, True):
    assert not feasible(all_worlds, 6, law_only, False)
    assert feasible(all_worlds, 7, law_only, False)
    for q in range(32):
        calibrated = tuple(sorted((lookup[q, s], s) for s in range(48)))
        assert not feasible(calibrated, 5, law_only, True)

def run(tree, r, s):
    word = []
    while tree:
        j, children = tree
        a, b = reply(r, s)
        index = 2 * a + b
        word.append(index)
        tree = children[index]
        s = step(r, s, j)
    return tuple(word)

for tree, law_only in ((code["tree"], False),
                       (json.loads(Path("law-tree.json").read_text()), True)):
    targets = defaultdict(set)
    for r, s in all_worlds:
        targets[run(tree, r, s)].add(r if law_only else (r, s))
    assert all(len(values) == 1 for values in targets.values())
    print(Counter(map(len, targets)))
```

```python
# Continue after the definitions above.
from itertools import product

def compensated(r, s):
    out = []
    for d in (0, 1, 0, 1, 1):
        a, b = reply(r, s)
        out.append((a, b))
        s = step(r, s, (d - 1 + 2 * a) % 3)
    return tuple(out + [reply(r, s)])

assert len({compensated(r, s) for r, s in all_worlds}) == 1536
B = [(0,1), (15,2), (27,4), (23,2), (29,2), (3,2),
     (17,1), (5,1), (8,1), (9,0), (16,0), (7,0),
     (11,2), (19,2), (1,1), (20,2), (24,2), (13,0)]
B = [(lookup[q, s], s) for q, s in B]

def fixed_trace(word, r, s):
    sig = 0
    for j in word:
        a, b = reply(r, s)
        sig = 4 * sig + 2 * a + b
        s = step(r, s, j)
    a, b = reply(r, s)
    return 4 * sig + 2 * a + b

assert len({fixed_trace((0,0,0,1,0,0,0,2), r, s)
            for r, s in all_worlds}) == 1536
coverage = Counter()
for word in product(range(3), repeat=7):
    labels = defaultdict(set)
    for r, s in all_worlds:
        labels[fixed_trace(word, r, s)].add(r)
    first = next((i for i, (r, s) in enumerate(B)
                  if len(labels[fixed_trace(word, r, s)]) > 1), None)
    assert first is not None
    coverage[first] += 1
assert sum(coverage.values()) == 2187
```

Source coverage includes the five first-wave reports and six ledgers. This pass establishes finite diagnostic and policy facts on their stated fixture, with focused composition proofs. It uses the historical reviews for the scope of P046 and L122. Those large enumerations and hardware implementations were outside the recomputation. [A](A/claims.tsv) · [G](G/claims.tsv) · [T](T/claims.tsv) · [L](L/claims.tsv) · [P](P/claims.tsv) · [R](R/claims.tsv)
