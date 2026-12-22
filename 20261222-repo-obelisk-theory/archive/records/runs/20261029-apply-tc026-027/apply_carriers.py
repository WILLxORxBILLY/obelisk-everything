# tracker #103: applies the proposed carrier texts of TC-026 (tracker #101, final at 9a223c2) and TC-027 (tracker #102,
# final at b6e4d10) to the Markdown carriers, TC-026's notes first on shared lines. Every edit checks the exact anchor it
# relies on and the line number the record names, and refuses to run twice. No line is added, removed or moved.
# It reproduces the committed state, including the three tag drops at the end (Changes at application).
# ONTOLOGY.json is edited by apply_ontology.py; CLAIMS.jsonl by apply_register_notes.py.
# Usage: python3 apply_carriers.py <worktree root>
import sys
from pathlib import Path

root = Path(sys.argv[1])
edits = []  # (path, line, kind, anchor, text)


def at_end(path, line, must, text):
    edits.append((path, line, 'end', must, text))


def after(path, line, anchor, text):
    edits.append((path, line, 'after', anchor, text))


def replace(path, line, old, new):
    edits.append((path, line, 'replace', old, new))


CP = 'theory/CURRENT-POSITION.md'
TH = 'theory/THEORY.md'
SIG = 'theory/formalization/SIGNATURE.md'
SYN = 'theory/formalization/SYNTAX.md'
TR = 'theory/formalization/TRACE.md'
ONT = 'theory/formalization/ONTOLOGY.md'
LEAN = 'theory/formalization/LEAN.md'
GAPS = 'theory/formalization/GAPS.md'
CR = 'theory/CONNECTED-RESEARCH.md'
CM = 'theory/proofs/CLAIM-MAP.md'

# ---- TC-026 (W-054), section A
at_end(CP, 35, 'Will: "Unsure" (D4). Not revised, not retired.',
       ' **Answered 2026-10-29 (TC-026, W-054):** asked what an agent is now that cells are the units, Will answered "3", choosing the reading put to him as: an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell". The definition above keeps its form with cells in place of content and expression as the things worked on: an agent is not one cell and not a cluster of cells, and its reference configuration is the target pattern toward which the cells it moves tend and return when disturbed, distinct from the present configuration and from A. The reading put to Will does not mention the clause "to some varying degree, that content is expressed"; whether it has a cell counterpart is not yet said. Nothing here says how cells move (W-050) or whether agents persist across moments. [W-054]')
at_end(CP, 37, 'The first sentence is pending D4. [W-018]',
       ' **TC-026 (2026-10-29, W-054):** D4 is answered ("3": an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell). The first sentence stands as S48\'s words. Since an agent is not a set of cells, one agent containing another cannot be read as one set of cells inside another; what it does mean is not yet said. [W-054]')
at_end(CP, 122, "(The agent's referent is open after TC-020, D4.)",
       ' (Answered 2026-10-29, TC-026, W-054: an agent is whatever moves cells toward a target pattern and back to it when disturbed. L2 is still never computed from agents in the theory.)')
at_end(CP, 271, 'what an agent is ("Unsure")',
       ' **TC-026 (2026-10-29, W-054):** of the items listed above as left open, what an agent is and agent form are answered: Will, "3" (an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell). This note concerns those two items only.')
# section B
at_end(TH, 20, 'and others listed in TC-020) are not decided here.',
       ' *Note, 2026-10-29 (TC-026, W-054):* what an agent is has since been answered (Will: "3"; see §3).')
at_end(TH, 59, 'Nothing here replaces it.',
       ' *Answered, 2026-10-29 (TC-026, W-054):* asked what an agent is now that cells are the units, Will answered "3", choosing the reading put to him as: an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell". The definition above keeps its form with cells in place of content and expression as the things worked on. An agent is not one cell and not a cluster of cells; its reference configuration is the target pattern toward which the cells it moves tend and return when disturbed, distinct from the present configuration and from the axiom. The reading put to Will does not mention the clause "to some varying degree, that content is expressed"; whether it has a cell counterpart is not yet said. "Agents can contain smaller agents" stands as Will\'s words; what containment means for agents that are not sets of cells is not yet said. Nothing here selects a law of motion (W-050).')
