# Agent-written 2026-11-08. Rebuilds TIMELINE.md: the events of the earlier, notes-based timeline (kept as
# tools/old-notes-based/TIMELINE-before-rebuild.md) with their times re-derived from the transcripts where the
# event is a message of Billy's or a transcript event, plus every event after 21:35 CST. Called by build.py.
import os, re, json
from datetime import datetime, timedelta, timezone
import transcripts as T

HERE = os.path.dirname(os.path.abspath(__file__))
OLD = os.path.join(HERE, 'old-notes-based', 'TIMELINE-before-rebuild.md')
BILLY = '/Users/wrm/Developer/billy'

# Row -> overrides. 'b': Billy message keys (UTC second) the event consists of; 'ev': (file id prefix, UTC
# second) of transcript events (agent actions); 'tail': text appended to the time; 'text': replacement event
# text; 'sess': replacement session. Times of rows without 'b' or 'ev' are left as the earlier timeline gave
# them, with the source it named (file time, note heading, capsule).
OV = {
    5: {'b': ['2026-11-07T21:43:16']},
    6: {'b': ['2026-11-07T21:46:25']},
    7: {'b': ['2026-11-07T21:50:16']},
    8: {'sess': 'PG', 'tail': 'Billy\'s «the buttons and shit don\'t actually work» at 16:00 (transcript)',
        'note': 'The earlier timeline put this under PG-fork; the fork began at 17:50 (transcript), so it was PG.'},
    9: {'b': ['2026-11-07T22:43:50', '2026-11-07T22:44:15', '2026-11-07T22:45:19', '2026-11-07T22:46:38']},
    10: {'b': ['2026-11-07T22:46:55']},
    11: {'sess': 'PG', 'note': 'Before the fork of 17:50; the earlier timeline said PG-fork.'},
    12: {'b': ['2026-11-07T22:49:13', '2026-11-07T22:51:02', '2026-11-07T22:52:21']},
    13: {'b': ['2026-11-07T22:59:40', '2026-11-07T23:02:19']},
    15: {'sess': 'PG', 'note': 'Before the fork of 17:50; the earlier timeline said PG-fork.'},
    16: {'b': ['2026-11-07T23:36:55', '2026-11-07T23:40:37']},
    17: {'b': ['2026-11-07T23:53:14'], 'tail': 'reports 17:45 to 17:50 (file times)',
         'text': 'Reports E to H return; verdict horn, cone as the zero-entropy case; Billy answers the box "Which geometry for the firmness-bearer plane?" with «Hyperbolic, cone» (17:53)'},
    20: {'b': ['2026-11-07T23:50:38', '2026-11-07T23:52:03'], 'tail': 'the notes\' headings gave 17:55 to 18:00',
         'text': 'Billy pastes the "rigorous visualisation" spec into PG-fork (17:50), which parks it; Billy to PG: «make the 000 intersection be the center of the model, not one corner. and then it\'s like eigenvectors» (17:52), and PG moves the cube to centred coordinates [-1, 1]^3'},
    21: {'b': ['2026-11-07T23:57:42'], 'tail': 'the note heading gave ~18:05',
         'text': 'Billy answers the box "Which session should own the page from here?" with «This one» (to PG-fork); PG told to stop editing'},
    22: {'b': ['2026-11-07T23:43:37'], 'tail': 'work ~18:00 to 18:30 (note headings, file time 18:00)',
         'text': 'Billy\'s correction in PG, «why are there dots in the space?» (17:43); densities instead of dots, density model, octant operator estimated from the series'},
    24: {'b': ['2026-11-08T00:25:53', '2026-11-08T00:27:25', '2026-11-08T00:35:42', '2026-11-08T00:35:56']},
    25: {'b': ['2026-11-08T00:41:01']},
    26: {'b': ['2026-11-08T00:48:59']},
    27: {'tail': 'Billy\'s order to put the origin at the centre was 17:52 (PG, transcript)'},
    29: {'b': ['2026-11-08T00:56:17']},
    30: {'b': ['2026-11-08T01:03:25'],
         'text': 'Billy answers "Do you approve that, so the fitting can start?" with «yes, and then skull fuck the guard»; which gates «the guard» covers is the agent\'s reading; delegation to Opus 5.5 / Sonnet 5.5 medium'},
    31: {'ev': [('cf9ac02c', '2026-11-08T01:13:59')], 'tail': 'his shell command, a harness record, not a message'},
    33: {'b': ['2026-11-08T01:30:36', '2026-11-08T01:31:14', '2026-11-08T01:34:13', '2026-11-08T01:34:38']},
    34: {'b': ['2026-11-08T02:05:20'], 'tail': 'files to 20:11 (file times)'},
    35: {'b': ['2026-11-08T02:13:33']},
    36: {'b': ['2026-11-08T02:18:18']},
    37: {'b': ['2026-11-08T02:21:49']},
    38: {'b': ['2026-11-08T02:23:33']},
    39: {'b': ['2026-11-08T02:24:37']},
    40: {'b': ['2026-11-08T02:26:42'], 'tail': 'files to 20:33'},
    41: {'b': ['2026-11-08T02:39:35', '2026-11-08T02:40:31']},
    42: {'b': ['2026-11-08T05:45:32']},
    43: {'b': ['2026-11-08T19:36:31', '2026-11-08T19:37:19'],
         'text': 'Billy pastes the 2026-10-31 thread without comment (a partial copy at 13:36, interrupted, then the whole at 13:37)'},
    44: {'b': ['2026-11-08T19:44:13'], 'tail': 'files frozen 13:47'},
    45: {'b': ['2026-11-08T20:04:53', '2026-11-08T20:06:28'], 'tail': 'files frozen 14:09'},
    46: {'b': ['2026-11-08T20:31:40']},
    47: {'b': ['2026-11-08T20:32:54']},
    48: {'b': ['2026-11-08T20:39:20', '2026-11-08T20:57:26']},
    49: {'b': ['2026-11-08T20:48:32']},
    50: {'b': ['2026-11-08T20:50:08', '2026-11-08T21:01:48']},
    51: {'b': ['2026-11-08T21:00:41']},
    52: {'b': ['2026-11-08T21:04:43']},
    54: {'b': ['2026-11-08T21:09:10', '2026-11-08T21:10:05']},
    55: {'b': ['2026-11-08T21:11:18', '2026-11-08T21:15:32']},
    56: {'b': ['2026-11-08T21:20:08', '2026-11-08T21:21:38', '2026-11-08T21:22:13']},
    57: {'b': ['2026-11-08T21:21:04', '2026-11-08T21:30:01']},
    58: {'b': ['2026-11-08T21:38:31']},
    59: {'b': ['2026-11-08T21:39:13']},
    60: {'b': ['2026-11-08T21:40:33'], 'tail': 'strands to 15:50 (file times)'},
    61: {'b': ['2026-11-08T21:56:14']},
    63: {'b': ['2026-11-08T22:12:26']},
    64: {'b': ['2026-11-08T22:16:39'], 'tail': 'pass 2 to 16:24'},
    65: {'b': ['2026-11-08T22:31:30', '2026-11-08T22:32:49']},
    66: {'b': ['2026-11-08T22:35:41'], 'tail': 'files to 16:41'},
    67: {'b': ['2026-11-08T22:45:47'],
         'text': 'Billy, after the agent explained x and z: «yeah that sounds right, this is consistent with relativity in timespace» (reply-ambiguous: what «that» covers is not stated)'},
    68: {'b': ['2026-11-08T22:47:19']},
    69: {'b': ['2026-11-08T22:52:19'], 'tail': 'synthesis to 17:03'},
    71: {'b': ['2026-11-08T23:07:44'],
         'text': 'Numbered answers to four questions: 1 «Yes precisely» (the vertical axis); 2 a hope, «figure out the local model first»; 3 a conditional, «if the y axis is measuring firmness then the other two axes should not co move with firmness»; 4 «Idk» (the third axis)'},
    73: {'b': ['2026-11-08T23:35:33', '2026-11-08T23:40:47'], 'tail': 'files to 17:41'},
    75: {'b': ['2026-11-08T23:43:40', '2026-11-08T23:48:25'], 'tail': 'page 17:50'},
    76: {'b': ['2026-11-08T23:52:57', '2026-11-08T23:55:37']},
    77: {'b': ['2026-11-08T23:56:33', '2026-11-08T23:59:39'],
         'text': 'Capsule §10 update 3 (labelled 23:57, which is UTC); Billy: «okay this is the final pass (the current ongoing one) for that session. after that i will solely be working from here»'},
    79: {'b': ['2026-11-09T00:28:49', '2026-11-09T00:31:12']},
    80: {'b': ['2026-11-09T00:35:19', '2026-11-09T00:38:05', '2026-11-09T00:40:02', '2026-11-09T00:44:39'],
         'ev': [('f489dab1', '2026-11-09T00:41:47')],
         'text': 'Google Trends order, «You need to figure out a way to google trends data. Don’t just say oh well and move on» (18:35, typed while the agent worked; the earlier timeline said it had no transcript time); Perplexity permission (18:38); Billy saves the key himself with a shell command (18:41); «also see this for google trends» (18:44)'},
    81: {'b': ['2026-11-09T00:50:10', '2026-11-09T00:50:38'],
         'text': '«Approve Gate B» (dynamics run); «you must be hypervigilant about capturing the facts of the movement.» (18:50, typed while the agent worked; the earlier timeline said it had no transcript time)'},
    82: {'b': ['2026-11-09T00:51:58']},
    83: {'b': ['2026-11-09T01:14:37'], 'tail': 'capsule update 19:15'},
    85: {'b': ['2026-11-09T01:23:56']},
    86: {'b': ['2026-11-09T01:39:44']},
    87: {'b': ['2026-11-09T01:42:55']},
    88: {'b': ['2026-11-09T01:45:11']},
    89: {'b': ['2026-11-09T01:41:26', '2026-11-09T01:45:40', '2026-11-09T01:53:43'], 'tail': 'synthesis to 20:04',
         'text': 'Far-from-equilibrium order (19:41, typed while the agent worked); homeodynamics and teleodynamics (19:45); Euler-Lagrange pass (19:53); reports O to S; synthesis'},
    90: {'b': ['2026-11-09T01:58:18']},
    91: {'b': ['2026-11-09T02:04:33'],
         'text': 'Event study: Gate C, «Yes» (one word to two questions: the box asked to approve the run, the agent\'s text asked run now or hold); one holdout touch (directed law 0.961, undirected 0.820, persistence 0.894)'},
    92: {'b': ['2026-11-09T02:07:43']},
    93: {'b': ['2026-11-09T02:10:25']},
    94: {'b': ['2026-11-09T02:13:14']},
    96: {'b': ['2026-11-09T02:21:08', '2026-11-09T02:22:13']},
    97: {'b': ['2026-11-09T02:25:35', '2026-11-09T02:27:45'],
         'text': 'Fork of RR created (its first own entry 20:25); Billy asks about the novelty of the model (20:25) and says «the 45 degrees part was painstakingly proven in legacy obelisk» (20:27)'},
    100: {'b': ['2026-11-09T02:31:45'],
          'text': 'Billy, pointing at the zip in his Downloads folder: «you should treat our model here as the absolute reference. you should treat the zip file and its contents as prior work that can be leveraged to move our model further along in certain places»'},
    101: {'b': ['2026-11-09T02:32:46', '2026-11-09T02:37:37']},
    103: {'b': ['2026-11-09T02:55:49']},
    105: {'b': ['2026-11-09T02:57:22', '2026-11-09T02:58:25'],
          'text': '«You can just normalize tension» (20:57); «Did you really not fucking think to maybe normalize or log transform variables or any of these standard methods? ????» (20:58, typed while the agent worked; the earlier timeline said it had no transcript time)'},
    107: {'b': ['2026-11-09T03:00:25'], 'tail': 'pre-registration 21:01',
          'text': 'Order: «I’m just not sure what you’re even doing here. I want you to work until you find robustness that generalizes and don’t come back to me with caveats or mistakes. And fucking prove it»; pre-registration written'},
    109: {'b': ['2026-11-09T03:03:05'], 'tail': 'the intervention file is headed 21:08, file time 21:04',
          'text': 'Billy: «Fine then intervene if you think my approach is wrong. Ur prob right» (21:03; the earlier timeline said 21:05 to 21:08); a message sent to 3A'},
    113: {'b': ['2026-11-09T03:19:20'],
          'text': 'Handover: «Alright I’m strictly working from in here now. Update. And you’ve seen the fork session too, yes?» (21:19; the earlier timeline said 21:20). RR owns `notes/cone-model/`, `notes/reconciliation-20261107/`, `notes/ontology-handoff-20261107/`'},
    116: {'b': ['2026-11-09T03:25:48'], 'tail': 'the freeze took effect at 21:35; the earlier timeline put his words at 21:35',
          'text': 'Billy: «yes. connect all the dots and leave nothing up to chance if it is determinable», with two questions open (seal the package, or run the generalization test; which one is D-2); model folders frozen at 21:35'},
}

