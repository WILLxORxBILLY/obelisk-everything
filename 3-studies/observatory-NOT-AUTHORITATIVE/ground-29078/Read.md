# Obelisk · What compares, what changes, what must survive

[Session in order, with translations](Session.html) · [Condensed translations](Map.txt) · [32 dictionary entries](Dictionary.md) · [Source lines](Sources.tsv) · [Interpreter runs](Runs.tsv)

## 1 · Start with the actual grammar

[ArkenOS D1](../../../ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md) makes a query an expression evaluated relative to an argument. For a binary query q on X, x is an argument and q(x) is its answer. [D3](../../../ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md) supplies probes. [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) gives the following grammar with its paid extension.

    q ::= input | other(q,q) | change(q,q)

    recover(record, query)

The last line is an external judgment. [D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) says R(x)=R(y) implies q(x)=q(y) for every pair of cases. A single pair with equal R and unequal q defeats recovery. The executable candidate calls this test covers. A decoder can invert every bit and still satisfy covers. To test actual bit equality check that other(p,q) is everywhere zero.

[D6](../../../ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md) removes a long list of proposed primitives. [Spec status](../../../ArkenOS/qntm-oblsk/obelisk/spec/README.md) separates the candidate dictionary. [F1](../../../ArkenOS/qntm-oblsk/obelisk/spec/F1/text.md) has a heading about existence and supplies a domain U. A section heading supplies no definition in the 32 words. I retract the attribution. “Thing” was my placeholder. It concealed whether I meant an argument, a query, its profile, a direction, a line, a graph vertex or a history.

## 2 · The complete two-input calculation

    p(x) q(x)    other(p,q)(x)    change(p,q)(x)
      0    0           0                0
      0    1           1                0
      1    0           1                0
      1    1           0                1

Both inputs must be available for the same case. Neither operator by itself writes back to either input. Every XOR tree on two independent bit probes has even parity across these four rows, including with a supplied constant. The product has odd parity. This is why variable gating needs an extension unless a supplied reading already carries it.

Now supply symmetric self-silent comparison D on U. [F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md) and [F3](../../../ArkenOS/qntm-oblsk/obelisk/spec/F3/text.md) give A(z)=D(a,z), B(z)=D(b,z). Given D(a,b)=1, on ordered probes (a,b) we get A=01, B=10, other(A,B)=11 and other(A,A)=00. [F5](../../../ArkenOS/qntm-oblsk/obelisk/spec/F5/text.md) calls them is, isn't, both and neither in that frame. The expression other(A,B) is 11 although change(A,B) is 00. Neither 11 nor 00 has a single item representative in this two-item model. Equal restricted profiles can differ elsewhere.

[F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) extends comparison by XOR of all cross-pair comparisons. Write P for that pairing. On this plane P(u,v)=u₁v₂⊕u₂v₁. It returns one bit. There is no automatic such pairing on arbitrary query tables.

[Frame.obl](Frame.obl) · [evaluations](Frame.json) · [generated theorems](Frame.lean) · [kernel receipt](Frame.cert.json)

    empty = other(A,A)
    bothAB = other(A,B)
    compareAtAOnB = compare(A,B)
    turnAtAOnB = turn(A,B)
    produceAtAOnB = produce(A,B)

The three results are 1, 11, 11. On A,A they are 0, 01, 00. A silent turn retains the target. A silent production returns zero. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) defines the target update. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) returns the ordered pair (updated target, actor). With actor A and target B this gives (11,01). Exchanging the roles gives (11,10). Order survives even when the first output agrees.

## 3 · Exact bridge from a turn to a read

For profiles u,v and probe z, apply bilinearity to Tᵤv=v⊕P(u,v)u.

    P(Tᵤv,z) = P(v,z) ⊕ P(u,v) P(u,z)

On aligned bit columns the right side is other(old,change(pair,actorRead)). For fixed u=A and probe B, P(A,B)=1, so the code reduces to other(rightSide,leftSide). Frame checks all four targets. The general formula follows by expansion. The identification assumes the paired representation. The right side alone supplies no actor selection.

A useful collision follows immediately. With cases (00,A,B,11), the current joint read change(leftSide,rightSide) is (0,0,0,1). Both 00 and B read 0. Under turn(A) they become 00 and 11, which read 0 and 1. The distinguishing continuation has length one. A and 00 remain silent under every repetition. Thus compile gives exactly {00,A}, {B}, {11}. The first class stays put and the other two exchange. This is the three-class result in the certificate. A fully determined present bit can be inadequate as memory.

## 4 · Where I added the graph

