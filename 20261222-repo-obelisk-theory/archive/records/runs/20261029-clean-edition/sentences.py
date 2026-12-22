# tracker #106: the sentence splitter shared by check_no_new_content.py and the counts in RESULTS.md. Read-only.
# A line is cut into units: ruling tags such as "[S49]" or "[W-016; W-018]" are units of their own, and the rest is
# cut into sentences after ". ", "? " or "! " (closing quotes, brackets and emphasis stay with the sentence) when the
# next character starts a sentence (a capital, a digit, a quote, a bracket or emphasis). The same splitter runs on the
# old and the new text, so a sentence that did not change splits the same way in both.
import re

TAG = re.compile(r"\[(?:[^\[\]]*\b(?:S\d|C\d\d|M\d|W-?\d{3})[^\[\]]*)\](?!\()")
END = re.compile(r"[.!?][\"”’)\]*]*\s+")
STARTS = re.compile(r"[A-Z0-9\"“\[(`*]")
WORD = re.compile(r"[a-z0-9][a-z0-9'’]*")


def units(line: str):
    """[(kind, text)] for one line: kind is 'tag' or 'sentence'. Markup-only lines give nothing."""
    text = line.strip()
    if not text or text.startswith("#") or text.startswith("```"):
        return []
    if text.startswith("- "):
        text = text[2:]
    out = []
    pos = 0
    for m in TAG.finditer(text):
        out += _sentences(text[pos:m.start()])
        out.append(("tag", m.group(0)))
        pos = m.end()
    out += _sentences(text[pos:])
    return out


def _sentences(chunk: str):
    chunk = chunk.strip()
    out, start = [], 0
    for m in END.finditer(chunk):
        if m.end() < len(chunk) and STARTS.match(chunk[m.end()]):
            out.append(chunk[start:m.end()].strip())
            start = m.end()
    if chunk[start:].strip():
        out.append(chunk[start:].strip())
    return [("sentence", s) for s in out if s]


def tag_keys(tag: str):
    keys = re.findall(r"\bW-\d{3}\b|\bS\d{1,3}\b|\bC\d\d\b|\bM\d+\b", tag)
    for a, b in re.findall(r"\bW-(\d{3})–W-(\d{3})\b", tag):  # a range such as [W-016–W-029]
        keys += [f"W-{n:03d}" for n in range(int(a), int(b) + 1)]
    return set(keys)


def words(text: str):
    return WORD.findall(text.lower().replace("’", "'"))


def file_units(text: str):
    """[(line number, kind, text)] for a whole Markdown file."""
    return [(n, kind, u) for n, line in enumerate(text.split("\n"), 1) for kind, u in units(line)]
