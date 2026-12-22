# DIFF: the script change of Amendment v4.0 (tracker #96), against the scripts in force at 8cef71a

Every R2 script of this folder against its blob at 8cef71a (Amendment v3.0 in force; the scripts there are the blobs of
6ac8706). The closed list of A4.6 (a), with review96 finding 3: reader_call.py (the settings string, with the budget
key of review96 note 7), request_check.py (the masked diffs), capture_sonnet_template.py (usage), runloop.py
(calls_spent and the stopped-run checks), inforce.py (the v4.0 guard, no key-move exception), verdict.py and
compare.py (the A4.1 (d) sentence, items 9-10), dry_checks.py (the command check), mock_reader.py (two faults), the
tests, pin_inputs.py (the new pins) and hashes.json. The six stopped-run files are renamed, not changed (A4.4).
The diff against #92's scripts is DIFF.md at 8cef71a.


| script | 8cef71a blob | blob now | lines changed (+/-) |
|---|---|---|---|
| capture_sonnet_template.py | `e4040f1b093fa98cb8a579f427e71ca4239c4e88` | `8575cc7a1521da9da925cb4d741a3c94f9726c91` | +4 / -1 |
| compare.py | `08034627d99a0adbfefc6b4492b6c995aa766de5` | `339707555b893f191c6b9beb9349b28060f250f4` | +11 / -2 |
| dry_checks.py | `fa7323390c33a13d36c1f577332e76477dae6887` | `b5f83db6e06542eb29411d673802fdfbc2115f68` | +17 / -5 |
| gate.py | `fa0f5b28659c6f725b7240a1533bddf034892faf` | `fa0f5b28659c6f725b7240a1533bddf034892faf` | +0 / -0 |
| inforce.py | `42e8d47dd982b0bdb9182e05f05475fe07335b94` | `b35af3642d2c15b74e1adac57314a685606b9d1e` | +91 / -76 |
| inputs.py | `75b9299a267c673f1fdaad24e4dd601bb351684c` | `75b9299a267c673f1fdaad24e4dd601bb351684c` | +0 / -0 |
| make_diff.py | `562225a6e01417fb4254658d342ee18c5ea1d23a` | `66f04e7053a60a9f3c7eaf0e399bfe65195d8482` | +47 / -0 |
| mock_reader.py | `f78492b787d5357b609aab091aca63e3c209c0f1` | `3ffc3cfc89b9655cef6ad5c18fc37b3073c6a1e8` | +7 / -1 |
| pin_inputs.py | `b9f53471a64a151c6cdb8522a7d762a1529059a7` | `1c45ad6617811cb8a78b42bd88ec3e757517fbaa` | +8 / -0 |
| reader_call.py | `236347f8bbe7a353523d7101279dfd52e9a6a958` | `513c0a4e41db4cdb848e22aade67114ad939cf30` | +23 / -2 |
| reads.py | `5d0ed7cb81e23bf8ff84bfde96e4271ec0143de4` | `5d0ed7cb81e23bf8ff84bfde96e4271ec0143de4` | +0 / -0 |
| request_check.py | `897027233c4872c42880db66e61e342fd4774038` | `bdec519c0e95fa7612582b5be3d0425d6a1c7cf5` | +104 / -4 |
| runloop.py | `402a0a3ab10651967c45ffda703c37c160e56dd3` | `0dc552570d8f070afe101213186ecb0819375fe2` | +66 / -7 |
| test_r2.py | `81a3f5b5bd7f966bf9cdacff6db464ec0549801f` | `2c0a5fc0efb5d410e5a81f4b495f2479b13c499d` | +359 / -62 |
| test_runner.py | `ddae9088575431e2eca38465209d153da2a22d91` | `ddae9088575431e2eca38465209d153da2a22d91` | +0 / -0 |
| verdict.py | `7850d67fbb88b0754a1ac12343d8872eda23893c` | `d16cd013c825605304ac8c74bd1dc569e0c61c00` | +17 / -1 |

## capture_sonnet_template.py

```diff
--- 8cef71a:capture_sonnet_template.py
+++ now:capture_sonnet_template.py
@@ -10,3 +10,4 @@
 verification calls V1-V3 on the same item, printed and logged; the latency projection, reported only; #92's folder
-checked clean after the call (S12)).
+checked clean after the call (S12); tracker #96: the call's usage (input, cache-creation, cache-read and output
+tokens) is logged too, for a future capture; the capture record already made stays as it is).
 DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.
@@ -73,2 +74,3 @@
 COST_LABEL = "the program's own cost figure (total_cost_usd; notional, not money)"   # A3.1 (d) v3.2
+USAGE_KEYS = ('input_tokens', 'cache_creation_input_tokens', 'cache_read_input_tokens', 'output_tokens')  # tracker #96
 
@@ -167,2 +169,3 @@
                 'output_tokens': ((result or {}).get('usage') or {}).get('output_tokens'),
+                'usage': {k: ((result or {}).get('usage') or {}).get(k) for k in USAGE_KEYS},     # tracker #96
                 'r1_v1v3_cost_mean': mc, 'r1_v1v3_output_tokens_mean': mt, 'r1_v1v3_n': nv,
```

## compare.py

```diff
--- 8cef71a:compare.py
+++ now:compare.py
@@ -12,2 +12,4 @@
 records by model are printed first); the reads do not reproduce a committed governing line.
+tracker #96 (Amendment v4.0 A4.1 (d)): A3.0's list gains items 9-10, and the fixed sentence on the totalTokensReminder
+settings is printed beside R1's line (after it when R2 has no verdict, and after R1's lines in (a)).
 If R2 has no verdict (a stop before the essays: capture, gate, hold, projection; INCOMPLETE; reads not finished; the
@@ -80,3 +82,7 @@
     '7. the measured cost ratio at the capture',
-    "8. the guard's further checks, and the refusal to score R1's log as R2's"]
+    "8. the guard's further checks, and the refusal to score R1's log as R2's",
+    '9. the two host settings totalTokensReminder = padded-countdown and totalTokensReminderBudget = 15000000 on the '
+    'command (A4.1)',                                                                            # tracker #96, A4.1 (d)
+    "10. a first gate run stopped at its first call on the request check, the gate restarted from scratch on Will's "
+    'word (W-046), two calls counted before the restart (A4.4)']
 FIXED = [         # A3.6 (f), verbatim
@@ -426,3 +432,4 @@
     if reason:
-        return 0, head + [f"R1 {r1['line']}", f'R2 has no verdict: {reason}'] + joint_row(None, kind) + ['tracker #95']
+        return 0, head + [f"R1 {r1['line']}", V.SETTING_SENTENCE, f'R2 has no verdict: {reason}'] + \
+            joint_row(None, kind) + ['tracker #95']                                  # tracker #96: A4.1 (d)
     r2 = copied(os.path.join(r2_dir, 'verdict_report.txt'))
@@ -445,2 +452,4 @@
         L += [f'{n} {x}' for x in got[n]['cp']['gate'] + got[n]['cp']['gov'] + got[n]['cp']['beside']]
+        if n == 'R1':
+            L.append(V.SETTING_SENTENCE)                                             # tracker #96: A4.1 (d)
     r1_tpl = json.load(open(os.path.join(r1_dir, 'preamble.json')))['normalised_sha256'] \
```

## dry_checks.py

```diff
--- 8cef71a:dry_checks.py
+++ now:dry_checks.py
@@ -8,3 +8,4 @@
      mktemp and git is started);
-  4. the R2 command line, shown as logged, beside #92's first logged read: only the model may differ;
+  4. the R2 command line, shown as logged, beside #92's first logged read: only the model may differ, and (tracker #96,
+     W-046) the settings string, by its two totalTokensReminder entries alone;
   5. the two runloop constants and the steps-1b-3 cap from projection.json;
@@ -31,2 +32,13 @@
 import runloop as RL  # noqa: E402
+
+
+def command_check(first, mine):
+    """tracker #96, A4.6 (a) 7: R2's logged command against #92's: only the model, and the settings string by the two
+    keys of A4.1 (a) alone."""
+    diff = [(a, b) for a, b in zip(first, mine) if a != b and not a.startswith('<system prompt')]
+    s92 = first[first.index('--settings') + 1]
+    want = json.loads(s92)
+    want.update(totalTokensReminder=rc.TOTAL_TOKENS_REMINDER, totalTokensReminderBudget=rc.TOTAL_TOKENS_REMINDER_BUDGET)
+    return len(first) == len(mine) and diff == [('claude-haiku-5-5', 'claude-sonnet-5-5'), (s92, rc.BUILTIN_OFF)] \
+        and json.loads(rc.BUILTIN_OFF) == want
 
@@ -65,3 +77,3 @@
     diff = [(i, a, b) for i, (a, b) in enumerate(zip(first, mine)) if a != b and not a.startswith('<system prompt')]
-    ok &= len(first) == len(mine) and [x[1:] for x in diff] == [('claude-haiku-5-5', 'claude-sonnet-5-5')]
+    ok &= command_check(first, mine)                                   # tracker #96
     print(f'R2 command line against #92\'s first logged read: {len(mine)} vs {len(first)} arguments; differences '
@@ -70,6 +82,6 @@
     proj = json.load(open(os.path.join(INP.INPUT, 'projection.json')))
-    spent = 1                         # CALLS_SPENT after the one capture call (runloop.calls_spent counts the log)
+    spent = RL.calls_spent()          # tracker #96: the capture call and the stopped first run's gate call (2)
     cap = min(-(-115 * proj['projected'] // 100), RL.CEILING - spent)
-    print(f'runloop: CEILING = {RL.CEILING}, CALLS_SPENT = records of capture_sonnet_calls.jsonl (now '
-          f'{RL.calls_spent()}; {spent} after the capture); steps-1b-3 cap = min(ceil(1.15 x '
+    print(f'runloop: CEILING = {RL.CEILING}, CALLS_SPENT = records of capture_sonnet_calls.jsonl and of the stopped '
+          f'runs\' gate logs (now {spent}); steps-1b-3 cap = min(ceil(1.15 x '
           f'{proj["projected"]}), {RL.CEILING} - {spent}) = {cap}; at most {spent + cap} calls; '
```

## inforce.py