# Events after the 21:35 freeze, from the transcripts (agent-written descriptions; times derived).
NEW = [
    ('3A', [], [], '21:30 to 21:32 (file times)', 'Immigration and Israel-Palestine chronologies written by its agents (113 and 107 rows)', ''),
    ('RR', [], [], '21:35', 'Provisional freeze of the model folders; package written 21:36 to 21:42 (file times)', '`handoffs/obelisk-handoff-20261108/`'),
    ('Fork2', ['2026-11-09T03:36:46', '2026-11-09T03:37:54'], [('620507ce', '2026-11-09T03:36:31'), ('620507ce', '2026-11-09T03:37:00'), ('620507ce', '2026-11-09T03:38:09')], None,
     'Second fork of RR, taken while the package was being written (its first own entry 21:36): Billy asks «is deacon\'s insight that bassically equilibrium is entropic?» (21:36); the agent answers (21:37); Billy: «hence my "rules = entropy"» (21:37); the agent answers (21:38)', ''),
    ('RR', [], [('cf9ac02c', '2026-11-09T03:36:44'), ('cf9ac02c', '2026-11-09T03:41:22')], None, 'The four package agents report back (21:36 to 21:41)', ''),
    ('RR', [], [('cf9ac02c', '2026-11-09T03:43:50')], None, 'RR reports the package sealed', ''),
    ('RR', ['2026-11-09T03:50:45'], [('cf9ac02c', '2026-11-09T03:52:12')], None,
     'Billy: «well "three-axis" session is still running so you shouldn\'t consider this finished yet»; seal held open, package marked provisional (21:52)', '`handoffs/obelisk-handoff-20261108/FREEZE-20261108.md`'),
    ('3A', ['2026-11-09T03:51:53'], [], None, 'Billy: «why all these failures?» (its chronology agent\'s interrupted source checks)', ''),
    ('3A', [], [], '21:51 to 21:56 (file times)', 'Gun (142 rows) and abortion (88 rows) chronologies; generalization run 1 as pre-registered (21:54), all four hypotheses fail; Amendment 1 and run 2 (21:55), all four fail again; PROOF-DYNAMICS §14 (21:56)', '`notes/cone-model/PROOF-DYNAMICS.md`'),
    ('3A', [], [('f489dab1', '2026-11-09T03:56:30')], None, '3A\'s box question to Billy: pre-register the next unseen tests, or rethink the law first; unanswered; 3A idle', ''),
    ('RR', [], [('cf9ac02c', '2026-11-09T03:58:48'), ('cf9ac02c', '2026-11-09T03:59:02')], None,
     'RR reports the final seal and asks in a box: rethink the law from the agentless case first, or test it as it stands on the second unseen set', ''),
    ('RR', ['2026-11-09T03:59:17', '2026-11-09T03:59:55'], [('cf9ac02c', '2026-11-09T03:59:33'), ('cf9ac02c', '2026-11-09T04:00:45')], None,
     'Billy: «what do you suggest?»; the agent suggests rethinking first (21:59); Billy: «okay so what now»; the agent records "rethink first" as accepted (22:00). That record is the agent\'s reading: his words choose neither (V1, R1)', ''),
    ('RR', ['2026-11-09T04:06:19'], [('cf9ac02c', '2026-11-09T04:09:10')], None,
     'Billy asks «obelisk_real? isn\'t obelisk theory everything from obelisk_real and more?»; the agent records his question as a verification and edits the package (22:09). A question, not a verification (V1, R2)', ''),
    ('RR', [], [('cf9ac02c', '2026-11-09T04:10:56')], None, 'Model set to claude-opus-5-5 (a harness command, not a message)', ''),
    ('RR', ['2026-11-09T04:11:07'], [], None, 'Billy: «i don\'t trust you. go back and verify before i do any sort of handoff»', ''),
    ('Side', ['2026-11-09T04:11:48', '2026-11-09T04:13:02'], [], None,
     'Side chat forked from RR: «have we done anything with divergence theorem yet?» (22:11); «what about queen\'s rule and king\'s property?» (22:13)', ''),
    ('RR', [], [('cf9ac02c', '2026-11-09T04:13:02'), ('cf9ac02c', '2026-11-09T04:13:41')], None,
     'Four independent verification agents launched: Billy\'s words against the transcripts, numbers and claims against the sources, the Obelisk claims against the zip, an adversarial read with a checker audit', ''),
    ('RR', [], [('cf9ac02c', '2026-11-09T04:20:57'), ('cf9ac02c', '2026-11-09T04:28:38')], None,
     'The four verification reports return (22:20 to 22:28)', '`handoffs/obelisk-handoff-20261108/verification/V1-billys-words.md`, `handoffs/obelisk-handoff-20261108/verification/V2-numbers-and-claims.md`, `handoffs/obelisk-handoff-20261108/verification/V3-obelisk-claims.md`, `handoffs/obelisk-handoff-20261108/verification/V4-adversarial-and-checker.md`'),
    ('RR', [], [('cf9ac02c', '2026-11-09T04:29:15')], '; snapshot 22:29 and checker 22:31 (file times)',
     'Verdict: the package is not fit to hand off; the package as verified is kept as a tar file; RR rewrites the checker', '`handoffs/obelisk-handoff-20261108/verification/package-as-verified-20261108-2235.tar.gz`, `handoffs/obelisk-handoff-20261108/check_package.py`'),
    ('RR', [], [('cf9ac02c', '2026-11-09T04:32:40'), ('cf9ac02c', '2026-11-09T04:33:20')], None,
     'Three rewrite agents launched: this rebuild of the rulings and the timeline from the transcripts, the state of the model, and the entry, actions, open items and crosswalk files', ''),
    ('RR', [], [], '@@NOW@@ (build time)', 'This file, `handoffs/obelisk-handoff-20261108/RULINGS-ALL.md` and `handoffs/obelisk-handoff-20261108/rulings.csv` rebuilt by `handoffs/obelisk-handoff-20261108/tools/build.py`', ''),
]

