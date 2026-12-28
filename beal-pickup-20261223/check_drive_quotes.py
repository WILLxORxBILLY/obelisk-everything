"""Check that every quote this folder takes from the 23 December Drive syntheses appears word for
word in the repository copies (5-conversations/20261223-drive-recovery-syntheses/, copied byte for
byte from Drive; checksums in ../20261223-drive-recovery-syntheses.sha256).  Whitespace and the
markdown escapes of the copies (\\#, \\*, $...$) are normalised; words are not."""
import re, os, sys
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "5-conversations", "20261223-drive-recovery-syntheses")
QUOTES = [
 ("CROSSINGS-CONTINUITY-AND-ADMISSION.md", "The crossing law itself produces a future distinction, but does not select a new act"),
 ("CROSSINGS-CONTINUITY-AND-ADMISSION.md", "opens a later request that was not readable from immediate permissions. It does not choose the request or create a new independent variable."),
 ("CROSSINGS-CONTINUITY-AND-ADMISSION.md", "A derived profile is not self-admitting"),
 ("CROSSINGS-CONTINUITY-AND-ADMISSION.md", "A roster supplied by the compiler is not a derivation of enlistment."),
 ("CROSSINGS-CONTINUITY-AND-ADMISSION.md", "exactly characterize its joint attained support, provided singleton predicates are available"),
 ("OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md", "The actual mathematical route is more specific than saying that positivity automatically creates a second entity. Singleton and inert two-state countermodels defeat that implication."),
 ("WITNESS-TO-AUTONOMY-AND-COST.md", "The four-state 0011 result concerns a minimum predictable periodic schedule under its persistence/coverage assumptions. The oscillator shows why an unrestricted sequence of future offsets may instead force infinitely many classes."),
 ("MULTI-CUT-COMPLEXITY-AND-ADMISSION.md", "impose both no-new-witness outside span(q,x) and preservation of positive comparisons on deterministic indexed map F_q. Exactly F_q(x)=x+e(q)B(x,q)q follows, and e(q) is free. Global equivariance plus one observed change forces all turns; the idle rule remains admissible without motion."),
 ("GAMMA-FROM-RETENTION-TO-SELECTION.md", "arbitrary port effect on full memory, silence as identity, and full F19 crossing equality, all positive paths with the same endpoints have equal effects"),
 ("GAMMA-FROM-RETENTION-TO-SELECTION.md", "Retain endpoint and one first-activity bit."),
 ("GAMMA-FROM-RETENTION-TO-SELECTION.md", "selection follows only after declaring the criterion"),
 ("HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md", "future continuation is an additional premise: bare otherness does not itself supply evolution."),
 ("HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md", "Silent crossing and refusal differ: position may change without new knowledge, whereas refusal does not enact the interaction."),
 ("HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md", "This forces what new distinction must be acquired, not which participant supplies it."),
 ("FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md", "consecutive answers transform (a,b)→(b,¬a). Four successful-contact futures suffice, but named-edge permission takes six."),
 ("FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md", "Named-edge permissions require 2n states, not four."),
 ("RECURSIVE-MEMORY-AND-OBSERVATION.md", "A fixed mark on a fixed deterministic orbit has entropy zero."),
]
def norm(t):
    t = t.replace("\\", "")
    t = re.sub(r"\$+", "", t)
    t = t.replace("\\_", "_").replace("_", "_")
    return re.sub(r"\s+", " ", t).strip()
ok = 0
for f, q in QUOTES:
    text = norm(open(os.path.join(D, f), encoding="utf-8").read())
    hit = norm(q) in text
    ok += hit
    if not hit: print("NOT FOUND:", f, "|", q[:90])
print(f"{ok} of {len(QUOTES)} quotes found word for word in the repository copies")