```diff
--- 8cef71a:inforce.py
+++ now:inforce.py
@@ -15,11 +15,19 @@
 scripts_reasons(word, rels, inforce=c) checks that every R2 script is tracked at the word commit, equal in the worktree
-to its blob there, and unchanged from the word commit to HEAD ([v3.1] item 4); and (review95 finding 1, the head's
-decision 1) that at the word commit it equals the in-force commit's, except request_check.py's two key-list lines
-(VALUE_KEYS, PRESENCE_ONLY) and that file's entry in hashes.json (with its pinned_at_commit).
+to its blob there, and unchanged from the word commit to HEAD ([v3.1] item 4); and that at the word commit it equals the
+in-force commit's (tracker #96: with no exception; v3.0's key move at (c) is gone, review96 finding 2).
 Every function takes `repo` so the tests (T1) can run them on a made-up repository.
 Standard library only. tracker #95
+
+tracker #96 (W-046, Amendment v4.0): the same checks for v4.0 in place of v3.0: HEADING '## Amendment v4.0' and its
+IN_FORCE_LINE (A4.5); the in-force commit is the first one whose v4.0 section (its heading to the end of the file)
+starts with that line, and every R2 script at the --word commit equals that commit's, with no exception (review96
+finding 2 of the text review). Further reasons:
+  - REVIEWED_COMMIT, REVIEWED_SECTION_SHA (starscream's recheck of v4.0) and PREDICTIONS96_SHA are the head's to set;
+    while any is None the guard refuses;
+  - predictions96.md at the word commit and at HEAD has PREDICTIONS96_SHA, beside predictions94.md's pin;
+  - A4.5 item 7: at the word commit and at HEAD, the lines from the v3.0 heading up to the v4.0 heading are byte for
+    byte V3_COMMIT's v3.0 section (8cef71a, where v3.0 went in force and the first run was made; sha256 pinned in
+    V3_SECTION_SHA), so the first run's record cannot be edited.
 """
-import ast
 import hashlib
-import json
 import os
@@ -29,4 +37,5 @@
 
-IN_FORCE_LINE = 'AMENDMENT v3.0 STATUS: IN FORCE (tracker #94)'
-HEADING = '## Amendment v3.0'
+IN_FORCE_LINE = 'AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)'          # tracker #96 (v3.0's: tracker #94)
+HEADING = '## Amendment v4.0'                                              # tracker #96
+NAME = HEADING[3:]                                                         # 'Amendment v4.0', in the reasons
 PROTOCOL = 'records/runs/20261028-first-real-check/PROTOCOL.md'
@@ -34,6 +43,14 @@
 PREDICTIONS_SHA = '85373e26f1b728c15d38cd2d08d3a1bfe8fb011fff027990570eb3464fd2d147'   # at 50c7235; v3.2 A3.9 (a) 3
-# the reviewed state (v3.2, starscream's recheck of v3.1, commit c38147a): its v3.0 section, heading to end of file,
-# lines joined by \n, 627 lines; the in-force commit may differ from it in the block's first line only
-REVIEWED_COMMIT = 'c38147a4ae1f7c8e4a764fc803a189cbd844dc79'
-REVIEWED_SECTION_SHA = '7930fed2959ae7f478569111c095138ff05b19f0c9acea0e50d287618d6d6091'
+# tracker #96: the three constants below name the reviewed state (v4.3, c16dc53), set on the head's word after
+# starscream's recheck; were any None, every call-making script would refuse (unset_reasons).
+# The reviewed state: its v4.0 section (section_sha(<commit>)); the in-force commit may differ from it in the block's
+# first line only.
+REVIEWED_COMMIT = 'c16dc536dac584b2a8ee0c6fd2ff0f20a7e06ee5'          # v4.3, with the review of the scripts (head)
+REVIEWED_SECTION_SHA = 'c8372dc07ad37083c8b86d134cdeef9f11fa95323508ebe11b0a264af1ffcceb'   # section_sha(c16dc53)
+PREDICTIONS96 = 'records/runs/20261028-first-real-check/predictions96.md'
+PREDICTIONS96_SHA = '5b21e60064795addd9696c8fe9b9f958d57671b22cf60cd650f140cea4f3a08b'      # unchanged since 608a049
+# the first run's record (tracker #96): v3.0 as it went in force at 8cef71a stays byte-identical
+V3_HEADING = '## Amendment v3.0'
+V3_COMMIT = '8cef71a35a6249ad886cc46432a392aa212c6cd1'
+V3_SECTION_SHA = 'c9bcb808d80f64e4ffe7a755e68a8d621ac81426d17470b96ddad5fe64d50e55'   # 627 lines, A4.5 item 7
 
@@ -50,11 +67,32 @@
 
-def section(raw):
-    """The v3.0 section's lines (bytes split on \\n), from its heading line to the end of the file, or None."""
+def section(raw, heading=None, until=None):
+    """The section's lines (bytes split on \\n), from its heading line to the end of the file, or None. tracker #96:
+    v4.0's by default; with `until`, the lines stop before the first later line starting with that heading."""
     if raw is None:
         return None
+    heading = (heading or HEADING).encode()
     lines = raw.split(b'\n')
     for i, ln in enumerate(lines):
-        if ln.startswith(HEADING.encode()):
+        if ln.startswith(heading):
+            for j in range(i + 1, len(lines)):
+                if until and lines[j].startswith(until.encode()):
+                    return lines[i:j]
             return lines[i:]
     return None
+
+
+def section_sha(commit, repo=None, protocol=PROTOCOL, heading=None):
+    """tracker #96: the sha256 of a commit's section, lines joined by \\n (the value REVIEWED_SECTION_SHA pins)."""
+    sec = section(show(repo or INP.REPO, commit, protocol), heading)
+    return None if sec is None else hashlib.sha256(b'\n'.join(sec)).hexdigest()
+
+
+def v3_reasons(repo, protocol, commits, v3_commit=V3_COMMIT, v3_sha=V3_SECTION_SHA):
+    """tracker #96, A4.5 item 7: at each commit, the lines from the v3.0 heading up to (not including) the v4.0 heading
+    are byte for byte the v3.0 section of V3_COMMIT (its heading to the end of that file), whose sha256 is pinned."""
+    old = section(show(repo, v3_commit, protocol), V3_HEADING)
+    if old is None or hashlib.sha256(b'\n'.join(old)).hexdigest() != v3_sha:
+        return [f'the Amendment v3.0 section of {v3_commit[:7]} is missing or not the pinned one']
+    return [f'the Amendment v3.0 text at {c} is not byte for byte {v3_commit[:7]}\'s (the first run\'s record)'
+            for c in commits if section(show(repo, c, protocol), V3_HEADING, until=HEADING) != old]
 
@@ -77,5 +115,19 @@
 
+UNSET = object()
+
+
+def unset_reasons(reviewed, reviewed_sha, pred96_sha):
+    """tracker #96: the head's constants, refused while None."""
+    return [f'inforce.{n} is not set: the head sets it after starscream\'s recheck of {NAME}, re-pins and commits, '
+            'before the in-force commit' for n, v in (('REVIEWED_COMMIT', reviewed), ('REVIEWED_SECTION_SHA', reviewed_sha),
+                                                       ('PREDICTIONS96_SHA', pred96_sha)) if not v]
+
+
 def word_reasons(word, repo=None, protocol=PROTOCOL, predictions=PREDICTIONS, pred_sha=PREDICTIONS_SHA,
-                 reviewed=REVIEWED_COMMIT, reviewed_sha=REVIEWED_SECTION_SHA):
+                 reviewed=UNSET, reviewed_sha=UNSET, predictions96=PREDICTIONS96, pred96_sha=UNSET, v3_commit=V3_COMMIT,
+                 v3_sha=V3_SECTION_SHA):
     repo = repo or INP.REPO
+    reviewed = REVIEWED_COMMIT if reviewed is UNSET else reviewed            # tracker #96: read when called
+    reviewed_sha = REVIEWED_SECTION_SHA if reviewed_sha is UNSET else reviewed_sha
+    pred96_sha = PREDICTIONS96_SHA if pred96_sha is UNSET else pred96_sha
     if not word:
@@ -84,3 +136,3 @@
         return [f'--word {word} is not a commit here']
-    why = []
+    why = unset_reasons(reviewed, reviewed_sha, pred96_sha)                  # tracker #96
     if git(repo, 'merge-base', '--is-ancestor', word, 'HEAD').returncode != 0:
@@ -94,3 +146,3 @@
         shown = first.decode('utf-8', 'replace')[:80] if first is not None else 'no text block under the heading'
-        why.append(f'Amendment v3.0 is not in force at {word}: the first line of its block is "{shown}"')
+        why.append(f'{NAME} is not in force at {word}: the first line of its block is "{shown}"')
     n = sum(1 for ln in raw.split(b'\n') if ln == IN_FORCE_LINE.encode())
@@ -99,10 +151,13 @@
     if section(show(repo, 'HEAD', protocol)) != sec:
-        why.append(f'HEAD\'s Amendment v3.0 section differs from the --word commit\'s (edited or withdrawn after it)')
-    why += inforce_commit_reasons(repo, protocol, reviewed, reviewed_sha)
-    for c in (word, 'HEAD'):
-        p = show(repo, c, predictions)
-        if p is None:
-            why.append(f'{predictions} does not exist at {c}')
-        elif hashlib.sha256(p).hexdigest() != pred_sha:
-            why.append(f'{predictions} at {c} has another sha256 than the pinned {pred_sha[:12]}…')
+        why.append(f'HEAD\'s {NAME} section differs from the --word commit\'s (edited or withdrawn after it)')
+    if reviewed and reviewed_sha:                                            # tracker #96: once the head has set them
+        why += inforce_commit_reasons(repo, protocol, reviewed, reviewed_sha)
+    for pth, psha in ((predictions, pred_sha), (predictions96, pred96_sha)):  # tracker #96: + predictions96.md
+        for c in (word, 'HEAD'):
+            p = show(repo, c, pth)
+            if p is None:
+                why.append(f'{pth} does not exist at {c}')
+            elif psha and hashlib.sha256(p).hexdigest() != psha:
+                why.append(f'{pth} at {c} has another sha256 than the pinned {psha[:12]}…')
+    why += v3_reasons(repo, protocol, (word, 'HEAD'), v3_commit, v3_sha)    # tracker #96: the first run's record
     return why
@@ -119,3 +174,3 @@
 def inforce_commit(repo, protocol=PROTOCOL):
-    """The first commit in HEAD's history whose v3.0 section starts with the exact line, or None."""
+    """The first commit in HEAD's history whose v4.0 section starts with the exact line, or None (tracker #96)."""
     log = git(repo, 'log', '--reverse', '--format=%H', 'HEAD', '--', protocol)
@@ -132,6 +187,6 @@
     if rev is None or hashlib.sha256(b'\n'.join(rev)).hexdigest() != reviewed_sha:
-        return [f'the reviewed Amendment v3.0 section ({reviewed[:7]}) is missing or not the pinned one']
+        return [f'the reviewed {NAME} section ({reviewed[:7]}) is missing or not the pinned one']
     c = inforce_commit(repo, protocol)
     if c is None:
-        return ['no commit in HEAD\'s history puts the exact in-force line first in the Amendment v3.0 block']
+        return [f'no commit in HEAD\'s history puts the exact in-force line first in the {NAME} block']
     sec = section(show(repo, c, protocol))
@@ -142,3 +197,3 @@
     if not one_line_apart(sec, parent):
-        why.append(f'the in-force commit {c[:7]} changed more of the Amendment v3.0 section than its first block line')
+        why.append(f'the in-force commit {c[:7]} changed more of the {NAME} section than its first block line')
     if not one_line_apart(sec, rev):
@@ -149,45 +204,5 @@
 
-# review95 finding 1, the head's decision 1: between the in-force commit and a later --word commit, the R2 scripts may
-# differ in request_check.py's two key-list lines only (the head's move of a request key at (c), re-pinned in the same
-# commit), and hashes.json in that file's r2_scripts entry and its pinned_at_commit only
-KEY_LIST_LINES = (b'VALUE_KEYS = ', b'PRESENCE_ONLY = ')
-REQUEST_CHECK = 'request_check.py'
-
-
-def allowed_change(rel, old, new):
-    """True if the bytes `new` differ from `old` only as the head's decision 1 allows for this file."""
-    if old == new:
-        return True
-    if rel.endswith('/' + REQUEST_CHECK) or rel == REQUEST_CHECK:
-        a, b = old.split(b'\n'), new.split(b'\n')
-        if not (len(a) == len(b) and all(x == y or (x.startswith(KEY_LIST_LINES) and y.startswith(KEY_LIST_LINES)
-                                                    and x.split(b'=')[0] == y.split(b'=')[0]) for x, y in zip(a, b))):
-            return False
-        ka, kb = key_lists(a), key_lists(b)                # the direction: keys only move to presence-only
-        return ka is not None and kb is not None and set(ka[0]) | set(ka[1]) == set(kb[0]) | set(kb[1]) \
-            and set(ka[1]) <= set(kb[1])
-    if rel.endswith('hashes.json'):
-        try:
-            da, db = json.loads(old), json.loads(new)
-        except ValueError:
-            return False
-        for d in (da, db):
-            d.pop('pinned_at_commit', None)
-            for k in [k for k in d.get('r2_scripts', {}) if k.endswith('/' + REQUEST_CHECK)]:
-                d['r2_scripts'].pop(k)
-        return da == db
-    return False
-
-
-def key_lists(lines):
-    """(VALUE_KEYS, PRESENCE_ONLY) read from request_check.py's lines (literal tuples), or None."""
-    out = {}
-    for ln in lines:
-        for name in KEY_LIST_LINES:
-            if ln.startswith(name):
-                try:
-                    out[name] = ast.literal_eval(ln.split(b'=', 1)[1].split(b'#')[0].decode().strip())
-                except (ValueError, SyntaxError):
-                    return None
-    return (out.get(KEY_LIST_LINES[0]), out.get(KEY_LIST_LINES[1])) if len(out) == 2 else None
+# tracker #96 (review96 finding 2): v3.0's one exception (the head's key move at (c), request_check.py's two key-list
+# lines) is gone: v4.0 has no step (c), the (c) decision of v3.0 stands and no key moves, so every R2 script and
+# hashes.json at the --word commit equals the v4.0 in-force commit's byte for byte.
 
@@ -196,3 +211,3 @@
     """[v3.1] item 4: each R2 script tracked at word, the worktree equal to its blob there, unchanged word -> HEAD;
-    and (review95 F1) at the word commit equal to the in-force commit's, but for allowed_change()."""
+    and (A4.5 item 6, review96 finding 2) at the word commit equal to the v4.0 in-force commit's, with no exception."""
     repo = repo or INP.REPO
@@ -215,5 +230,5 @@
                 why.append(f'{rel} is not in the in-force commit {inforce[:7]}')
-            elif not allowed_change(rel, old, show(repo, word, rel)):
-                why.append(f'{rel} at --word {word} differs from the in-force commit {inforce[:7]} beyond what the head '
-                           'allows (request_check.py\'s two key-list lines, and its hashes.json entry)')
+            elif old != show(repo, word, rel):
+                why.append(f'{rel} at --word {word} differs from the in-force commit {inforce[:7]} (no change is '
+                           'allowed under v4.0)')
     return why
```