# Quoted strings in the event rows that are not Billy's words (agent wording, box questions, labels).
NOT_BILLY = {
    'rethink first': 'the agent\'s label',
    'Shall I seal and write the package now?': 'the agent\'s question',
    'Which geometry for the firmness-bearer plane?': 'the agent\'s box question',
    'Which session should own the page from here?': 'the agent\'s box question',
    'Do you approve that, so the fitting can start?': 'the agent\'s question',
    'rigorous visualisation': 'the earlier timeline\'s name for his pasted spec',
    'Yes precisely': None, 'Idk': None,
}


def parse_old():
    with open(OLD, encoding='utf-8') as f:
        lines = f.read().split('\n')
    rows = []
    for ln in lines:
        if re.match(r'^\| \d+ \|', ln):
            c = [x.strip() for x in ln.strip().strip('|').split('|')]
            if len(c) != 5:
                raise SystemExit('cannot parse timeline row: ' + ln[:80])
            rows.append({'n': int(c[0]), 'time': c[1], 'sess': c[2], 'text': c[3], 'file': c[4]})
    clock = []
    grab = False
    for ln in lines:
        if ln.startswith('### Clock discrepancy'):
            grab = True
            continue
        if grab and ln.startswith('## '):
            break
        if grab:
            clock.append(ln)
    return rows, '\n'.join(clock).strip()


