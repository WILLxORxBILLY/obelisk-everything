#!/usr/bin/env python3
"""Build records/WILLS-WORDS.md from Will's own messages in the Claude Code transcripts.

tracker #104, on Will's word W-079 ("Accept the reference page of my words as a record only").

Read-only over ~/.claude/projects/*obelisk*/*.jsonl (main session files only, not subagent files).
Writes only the output page (default: records/WILLS-WORDS.md next to this repo root).

Usage:
    python3 build.py                 # write the page
    python3 build.py --dump FILE     # also dump every candidate message (raw) for reading
"""
import glob
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
OUT = os.path.join(REPO, "records", "WILLS-WORDS.md")
PROJECTS = os.path.expanduser("~/.claude/projects")

PASTE_LIMIT = 1500

# Judgment calls made by reading the messages (key: the message's transcript timestamp).
# "omit": the whole message is pasted text (a prompt, transcript, log or AI output), omitted
#         even though it is under the length limit.
# ("keep", h, t): keep Will's own first h lines and last t lines; omit the pasted block
#         between them (this overrides the length limit for those lines).
JUDGED = {
    "2026-10-22T07:35:01.694Z": ("keep", 0, 1),  # pasted AI answer on Lean tools, then his line
    "2026-10-22T07:39:19.723Z": ("keep", 1, 0),  # his question, then pasted Hermes and session output
    "2026-10-22T09:22:56.602Z": "omit",          # follow-up prompt drafted by another session, pasted
    "2026-10-22T18:20:47.074Z": ("keep", 3, 0),  # his lines, then a pasted Letta thought process
    "2026-10-23T00:30:14.518Z": ("keep", 1, 1),  # "see this session:", pasted session text, his last line
    "2026-10-23T04:13:22.475Z": ("keep", 1, 0),  # his line, then a pasted response
    "2026-10-23T04:59:13.322Z": ("keep", 1, 0),  # his paragraph, then a pasted podcast transcript
    "2026-10-28T03:32:19.262Z": ("keep", 0, 1),  # pasted Hermes activity log, then his question
}

# The one word elided in the rulings file: the first word of this message. Matched by
# position so that the word itself never appears in this script.
ELIDE_FIRST_WORD_TS = "2026-10-22T09:44:48.264Z"
ELIDE_EXPECT_REST = " both can be true."

EMAIL_RE = re.compile(r"[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}")
TOKEN_RES = [
    re.compile(r"\bsk-[A-Za-z0-9_\-]{16,}"),
    re.compile(r"\b(?:ghp|gho|ghu|ghs|github_pat)_[A-Za-z0-9_]{16,}"),
    re.compile(r"\bcshk_[A-Za-z0-9]{16,}"),  # claude.ai session share keys
    re.compile(r"\bAKIA[0-9A-Z]{16}\b"),
    re.compile(r"\bxox[abpors]-[A-Za-z0-9\-]{10,}"),
    re.compile(r"\bAIza[0-9A-Za-z_\-]{30,}"),
    re.compile(r"\beyJ[A-Za-z0-9_\-]{10,}\.[A-Za-z0-9_\-]{10,}\.[A-Za-z0-9_\-]{10,}"),
    re.compile(r"(?i)\b(?:api[_-]?key|token|secret|bearer)\b\s*[:=]?\s*[A-Za-z0-9_\-]{24,}"),
]


def short_name(folder):
    base = os.path.basename(folder)
    wt = "-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-"
    if base.startswith(wt):
        return base[len(wt):]
    if base == "-Users-agent-Documents-obelisk-obelisk-repo":
        return "obelisk-repo"
    if base == "-Users-agent-Documents-obelisk":
        return "obelisk"
    return base


def text_of(content):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        if any(isinstance(b, dict) and b.get("type") == "tool_result" for b in content):
            return None
        # Drop blocks the app adds (system reminders, IDE context), which start with "<".
        parts = [b.get("text", "") for b in content
                 if isinstance(b, dict) and b.get("type") == "text"
                 and not b.get("text", "").lstrip().startswith("<")]
        if not parts:
            return None
        return "\n".join(parts)
    return None