## make_diff.py

```diff
--- 8cef71a:make_diff.py
+++ now:make_diff.py
@@ -7,2 +7,6 @@
 tracker #95
+
+tracker #96 (Amendment v4.0): DIFF.md now shows the reviewer the change from the scripts as they went in force at
+8cef71a (BASE; the same blobs as 6ac8706): for every R2 script, its blob there and here, and the unified diff of every
+one that changed. The diff against #92's scripts is DIFF.md at 8cef71a (git show 8cef71a:<this folder>/DIFF.md).
 """
@@ -53,3 +57,46 @@
 
+BASE = '8cef71a35a6249ad886cc46432a392aa212c6cd1'                         # tracker #96
+INTRO96 = """# DIFF: the script change of Amendment v4.0 (tracker #96), against the scripts in force at 8cef71a
+
+Every R2 script of this folder against its blob at 8cef71a (Amendment v3.0 in force; the scripts there are the blobs of
+6ac8706). The closed list of A4.6 (a), with review96 finding 3: reader_call.py (the settings string, with the budget
+key of review96 note 7), request_check.py (the masked diffs), capture_sonnet_template.py (usage), runloop.py
+(calls_spent and the stopped-run checks), inforce.py (the v4.0 guard, no key-move exception), verdict.py and
+compare.py (the A4.1 (d) sentence, items 9-10), dry_checks.py (the command check), mock_reader.py (two faults), the
+tests, pin_inputs.py (the new pins) and hashes.json. The six stopped-run files are renamed, not changed (A4.4).
+The diff against #92's scripts is DIFF.md at 8cef71a.
+
+"""
+
+
 def main():
+    return main96()
+
+
+def main96():
+    """tracker #96: DIFF.md against BASE."""
+    L = [INTRO96, '| script | 8cef71a blob | blob now | lines changed (+/-) |', '|---|---|---|---|']
+    diffs = []
+    for rel in INP.r2_scripts():
+        f = os.path.basename(rel)
+        old = INP.git('show', f'{BASE}:{rel}')
+        a = old.stdout.splitlines(keepends=True) if old.returncode == 0 else []
+        b = open(os.path.join(HERE, f), encoding='utf-8').read().splitlines(keepends=True)
+        d = list(difflib.unified_diff(a, b, f'8cef71a:{f}', f'now:{f}', n=1))
+        plus = sum(1 for x in d if x.startswith('+') and not x.startswith('+++'))
+        minus = sum(1 for x in d if x.startswith('-') and not x.startswith('---'))
+        ob = INP.git('rev-parse', f'{BASE}:{rel}').stdout.strip() or '(absent)'
+        L.append(f'| {f} | `{ob}` | `{INP.blob_id(os.path.join(HERE, f))}` | +{plus} / -{minus} |')
+        if d:
+            diffs.append((f, d))
+    L.append('')
+    for f, d in diffs:
+        L += [f'## {f}', '', '```diff'] + [x.rstrip('\n') for x in d] + ['```', '']
+    L.append('tracker #96')
+    open(os.path.join(HERE, 'DIFF.md'), 'w', encoding='utf-8').write('\n'.join(L) + '\n')
+    print('DIFF.md written against 8cef71a:', len(diffs), 'changed scripts of', len(INP.r2_scripts()))
+    return 0
+
+
+def main92():
     L = [INTRO, '## Copied scripts', '']
```

## mock_reader.py

```diff
--- 8cef71a:mock_reader.py
+++ now:mock_reader.py
@@ -6,3 +6,4 @@
 body carries the template's recorded request-parameter values, and the faults of T3, T4 and T10 are added; the
-result's total_cost_usd is COST, settable).
+result's total_cost_usd is COST, settable; tracker #96: the faults 'no_token_line' (the environment block without its
+token-budget line, as R2's first gate call) and 'email_in_env' (the e-mail inside that block, for the masked diff)).
 DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.
@@ -18,2 +19,3 @@
 import os
+import re
 import threading
@@ -127,2 +129,6 @@
     env = tpl['system_message_0'].replace('<CWD>', cwd).replace("Today's date is <date>.", f"Today's date is {DATE}.")
+    if fault == 'no_token_line':                                                      # tracker #96
+        env = re.sub(r'\n\n<total_tokens>\d+ tokens left</total_tokens>', '', env)
+    if fault == 'email_in_env':                                                       # tracker #96
+        env += f'\nThe account is {EMAIL}.'
     body = {k: None for k in tpl['top_level_keys']}
```

## pin_inputs.py

```diff
--- 8cef71a:pin_inputs.py
+++ now:pin_inputs.py
@@ -7,2 +7,4 @@
 tracker #95
+
+tracker #96 (Amendment v4.0): also pins predictions96.md, the capture log and the stopped first run's two logs (A4.4).
 """
@@ -48,2 +50,8 @@
 }
+R2 = 'records/runs/20261028-second-reader-run/'                    # tracker #96
+FILES['records/runs/20261028-first-real-check/predictions96.md'] = 'the predictions of Amendment v4.0 (A4.9; the guard ' \
+                                                                   'checks it at the word commit too, A4.5 item 5)'
+FILES[R2 + 'capture_sonnet_calls.jsonl'] = 'the capture call, counted in CALLS_SPENT (A4.4)'
+FILES[R2 + 'gate_log-run1-stopped.jsonl'] = "the stopped first run's gate call, counted in CALLS_SPENT, never scored (A4.4)"
+FILES[R2 + 'stops-run1-stopped.jsonl'] = "the stopped first run's stop record, never read by a step (A4.4)"
 ABSENT = [D92 + 'stops.jsonl', D92 + 'outage.json']
```

## reader_call.py

```diff
--- 8cef71a:reader_call.py
+++ now:reader_call.py
@@ -2,3 +2,7 @@
 smallest changes (MODEL = 'claude-sonnet-5-5'; TRACKER '#95'; the temp folders' prefix obelisk95-; second pass, Amendment
-v3.0 as reviewed at v3.2 (c38147a): the overage condition of A3.1 (f) and the usage-limit class of S13, below).
+v3.0 as reviewed at v3.2 (c38147a): the overage condition of A3.1 (f) and the usage-limit class of S13, below;
+tracker #96, W-046: the settings string on the command gains "totalTokensReminder": "padded-countdown", which restores
+the environment block's token-budget line that the server's per-model client data for Sonnet switched off, and
+"totalTokensReminderBudget": 15000000, which fixes its figure at R1's (review96 note 7, the head's decision); every
+call record names both values its command carried, 'total_tokens_reminder' and 'total_tokens_reminder_budget').
 DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.
@@ -75,4 +79,11 @@
 # the request carries about 900 more input tokens (verify-output, explore_calls.jsonl E1).
+# tracker #96 (W-046): the same settings string carries totalTokensReminder, read by Claude Code 2.1.311 ahead of the
+# server's per-model client data (tengu_lapis_anchor, "off" for Sonnet), so the block keeps R1's token-budget line, and
+# totalTokensReminderBudget, read ahead of the server's budget, so its figure is R1's 15000000 (review96 note 7).
+TOTAL_TOKENS_REMINDER = 'padded-countdown'
+TOTAL_TOKENS_REMINDER_BUDGET = 15000000
 BUILTIN_OFF = json.dumps({'enabledPlugins': {'cc-plugin-agents-md@builtin': False, 'cc-plugin-telemetry@builtin': False,
-                                             'cc-plugin-plugin-authoring@builtin': False}}, separators=(',', ':'))
+                                             'cc-plugin-plugin-authoring@builtin': False},
+                          'totalTokensReminder': TOTAL_TOKENS_REMINDER,
+                          'totalTokensReminderBudget': TOTAL_TOKENS_REMINDER_BUDGET}, separators=(',', ':'))
 KEEP_ENV = ('PATH', 'HOME', 'USER', 'LOGNAME', 'LANG', 'TMPDIR', 'SHELL')
@@ -167,2 +178,10 @@
             '--settings', BUILTIN_OFF]
+
+
+def reminder_setting(cmd, key='totalTokensReminder'):
+    """tracker #96: the value of `key` the logged command line's --settings string carried, or 'not set'."""
+    try:
+        return json.loads(cmd[list(cmd).index('--settings') + 1]).get(key, 'not set')
+    except (ValueError, IndexError, AttributeError):
+        return 'not set'
 
@@ -328,2 +347,4 @@
         'overage': overage(rate), 'usage_refusal': refusal,                     # tracker #95
+        'total_tokens_reminder': reminder_setting(cmd),                         # tracker #96
+        'total_tokens_reminder_budget': reminder_setting(cmd, 'totalTokensReminderBudget'),
         'stderr_tail': (err or '')[-2000:],
```