def fix_paths(s):
    """Backticked paths of the earlier timeline were relative to billy/notes/; write them relative to billy/."""
    def rep(m):
        p = m.group(1)
        if p.startswith('/') or p.startswith('notes/') or p.startswith('handoffs/'):
            return m.group(0)
        if os.path.exists(os.path.join(BILLY, 'notes', p.rstrip('/'))):
            return '`notes/' + p + '`'
        return m.group(0)
    s = re.sub(r'`([^`]+)`', rep, s)
    s = s.replace('VERIFICATION.md', '`handoffs/obelisk-handoff-20261108/VERIFICATION.md`').replace('``', '`')
    return s


def event_exists(prefix, ts19):
    fid = next(f for f, _, _ in T.SESSIONS if f.startswith(prefix))
    with open(T.path(fid), encoding='utf-8') as f:
        for line in f:
            if ts19 in line:
                d = json.loads(line)
                if (d.get('timestamp') or '')[:19] == ts19 or ((d.get('attachment') or {}).get('timestamp') or '')[:19] == ts19:
                    return True
    return False


def span(keys_ts):
    ts = sorted(keys_ts)
    a = T.cst(ts[0])
    b = T.cst(ts[-1])
    if a == b:
        return '%s %s' % a
    if a[0] == b[0]:
        return '%s %s to %s' % (a[0], a[1], b[1])
    return '%s %s to %s %s' % (a[0], a[1], b[0], b[1])


