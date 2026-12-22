"""tracker #95: the guard's test that Amendment v3.0 is in force at the --word commit (A3.9 (a), [v3.1] items 1-4;
review94 finding 8; the head's answer 4 to ratchet's first pass).

word_reasons(word) returns the reasons to refuse (empty = in force), each checked through git, nothing written:
  0. the word is a commit in HEAD's history (runloop.guard checks this too, as #92's guard did);
  1. at the word commit, PROTOCOL.md's section "## Amendment v3.0" exists and the first line of the text block under
     its heading (the line after the ```text fence) is exactly IN_FORCE_LINE; the NOT IN FORCE candidate line, which
     contains the words "IN FORCE", does not pass; the exact line occurs on a line of its own once in the file;
  2. HEAD's v3.0 section (from its heading to the end of the file) is byte-identical to the word commit's;
  3. the in-force commit (the first commit in HEAD's history whose v3.0 section starts with the exact line) differs
     from its first parent in that section's first block line only, and (the head's note N1 on the v3.1 recheck)
     from the REVIEWED state too: REVIEWED_COMMIT's v3.0 section, whose sha256 is pinned here (REVIEWED_SECTION_SHA),
     so the one-line check compares against what starscream reviewed, not merely against whatever the parent is;
  4. predictions94.md exists at the word commit and at HEAD with the pinned sha256.
scripts_reasons(word, rels, inforce=c) checks that every R2 script is tracked at the word commit, equal in the worktree
to its blob there, and unchanged from the word commit to HEAD ([v3.1] item 4); and that at the word commit it equals the
in-force commit's (tracker #96: with no exception; v3.0's key move at (c) is gone, review96 finding 2).
Every function takes `repo` so the tests (T1) can run them on a made-up repository.
Standard library only. tracker #95

tracker #96 (W-046, Amendment v4.0): the same checks for v4.0 in place of v3.0: HEADING '## Amendment v4.0' and its
IN_FORCE_LINE (A4.5); the in-force commit is the first one whose v4.0 section (its heading to the end of the file)
starts with that line, and every R2 script at the --word commit equals that commit's, with no exception (review96
finding 2 of the text review). Further reasons:
  - REVIEWED_COMMIT, REVIEWED_SECTION_SHA (starscream's recheck of v4.0) and PREDICTIONS96_SHA are the head's to set;
    while any is None the guard refuses;
  - predictions96.md at the word commit and at HEAD has PREDICTIONS96_SHA, beside predictions94.md's pin;
  - A4.5 item 7: at the word commit and at HEAD, the lines from the v3.0 heading up to the v4.0 heading are byte for
    byte V3_COMMIT's v3.0 section (8cef71a, where v3.0 went in force and the first run was made; sha256 pinned in
    V3_SECTION_SHA), so the first run's record cannot be edited.
"""
import hashlib
import os
import subprocess

import inputs as INP

IN_FORCE_LINE = 'AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)'          # tracker #96 (v3.0's: tracker #94)
HEADING = '## Amendment v4.0'                                              # tracker #96
NAME = HEADING[3:]                                                         # 'Amendment v4.0', in the reasons
PROTOCOL = 'records/runs/20261028-first-real-check/PROTOCOL.md'
PREDICTIONS = 'records/runs/20261028-first-real-check/predictions94.md'
PREDICTIONS_SHA = '85373e26f1b728c15d38cd2d08d3a1bfe8fb011fff027990570eb3464fd2d147'   # at 50c7235; v3.2 A3.9 (a) 3
# tracker #96: the three constants below name the reviewed state (v4.3, c16dc53), set on the head's word after
# starscream's recheck; were any None, every call-making script would refuse (unset_reasons).
# The reviewed state: its v4.0 section (section_sha(<commit>)); the in-force commit may differ from it in the block's
# first line only.
REVIEWED_COMMIT = 'c16dc536dac584b2a8ee0c6fd2ff0f20a7e06ee5'          # v4.3, with the review of the scripts (head)
REVIEWED_SECTION_SHA = 'c8372dc07ad37083c8b86d134cdeef9f11fa95323508ebe11b0a264af1ffcceb'   # section_sha(c16dc53)
PREDICTIONS96 = 'records/runs/20261028-first-real-check/predictions96.md'
PREDICTIONS96_SHA = '5b21e60064795addd9696c8fe9b9f958d57671b22cf60cd650f140cea4f3a08b'      # unchanged since 608a049
# the first run's record (tracker #96): v3.0 as it went in force at 8cef71a stays byte-identical
V3_HEADING = '## Amendment v3.0'
V3_COMMIT = '8cef71a35a6249ad886cc46432a392aa212c6cd1'
V3_SECTION_SHA = 'c9bcb808d80f64e4ffe7a755e68a8d621ac81426d17470b96ddad5fe64d50e55'   # 627 lines, A4.5 item 7