## request_check.py

```diff
--- 8cef71a:request_check.py
+++ now:request_check.py
@@ -3,3 +3,5 @@
 only where it is told and tags '#95'; second pass, review94 F6 and A3.1 (d) of v3.2: the request-parameter values
-are recorded in the template ('params') and compared on every R2 call).
+are recorded in the template ('params') and compared on every R2 call; tracker #96: on a mismatch the returned
+detail keeps, for each differing key, a unified diff of the template's value against the request's normalised value,
+masked again (e-mail, cwd, home directory, billing ids) and withheld if any of those survives the masking).
 DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.
@@ -26,2 +28,3 @@
 """
+import difflib
 import hashlib
@@ -119,5 +122,94 @@
 
-def check_body(body, cwd, sp, user_text, template=None, model='claude-haiku-5-5'):
+# tracker #96 (the masked diff on a mismatch, DIAGNOSIS.md section 5): context lines and the size kept per key
+DIFF_CONTEXT, DIFF_MAX_LINES, DIFF_MAX_CHARS = 1, 120, 4000          # A4.3
+HOME_PH, WITHHELD = '<HOME>', '<withheld: the diff of {} still held {} after masking>'   # A4.3, the kind only
+UUID = re.compile(r'[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}')
+BILLING_PARTS = ((re.compile(r'(cc_version=\d+\.\d+\.\d+)\.[0-9A-Za-z]+'), r'\1.<BUILD>'),
+                 (re.compile(r'cch=[^;\s]+'), 'cch=<CCH>'), (re.compile(r'cc_prompt_id=[^;\s]+'), 'cc_prompt_id=<UUID>'))
+
+
+def _lines(v):
+    return v.split('\n') if isinstance(v, str) else json.dumps(v, indent=1, sort_keys=True, ensure_ascii=False).split('\n')
+
+
+def secrets(body, cwd, tpl):
+    """tracker #96: what a kept diff must not hold, from this body: the account e-mail (every EMAIL match in the body,
+    and the literal between the template's user_0 text around its placeholder, in case the pattern misses it), its
+    domain, the cwd (as given and without /private), the home directory path, and the billing ids' values."""
+    raw = canon(body)
+    mails = set(EMAIL.findall(raw))
+    msgs = body.get('messages') or []
+    u0 = (_texts(msgs[0].get('content') or []) or [''])[0] if msgs else ''
+    parts = (tpl.get('user_0') or '').split(EMAIL_PH)
+    if isinstance(u0, str) and len(parts) == 2 and u0.startswith(parts[0]) and u0.endswith(parts[1]) \
+            and len(u0) > len(parts[0]) + len(parts[1]):
+        mails.add(u0[len(parts[0]):len(u0) - len(parts[1])])
+    domains = {m.split('@', 1)[1] for m in mails if '@' in m and '.' in m.split('@', 1)[1]}
+    cwds = {c for c in (cwd, cwd[len('/private'):] if cwd.startswith('/private/') else None) if c}
+    home = os.path.realpath(os.path.expanduser('~'))
+    sysb = [b.get('text') or '' for b in body.get('system', []) if isinstance(b, dict)]
+    bill = set(re.findall(r'(?:cch|cc_prompt_id)=([^;\s]+)', sysb[0] if sysb else ''))
+    bill |= set(re.findall(r'cc_version=\d+\.\d+\.\d+\.([0-9A-Za-z]+)', sysb[0] if sysb else ''))
+    return {'mails': {m for m in mails if len(m) >= 3}, 'domains': {d for d in domains if len(d) >= 4},
+            'cwds': cwds, 'home': {home, os.path.expanduser('~')} - {'/', ''}, 'bill': {b for b in bill if len(b) >= 4}}
+
+
+def mask(text, sec):
+    """tracker #96: the e-mail, cwd, home directory and billing ids replaced by their placeholders."""
+    for m in sorted(sec['mails'], key=len, reverse=True):
+        text = text.replace(m, EMAIL_PH)
+    text = EMAIL.sub(EMAIL_PH, text)
+    for c in sorted(sec['cwds'], key=len, reverse=True):
+        text = text.replace(c, '<CWD>')
+    for h in sorted(sec['home'], key=len, reverse=True):
+        text = text.replace(h, HOME_PH)
+    for rx, ph in BILLING_PARTS:
+        text = rx.sub(ph, text)
+    for b in sorted(sec['bill'], key=len, reverse=True):
+        text = text.replace(b, '<BILLING ID>')
+    return text
+
+
+def survivors(text, sec):
+    """tracker #96, A4.3: what kinds of string are still in a masked text: an e-mail (EMAIL; and, broader than the
+    mask, the literal, its domain, any '@' between two non-space characters, and (review96 of the scripts, finding 2)
+    the local part of any address found in the body, 4 or more characters), the cwd (or its folder name), the home
+    path, a UUID-shaped string, a cch= value other than its placeholder, a billing id's value."""
+    left = []
+    locals_ = {m.split('@', 1)[0] for m in sec['mails'] if '@' in m and len(m.split('@', 1)[0]) >= 4}
+    if EMAIL.search(text) or re.search(r'[^\s<>]@[^\s<>]', text) or any(m in text for m in sec['mails']) \
+            or any(d in text for d in sec['domains']) or any(lp in text for lp in locals_):
+        left.append('an e-mail address')
+    if any(c in text or (len(os.path.basename(c.rstrip('/'))) >= 8 and os.path.basename(c.rstrip('/')) in text)
+           for c in sec['cwds']):
+        left.append('the working directory')
+    if any(h in text for h in sec['home']):
+        left.append('the home directory path')
+    if UUID.search(text):
+        left.append('a UUID-shaped string')
+    if re.search(r'cch=(?!<CCH>)', text) or any(b in text for b in sec['bill']):
+        left.append('a billing id')
+    return left
+
+
+def masked_diff(key, a, b, sec):
+    """tracker #96: the unified diff (template -> request) of one key's values, masked; or one sentence saying it is
+    withheld and why."""
+    d = list(difflib.unified_diff(_lines(a), _lines(b), 'template', 'request', n=DIFF_CONTEXT, lineterm=''))
+    d = [mask(x, sec) for x in d]
+    if len(d) > DIFF_MAX_LINES:
+        d = d[:DIFF_MAX_LINES] + [f'... (cut at {DIFF_MAX_LINES} lines)']
+    text = '\n'.join(d)
+    if len(text) > DIFF_MAX_CHARS:
+        text = text[:DIFF_MAX_CHARS] + f'\n... (cut at {DIFF_MAX_CHARS} characters)'
+    left = survivors(text, sec)
+    if left:
+        return WITHHELD.format(key, ' and '.join(left))
+    return text
+
+
+def check_body(body, cwd, sp, user_text, template=None, model='claude-haiku-5-5', diffs=None):
     """(ok, reasons). ok only if the normalised preamble equals the template exactly, the third system block is
-    the frozen prompt as passed, the user text is exactly ours, and nothing else is in the request."""
+    the frozen prompt as passed, the user text is exactly ours, and nothing else is in the request. tracker #96: a
+    dict passed as `diffs` receives, for each differing key, its masked diff (masked_diff)."""
     tpl, _ = template or load_template(model)
@@ -134,2 +226,7 @@
             reasons.append(f'{k}: differs from preamble.json')
+            if diffs is not None:                         # tracker #96
+                try:
+                    diffs[k] = masked_diff(k, a, b, secrets(body, cwd, tpl))
+                except Exception as e:                    # noqa: BLE001  (a diff never changes the verdict on a call)
+                    diffs[k] = f'<withheld: the diff of {k} could not be made ({e.__class__.__name__})>'
     if sent['system_prompt'] != sp:
@@ -158,5 +255,8 @@
             continue
-        good, why = check_body(body, cwd, sp, user_text, template, model)
+        diffs = {}                                        # tracker #96
+        good, why = check_body(body, cwd, sp, user_text, template, model, diffs)
         ok &= good
         out['reasons'] += [f'{f}: {w}' for w in why]
+        if diffs:
+            out.setdefault('diffs', {}).update({f'{f}: {k}': v for k, v in diffs.items()})   # tracker #96
     return ok, out
```

## runloop.py