def build(ordered, ids):
    rows, clock = parse_old()
    billy = {e['key']: e for e in ordered if not e['pasted']}
    fail = []
    texts_norm = [' '.join(e['text'].replace('’', "'").replace('“', '"').replace('”', '"').split()) for e in ordered]
    out_rows = []
    changed = []
    for r in rows:
        o = OV.get(r['n'], {})
        stamps = []
        for k in o.get('b', []):
            if k not in billy:
                fail.append('timeline row %d: no Billy message at %s' % (r['n'], k))
                continue
            stamps.append(billy[k]['ts'])
        for pre, ts in o.get('ev', []):
            if event_exists(pre, ts):
                stamps.append(ts + 'Z')
            else:
                fail.append('timeline row %d: no transcript event at %s in %s' % (r['n'], ts, pre))
        time = r['time']
        if stamps:
            time = span(stamps) + ' (transcript)'
            if o.get('tail'):
                time += '; ' + o['tail']
        elif o.get('tail'):
            time += '; ' + o['tail']
        text = o.get('text', r['text'])
        refs = [ids[k] for k in o.get('b', []) if k in ids]
        if refs:
            text += ' [%s]' % ', '.join(refs)
        if o.get('note'):
            text += '. ' + o['note']
        if time != r['time'] or text != r['text'] or o.get('sess'):
            changed.append(r['n'])
        out_rows.append((r['n'], time, o.get('sess', r['sess']), fix_paths(text), fix_paths(r['file'])))
    now = datetime.now(timezone.utc) - timedelta(hours=6)
    n = max(r['n'] for r in rows)
    for sess, bkeys, evs, t, text, files in NEW:
        n += 1
        stamps = []
        for k in bkeys:
            if k in billy:
                stamps.append(billy[k]['ts'])
            else:
                fail.append('new row %d: no Billy message at %s' % (n, k))
        for pre, ts in evs:
            if event_exists(pre, ts):
                stamps.append(ts + 'Z')
            else:
                fail.append('new row %d: no transcript event at %s in %s' % (n, ts, pre))
        if stamps:
            time = span(stamps) + ' (transcript)' + (t if t and t.startswith(';') else '')
        else:
            time = '2026-11-08 ' + t.replace('@@NOW@@', now.strftime('%H:%M'))
        refs = [ids[k] for k in bkeys if k in ids]
        if refs:
            text += ' [%s]' % ', '.join(refs)
        out_rows.append((n, time, sess, text, files))
    # every quoted string in the event rows: «...» marks Billy's words in this builder and must occur in one of
    # his messages; any other "..." must be his words too, or be listed in NOT_BILLY.
    qn = qb = 0
    notb = []
    def nq(x):
        return ' '.join(x.replace('\u2019', "'").replace('\u201c', '"').replace('\u201d', '"').split())
    final = []
    for num, time, sess, text, files in out_rows:
        for col in (time, text):
            for q in re.findall(r'\u00ab(.*?)\u00bb', col):
                qn += 1
                if any(nq(q) in t for t in texts_norm):
                    qb += 1
                else:
                    fail.append('timeline row %d: marked Billy words not found in any Billy message: %s' % (num, q[:70]))
            rest = re.sub(r'\u00ab.*?\u00bb', ' ', col)
            for q in re.findall(r'"([^"]+)"', rest):
                qn += 1
                if any(nq(q) in t for t in texts_norm):
                    qb += 1
                elif q in NOT_BILLY:
                    notb.append((num, q))
                else:
                    fail.append('timeline row %d: quoted words not found in any Billy message: %s' % (num, q[:70]))
        final.append((num, time.replace('\u00ab', '"').replace('\u00bb', '"'), sess,
                      text.replace('\u00ab', '"').replace('\u00bb', '"'), files))
    out_rows = final
    L = []
    L.append('# Timeline: 2026-10-31 to 2026-11-08, all sessions')
    L.append('')
    L.append('Agent-written 2026-11-08 for the Obelisk-proper handoff package; rebuilt by `handoffs/obelisk-handoff-20261108/tools/build.py` after the independent check in `handoffs/obelisk-handoff-20261108/verification/V1-billys-words.md`. Every time is CST (UTC−6). Paths are absolute or relative to `/Users/wrm/Developer/billy/`. Billy\'s words in quotation marks are checked by the builder against his messages in the transcripts; "[E012]" and the like point to entries of `handoffs/obelisk-handoff-20261108/RULINGS-ALL.md`.')
    L.append('')
    L.append('## How the times were set')
    L.append('')
    L.append('- Where an event is a message of Billy\'s, or an action the transcript records (a box question, a report, a launch), its time is the transcript timestamp converted to CST and is marked "(transcript)". The builder looks each one up and fails if it is not there.')
    L.append('- Other times are as the earlier timeline gave them, with the source it named: file modification times ("file time"), headings of the playground handover notes ("note heading"), the capsule, or SPEC version headers. These were not re-derived.')
    L.append('- The earlier timeline read only the first 120 characters of user messages in exported copies, skipped messages that began with a system-reminder block, and did not read queued messages; four of his messages were therefore said to have "no transcript time". All four have one.')
    L.append('- Rows changed in this rebuild: %s. The earlier version is kept as `handoffs/obelisk-handoff-20261108/tools/old-notes-based/TIMELINE-before-rebuild.md`.' % ', '.join(str(c) for c in changed))
    L.append('')
    L.append('## Where agents\' notes had the clock wrong')
    L.append('')
    L.append('UTC written as CST (found by the earlier timeline, kept here):')
    L.append('')
    L.append(fix_paths(clock))
    L.append('')
    L.append('Other wrong times corrected here (from V1 and V2):')
    L.append('')
    L.append('- The playground handover notes\' headings are not UTC mislabelled as CST; they are simply off, by 8 to 53 minutes, against the transcripts. Row 21 («This one») is 17:57, not ~18:05; row 20\'s paste is 17:50 and the centring order 17:52, not 17:55 to 18:00; row 22\'s correction is 17:43. The earlier `handoffs/obelisk-handoff-20261108/RULINGS-ALL.md` carried four more such heading times (16:56, 17:43, 18:10, 17:52 given as ~17:30, ~18:20, ~18:30, ~18:45).')
    L.append('- Row 17: «Hyperbolic, cone» has a transcript time, 17:53. Row 80: the Google Trends order is 18:35. Row 109: the permission to intervene is 21:03, not 21:05 to 21:08. Row 113: the handover is 21:19, not 21:20. Row 116: "yes. connect all the dots ..." is 21:25; 21:35 is the freeze.')
    L.append('- Rows 8, 11 and 15 were under PG-fork; the fork\'s first entry is 17:50, so they were PG.')
    L.append('')
    L.append('## Sessions')
    L.append('')
    L.append('| Short name | Session | Transcript |')
    L.append('|---|---|---|')
    short = {'Raphael Rooms': 'RR', 'Three-axis': '3A', 'playground': 'PG', 'playground fork': 'PG-fork',
             'first fork': 'Fork', 'second fork': 'Fork2', 'side chat': 'Side'}
    titles = {'Raphael Rooms': 'Raphael Rooms ontology, the coordinating session; owns the model from 21:19 on 2026-11-08',
              'Three-axis': 'Three-axis ontology and cone model handoff',
              'playground': 'Ontology cube shape playground',
              'playground fork': 'Ontology cube shape playground (fork), the page builder from 17:50 on 2026-11-07',
              'first fork': 'Raphael Rooms ontology (fork), from 20:25 on 2026-11-08',
              'second fork': 'a fork of Raphael Rooms for one side question, 21:36 on 2026-11-08',
              'side chat': 'a side chat forked from Raphael Rooms, 22:11 on 2026-11-08'}
    L.append('| Prior | Billy\'s earlier thread with another model, pasted into RR on 2026-11-08 | inside the RR transcript (2026-11-08T19:37:19Z) |')
    for fid, name, _ in T.SESSIONS:
        L.append('| %s | %s | %s |' % (short[name], titles[name], T.path(fid)))
    L.append('')
    L.append('The sessions were matched to their files by the title each file records.')
    L.append('')
    L.append('## Events')
    L.append('')
    L.append('| # | Time (CST) | Session | What happened | File produced |')
    L.append('|---:|---|---|---|---|')
    for num, time, sess, text, files in out_rows:
        L.append('| %d | %s | %s | %s | %s |' % (num, time, sess, text, files))
    L.append('')
    L.append('%d events (rows 1 to %d from the earlier timeline, %d to %d added). Times marked "file time" show when a file was last written, which can be later than the event that started it.' % (
        len(out_rows), len(rows), len(rows) + 1, len(out_rows)))
    L.append('')
    L.append('Builder check: %d quoted strings in the event rows; %d found in Billy\'s messages; %d are not his and are named in the builder as such (%s); %d failures.' % (
        qn, qb, len(notb), '; '.join('row %d: "%s", %s' % (a, b, NOT_BILLY[b] or 'his words in a numbered reply') for a, b in notb) or 'none',
        len([x for x in fail if x.startswith('timeline row') or x.startswith('new row')])))
    return {'text': ('\n'.join(L) + '\n').replace('\u00ab', '"').replace('\u00bb', '"'), 'fail': fail,
            'summary': '%d rows (%d changed, %d added); quotes %d, Billy %d, not his %d; %d failures' % (
                len(out_rows), len(changed), len(out_rows) - len(rows), qn, qb, len(notb), len(fail))}