def is_will(rec):
    if rec.get("type") != "user" or rec.get("isSidechain") or rec.get("isMeta"):
        return None
    if rec.get("isCompactSummary"):
        return None
    t = text_of((rec.get("message") or {}).get("content"))
    if t is None:
        return None
    s = t.lstrip()
    if not s or s.startswith("<"):
        return None
    if s.startswith("This session is being continued from a previous conversation"):
        return None
    return t


def collect():
    msgs, seen = [], set()
    for folder in sorted(glob.glob(os.path.join(PROJECTS, "*obelisk*"))):
        if not os.path.isdir(folder):
            continue
        sname = short_name(folder)
        for path in sorted(glob.glob(os.path.join(folder, "*.jsonl"))):
            sid = os.path.basename(path)[:8]
            buttons = None  # actions of the most recent wrap_up in this transcript
            with open(path, encoding="utf-8") as fh:
                for line in fh:
                    try:
                        rec = json.loads(line)
                    except ValueError:
                        continue
                    if rec.get("type") == "assistant" and not rec.get("isSidechain"):
                        for b in (rec.get("message") or {}).get("content") or []:
                            if (isinstance(b, dict) and b.get("type") == "tool_use"
                                    and "wrap_up" in (b.get("name") or "")):
                                acts = (b.get("input") or {}).get("actions") or []
                                if isinstance(acts, str):
                                    try:
                                        acts = json.loads(acts)
                                    except ValueError:
                                        acts = []
                                buttons = [a for a in acts if isinstance(a, dict)]
                        continue
                    t = is_will(rec)
                    if t is None:
                        continue
                    key = rec.get("uuid") or (rec.get("timestamp"), t)
                    dkey = (rec.get("timestamp"), t)
                    if key in seen or dkey in seen:
                        continue
                    seen.add(key)
                    seen.add(dkey)
                    match = None
                    if buttons:
                        st = t.strip()
                        for a in buttons:
                            lab = (a.get("label") or "").strip()
                            msg = (a.get("message") or "").strip()
                            if st and (st == lab or st == msg):
                                match = lab or a.get("action") or "(no label)"
                                break
                    msgs.append({"ts": rec.get("timestamp") or "", "session": sname,
                                 "sid": sid, "text": t, "button": match})
    msgs.sort(key=lambda m: m["ts"])
    return msgs


def scrub(text):
    """Return (text, n_emails, n_tokens)."""
    n_e = len(EMAIL_RE.findall(text))
    text = EMAIL_RE.sub("[e-mail omitted]", text)
    n_t = 0
    for rx in TOKEN_RES:
        n_t += len(rx.findall(text))
        text = rx.sub("[key or token omitted]", text)
    return text, n_e, n_t


def quote(text):
    return "\n".join("> " + ln if ln.strip() else ">" for ln in text.rstrip("\n").split("\n"))


def day(ts):
    return ts[:10]