```diff
--- 8cef71a:runloop.py
+++ now:runloop.py
@@ -6,3 +6,7 @@
 and projection stops are final; a provider-error pause records the reset time and a rerun records the resume
-(A3.8); r1_reasons checks each job's prompt and text against R1's call on the same item (A3.2 (b)).
+(A3.8); r1_reasons checks each job's prompt and text against R1's call on the same item (A3.2 (b)); tracker #96
+(W-046, Amendment v4.0 A4.4): the stopped first run's gate log is kept as gate_log-run1-stopped.jsonl and its calls
+count in CALLS_SPENT (stopped_logs); the gate and the reads refuse unless that log and stops-run1-stopped.jsonl are
+committed with their recorded sha256 (stopped_reasons), and the gate unless it starts from scratch (fresh_reasons);
+clock.jsonl is kept whole, and its new records name their run ('run').
 DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.
@@ -28,2 +32,3 @@
 import datetime as dt
+import glob
 import json
@@ -44,3 +49,4 @@
 # CALLS_SPENT = the number of records in capture_sonnet_calls.jsonl (calls_spent below; 1 after one capture, 2 after
-# a recapture on the head's word). (#92: CALLS_SPENT = 9, CEILING = 1300.)
+# a recapture on the head's word). (#92: CALLS_SPENT = 9, CEILING = 1300.) tracker #96: plus every stopped run's gate
+# calls (W-046: the stopped first run's one call), so 2 now and the steps-1b-3 cap min(1077, 1078 - 2) = 1076.
 CEILING = 1078
@@ -56,4 +62,54 @@
 def calls_spent(out=HERE):
-    """tracker #95, A3.8: CALLS_SPENT, the calls made before step 1b = the records of capture_sonnet_calls.jsonl."""
-    return len(jl(os.path.join(out, 'capture_sonnet_calls.jsonl')))
+    """tracker #95, A3.8: CALLS_SPENT, the calls made before step 1b = the records of capture_sonnet_calls.jsonl;
+    tracker #96 (W-046): plus the records of every stopped run's gate log (gate_log-run<n>-stopped.jsonl)."""
+    return len(jl(os.path.join(out, 'capture_sonnet_calls.jsonl'))) + \
+        sum(len(r) for r in stopped_logs(out).values())
+
+
+STOPPED_LOG = 'gate_log-run*-stopped.jsonl'                         # tracker #96
+# tracker #96, A4.4: the stopped first run's two logs, by their recorded sha256; the gate and the reads refuse unless
+# both are committed at the word commit with these values, so the count of 2 cannot fall to 1 by a lost file
+STOPPED_PINS = {'gate_log-run1-stopped.jsonl': '3201f1c56e16a0cb121c247852849350c56c908f00647724df18c0fd971f2ded',
+                'stops-run1-stopped.jsonl': '6594194bac7e1c7d053ea912c479deff41a25a3ad0f9aeadb6763998019212ee'}
+
+
+def stopped_logs(out=HERE):
+    """tracker #96: {file name: records} of every stopped run's gate log. With stopped_reasons, the only reader of a
+    -run<n>-stopped file, and only for its record count (calls_spent); no score of it is read anywhere."""
+    return {os.path.basename(p): jl(p) for p in sorted(glob.glob(os.path.join(out, STOPPED_LOG)))}
+
+
+def stopped_reasons(word, out=HERE):
+    """tracker #96, A4.4: each stopped-run log present with its pinned sha256 and, given a word, committed there and
+    unchanged to HEAD (inputs.committed_at); read for its hash only."""
+    why = []
+    for name, want in STOPPED_PINS.items():
+        p = os.path.join(out, name)
+        if not os.path.isfile(p):
+            why.append(f'{name} is missing: the stopped first run\'s record (A4.4)')
+        elif hashlib.sha256(open(p, 'rb').read()).hexdigest() != want:
+            why.append(f'{name} has another sha256 than its recorded {want[:12]}… (A4.4)')
+        elif word:
+            why += INP.committed_at(word, [os.path.relpath(p, REPO)])
+    return why
+
+
+def fresh_reasons(word, out=HERE):
+    """tracker #96, A4.4: the gate restarts from scratch: gate_log.jsonl and stops.jsonl absent or empty at the word
+    commit, and in the worktree unless this run is resuming after its own logged pause."""
+    why = []
+    for name in ('gate_log.jsonl', 'stops.jsonl'):
+        rel = os.path.relpath(os.path.join(out, name), REPO)
+        if word and git('cat-file', '-s', f'{word}:{rel}').stdout.strip() not in ('', '0'):
+            why.append(f'{rel} is not empty at --word {word}: the gate restarts from scratch (A4.4)')
+    if (jl(os.path.join(out, 'gate_log.jsonl')) or jl(os.path.join(out, 'stops.jsonl'))) and \
+            not any(s.get('kind') == 'paused' for s in jl(os.path.join(out, 'stops.jsonl'))):
+        why.append('gate_log.jsonl or stops.jsonl is not empty and this run logged no pause: the gate restarts from '
+                   'scratch (A4.4); a final stop is not restarted without Will\'s word')
+    return why
+
+
+def run_number(out=HERE):
+    """tracker #96: this run's number, 1 + the stopped runs (the folder's names only; no stopped file is opened)."""
+    return 1 + len(glob.glob(os.path.join(out, STOPPED_LOG)))
 
@@ -134,3 +190,6 @@
         return []
-    why = []
+    out = os.path.dirname(CAPTURE_LOG)
+    why = stopped_reasons(word, out)                     # tracker #96, A4.4: the gate and the reads
+    if stage == 'gate':
+        why += fresh_reasons(word, out)
     last = caps[-1] if caps else {}
@@ -220,3 +279,3 @@
         append(clock, {'step': step, 'utc': utc(), 'what': 'batch', 'seconds': round(secs, 3),
-                       'counted_s': round(secs, 3), 'calls': len(res)})
+                       'counted_s': round(secs, 3), 'calls': len(res), 'run': run_number(out)})   # tracker #96
         got_read = any(r.get('final') in FINAL for r in res.values())
@@ -252,2 +311,2 @@
         append(clock, {'step': step, 'utc': utc(), 'what': 'wait in provider error state', 'seconds': wait_s,
-                       'counted_s': round(counted, 3)})
+                       'counted_s': round(counted, 3), 'run': run_number(out)})                   # tracker #96
```

## test_r2.py