def git(repo, *a):
    return subprocess.run(['git', '-C', repo, *a], capture_output=True)


def show(repo, commit, rel):
    """The bytes of rel at commit, or None."""
    r = git(repo, 'show', f'{commit}:{rel}')
    return r.stdout if r.returncode == 0 else None


def section(raw, heading=None, until=None):
    """The section's lines (bytes split on \\n), from its heading line to the end of the file, or None. tracker #96:
    v4.0's by default; with `until`, the lines stop before the first later line starting with that heading."""
    if raw is None:
        return None
    heading = (heading or HEADING).encode()
    lines = raw.split(b'\n')
    for i, ln in enumerate(lines):
        if ln.startswith(heading):
            for j in range(i + 1, len(lines)):
                if until and lines[j].startswith(until.encode()):
                    return lines[i:j]
            return lines[i:]
    return None


def section_sha(commit, repo=None, protocol=PROTOCOL, heading=None):
    """tracker #96: the sha256 of a commit's section, lines joined by \\n (the value REVIEWED_SECTION_SHA pins)."""
    sec = section(show(repo or INP.REPO, commit, protocol), heading)
    return None if sec is None else hashlib.sha256(b'\n'.join(sec)).hexdigest()


def v3_reasons(repo, protocol, commits, v3_commit=V3_COMMIT, v3_sha=V3_SECTION_SHA):
    """tracker #96, A4.5 item 7: at each commit, the lines from the v3.0 heading up to (not including) the v4.0 heading
    are byte for byte the v3.0 section of V3_COMMIT (its heading to the end of that file), whose sha256 is pinned."""
    old = section(show(repo, v3_commit, protocol), V3_HEADING)
    if old is None or hashlib.sha256(b'\n'.join(old)).hexdigest() != v3_sha:
        return [f'the Amendment v3.0 section of {v3_commit[:7]} is missing or not the pinned one']
    return [f'the Amendment v3.0 text at {c} is not byte for byte {v3_commit[:7]}\'s (the first run\'s record)'
            for c in commits if section(show(repo, c, protocol), V3_HEADING, until=HEADING) != old]


def block_line(sec):
    """(index, line) of the first line of the text block under the heading: the line after the ```text fence."""
    if not sec:
        return None, None
    i = 1
    while i < len(sec) and not sec[i].strip():
        i += 1
    if i >= len(sec) or sec[i].strip() != b'```text' or i + 1 >= len(sec):
        return None, None
    return i + 1, sec[i + 1]


def in_force(sec):
    return block_line(sec)[1] == IN_FORCE_LINE.encode()


UNSET = object()


def unset_reasons(reviewed, reviewed_sha, pred96_sha):
    """tracker #96: the head's constants, refused while None."""
    return [f'inforce.{n} is not set: the head sets it after starscream\'s recheck of {NAME}, re-pins and commits, '
            'before the in-force commit' for n, v in (('REVIEWED_COMMIT', reviewed), ('REVIEWED_SECTION_SHA', reviewed_sha),
                                                       ('PREDICTIONS96_SHA', pred96_sha)) if not v]


def word_reasons(word, repo=None, protocol=PROTOCOL, predictions=PREDICTIONS, pred_sha=PREDICTIONS_SHA,
                 reviewed=UNSET, reviewed_sha=UNSET, predictions96=PREDICTIONS96, pred96_sha=UNSET, v3_commit=V3_COMMIT,
                 v3_sha=V3_SECTION_SHA):
    repo = repo or INP.REPO
    reviewed = REVIEWED_COMMIT if reviewed is UNSET else reviewed            # tracker #96: read when called
    reviewed_sha = REVIEWED_SECTION_SHA if reviewed_sha is UNSET else reviewed_sha
    pred96_sha = PREDICTIONS96_SHA if pred96_sha is UNSET else pred96_sha
    if not word:
        return ['no --word <commit>']
    if git(repo, 'cat-file', '-e', word + '^{commit}').returncode != 0:
        return [f'--word {word} is not a commit here']
    why = unset_reasons(reviewed, reviewed_sha, pred96_sha)                  # tracker #96
    if git(repo, 'merge-base', '--is-ancestor', word, 'HEAD').returncode != 0:
        why.append(f'--word {word} is not in HEAD\'s history')
    raw = show(repo, word, protocol)
    sec = section(raw)
    if sec is None:
        return why + [f'{protocol} at {word} has no section "{HEADING}"']
    idx, first = block_line(sec)
    if first != IN_FORCE_LINE.encode():
        shown = first.decode('utf-8', 'replace')[:80] if first is not None else 'no text block under the heading'
        why.append(f'{NAME} is not in force at {word}: the first line of its block is "{shown}"')
    n = sum(1 for ln in raw.split(b'\n') if ln == IN_FORCE_LINE.encode())
    if n != 1:
        why.append(f'the exact in-force line occurs on a line of its own {n} times in {protocol} at {word} (1 expected)')
    if section(show(repo, 'HEAD', protocol)) != sec:
        why.append(f'HEAD\'s {NAME} section differs from the --word commit\'s (edited or withdrawn after it)')
    if reviewed and reviewed_sha:                                            # tracker #96: once the head has set them
        why += inforce_commit_reasons(repo, protocol, reviewed, reviewed_sha)
    for pth, psha in ((predictions, pred_sha), (predictions96, pred96_sha)):  # tracker #96: + predictions96.md
        for c in (word, 'HEAD'):
            p = show(repo, c, pth)
            if p is None:
                why.append(f'{pth} does not exist at {c}')
            elif psha and hashlib.sha256(p).hexdigest() != psha:
                why.append(f'{pth} at {c} has another sha256 than the pinned {psha[:12]}…')
    why += v3_reasons(repo, protocol, (word, 'HEAD'), v3_commit, v3_sha)    # tracker #96: the first run's record
    return why