[F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) requires the formulation (X,S,T,𝒜,C). Here X consists of prepared simple graphs, S of edge readings, T of permissions and possible successor edges, 𝒜 of the [selector study's ordered sends](../participation-trace/selector/Probe.lean#L173), and C would charge distinct shared products if optimizing. No minimum cost claim. Vertex names index queries. The adjacency matrix supplies D. The graph construction and choice of permissible moves enter here.

For each ordered pair a,b write eᵢⱼ for the edge bit. The following are formula abbreviations, expanded in [Contact.obl](Contact.obl) by [verify.py](verify.py). All additions of bits here are XOR. The constant one is supplied.

    OR(p,q) = other(other(p,q),change(p,q))
    NOT(p)  = other(one,p)
    some,exactlyOne start at zero,zero
    for each bit c use the old pair simultaneously
        some'       = OR(some,c)
        exactlyOne' = other(change(exactlyOne,NOT(c)),change(NOT(some),c))

A degree counter adds each edge bit with sum other(bit,carry) and carry change(bit,carry). For less-than scan low to high. Equal bits preserve the lower comparison, unequal bits replace it by NOT(left) AND right. No degree or leaf oracle is used here.

    leaf(j) = exactlyOne over eⱼₖ
    hasLeaf(b) = OR over change(eᵦⱼ,leaf(j))
    qualifying(j) = change(change(eₐⱼ,eᵦⱼ),[degree(j)<degree(a)])
    go(a,b) = change(eₐᵦ,change(hasLeaf(b),exactlyOne over qualifying(j)))
    new(b,z) = other(eᵦ𝓏,change(go(a,b),eₐ𝓏))   for z ≠ b

Mirror the changed column and keep the diagonal zero. Other entries stay fixed. This computes one possible write per ordered pair. Applying it still needs an occurrence.

**What is shared with F18?** If go=1 then P(a,b)=1. Updating just the represented b to b+a and comparing with every unchanged z gives exactly the written row. At b itself self-comparison stays zero because both arguments change. Algebraically the matrix becomes SᵀDS with S the identity except column b becomes b+a in the label basis. Applying the same symplectic turn to every profile would preserve the entire matrix. That would change no contacts. The graph construction specifically changes one representative.

**What is extra?** For a nonzero actor row, an adjacent rejected pair can distinguish the two rules whenever the actor has another neighbor. For example A–H is present at the start and A touches B. A turn of H by A would toggle H–B. The graph refuses A→H because H lacks a leaf neighbor. This is a direct counterexample to identifying comparison with permission in the actual preparation.

## 5 · From the edge to the next permission

[Prepared graph](../ignite-29078/ring.py) · [trace](checks.log) · [full values](Contact.json) · [selection test](Allowed.obl) · [judgments](Allowed.json)

For n=5 the vertex indices are D=0, T₁=1, H=2, A=3, B=4, V₀=11. The generator specializes edges constant across eight graphs to zero or one. It computes all remaining degrees, leaves, qualifying neighbors, permissions and candidate receiver rows with Boolean queries. Python supplies the cases and checks the menu and writes against a separate direct graph calculation. This is a finite evaluation, with no universal graph certificate.

1. A and T₁ are adjacent. T₁ touches leaf M. Their sole common neighbor B has degree 4 below A's 5. Only A→T₁ passes. In [the actual write](Contact.obl#L11106), e2x1 starts at 0 and go3x1 is 1. A–H is constant 1. H–T₁ becomes 1. B–T₁ switches off and J–T₁ and K–T₁ switch on.
2. H and D were already adjacent. D touches L. H now has degree 12. Their common neighbors V₀ and V₄ have degrees 13 and 11. Exactly one qualifies. Before the write H had degree 11, so neither qualified. Removing just H–T₁ from the second graph restores the tie with V₄ and leaves the menu empty. The new edge changes a strict inequality.
3. The singleton menus continue with V₁→D and V₀→D. The next menu contains both V₃→D and V₄→D. [Allowed.obl](Allowed.obl) uses all six permitted source/action pairs across the eight graphs. At the fork force fixes receiver D and the next H–T₁ value. The writer bit is free. Terminal and control graphs have no permitted pair, so they contribute no case to this fibre.

The earlier [four-edge control](../ignite-29078/Control.obl) distinguishes permission from exclusivity. The earlier [witness compilation](../witness-29078/Compile.obl) asks a third question about sufficient readings. Deriving an answer, permitting a write, selecting one write and performing it are four different assertions. D7 explicitly lists execution and selection as pending admissions.

## 6 · How to read the rest of the session

[Map.txt](Map.txt) follows the record in order. The text beside each group in [Session.html](Session.html) is my translation. Expanded text is the historical message, including earlier errors. [Sources.tsv](Sources.tsv) gives physical line, time, role, phase, group, word count, message hash and local source. The scope is this thread's recorded user and assistant message text through L12025 including commentary and injected user-role context. Other sessions linked by the thread, attachment contents and tool streams have not all been reread. This is a grouped interpretation and programmatic text pass. It does not certify every historical assertion or translate every sentence into executable syntax.

Use the following source programs for the other kinds of claim.

- [Shared lines](../fundamental-9d56c052/examples/03_participation_and_wiring.obl) computes witness and compose with direction data. A separating case pair, a third line and a vertex H have different types.
- [Signed words](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl) supplies a multiplication law. [Relative sign](../sign-29078/Relative.obl) and [metric](../metric-29078/Exchange.obl) test consequences of additional numerical models. A bit representing a sign cannot supply its own physical interpretation.
- [Unknown circuit](../origin-29078/All.obl), [branch alternatives](../interference-29078/Branches0.obl), [nonlinear reversal](../clocks-29078/Grade.obl) and [obstruction](../clocks-29078/Obstruction.obl) use different sets of cases. A forced grade does not uniquely select a path.
- [Future replies](../metric-29078/Futures.obl), [deletion](../splice-29078/Split.obl), [shared bit](../seam-29078/Grade.obl) and [sensor comparison](../synthesis-29078/Bridge.md) test different replacements of history. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) gives Q_h(t)=view(ht). [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) identifies histories agreeing on every admitted continuation. Since Q_ha(t)=Q_h(at), a common admitted suffix respects this equality. Nothing here picks a.
- [Run ledger](Runs.tsv) has file, SHA-256, judgment count and successful hash/evaluator check. 117 files across the session study folders and five dictionary examples, 43 containing 213 explicit judgments and 74 evaluation-only. Repeated programs are counted by path. Only Frame received a new Lean certificate in this pass. Run python3 -B verify.py, replay.py and index.py separately from this directory in that order to regenerate the finite checks and index.