```diff
--- 8cef71a:test_r2.py
+++ now:test_r2.py
@@ -10,2 +10,6 @@
 tracker #95
+
+tracker #96 (Amendment v4.0, A4.7): T1 for the v4.0 guard on a made-up repository (v3.0 frozen above it, no key-move
+exception, the head's constants refused until set), T2 for CALLS_SPENT 2 and the stopped-run logs, T12 the settings
+string, T13 the masked diff, T14 the capture's usage, T15 the restart through the mock pipeline under the audit hook.
 """
@@ -14,2 +18,3 @@
 import hashlib
+import importlib.util
 import json
@@ -120,2 +125,5 @@
         'capture_sonnet_template.py', 'mock_reader.py', 'test_runner.py')}
+    want |= {'records/runs/20261028-first-real-check/predictions96.md'} | {   # tracker #96
+        os.path.relpath(os.path.join(HERE, f), INP.REPO) for f in ('capture_sonnet_calls.jsonl',
+                                                                   'gate_log-run1-stopped.jsonl', 'stops-run1-stopped.jsonl')}
     assert want <= set(pins['files'])
@@ -166,4 +174,12 @@
 # ------------------------------------------------------------------------------------------- T1 the in-force guard
-def make_repo(tmp_path, first=None, extra_body='', with_pred=True, pred='p\n'):
-    """A made-up repository: commit 1 the reviewed candidate, commit 2 the in-force line (unless first is None)."""
+# tracker #96: T1 (v4.0), A4.7: the guard of Amendment v4.0 on a made-up repository whose PROTOCOL.md holds v3.0 as it
+# went in force (commit 'v3', standing for 8cef71a), then the v4.0 candidate (the reviewed state), then the head's
+# one-line in-force commit.
+V3_LINE = 'AMENDMENT v3.0 STATUS: IN FORCE (tracker #94)'
+CAND4 = 'AMENDMENT v4.0 STATUS: NOT IN FORCE (tracker #96): a candidate for review'
+
+
+def make_repo(tmp_path, first=None, extra_body='', with_pred=True, pred='p\n', pred96='q\n'):
+    """A made-up repository: commit 'v3' (v3.0 in force), commit 'reviewed' (the v4.0 candidate after one empty line,
+    as A4.5 item 7 has it), commit 'in force' (v4.0's first block line replaced by `first`, unless first is None)."""
     r = tmp_path / 'repo'
@@ -172,6 +188,5 @@
     g('init', '-q')
-    cand = 'AMENDMENT v3.0 STATUS: NOT IN FORCE (tracker #94): a candidate'
-    text = lambda line, body='': ('# Protocol\n\n## Amendment v2.0\n\nold\n\n## Amendment v3.0: the replicate\n\n'  # noqa: E731
-                                  f'```text\n{line}\nreplaces this first line\n```\n\nbody\n{body}')
-    (r / 'p' / 'PROTOCOL.md').write_text(text(cand))
+    v3 = ('# Protocol\n\n## Amendment v2.0\n\nold\n\n## Amendment v3.0: the replicate\n\n'
+          f'```text\n{V3_LINE}\nreplaces this first line\n```\n\nthe first run\'s rules\n')
+    (r / 'p' / 'PROTOCOL.md').write_text(v3)
     if with_pred:
@@ -179,6 +194,14 @@
     g('add', '-A')
+    g('commit', '-q', '-m', 'v3')
+    v3c = g('rev-parse', 'HEAD').stdout.decode().strip()
+    v3sha = hashlib.sha256(b'\n'.join(INF.section(v3.encode(), INF.V3_HEADING))).hexdigest()
+    text = lambda line, body='', top=v3: (top + '\n## Amendment v4.0: the line restored\n\n'  # noqa: E731
+                                          f'```text\n{line}\nreplaces this first line\n```\n\nbody\n{body}')
+    (r / 'p' / 'PROTOCOL.md').write_text(text(CAND4))
+    if with_pred:
+        (r / 'p' / 'pred96.md').write_text(pred96)
+    g('add', '-A')
     g('commit', '-q', '-m', 'reviewed')
     rev = g('rev-parse', 'HEAD').stdout.decode().strip()
-    sec = INF.section((r / 'p' / 'PROTOCOL.md').read_bytes())
-    rev_sha = hashlib.sha256(b'\n'.join(sec)).hexdigest()
+    rev_sha = INF.section_sha(rev, str(r), 'p/PROTOCOL.md')
     word = rev
@@ -189,3 +212,5 @@
     kw = dict(repo=str(r), protocol='p/PROTOCOL.md', predictions='p/pred.md',
-              pred_sha=hashlib.sha256(pred.encode()).hexdigest(), reviewed=rev, reviewed_sha=rev_sha)
+              pred_sha=hashlib.sha256(pred.encode()).hexdigest(), reviewed=rev, reviewed_sha=rev_sha,
+              predictions96='p/pred96.md', pred96_sha=hashlib.sha256(pred96.encode()).hexdigest(), v3_commit=v3c,
+              v3_sha=v3sha)
     return r, g, word, rev, kw, text
@@ -195,3 +220,4 @@
     r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
-    assert INF.word_reasons(word, **kw) == []
+    assert INF.word_reasons(word, **kw) == []                        # after the head's one-line commit: accepted
+    assert INF.IN_FORCE_LINE == 'AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)' and INF.HEADING == '## Amendment v4.0'
 
@@ -207,5 +233,12 @@
 def test_T1_the_not_in_force_line_which_contains_IN_FORCE_is_refused(tmp_path):
-    r, g, word, rev, kw, _ = make_repo(tmp_path)              # word = the candidate itself
+    r, g, word, rev, kw, _ = make_repo(tmp_path)              # word = the v4.0 candidate itself
     why = INF.word_reasons(word, **kw)
-    assert any('is not in force' in w for w in why) and 'IN FORCE' in 'NOT IN FORCE'
+    assert any('Amendment v4.0 is not in force' in w for w in why) and 'IN FORCE' in CAND4
+
+
+def test_T1_a_v3_only_word_is_refused(tmp_path):
+    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
+    assert any('no section "## Amendment v4.0"' in w for w in INF.word_reasons(kw['v3_commit'], **kw))
+    for w in ('8cef71a', '6056d7b'):                          # the real v3.0 words (A4.7 T1)
+        assert any('no section "## Amendment v4.0"' in x for x in INF.word_reasons(w))
 
@@ -213,4 +246,3 @@
 def test_T1_the_exact_line_elsewhere_but_not_first_is_refused(tmp_path):
-    r, g, word, rev, kw, _ = make_repo(tmp_path, first='AMENDMENT v3.0 STATUS: NOT IN FORCE (tracker #94): a candidate',
-                                       extra_body=INF.IN_FORCE_LINE + '\n')
+    r, g, word, rev, kw, _ = make_repo(tmp_path, first=CAND4, extra_body=INF.IN_FORCE_LINE + '\n')
     why = INF.word_reasons(word, **kw)
@@ -221,7 +253,9 @@
     _, _, word, _, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE, with_pred=False)
-    assert any('pred.md does not exist' in w for w in INF.word_reasons(word, **kw))
+    why = INF.word_reasons(word, **kw)
+    assert any('pred.md does not exist' in w for w in why) and any('pred96.md does not exist' in w for w in why)
     shutil.rmtree(tmp_path / 'repo')
     _, _, word, _, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
-    kw['pred_sha'] = '0' * 64
-    assert any('another sha256' in w for w in INF.word_reasons(word, **kw))
+    assert any('pred.md at' in w and 'another sha256' in w for w in INF.word_reasons(word, **dict(kw, pred_sha='0' * 64)))
+    assert any('pred96.md at' in w and 'another sha256' in w
+               for w in INF.word_reasons(word, **dict(kw, pred96_sha='0' * 64)))
 
@@ -232,3 +266,28 @@
     g('commit', '-q', '-am', 'edit')
-    assert any("HEAD's Amendment v3.0 section differs" in w for w in INF.word_reasons(word, **kw))
+    assert any("HEAD's Amendment v4.0 section differs" in w for w in INF.word_reasons(word, **kw))
+
+
+def test_T1_the_v3_text_above_edited_is_refused(tmp_path):
+    """A4.5 item 7: the v3.0 text up to the v4.0 heading stays byte for byte the in-force v3.0 section."""
+    r, g, word, rev, kw, text = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
+    top = (r / 'p' / 'PROTOCOL.md').read_text().split('\n## Amendment v4.0')[0] + '\n'
+    edited = top.replace("the first run's rules", "the first run's rules, amended")
+    v4 = (r / 'p' / 'PROTOCOL.md').read_text()[len(top):]
+    (r / 'p' / 'PROTOCOL.md').write_text(edited + v4)
+    g('commit', '-q', '-am', 'v3.0 edited')
+    w2 = g('rev-parse', 'HEAD').stdout.decode().strip()
+    assert any('Amendment v3.0 text at HEAD is not byte for byte' in w for w in INF.word_reasons(word, **kw))
+    assert any('Amendment v3.0 text at ' + w2 in w for w in INF.word_reasons(w2, **kw))
+    shutil.rmtree(tmp_path / 'repo')                          # one more empty line before v4.0: refused too
+    r, g, word, rev, kw, text = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
+    raw = (r / 'p' / 'PROTOCOL.md').read_text()
+    (r / 'p' / 'PROTOCOL.md').write_text(raw.replace('\n## Amendment v4.0', '\n\n## Amendment v4.0'))
+    g('commit', '-q', '-am', 'blank line')
+    assert any('Amendment v3.0 text at HEAD' in w for w in INF.word_reasons(word, **kw))
+
+
+def test_T1_the_real_v3_section_is_8cef71as_and_pinned():
+    assert INF.section_sha(INF.V3_COMMIT, heading=INF.V3_HEADING) == INF.V3_SECTION_SHA
+    assert len(INF.section(INF.show(INP.REPO, INF.V3_COMMIT, INF.PROTOCOL), INF.V3_HEADING)) == 627
+    assert INF.v3_reasons(INP.REPO, INF.PROTOCOL, ('HEAD', INF.V3_COMMIT)) == []
 
@@ -238,3 +297,3 @@
     why = INF.word_reasons(word, **kw)
-    assert any('changed more of the Amendment v3.0 section' in w for w in why)
+    assert any('changed more of the Amendment v4.0 section' in w for w in why)
     assert any('differs from the reviewed state' in w for w in why)          # N1: against the pinned reviewed state
@@ -244,11 +303,23 @@
     r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
-    kw['reviewed_sha'] = '0' * 64                             # the pinned reviewed section is not this one
-    assert any('not the pinned one' in w for w in INF.word_reasons(word, **kw))
-    sec = INF.section(INF.show(INP.REPO, INF.REVIEWED_COMMIT, INF.PROTOCOL))   # the real pin holds
-    assert hashlib.sha256(b'\n'.join(sec)).hexdigest() == INF.REVIEWED_SECTION_SHA
-
-
-def test_T1_scripts_frozen_at_the_in_force_commit_but_the_key_move(tmp_path):
-    """review95 F1, the head's decision 1: only request_check.py's two key-list lines, moving keys to presence-only,
-    and that file's hashes.json entry may differ between the in-force commit and a later --word."""
+    assert any('not the pinned one' in w for w in INF.word_reasons(word, **dict(kw, reviewed_sha='0' * 64)))
+    if INF.REVIEWED_COMMIT and INF.REVIEWED_SECTION_SHA:                     # once the head has set the pin
+        assert INF.section_sha(INF.REVIEWED_COMMIT) == INF.REVIEWED_SECTION_SHA
+
+
+def test_T1_the_heads_constants_refuse_until_set(tmp_path):
+    """tracker #96: REVIEWED_COMMIT, REVIEWED_SECTION_SHA and PREDICTIONS96_SHA are the head's; None refuses."""
+    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)
+    for k, n in (('reviewed', 'REVIEWED_COMMIT'), ('reviewed_sha', 'REVIEWED_SECTION_SHA'),
+                 ('pred96_sha', 'PREDICTIONS96_SHA')):
+        assert any(f'inforce.{n} is not set' in w for w in INF.word_reasons(word, **dict(kw, **{k: None})))
+    unset = [n for n in ('REVIEWED_COMMIT', 'REVIEWED_SECTION_SHA', 'PREDICTIONS96_SHA') if not getattr(INF, n)]
+    why = INF.word_reasons('HEAD')                                           # the real module, as it stands
+    assert all(any(f'inforce.{n} is not set' in w for w in why) for n in unset)
+    if INF.PREDICTIONS96_SHA:
+        assert hashlib.sha256(INF.show(INP.REPO, 'HEAD', INF.PREDICTIONS96)).hexdigest() == INF.PREDICTIONS96_SHA
+
+
+def test_T1_scripts_frozen_at_the_in_force_commit_with_no_exception(tmp_path):
+    """A4.5 item 6 as review96 finding 2 has it: no step (c) under v4.0, so request_check.py's key move (the one change
+    v3.0 allowed) is refused like any other change after the in-force commit, and so is a changed hashes.json."""
     rq = open(os.path.join(HERE, 'request_check.py'), 'rb').read()
@@ -259,19 +330,7 @@
         p.encode(), p.replace("'thread')", "'thread', 'betas')").encode())
-    back = rq.replace(p.encode(), p.replace("'thread'", '').replace(', )', ')').encode()).replace(
-        v.encode(), v.replace("'top_k')", "'top_k', 'thread')").encode())
-    other = rq.replace(b"ABSENT = '<absent>'", b"ABSENT = '<gone>'")
-    R = 'records/runs/x/request_check.py'
-    assert INF.allowed_change(R, rq, moved)                       # value -> presence-only: allowed
-    assert not INF.allowed_change(R, rq, back)                    # the other direction: refused
-    assert not INF.allowed_change(R, rq, other)                   # any other line: refused
-    assert not INF.allowed_change('records/runs/x/gate.py', b'a\n', b'b\n')   # any other script: refused
-    h = {'files': {'f': 1}, 'pinned_at_commit': 'a', 'r2_scripts': {R: {'sha256': '1'}, 'records/runs/x/gate.py': {'sha256': '2'}}}
-    h2 = json.loads(json.dumps(h))
-    h2['pinned_at_commit'], h2['r2_scripts'][R] = 'b', {'sha256': '9'}
-    assert INF.allowed_change('records/runs/x/hashes.json', json.dumps(h).encode(), json.dumps(h2).encode())
-    h2['r2_scripts']['records/runs/x/gate.py'] = {'sha256': '9'}
-    assert not INF.allowed_change('records/runs/x/hashes.json', json.dumps(h).encode(), json.dumps(h2).encode())
-    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)   # and through git, in a made-up repo
+    assert not hasattr(INF, 'allowed_change')                    # the exception is gone from the guard
+    r, g, word, rev, kw, _ = make_repo(tmp_path, first=INF.IN_FORCE_LINE)   # through git, in a made-up repo
     (r / 'request_check.py').write_bytes(rq)
     (r / 'gate.py').write_text('x = 1\n')
+    (r / 'hashes.json').write_text('{"pinned_at_commit": "a"}\n')
     g('add', '-A')
@@ -279,11 +338,13 @@
     inf = INF.inforce_commit(str(r), 'p/PROTOCOL.md')
-    (r / 'request_check.py').write_bytes(moved)
-    g('commit', '-q', '-am', '(c): the key move')
-    w = g('rev-parse', 'HEAD').stdout.decode().strip()
-    assert INF.scripts_reasons(w, ['request_check.py', 'gate.py'], repo=str(r), inforce=inf) == []
-    (r / 'gate.py').write_text('x = 2\n')
-    g('commit', '-q', '-am', 'another change')
-    w = g('rev-parse', 'HEAD').stdout.decode().strip()
-    assert any('differs from the in-force commit' in x for x in
-               INF.scripts_reasons(w, ['request_check.py', 'gate.py'], repo=str(r), inforce=inf))
+    rels = ['request_check.py', 'gate.py', 'hashes.json']
+    assert INF.scripts_reasons(inf, rels, repo=str(r), inforce=inf) == []
+    for rel, new in (('request_check.py', moved), ('hashes.json', b'{"pinned_at_commit": "b"}\n'), ('gate.py', b'x = 2\n')):
+        old = (r / rel).read_bytes()
+        (r / rel).write_bytes(new)
+        g('commit', '-q', '-am', f'a change to {rel}')
+        w = g('rev-parse', 'HEAD').stdout.decode().strip()
+        why = INF.scripts_reasons(w, rels, repo=str(r), inforce=inf)
+        assert any(rel in x and 'differs from the in-force commit' in x for x in why), (rel, why)
+        (r / rel).write_bytes(old)
+        g('commit', '-q', '-am', f'{rel} back')
 
@@ -322,2 +383,8 @@
 
+def stopped_run_in(d):
+    """tracker #96: the stopped first run's two logs, byte for byte, in folder d."""
+    for f in RL.STOPPED_PINS:
+        shutil.copy(os.path.join(HERE, f), os.path.join(str(d), f))
+
+
 def test_the_stage_checks(tmp_path, monkeypatch):
@@ -327,2 +394,3 @@
     monkeypatch.setattr(RL, 'TEMPLATE', str(tpl))
+    stopped_run_in(tmp_path)                                    # tracker #96: the gate and reads need them (A4.4)
     assert RL.stage_reasons(None, 'capture') == []
@@ -338,2 +406,163 @@
     assert any('ceiling' in w for w in RL.stage_reasons(None, 'capture'))
+
+
+# ------------------------------------------------------------------------------------------- tracker #96 (v4.0)
+SETTINGS96 = ('{"enabledPlugins":{"cc-plugin-agents-md@builtin":false,"cc-plugin-telemetry@builtin":false,'
+              '"cc-plugin-plugin-authoring@builtin":false},"totalTokensReminder":"padded-countdown",'
+              '"totalTokensReminderBudget":15000000}')
+STOPPED_SIX = {'gate_log-run1-stopped.jsonl': '3201f1c56e16a0cb121c247852849350c56c908f00647724df18c0fd971f2ded',
+               'stops-run1-stopped.jsonl': '6594194bac7e1c7d053ea912c479deff41a25a3ad0f9aeadb6763998019212ee',
+               'gate-stdout-run1-stopped.txt': '4bde065afa8081b5583d8520e2cabca10dc675417066edd1ce90b5fbaf97de10',
+               'gate-run-start-run1-stopped.txt': '3dc4e89413326308491c89275972c3a2394fda0ee36abfaff48812577a911798',
+               'gate_report-run1-stopped.txt': '811686b60257105f6db8173175fa98f7e097fb6d56262b72993cd0909acd15a5',
+               'gate_result-run1-stopped.json': '978fce1453ac417402bc7adafb0ed2ced77ad6b41a88abe864f7cd3ca36dce53'}
+
+
+def test_T2_v4_the_stopped_run_counts_two_and_its_logs_are_checked(tmp_path):
+    proj = json.load(open(os.path.join(INP.INPUT, 'projection.json')))['projected']
+    cap = lambda out: min(-(-115 * proj // 100), RL.CEILING - RL.calls_spent(out))  # noqa: E731  (gate/reads' formula)
+    out = str(tmp_path)
+    RL.append(os.path.join(out, 'capture_sonnet_calls.jsonl'), {'item': 'capture:sonnet-template'})
+    stopped_run_in(tmp_path)
+    assert RL.calls_spent(out) == 2 and cap(out) == 1076 and RL.calls_spent(out) + cap(out) == RL.CEILING == 1078
+    assert RL.calls_spent() == 2 and RL.run_number() == 2                   # the real folder, as it stands
+    assert RL.stopped_reasons(None, out) == []
+    with open(tmp_path / 'gate_log-run1-stopped.jsonl', 'a') as f:
+        f.write('\n')                                                        # one byte more: another sha256
+    assert any('another sha256' in w for w in RL.stopped_reasons(None, out))
+    (tmp_path / 'stops-run1-stopped.jsonl').unlink()
+    assert any('stops-run1-stopped.jsonl is missing' in w for w in RL.stopped_reasons(None, out))
+    (tmp_path / 'gate_log-run1-stopped.jsonl').unlink()
+    assert RL.calls_spent(out) == 1 and any('gate_log-run1-stopped.jsonl is missing' in w
+                                            for w in RL.stopped_reasons(None, out))
+
+
+def test_the_stopped_logs_are_refused_at_the_gate_and_reads_stage_when_missing(tmp_path, monkeypatch):
+    monkeypatch.setattr(RL, 'CAPTURE_LOG', str(tmp_path / 'capture_sonnet_calls.jsonl'))
+    monkeypatch.setattr(RL, 'TEMPLATE', str(tmp_path / 'preamble-claude-sonnet-5-5.json'))
+    json.dump({'normalised_sha256': 'abc'}, open(tmp_path / 'preamble-claude-sonnet-5-5.json', 'w'))
+    RL.append(str(tmp_path / 'capture_sonnet_calls.jsonl'), {'template_sha256': 'abc'})
+    for stage in ('gate', 'reads'):
+        assert any('is missing' in w for w in RL.stage_reasons(None, stage))
+    stopped_run_in(tmp_path)
+    assert RL.stage_reasons(None, 'gate') == [] and RL.stage_reasons(None, 'reads') == []
+
+
+def test_the_gate_restarts_from_scratch_only(tmp_path):
+    """A4.4: gate_log.jsonl and stops.jsonl absent or empty at the word commit and in the worktree (a run resuming
+    after its own logged pause excepted)."""
+    out = str(tmp_path)
+    assert RL.fresh_reasons(None, out) == []
+    RL.append(os.path.join(out, 'gate_log.jsonl'), {'item': 'gate:v1:x0630'})
+    assert any('restarts from scratch' in w for w in RL.fresh_reasons(None, out))
+    RL.append(os.path.join(out, 'stops.jsonl'), {'step': '1b', 'kind': 'paused'})
+    assert RL.fresh_reasons(None, out) == []                                 # a resume of this run
+    word = [w for w in RL.fresh_reasons('bf0607f') if '--word' in w]        # the stopped run's commit: refused
+    assert len(word) == 2 and not [w for w in RL.fresh_reasons('HEAD') if '--word' in w]
+
+
+def test_the_real_folder_holds_the_six_stopped_files_and_no_first_run_log():
+    for f, want in STOPPED_SIX.items():
+        assert INP.sha256_file(os.path.join(HERE, f)) == want, f
+    assert RL.stopped_reasons(None) == []
+    for f in ('gate_log.jsonl', 'stops.jsonl'):                              # absent, or the second run's own
+        recs = RL.jl(os.path.join(HERE, f))
+        if f == 'gate_log.jsonl':
+            assert all(r.get('total_tokens_reminder') == 'padded-countdown' for r in recs)
+    assert all(r.get('run', 1) in (1, 2) for r in RL.jl(os.path.join(HERE, 'clock.jsonl')))
+
+
+def test_T12_the_command_carries_the_settings_string_exactly(tmp_path, monkeypatch):
+    cmd = rc.command(SP)
+    assert rc.BUILTIN_OFF == SETTINGS96 and cmd[cmd.index('--settings') + 1] == SETTINGS96
+    src = subprocess.run(['git', '-C', INP.REPO, 'show', '6ac8706:' + os.path.relpath(os.path.join(HERE, 'reader_call.py'),
+                                                                                      INP.REPO)],
+                         capture_output=True, check=True).stdout
+    (tmp_path / 'reader_call_6ac8706.py').write_bytes(src)
+    spec = importlib.util.spec_from_file_location('reader_call_6ac8706', str(tmp_path / 'reader_call_6ac8706.py'))
+    old = importlib.util.module_from_spec(spec)
+    spec.loader.exec_module(old)
+    old.CLAUDE = rc.CLAUDE                                                   # the fixture's trap path, in both
+    oc = old.command(SP)
+    assert len(oc) == len(cmd) and [(a, b) for a, b in zip(oc, cmd) if a != b] == [(old.BUILTIN_OFF, SETTINGS96)]
+    mock_sonnet_template(tmp_path, monkeypatch)
+    use(monkeypatch, lambda u, s, n: MR.valid())
+    rec = rc.one_call('x', 'p', SP, cwd_of(tmp_path))
+    assert rec['outcome'] == 'read' and SETTINGS96 in rec['command']
+    assert rec['total_tokens_reminder'] == 'padded-countdown' and rec['total_tokens_reminder_budget'] == 15000000
+    assert rc.reminder_setting(old.command(SP)) == 'not set'
+
+
+def test_T12_dry_checks_command_check_accepts_the_two_keys_and_refuses_any_other_change():
+    import dry_checks as DC
+    first = json.loads(open(os.path.join(INP.INPUT, 'reads_log.jsonl'), encoding='utf-8').readline())['command']
+    mine = [first[0]] + rc.shown_command(rc.command(SP), SP)[1:]         # the CLI path: the fixture's trap aside
+    assert DC.command_check(first, mine)
+    i = mine.index('--settings') + 1
+    for k, v in (('totalTokensReminderBudget', 1), ('totalTokensReminder', 'fixed'), ('other', True)):
+        d = json.loads(rc.BUILTIN_OFF)
+        d[k] = v
+        assert not DC.command_check(first, mine[:i] + [json.dumps(d, separators=(',', ':'))] + mine[i + 1:]), k
+    assert not DC.command_check(first, mine[:i - 1] + ['--verbose'] + mine[i - 1:])
+    assert not DC.command_check(first, [a.replace('low', 'medium') for a in mine])
+
+
+def test_T13_the_masked_diff_shows_the_removed_line_and_the_reasons_are_unchanged(tmp_path, monkeypatch):
+    mock_sonnet_template(tmp_path, monkeypatch)
+    cwd = cwd_of(tmp_path)
+    use(monkeypatch, lambda u, s, n: 'no_token_line')
+    rec = rc.one_call('x', 'p', SP, cwd)
+    rq = rec['request_check']
+    assert rec['outcome'] == 'broken' and [r.split(': ', 1)[1] for r in rq['reasons']] == \
+        ['system_message_0: differs from preamble.json']
+    (k, d), = rq['diffs'].items()
+    assert k.endswith(': system_message_0') and '\n-<total_tokens>15000000 tokens left</total_tokens>' in d
+    assert d.startswith('--- template\n+++ request\n@@') and not any(x.startswith('+') and not x.startswith('+++')
+                                                                     for x in d.split('\n'))
+    for fault in (None, 'no_token_line', 'mismatch', 'params', 'thinking', 'extra_block', 'haiku_template', 'email_in_env'):
+        body = MR.make_body(SP, 'p', cwd, fault)
+        d = {}
+        assert RQ.check_body(body, cwd, SP, 'p', model=SONNET) == RQ.check_body(body, cwd, SP, 'p', model=SONNET, diffs=d)
+        assert bool(d) == (fault is not None) and set(d) == {w.split(':')[0] for w in RQ.check_body(
+            body, cwd, SP, 'p', model=SONNET)[1] if ': differs from preamble.json' in w}
+    use(monkeypatch, lambda u, s, n: MR.valid())                             # an equal body gives no diff
+    assert 'diffs' not in rc.one_call('y', 'p', SP, cwd)['request_check']
+
+
+def test_T13_the_e_mail_is_masked_or_the_diff_withheld_never_kept(tmp_path, monkeypatch):
+    mock_sonnet_template(tmp_path, monkeypatch)
+    (tmp_path / 'obelisk95-reader.T13cwd').mkdir()
+    cwd = os.path.realpath(str(tmp_path / 'obelisk95-reader.T13cwd'))      # a folder name like the real run's
+    use(monkeypatch, lambda u, s, n: 'email_in_env')
+    rec = rc.one_call('x', 'p', SP, cwd)
+    (d,) = rec['request_check']['diffs'].values()
+    assert '+The account is <account e-mail redacted>.' in d and MR.EMAIL not in json.dumps(rec)
+    body = MR.make_body(SP, 'p', cwd)                                        # the local part in a parameter value
+    body['max_tokens'] = 'mock.reader'
+    out = {}
+    RQ.check_body(body, cwd, SP, 'p', model=SONNET, diffs=out)
+    assert out['params'] == '<withheld: the diff of params still held an e-mail address after masking>'
+
+    def env_with(extra):
+        body = MR.make_body(SP, 'p', cwd)
+        body['messages'][1]['content'][0]['text'] += extra
+        out = {}
+        RQ.check_body(body, cwd, SP, 'p', model=SONNET, diffs=out)
+        return out['system_message_0']
+    home = os.path.realpath(os.path.expanduser('~'))
+    for extra, kind in (('\nmail mock.reader%40example.org', 'an e-mail address'),
+                        ('\nmail mock.reader (at) example dot org', 'an e-mail address'),   # review96 (scripts) F2
+                        ('\nsigned mock.reader', 'an e-mail address'),                      # a bare local part
+                        ('\nid 0f8fad5b-d9cb-469f-a165-70867728950e', 'a UUID-shaped string'),
+                        ('\nunder /var/x/' + os.path.basename(cwd), 'the working directory')):
+        got = env_with(extra)
+        assert got == f'<withheld: the diff of system_message_0 still held {kind} after masking>', (extra, got)
+    assert env_with('\nhome ' + home + '/x').endswith('+home <HOME>/x')       # masked, and kept
+    assert env_with('\nbilling cch=0f1e').endswith('+billing cch=<CCH>')
+    monkeypatch.setattr(RQ, 'mask', lambda text, sec: text)                  # a mask that missed: withheld
+    for extra, kind in (('\nThe account is ' + MR.EMAIL, 'an e-mail address'), ('\nhome ' + home, 'the home directory path'),
+                        ('\nbilling cch=0f1e', 'a billing id')):
+        got = env_with(extra)
+        assert got.startswith('<withheld: the diff of system_message_0 still held') and kind in got
+        assert MR.EMAIL not in got and home not in got
 
@@ -510,2 +739,4 @@
     assert 'params' in tpl['normalised'] and tpl['normalised']['model'] == SONNET
+    assert rec['usage'] == {'input_tokens': None, 'cache_creation_input_tokens': None, 'cache_read_input_tokens': None,
+                            'output_tokens': 700}                            # tracker #96, T14: the usage is logged
 
@@ -849,3 +1080,3 @@
 def test_joint_rows_are_a36h_verbatim_at_the_reviewed_commit():
-    raw = INF.show(INP.REPO, INF.REVIEWED_COMMIT, INF.PROTOCOL).decode('utf-8').split('\n')
+    raw = INF.show(INP.REPO, 'c38147a4ae1f7c8e4a764fc803a189cbd844dc79', INF.PROTOCOL).decode('utf-8').split('\n')  # v3.2
     sec = raw[next(i for i, l in enumerate(raw) if l.startswith('### A3.6')):]
@@ -884,2 +1115,3 @@
 copy = sys.argv[1]
+restart = len(sys.argv) > 2 and sys.argv[2] == 'restart'     # tracker #96, T15: a stopped first run, then the restart
 events, phase = [], ['import']
@@ -893,2 +1125,8 @@
         events.append(['open-w' if w else 'open-r', phase[0], os.path.realpath(os.fsdecode(path))])
+        if '-stopped' in os.path.basename(os.fsdecode(path)):      # tracker #96: who opens a stopped-run file
+            f, names = sys._getframe(1), []
+            while f is not None:
+                names.append(f.f_code.co_name)
+                f = f.f_back
+            events.append(['open-stopped', phase[0], os.path.basename(os.fsdecode(path)), names])
     elif ev in ('os.mkdir', 'os.remove', 'os.rmdir', 'shutil.rmtree', 'os.symlink', 'os.truncate', 'os.link',
@@ -923,3 +1161,12 @@
     return MR.valid(departure=lo if lo is not None else hi, lg=lg)
-rc.SPAWN = MR.Mock(beh)
+def beh2(u, s, n):                     # tracker #96: the first run's first gate call lacks the token-budget line
+    if restart and phase[0] == 'gate1':
+        return 'no_token_line'
+    return beh(u, s, n)
+rc.SPAWN = MR.Mock(beh2)
+def move():                            # tracker #96, A4.4: the six stopped-run files, renamed in the copy
+    for a, b in (('gate_log.jsonl', 'gate_log-run1-stopped.jsonl'), ('stops.jsonl', 'stops-run1-stopped.jsonl'),
+                 ('gate_report.txt', 'gate_report-run1-stopped.txt'), ('gate_result.json', 'gate_result-run1-stopped.json')):
+        os.rename(os.path.join(copy, a), os.path.join(copy, b))
+    return 0
 made, _mk = [], rc.make_empty_dir
@@ -931,5 +1178,8 @@
 codes = {}
-for name, f in (('capture', lambda: CS.main(['--word', 'mock'])), ('gate', lambda: G.main(['--word', 'mock'])),
-                ('reads', lambda: RD.main(['--word', 'mock'])), ('verdict', lambda: V.main([])),
-                ('compare', lambda: C.main([]))):
+steps = [('capture', lambda: CS.main(['--word', 'mock']))]
+if restart:
+    steps += [('gate1', lambda: G.main(['--word', 'mock'])), ('move', move)]
+steps += [('gate', lambda: G.main(['--word', 'mock'])), ('reads', lambda: RD.main(['--word', 'mock'])),
+          ('verdict', lambda: V.main([])), ('compare', lambda: C.main([]))]
+for name, f in steps:
     phase[0] = name
@@ -942,3 +1192,3 @@
 
-def test_no_script_writes_outside_its_folder(tmp_path):
+def run_driver(tmp_path, mode=''):
     runs = tmp_path / 'records' / 'runs'
@@ -954,3 +1204,4 @@
     py = '/usr/bin/python3' if os.path.exists('/usr/bin/python3') else sys.executable   # the RUNBOOK's python3
-    p = subprocess.run([py, '-I', '-B', str(drv), str(copy)], capture_output=True, text=True, timeout=600)
+    p = subprocess.run([py, '-I', '-B', str(drv), str(copy)] + ([mode] if mode else []), capture_output=True, text=True,
+                       timeout=600)
     line = [l for l in p.stdout.splitlines() if l.startswith('AUDIT-JSON:')]
@@ -960,7 +1211,11 @@
     try:
-        assert res['codes'] == {'capture': 0, 'gate': 0, 'reads': 0, 'verdict': 0, 'compare': 0}, res['codes']
-        assert res['calls'] == 1 + 40 + 872
+        want = {'capture': 0, 'gate': 0, 'reads': 0, 'verdict': 0, 'compare': 0}
+        if mode == 'restart':
+            want.update(gate1=1, move=0)                     # tracker #96: the first run stops at its first call
+        assert res['codes'] == want, res['codes']
+        assert res['calls'] == 1 + 40 + 872 + (1 if mode == 'restart' else 0)
         folder = os.path.realpath(str(copy)) + os.sep
         allowed = lambda p_: p_.startswith(folder) or p_.startswith('/private/tmp/obelisk95-')  # noqa: E731
-        writes = [e for e in res['events'] if e[0] not in ('open-r', 'popen') and not e[0].endswith('@dir_fd')]
+        writes = [e for e in res['events'] if e[0] not in ('open-r', 'popen', 'open-stopped')
+                  and not e[0].endswith('@dir_fd')]
         if any(e[0].endswith('@dir_fd') for e in res['events']):          # only ever inside a reported rmtree
@@ -986,2 +1241,4 @@
         assert MR.EMAIL not in ''.join(open(copy / f).read() for f in outs)    # the e-mail is never stored
+        if mode == 'restart':
+            t15(res, copy)
     finally:
@@ -991,2 +1248,42 @@
 
+
+
+
+
+def test_no_script_writes_outside_its_folder(tmp_path):
+    run_driver(tmp_path)
+
+
+def t15(res, copy):
+    """tracker #96, T15 (A4.4, A4.7): after the stopped first run's files are moved, the gate starts at G0's first
+    anchor, dispatched alone; a stopped-run file is opened only by runloop.stopped_logs: to count its calls
+    (calls_spent, at the gate and the reads) and, at the verdict, for its cost and version beside R2's verdict
+    (beside_r2, v4.2 A4.4); never by compare.py, never by the scoring, and no score of it is read."""
+    st = [e for e in res['events'] if e[0] == 'open-stopped']
+    assert st and all(e[2] == 'gate_log-run1-stopped.jsonl' and 'stopped_logs' in e[3] for e in st), st[:3]
+    assert all('calls_spent' in e[3] for e in st if e[1] in ('gate', 'reads'))
+    assert all('beside_r2' in e[3] and not {'compute', 'build', 'reads_by_oid'} & set(e[3])
+               for e in st if e[1] == 'verdict')
+    assert {e[1] for e in st} <= {'gate', 'reads', 'verdict'}              # never in compare
+    stopped = RL.jl(str(copy / 'gate_log-run1-stopped.jsonl'))
+    first = json.load(open(os.path.join(INP.INPUT, 'plan_gate.json')))['anchors'][0]
+    assert len(stopped) == 1 and stopped[0]['outcome'] == 'broken' and stopped[0]['item'] == f'gate:v1:{first}'
+    assert 'system_message_0' in json.dumps(stopped[0]['request_check']['diffs'])
+    new = RL.jl(str(copy / 'gate_log.jsonl'))
+    assert new[0]['item'] == f'gate:v1:{first}' and new[0]['attempt'] == 1 and len(new) == 40
+    assert all(r['total_tokens_reminder'] == 'padded-countdown' for r in new)
+    clock = RL.jl(str(copy / 'clock.jsonl'))
+    gate_batches = [c for c in clock if c['step'] == '1b']
+    assert gate_batches[0]['run'] == 1 and gate_batches[0]['calls'] == 1                # the stopped first call
+    assert gate_batches[1]['run'] == 2 and gate_batches[1]['calls'] == 1                # the restart's first, alone
+    assert all(c['run'] == 2 for c in clock if c['step'] in ('2', '3'))
+    assert RL.final_stops(str(copy)) == [] and RL.calls_spent(str(copy)) == 2
+    rep = (copy / 'verdict_report.txt').read_text()
+    assert V.SETTING_SENTENCE in rep and V.SETTING_SENTENCE in (copy / 'compare_report.txt').read_text()
+    assert 'the stopped first run: 1 call, counted, not scored (gate_log-run1-stopped.jsonl; notional cost' in rep
+    assert "10. a first gate run stopped at its first call" in (copy / 'compare_report.txt').read_text()
+
+
+def test_T15_the_restart_after_a_stopped_first_run(tmp_path):
+    run_driver(tmp_path, 'restart')
 
```