def one_line_apart(sec, other):
    """True if the two sections are equal except their first block lines (at the same index)."""
    i, _ = block_line(sec)
    j, _ = block_line(other)
    return i is not None and i == j and len(sec) == len(other) and all(a == b for k, (a, b) in enumerate(zip(sec, other))
                                                                     if k != i)


def inforce_commit(repo, protocol=PROTOCOL):
    """The first commit in HEAD's history whose v4.0 section starts with the exact line, or None (tracker #96)."""
    log = git(repo, 'log', '--reverse', '--format=%H', 'HEAD', '--', protocol)
    for c in log.stdout.decode().split():
        if in_force(section(show(repo, c, protocol))):
            return c
    return None


def inforce_commit_reasons(repo, protocol=PROTOCOL, reviewed=REVIEWED_COMMIT, reviewed_sha=REVIEWED_SECTION_SHA):
    """[v3.1] item 2: the first commit in HEAD's history whose section starts with the line changed only that line,
    against its parent and against the reviewed state (N1)."""
    rev = section(show(repo, reviewed, protocol))
    if rev is None or hashlib.sha256(b'\n'.join(rev)).hexdigest() != reviewed_sha:
        return [f'the reviewed {NAME} section ({reviewed[:7]}) is missing or not the pinned one']
    c = inforce_commit(repo, protocol)
    if c is None:
        return [f'no commit in HEAD\'s history puts the exact in-force line first in the {NAME} block']
    sec = section(show(repo, c, protocol))
    parent = section(show(repo, c + '^', protocol))
    if parent is None:
        return [f'the in-force commit {c[:7]} has no parent section to compare with']
    why = []
    if not one_line_apart(sec, parent):
        why.append(f'the in-force commit {c[:7]} changed more of the {NAME} section than its first block line')
    if not one_line_apart(sec, rev):
        why.append(f'the in-force section ({c[:7]}) differs from the reviewed state {reviewed[:7]} beyond the first '
                   'block line')
    return why


# tracker #96 (review96 finding 2): v3.0's one exception (the head's key move at (c), request_check.py's two key-list
# lines) is gone: v4.0 has no step (c), the (c) decision of v3.0 stands and no key moves, so every R2 script and
# hashes.json at the --word commit equals the v4.0 in-force commit's byte for byte.


def scripts_reasons(word, rels, repo=None, inforce=None):
    """[v3.1] item 4: each R2 script tracked at word, the worktree equal to its blob there, unchanged word -> HEAD;
    and (A4.5 item 6, review96 finding 2) at the word commit equal to the v4.0 in-force commit's, with no exception."""
    repo = repo or INP.REPO
    why = []
    for rel in rels:
        p = os.path.join(repo, rel)
        at_w = git(repo, 'rev-parse', f'{word}:{rel}')
        at_h = git(repo, 'rev-parse', f'HEAD:{rel}')
        if at_w.returncode != 0:
            why.append(f'{rel} is not committed at --word {word}')
            continue
        bw = at_w.stdout.decode().strip()
        if not os.path.isfile(p) or INP.blob_id(p) != bw:
            why.append(f'{rel} in the worktree differs from its blob at --word {word}')
        if at_h.returncode != 0 or at_h.stdout.decode().strip() != bw:
            why.append(f'{rel} changed between --word {word} and HEAD')
        if inforce:
            old = show(repo, inforce, rel)
            if old is None:
                why.append(f'{rel} is not in the in-force commit {inforce[:7]}')
            elif old != show(repo, word, rel):
                why.append(f'{rel} at --word {word} differs from the in-force commit {inforce[:7]} (no change is '
                           'allowed under v4.0)')
    return why