at_end(TH, 164, 'is open (TC-020, D4).',
       ' *Answered, 2026-10-29 (TC-026, W-054):* an agent is whatever moves cells toward a target pattern and back to it when disturbed (§3); the general theory still does not compute activation from agents.')
# section D
after(SIG, 35, 'what an agent is now is open (D4, "Unsure").**',
      ' **TC-026 (2026-10-29, W-054, "3"):** an agent is whatever moves cells toward a target pattern and back to it when disturbed; it is not itself a cell, not one cell and not a cluster of cells. The referent note is answered.')
after(SIG, 35, 'agent detector is selected; referent open.',
      ' (Answered 2026-10-29, TC-026, W-054.)')
at_end(SIG, 64, 'L2 is never computed from agents: G14.)',
       ' (TC-026, W-054: these encode the old unit and do not carry over to cells. An agent is not a cluster of cells; whether it has one definite set of cells it moves, and whether it must move at least one, waits on Will\'s answer. No cell-form field is encoded.)')
at_end(SYN, 14, "the agent's referent is open, D4)",
       ' [D4 answered 2026-10-29, TC-026, W-054: an agent is not a cell; it moves cells toward a target pattern]')
at_end(SYN, 76, '(Referent open after TC-020, D4.)',
       ' (Cell reading, TC-026, W-054: agent g moves cells toward its reference configuration and back when disturbed; still primitive, no test.)')
after(TR, 72, "**TC-020: the agent's referent is open (D4); `Agents` is left as is.**",
      ' **TC-026 (W-054, "3"):** an agent is not a cluster of cells, so the cluster reading that `Agents` encodes (Will\'s wording of 2026-10-11, revised by W-008 on 2026-10-15) does not carry over to cells; `Agents` is kept as preserved bytes and no cell-form agent is encoded.')
replace(ONT, 54, '"associated content (1..*); referent open, D4"',
        '"associated content (1..*); referent open, D4; answered TC-026, W-054"')
after(ONT, 134, 'what an agent is is open (D4, "Unsure").',
      ' Answered 2026-10-29 (TC-026, W-054, "3"): an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell.')
after(LEAN, 264, '(D4 open)',
      ' [D4 answered 2026-10-29, TC-026, W-054; no cell-form agent is encoded, see TC-026]')
after(CR, 114, 'content and expression are no longer units (D4).',
      ' Since 2026-10-29 (W-054) it is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell.')
at_end(CM, 351, 'D2, D4, D5, D6, D8, D11–D15 of TC-020 stay open.',
       ' (TC-026, 2026-10-29: D4 and D15 are answered by W-054; no agent encoding for cells is added.)')
at_end(CM, 373, 'no agent replacement (D4).',
       ' (TC-026: D4 answered by W-054; no agent replacement is encoded.)')

# ---- TC-027 (W-055), section A
at_end(CP, 120, 'applies only if it is ever reversed.',
       ' **Answered 2026-10-29 (TC-027, W-055):** asked whether L2 is given from outside, computed from the cells, or still unsure, Will answered "Keep it given from outside". This line stands as ruled: the theory receives L2 as one value per window, or missing, and never computes it, from cells, agents or anything else. An application may measure activation, or break it down, as it declares; the theory\'s L2 is the value it supplies. The aggregation characterization filed in TC-020 stays evidence only and does not apply. [W-055]')
at_end(CP, 271, 'This note concerns those two items only.',
       ' **TC-027 (2026-10-29, W-055):** of the items listed above as left open, whether L2 may be computed from cells is answered: Will, "Keep it given from outside" (L2 stays supplied). This note concerns that item only.')