## verdict.py

```diff
--- 8cef71a:verdict.py
+++ now:verdict.py
@@ -10,3 +10,5 @@
 essay; beside R2's verdict, the notional cost sum, the Claude Code versions, the template's sha256 and every
-provider-error pause with its reset and resume times (A3.8); #92's folder checked clean after (S12)).
+provider-error pause with its reset and resume times (A3.8); #92's folder checked clean after (S12); tracker #96,
+Amendment v4.0 (v4.2) A4.1 (d) and A4.4: the fixed sentence on the two settings beside R2's verdict, and the stopped
+first run's call counted in the cost and version lines, by runloop.stopped_logs, its reply never read).
 DIFF.md shows every changed line; the text below is #92's except where DIFF.md shows a change.
@@ -69,2 +71,8 @@
 READER = 'R2, claude-sonnet-5-5 on the Claude Code subscription route (D7 option 2)'   # tracker #95
+SETTING_SENTENCE = ("The second reader's calls carried two host settings, totalTokensReminder = padded-countdown, "  # #96
+                    "which restores the token-budget line of the harness boilerplate, and totalTokensReminderBudget = "
+                    "15000000, which fixes the figure in that line at the value the first reader's calls showed; the "
+                    "first reader's calls carried the same line, with the same figure, by the server's defaults, with "
+                    "neither setting; without the first setting the mid-size model's harness dropped the line (tracker "
+                    "#95 DIAGNOSIS.md).")                                       # A4.1 (d) of v4.2, verbatim
 K_E = 3
@@ -401,2 +409,4 @@
     logs = {n: RL.jl(os.path.join(out, n)) for n in ('capture_sonnet_calls.jsonl', 'gate_log.jsonl', 'reads_log.jsonl')}
+    stopped = RL.stopped_logs(out)                     # tracker #96, A4.4 (review96 note 6): counted, never scored
+    logs.update(stopped)
     L = []
@@ -418,2 +428,8 @@
     L.append(f'Claude Code versions seen (calls): {vers}')
+    for n, recs in stopped.items():                    # tracker #96, A4.4: cost and version only, no reply
+        c = sum(v for v in (((r.get('result_meta') or {}).get('total_cost_usd')) for r in recs) if isinstance(v, (int, float)))
+        v = sorted({str((r.get('init') or {}).get('claude_code_version')) for r in recs})
+        L.append(f"the stopped first run: {len(recs)} call{'' if len(recs) == 1 else 's'}, counted, not scored ({n}; "
+                 f"notional cost ${c:.6f}; Claude Code {', '.join(v)})")
+    L.append(SETTING_SENTENCE)                         # tracker #96, A4.1 (d), verbatim
     tp = os.path.join(out, 'preamble-claude-sonnet-5-5.json')
```

tracker #96
