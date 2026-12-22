# Does distinguishing privilege its own persistence?

[Change the timing](index.html) · [Lean proof](Privilege.lean) · [Checks](check.log) · [Obelisk records](recovery.json)

A comparison can destroy its own last internal witness. Even an exact prediction of that consequence leaves the choice open. A stronger condition does force preservation. In a system where every silent state stays fixed, require the present state to settle whether any comparison was possible one step ago, for every possible start.

## The question and its scope

The [previous result](../valence/README.md) specified which histories must stay distinct. Here the question concerns the system’s ability to draw *any* internal distinction. Give it two stored charges $x,y$ and the [binary alternating pairing and turn](../../Otherness-Foundations-2036/input/Plane/Transvection.lean). It can use either stored charge and their binary linear combinations as probes and test charges. There is no independent reference, retained timing record or incoming charge. This is a new two-slot test of necessity. The earlier device with fixed probes had a different menu.

Let $C(x,y)=B(x,y)$. When $C=1$, probing $0,x,y,x+y$ with $x,y$ produces four profiles $00,01,10,11$. When $C=0$, bilinearity and alternation make every internal pairing zero. Thus $C$ tests the availability of a nonconstant internal comparison. A surviving charge might still be detectable from outside. The result concerns what the system can do with its present resources. The rule for comparing still exists.

## One comparison can be the last

Each cell uses $T_q(p)=p+B(p,q)q$. Give the system both timing choices. At a live pair put $z=x+y$. Alternation forces $x\ne y$, hence $z\ne0$.

| Reading rule | Next pair | Internal profiles |
|---|---|---|
| Both read the original pair | $(T_y(x),T_x(y))=(z,z)$ | 1 |
| Left acts first, right reads the new left | $(T_y(x),T_z(y))=(z,x)$ | 4 |

The first rule uses the positive comparison in both writes. The two charges survive and every subsequent internal probe returns zero. Under the second rule $B(y,z)=1$ and $y+z=x$. Its orbit is $(x,y)\to(z,x)\to(y,z)\to(x,y)$. Either cell can go first by symmetry. Every silent pair stays fixed under both rules. Each single turn with a retained axis is invertible. The simultaneous update overwrites both axes and the joint map is many-to-one. A model that requires globally reversible closed updates excludes that move.

For **any** timing rule, the next capacity is the current capacity multiplied by the bit for a fresh read. That gives an exact forecast of both futures, $(0,C)$. A selector can compare the predictions and choose simultaneous whenever they differ. Another can choose fresh whenever they differ. Both have identical foresight and act identically on silent inputs. Only their decisions at live inputs differ. This is prediction of one feature of the system’s own future. It assumes no full model of consciousness.

## What one retrospective question forces

Let $F$ be any deterministic update, $C$ a yes/no property, and suppose $F(d)=d$ whenever $C(d)=0$. Then

$$
(\exists r\ \forall s,\ r(F(s))=C(s))
\quad\Longleftrightarrow\quad
(\forall s,\ C(F(s))=C(s)).
$$

Suppose $s$ is live and $d=F(s)$ is silent. Starting instead at $d$ gives $F(d)=d$. A decoder at $d$ would owe opposite answers to the same question. So recovery rules out every such loss. Silence already persists by hypothesis. Conversely, if capacity is preserved, reading the current capacity recovers the earlier one. This proof works for arbitrary state spaces. In the charge example the decoder is itself the internal pairing. Even unrestricted access to the entire endpoint cannot help in the collision case.

This is also why injectivity would suffice. It forbids $F(s)=F(d)$ for distinct inputs. A reversible architecture can therefore guarantee persistence without ever having to prefer it. For an arbitrary deterministic update the exact condition for recovery is disjoint images of live and silent inputs. Fixed silence makes the silent image exhaust the silent states.

Three controls expose the assumptions. Supplying an independent log of the old bit permits recovery. Restricting starts to live states permits a constant answer. Allowing an extra operation that resets every silent input to $(0,0)$ lets live inputs end at nonzero $(z,z)$ and makes the old bit externally decodable even though every output is silent. The last operation falls outside the two timing rules. All three are checked by the Obelisk recovery tool.

## Finite checks

[The enumeration](test.py) uses the existing six-bit pairing. Of 4,096 pairs, 2,016 are live. They form 672 fresh-read cycles. Simultaneous updating yields 63 ambiguous endpoints, each reached by 32 live starts and one already silent start. On the smallest plane there are six live ordered pairs and two three-cycles. Among the 64 distinct maps obtained by assigning a timing to each live pair, 49 preserve neither cycle, 14 preserve one, and one preserves both. Each cycle survives exactly when all three decisions on it are fresh. These are counts, with no probability distribution on policies assumed. The native recovery trials cover the 16 plane inputs and the stated controls. Lean proves the general results independently of the enumeration.

Run ./check.sh with the built Obelisk v6 checkout as its optional first argument. The browser test uses Node with Playwright and Chrome. [Browser results](browser.log).

**Implication for valence.** Continued comparison is a condition of every future act of comparison. A present act can still eliminate it. A requirement to carry forward even this one fact about the past gives an operational reason to preserve capacity. Whether the system has that requirement, and whether anything feels good or bad to it, remain separate questions.
