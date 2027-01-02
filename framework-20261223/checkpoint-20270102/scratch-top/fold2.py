import re
p='FRAMEWORK.md'; s=open(p).read()
G='3-studies/otherness/'; E='3-studies/exchange-and-witnesses/'; W='3-studies/whole-picture-and-reviews/'
add={
2: f"""**Primary sources behind the Drive summary** (all in the collection; the Drive zips hold byte-identical copies).
- **The crossing derived** (`{G}gamma-logic-01a2913b/Report.md`, Dec 20 by folder): in the pure language of two question variables with XOR and substitution s, require a repeated question to stay itself, reversibility in y, and some change. "Then necessarily F(x,y) = x ⊕ s(x ⊕ y)." "In the official chart is = 0, neither = 1, is not = 2, both = 3, this is precisely 2x−y mod 4." "No spectral phase, harmonicity or equivariance was used to select F." Plain words: the existing crossing is the only active, undoable rule in that language.
- **The two fields alone do not force emission.** "These equations allow an identity update with one constant report at every site. Even a mandatory visit to Γ changes nothing in this example. It is an exact countermodel to compulsory emission from these invariants." (same file, §1).
- **The half law at Γ** (`{G}gamma-half-01a2913b/Report.md`). With N² = 0 and NL + LN = I, the unique return is M = LNL, and an idempotent readout of B = N + M must be Q = (I ± B)/2 with PQP = P/2: "In particular the coefficient was fixed by idempotence." The half holds exactly when the outgoing test respects the inputs' common symmetry. Without it, a one-parameter family gives PQₐP = (1 + a)P/2.
- **The signed lift is forced, its central sign is not.** "The signed lift is forced to anticommute." But between the split case and the quaternion case: "The three-axis symmetry alone leaves this bit free." "**The discriminating experiment is to compare XY with YX against a shared sign reference.**" (`{G}gamma-logic-01a2913b/Report.md` §5).

""",
6: f"""**Primary sources behind the Drive summary.**
- **First Mark Theorem** (`{E}port-holonomy-3e80/Proof.md`): with any memory, even infinite or quantum, if silence acts as identity and every F19 crossing is an equality of the port update, then "For fixed starting profile x, the final profile y and the single Boolean m indicating whether any turn fired determine the complete memory transformation." Plain words: after any run, only where you ended and whether anything fired matter.
- **Common Core Theorem** (`{W}concordance-3e80/Report.md` §3): "A positive return can distinguish itself from inactivity exactly at the legal memory values outside the image of the common core."
- **Cover law** (`{W}concord-29159/README.md`): a history machine succeeds iff there are sets $C_m$ with $x\\in C_{{i(x)}}$, $g(m)\\in\\bigcap_{{x\\in C_m}}P(x)$, $T_a(C_m)\\subseteq C_{{\\delta(a,m)}}$. "Requiring memory to factor through the present world restricts this to partitions." In the full-permutation family the minima are 2, n and n+1 for static, history and current-world memory.
- **The boundary law** (`{E}boundary-29078/Read.md` §1): "On a finite domain the minimum unrestricted number of new labels is max over attained r of the number of distinct T rows at r." And: "Extra time or random coins independent of the hidden history cannot restore exact recovery."

""",
8: f"""**Primary source.** "A Boolean polynomial of degree at most d reverses on every edge iff no odd collection of legal edges has D_d sum zero." (`{E}clocks-29078/Read.md`). Plain words: a reversal clock of a given degree exists exactly when no odd set of moves cancels.

""",
11: f"""**Primary sources behind the Drive summary** (Dec 20 by folder; all in the collection).
- **29 classes** (`{G}gamma-necessity-01a2913b/Report.md`): "On the original degree rule, asking the current record to enact one continuing interaction forces a unique coarsest partition of 97 viable preparations into 29 classes." Example: "G is compulsory if this permissible identification is made." Limit: "There is no unconditional claim that nature minimizes memory."
- **A built-in phase, no clock.** On every legal edge the phase n advances by one: "n(t)=n(s)+1 mod 4 on every legal edge". "No global clock, Euclidean basis, angle or history register was added." (same file §3).
- **Reciprocal composition does not select** (`{E}gamma-reciprocal-01a2913b/Report.md`): "Every one of the 32 controllers composes with every one of the 1,680 reversible supplements." "Applying D4 to a query and demanding that the query be preserved wherever possible are logically different." With that added obligation the choice is "**I E H H I**, zero-based policy 23"; with the composed all-length obligation plus the permission record, "only the F policy simultaneously attains both minima".
- **Repeating the crossing** (`{E}gamma-joint-01a2913b/Report.md`): "Repeating the actual ordered F19 crossing admits zero of the 119 viable first moves through the next crossing." On any finite graph with the same guard, "a receiver has **at most one** partner for which the ordered F19 crossing can repeat indefinitely." Choosing the least wiring extension gives "original controller **31**. This last result is a conditional selection theorem."
- **D4 cannot move an empty menu** (`{E}gamma-growth-01a2913b/Report.md` §8): "D4 can require an occurrence under a named target and menu. It cannot make an empty menu advance."
- **D4 does not recover the sender** (`{G}gamma-reduction-01a2913b/Report.md`): "The sender selected by the linked contact rule **cannot** be recovered universally from D4."

""",
}
for n,txt in add.items():
    m=re.search(r'^## %d\. '%n, s, re.M); i=m.end()
    j=s.find('**6. Open.**', i)
    s=s[:j]+txt+s[j:]
old="- **C16. F24's own count.**"
new="""- **C17. Which controller is selected depends on the declared criterion.** On the same seven-port receiver: preserving one-send source identification picks policy 23 (I E H H I); the composed all-length obligation with the permission record picks the F policy; the least wiring extension for repeatable crossing picks controller 31 (`3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md`, `gamma-joint-01a2913b/Report.md`). Not a contradiction of fact, but three supplied criteria, three different "selected" next acts.
- **C16. F24's own count.**"""
assert s.count(old)==1; s=s.replace(old,new)
open(p,'w').write(s)
