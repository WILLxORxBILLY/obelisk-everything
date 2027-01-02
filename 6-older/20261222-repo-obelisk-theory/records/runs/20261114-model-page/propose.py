"""Build the proposed approved text from theory/CURRENT-POSITION.md without touching it (tracker #219).

Agent-written 2026-11-14 by the head session b7231f99. Usage, from the repository root:
    python3 records/runs/20261114-model-page/propose.py OUT.md
It reads theory/CURRENT-POSITION.md, applies the exact replacements below (each old text must occur
exactly once), and writes the result to OUT.md. Nothing in theory/ is written. "W-105" is a
placeholder for the next approvals key; no approvals row exists until Will approves.
"""
import sys
from pathlib import Path

SRC = Path("theory/CURRENT-POSITION.md")
text = SRC.read_text(encoding="utf-8")


def swap(old: str, new: str) -> None:
    global text
    assert text.count(old) == 1, (text.count(old), old[:80])
    text = text.replace(old, new)


# 1. Cells stay put (section 2).
swap(
    "with coordinates on the three axes, one point per moment at which it is present. [W-018]",
    "with coordinates on the three axes, the same point at every moment at which it is present. [W-018]",
)

# 2. New paragraph: what the space, the inside, the outside and the boundary are (after the W-101 line).
swap(
    'in the physics sense yes we are doing coordinate transformation which i want to make clear." [W-101]\n',
    'in the physics sense yes we are doing coordinate transformation which i want to make clear." [W-101]\n'
    "\n"
    'Will, 2026-11-13 and 2026-11-14, on what the space, the inside, the outside and the boundary are: '
    '"there is no more "content". Content is newtonian physics thinking. the space exists or does not. '
    'the space may have expression."; "what is spread over the system is an interior field of notional '
    'factspace with its own dynamics and quasi boundary (what you had been referring to as surface)."; '
    '"the exterior is the expressionspace with its own dynamics."; and, of the boundary, "in systems '
    'wherever you look there are boundaries that form naturally". He adds: ""fact" and "expression" are '
    'just analagous langusge." These sentences say what the things are. How the two fields and the '
    "boundary behave is not stated here: it is to be derived from how such things work in the natural "
    'world and then tested (Will, 2026-11-14: "i\'m not trying to create my own physics here i will be '
    'guided by the way things work in the natural world"). No law of either field or of the boundary is '
    "chosen. [W-105]\n",
)

# 3. Agents drive what is expressed, not cells (section 2).
swap(
    "- an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell.",
    "- an agent is whatever drives what is expressed across cells toward a target pattern and back to it when disturbed, and is not itself a cell.",
)
swap(
    "the target pattern toward which the cells it moves tend and return when disturbed.",
    "the target pattern toward which what it drives tends and returns when disturbed.",
)
swap(
    "Nothing here says how cells move (W-050) or whether agents persist across moments.",
    "Nothing here says how what is expressed at cells changes (W-050) or whether agents persist across moments.",
)

# 4. Departure (section 3): the October sentence kept in place as history.
swap(
    'Will: "we\'re ditching the fixity of the height when measuring the departure ray." Departure is still '
    "measured from the surface at the cell's current height (d = r − (1 − h));",
    'Will, 2026-10-22: "we\'re ditching the fixity of the height when measuring the departure ray." (History: '
    "said when cells were pictured as travelling; a cell is a fixed place, W-090.) Departure is measured "
    "from the surface at the cell's height (d = r − (1 − h));",
)

# 5. The energy sentence: his intended meaning of absorption; the balance is derived.
swap(
    'and absorbed energy is work that then changes the interior structure" Its formal integration and its test remain open. [W-095]',
    'and absorbed energy is work that then changes the interior structure" This is his intended meaning of '
    "absorption, work done on the interior, and not a stipulated law (his sentence of 2026-11-14 in section 2). "
    "The actual balance at the boundary, what is reflected, what is transmitted, what is dissipated there and "
    "what is stored, is to be derived from governing equations. Its formal integration and its test remain "
    "open. [W-095; W-105]",
)

# 6. The top point: no claim that A receives nothing; no L1; the pasted wording kept as history.
swap(
    'Will answered with a pasted block that asks for this distinction to be recorded exactly: "The receiving '
    "surface runs all the way up to A as a punctured cone (L1 > 0 approaching 0 with no arbitrary cutoff "
    "distance), while the top point A itself (L1 = 0) remains the strict vacuum state that nothing lands on "
    'or moves into." (pasted text) [W-099]',
    "Will answered with a pasted block (W-099; its wording is kept in the approvals file as history and is "
    "not carried here). As reviewed on 2026-11-14: the boundary extends to A without an imposed cutoff. "
    "Whether the incident flux or any field vanishes at A remains to be derived. The State Law's L1 is not "
    "used in this sentence. [W-099; W-105]",
)

# 7. Yesterday's items 1 to 3: results about one instrument.
swap(
    "Items 1 to 3 are on the cone counted all the way round the centre line,",
    "Items 1 to 3 are results about one instrument: each place's sending landing wholly where its two arms "
    "reach, and a row of stores on the surface that fill and reply. They are not results about two fields "
    "meeting at a boundary (section 2). They are on the cone counted all the way round the centre line,",
)

# 8. Section 12: the withdrawal of fixity is history; the theory's silence is about expression.
swap(
    "settle the unit (the cell), the withdrawal of height and azimuth fixity, the occupant domain (height below 1),",
    "settle the unit (the cell), the occupant domain (height below 1),",
)
swap(
    "The aggregation characterization filed in TC-020 stays evidence only and does not apply. [W-016–W-029]",
    "The aggregation characterization filed in TC-020 stays evidence only and does not apply. The withdrawal "
    "of height and azimuth fixity ruled the same day belonged to the picture in which cells travel and is "
    "history since W-090. [W-016–W-029]",
)
swap(
    "The theory itself does not say how cells move. [W-050]",
    "The theory itself does not say how what is expressed at cells changes. [W-050]",
)

Path(sys.argv[1]).write_text(text, encoding="utf-8")
print("written", sys.argv[1], len(text.split("\n")), "lines")