def build(msgs):
    counts = {"included": 0, "partial": 0, "pasted_long": 0, "pasted_judged": 0,
              "slur": 0, "email": 0, "token": 0, "button": 0}
    body = []
    for m in msgs:
        ts, text = m["ts"], m["text"]
        head = "**%s UTC** · `%s` (session %s) · %s" % (
            ts.replace("T", " ").replace("Z", "")[:19], m["session"], m["sid"],
            "matches a button" if m["button"] else "typed")
        if m["button"]:
            head += " · button label: \u201c%s\u201d" % m["button"]
            counts["button"] += 1
        judged = JUDGED.get(ts)
        if judged == "omit" or (judged is None and len(text) > PASTE_LIMIT):
            if judged is None:
                reason = "text pasted from another tool or person (%d characters)" % len(text)
                counts["pasted_long"] += 1
            else:
                reason = ("text pasted from another tool or person (%d characters, judged by reading)"
                          % len(text))
                counts["pasted_judged"] += 1
            body.append(head + "\n\n*[Placeholder, %s: message omitted, %s.]*\n" % (day(ts), reason))
            continue
        notes = []
        if ts == ELIDE_FIRST_WORD_TS:
            first, rest = re.match(r"(\S+)(.*)", text, re.S).groups()
            assert rest.startswith(ELIDE_EXPECT_REST), "elision target changed"
            text = "[word omitted]" + rest
            counts["slur"] += 1
            notes.append("*[Placeholder, %s: one word omitted, as in the rulings file.]*" % day(ts))
        segments = [text]
        gap = None
        if isinstance(judged, tuple):
            _, h, t = judged
            lines = text.rstrip("\n").split("\n")
            kept_h, kept_t = lines[:h], (lines[-t:] if t else [])
            cut = lines[h:len(lines) - t]
            gap = ("*[Placeholder, %s: pasted block omitted, text from another tool or person "
                   "(%d characters).]*" % (day(ts), len("\n".join(cut))))
            segments = ["\n".join(kept_h).strip("\n"), "\n".join(kept_t).strip("\n")]
            counts["partial"] += 1
        n_e = n_t = 0
        out = []
        for seg in segments:
            seg, e, k = scrub(seg)
            n_e += e
            n_t += k
            out.append(seg)
        if n_e:
            counts["email"] += 1
            notes.append("*[Placeholder, %s: e-mail address omitted.]*" % day(ts))
        if n_t:
            counts["token"] += 1
            notes.append("*[Placeholder, %s: key or token omitted.]*" % day(ts))
        if gap is None:
            parts = [quote(out[0])]
        else:
            parts = ([quote(out[0])] if out[0] else []) + [gap] + ([quote(out[1])] if out[1] else [])
        counts["included"] += 1
        body.append(head + "\n\n" + "\n\n".join(parts + notes) + "\n")
    return body, counts


HEADER = """# Will's words

A record of Will's own messages in the Obelisk Claude Code sessions, verbatim and dated, in time order. Built on Will's word W-079 ("Accept the reference page of my words as a record only"), tracker #104.

**This page is a record, not a set of rules.** Nothing on it is adopted, approved or binding by being here. Will's rulings live in `theory/APPROVALS.jsonl`; where this page and that file differ, that file governs, and the latest Will approval governs each claim.

How to read an entry: the UTC time, the session folder's short name and the first eight characters of the transcript file, then "typed" or "matches a button". "Matches a button" means the message's exact text equals the label or the drafted message of a button the session offered in its most recent next-step box before that message; the button's label follows. It does not prove the button was clicked, and when the text equals the drafted message, the wording was written by the session, not by Will.

Left out, each marked by a one-line placeholder with the date and reason: text Will pasted from another tool or person (messages over 1,500 characters, and messages that are mostly a quoted transcript, log or AI output); one word in a message of 2026-10-22, as in the rulings file; e-mail addresses; keys and tokens.

Source: the main session transcripts under `~/.claude/projects/` whose folder name contains "obelisk" (subagent files excluded). Generator: `records/runs/20261029-organization/wills-words/build.py` (read-only over the transcripts). Generated: %s; messages up to %s.

---
"""


def main():
    msgs = collect()
    if "--dump" in sys.argv:
        dump = sys.argv[sys.argv.index("--dump") + 1]
        with open(dump, "w", encoding="utf-8") as fh:
            for i, m in enumerate(msgs):
                fh.write("=== #%d %s | %s %s | len %d | button=%s\n%s\n\n" % (
                    i, m["ts"], m["session"], m["sid"], len(m["text"]), m["button"], m["text"]))
    body, c = build(msgs)
    import datetime
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    last = msgs[-1]["ts"].replace("T", " ")[:16] + " UTC" if msgs else "none"
    footer = """---

## Count

- Messages found: %d
- Messages included (whole or in part): %d, of which %d with a pasted block cut out
- Placeholders, pasted text over 1,500 characters: %d
- Placeholders, mostly pasted text (judged by reading): %d
- Placeholders, the one omitted word: %d
- Messages with an e-mail address omitted: %d
- Messages with a key or token omitted: %d
- Messages that match a button: %d
""" % (len(msgs), c["included"], c["partial"], c["pasted_long"], c["pasted_judged"],
       c["slur"], c["email"], c["token"], c["button"])
    with open(OUT, "w", encoding="utf-8") as fh:
        fh.write(HEADER % (now, last) + "\n" + "\n".join(body) + "\n" + footer)
    print(footer)


if __name__ == "__main__":
    main()