# section B
at_end(TH, 20, 'what an agent is has since been answered (Will: "3"; see §3).',
       ' *Note, 2026-10-29 (TC-027, W-055):* whether the activation value may be computed from cells has since been answered: it stays given from outside (§5).')
at_end(TH, 148, 'until ruled, the received form stands.',
       ' *Answered, 2026-10-29 (TC-027, W-055):* asked whether this value is given from outside or computed from the cells, Will answered "Keep it given from outside". The received form stands as ruled. An application may measure activation or break it down as it declares; the theory takes the value the application supplies.')
# section D
after(SIG, 85, 'whether it may be computed from cells is open (D5, "Unsure").',
      ' **TC-027 (2026-10-29, W-055, "Keep it given from outside"):** D5 answered; received, never computed by the theory, from cells, agents or anything else.')
after(TR, 35, 'Lean ✓ (D5 open)',
      ' **TC-027 (W-055):** D5 answered in the received sense; the Lean encoding (input data) already is that sense.')
at_end(GAPS, 151, 'the wording rests on units that are no longer the theory\'s.',
       ' **Note 2026-10-29 (TC-027, W-055):** Will, "Keep it given from outside": the ruling above stands, and D5 is answered in its sense.')
after(LEAN, 265, '(D5 open)',
      ' [D5 answered 2026-10-29, TC-027, W-055: no aggregation of activation is to be encoded; L2 stays received]')
at_end(CR, 367, 'frame the question of whether L2 is supplied or computed from cells',
       ' *Note, 2026-10-29 (TC-027, W-055):* the question whether L2 is supplied or computed from cells is answered: Will, "Keep it given from outside". The sources stay prior art for context.')
at_end(CM, 351, 'D4 and D15 are answered by W-054; no agent encoding for cells is added.)',
       ' (TC-027, 2026-10-29: D5 is answered by W-055; no aggregation of activation is to be encoded.)')
at_end(CM, 373, '(TC-026: D4 answered by W-054; no agent replacement is encoded.)',
       ' (TC-027: D5 answered by W-055; L2 stays received.)')

# ---- Changes at application (tracker #103), after both records' notes: drop three trailing approval tags, because the
# register reads a trailing bracket tag as the line's approval (option A at 9785475 for line 35; review finding 1 for
# lines 37 and 120). Each note already names its ruling at its start. The records' tables keep the reviewed text.
replace(CP, 35, 'or whether agents persist across moments. [W-054]', 'or whether agents persist across moments.')
replace(CP, 37, 'what it does mean is not yet said. [W-054]', 'what it does mean is not yet said.')
replace(CP, 120, 'stays evidence only and does not apply. [W-055]', 'stays evidence only and does not apply.')

files = {}
for path, *_ in edits:
    if path not in files:
        files[path] = (root / path).read_text(encoding='utf-8').split('\n')
counts = {}
for path, line, kind, anchor, text in edits:
    lines = files[path]
    s = lines[line - 1]
    if kind != 'replace':
        assert text not in s, f'already applied: {path}:{line}'
    if kind == 'end':
        assert anchor in s, f'anchor missing: {path}:{line}: {anchor[:60]}'
        s = s + text
    elif kind == 'after':
        assert s.count(anchor) == 1, f'anchor not unique: {path}:{line}: {anchor[:60]}'
        s = s.replace(anchor, anchor + text)
    else:
        assert s.count(anchor) == 1, f'old text not unique: {path}:{line}: {anchor[:60]}'
        s = s.replace(anchor, text)
    lines[line - 1] = s
    counts[path] = counts.get(path, 0) + 1
for path, lines in files.items():
    (root / path).write_text('\n'.join(lines), encoding='utf-8')
for path in sorted(counts):
    print(f'{path}: {counts[path]} edit(s)')
print('total', sum(counts.values()))
