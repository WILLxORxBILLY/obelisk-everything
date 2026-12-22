# Agent-written 2026-11-08 (rebuild after verification/V1-billys-words.md). Builds RULINGS-ALL.md, rulings.csv
# and TIMELINE.md from the primary transcripts, Billy's obelisk-theory zip (read in place with zipfile), one
# line file in blob/ (read only) and the machine rules files. Then checks what it wrote against those sources,
# reading them again; the check never reads agents' notes.
#
#   python3 -E -s -B /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/tools/build.py
#
# Standard library only, Python 3.9. Writes only RULINGS-ALL.md, rulings.csv and TIMELINE.md in the package.
import csv, io, json, os, re, sys, zipfile
from datetime import datetime, timezone, timedelta
from zoneinfo import ZoneInfo

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import transcripts as T
import kinds as KD
import timeline as TL

PKG = os.path.dirname(HERE)
BILLY = '/Users/wrm/Developer/billy'
ZIP = '/Users/wrm/Downloads/obelisk-theory-main.zip'
ZROOT = 'obelisk-theory-main/'
BLOB = BILLY + '/blob/agent-pulldowns/how-will-reasons.md'
MACHINE = '/Users/wrm/Developer/AGENTS.md'
REPO_AGENTS = BILLY + '/AGENTS.md'
OUT_MD = os.path.join(PKG, 'RULINGS-ALL.md')
OUT_CSV = os.path.join(PKG, 'rulings.csv')
OUT_TL = os.path.join(PKG, 'TIMELINE.md')
CHI = ZoneInfo('America/Chicago')
SHORT = {fid[:8]: fid for fid, _, _ in T.SESSIONS}

REDACT = [(re.compile(r'em_[0-9a-f]{32}'), '[Emergent Mind API key, redacted by the builder]')]


def redact(s):
    for rx, rep in REDACT:
        s = rx.sub(rep, s)
    return s


def norm(s):
    s = s.replace('\u2018', "'").replace('\u2019', "'").replace('\u201c', '"').replace('\u201d', '"')
    return ' '.join(s.split())


def fence_for(text):
    f = '~~~~'
    while f in text:
        f += '~'
    return f


# ---------------------------------------------------------------- pasted threads
RAPHAEL_PASTE = '2026-11-07T21:43:16'
PRIOR_PASTE = '2026-11-08T19:37:19'
PRIOR_PARTIAL = '2026-11-08T19:36:31'
STAMP = re.compile(r'^\s*((?:January|February|March|April|May|June|July|August|September|October|November|December) \d{1,2}, \d{4}|\d{1,2}:\d{2}\s[AP]M)\s*$')


def raphael_turns(text):
    """Billy's turns inside the Raphael Rooms paste. The paste's structure: each of his turns is a single line
    written in lower case from its first letter, followed by the other side's capitalised answer. Table rows
    (tab-separated) and lines opening with an axis name ("x: ...", "x presupposes ...") are the answer's."""
    a = text.find('<pasted_content id="3e40">')
    b = text.find('</pasted_content id="3e40">')
    inner = text[a:b].split('\n')[1:]
    out, prev = [], 0
    for i, ln in enumerate(inner):
        if re.match(r'[a-z]', ln) and '\t' not in ln and not re.match(r'[xyz][:,\s]', ln):
            out.append({'text': ln, 'stamp': None, 'before': '\n'.join(inner[prev:i])})
            prev = i + 1
    return out


def prior_turns(text):
    """Billy's turns inside the 2026-10-31 thread: the line just above each date or clock stamp the paste
    shows ("October 31, 2026", "12:44 AM"); the lines between stamps are the other model's."""
    lines = text.split('\n')
    out, prev = [], 0
    for i, ln in enumerate(lines):
        m = STAMP.match(ln)
        if m and i > 0 and lines[i - 1].strip():
            out.append({'text': lines[i - 1], 'stamp': m.group(1), 'before': '\n'.join(lines[prev:i - 1])})
            prev = i + 1
    return out


# ---------------------------------------------------------------- entries from transcripts
def entries():
    msgs, excluded = T.collect()
    out = []
    for r in msgs:
        key = r['ts'][:19]
        if key in KD.OFF_TOPIC:
            continue
        kind, note = KD.K.get(key, (None, None))
        d, h = T.cst(r['ts'])
        text = redact(r['text'])
        pm = None
        if '<pasted_content' in text or key in (PRIOR_PASTE, PRIOR_PARTIAL):
            k = text.find('<pasted_content')
            own = text[:k].strip() if k >= 0 else ''
            first = (text[k:] if k >= 0 else text).split('\n')
            first = next((l for l in first[1:] if l.strip()), '') if k >= 0 else first[0]
            pm = {'length': len(r['text']), 'first': first}
            text = own
        e = {'key': key, 'ts': r['ts'], 'date': d, 'time': h, 'session': r['session'], 'file': r['session_file'],
             'held_in': r['held_in'], 'line': r['line'], 'via': r['via'], 'text': text, 'paste_message': pm,
             'kind': kind, 'note': note, 'pasted': False,
             'question': '' if r['via'] == 'queued' else T.last_question(r['agent_text']),
             'box': '' if r['via'] == 'queued' else (r['boxes'][-1] if r['boxes'] else ''),
             'buttons': [] if r['via'] == 'queued' else r['buttons'][-4:],
             'last_words': T.last_words(r['agent_text']) if r['agent_text'] else ''}
        out.append(e)
        paste = None
        if key == RAPHAEL_PASTE:
            paste = raphael_turns(r['text'])
        elif key == PRIOR_PASTE:
            paste = prior_turns(r['text'])
        if paste:
            for n, t in enumerate(paste, 1):
                pk = 'PASTE:%s:%d' % (key, n)
                kind, note = KD.K.get(pk, (None, None))
                out.append({'key': pk, 'ts': r['ts'], 'date': d, 'time': h, 'session': r['session'],
                            'file': r['session_file'], 'held_in': r['held_in'], 'line': r['line'], 'via': 'paste',
                            'text': t['text'], 'kind': kind, 'note': note, 'pasted': True, 'stamp': t['stamp'],
                            'paste_kind': 'prior' if key == PRIOR_PASTE else 'raphael',
                            'question': T.last_question(t['before']), 'box': '', 'buttons': [], 'last_words': ''})
    return out, excluded


# ---------------------------------------------------------------- zip
def zread(member):
    with zipfile.ZipFile(ZIP) as z:
        return z.read(ZROOT + member).decode('utf-8')


def approvals():
    rows = []
    for i, line in enumerate(zread('theory/APPROVALS.jsonl').split('\n'), 1):
        if line.strip():
            rows.append((i, json.loads(line)))
    return rows


def cdt(datestr):
    if not datestr:
        return None, None
    try:
        t = datetime.fromisoformat(datestr)
    except ValueError:
        return datestr, None
    if t.tzinfo is None:
        return datestr, None
    c = t.astimezone(CHI)
    return c.strftime('%Y-%m-%d'), c.strftime('%H:%M') + ' ' + c.tzname()


APPROVAL_NOTES = {
    'W-054': 'His words in this row are "3". The sentence the 2026-11 documents quoted as W-054 ("whatever moves cells toward a target pattern ...") is the option text the prior work\'s head put to him; the row\'s scope field says so (quoted below).',
    'S31': 'His words approve a section ("Section 6 is accurate."). The sentence the 2026-11 documents quoted as his October wording, that a statement can be compatible with A without following from it, is carrier text (CL-070) approved by these words, not his own wording.',
    'S51': '"Compatibility is not entailment (S31); the geometry supplies no entailment" is the drafted formal wording he approved; his own words follow "My words:".',
    'S28': 'The phrase the 2026-11 documents quoted, "the expression of the state of the content filling the space", sits in this row as a restatement of S24 (verification/V3-obelisk-claims.md, A20).',
}


def wills_words():
    t = zread('records/WILLS-WORDS.md')
    ents, cur = {}, None
    for ln in t.split('\n'):
        m = re.match(r'^\*\*(\d{4}-\d\d-\d\d \d\d:\d\d:\d\d) UTC\*\* \u00b7 (.*)$', ln)
        if m:
            cur = m.group(1)
            ents[cur] = {'head': m.group(2), 'lines': []}
            continue
        if cur and ln.startswith('> '):
            ents[cur]['lines'].append(ln[2:])
        elif cur and ln.startswith('>'):
            ents[cur]['lines'].append(ln[1:])
    return {k: '\n'.join(v['lines']) for k, v in ents.items()}, {k: v['head'] for k, v in ents.items()}


# the WILLS-WORDS entries the 2026-11 documents quoted (by their UTC stamps)
WW_STAMPS = ['2026-10-22 08:36:47', '2026-10-22 08:44:56', '2026-10-22 09:08:37', '2026-10-22 09:14:41',
             '2026-10-22 09:19:16', '2026-10-22 09:47:34', '2026-10-22 09:49:57', '2026-10-22 10:25:08',
             '2026-10-22 17:31:10', '2026-10-23 04:44:53', '2026-10-23 05:26:12', '2026-10-23 06:36:59',
             '2026-10-29 02:12:26']


def legacy_quoted():
    """Billy's earlier words that the 2026-11 model documents quote, each re-extracted from its zip member."""
    out = []
    seal = 'theory/sources/geometry-20260930/seal.md'
    st = zread(seal)
    for i, ln in enumerate(st.split('\n'), 1):
        if ln.startswith('> '):
            out.append({'date': '2026-09-30', 'time': '', 'member': seal, 'line': i, 'text': ln[2:],
                        'note': None})
    ww, heads = wills_words()
    for s in WW_STAMPS:
        d, h = cdt(s.replace(' ', 'T') + '+00:00')
        out.append({'date': d, 'time': h, 'member': 'records/WILLS-WORDS.md', 'line': None, 'stamp': s + ' UTC',
                    'text': ww[s], 'note': 'The entry in full, as the zip records it (' + heads[s] + ').'})
    for mem in ['theory/conjectures/C-036-quiescence-is-maintained-configuration.md',
                'theory/conjectures/C-038-envelope-as-field-of-nested-loops.md']:
        ct = zread(mem)
        for i, ln in enumerate(ct.split('\n'), 1):
            for m in re.finditer(r'Will, \d+: "(.*)"$', ln):
                out.append({'date': '2026-10-19', 'time': '', 'member': mem, 'line': i, 'text': m.group(1),
                            'note': 'Discord message, as the conjecture file quotes it; the file was filed 2026-10-19.'})
            for m in re.finditer(r'Will\'s clarification: "(.*?)" \(Will', ln):
                out.append({'date': '2026-10-19', 'time': '', 'member': mem, 'line': i, 'text': m.group(1),
                            'note': 'His clarification, as the conjecture file quotes it.'})
    return out, st


def rulings_s8():
    t = zread('theory/current-source/RULINGS.jsonl')
    for ln in t.split('\n'):
        if '"S8"' in ln:
            r = json.loads(ln)
            return r
    return None


# ---------------------------------------------------------------- blob and rules files
def blob_lines():
    with open(BLOB, encoding='utf-8') as f:
        lines = f.read().split('\n')
    out = []
    for n in (195, 288):
        qs = [q for q in re.findall(r'"([^"]*RULES = ENTROPY[^"]*)"', lines[n - 1])]
        q = max(qs, key=len)
        out.append((n, q))
    return out, lines


def rule_quotes(path, lineno):
    with open(path, encoding='utf-8') as f:
        ln = f.read().split('\n')[lineno - 1]
    return re.findall(r'"([^"]+)"', ln)


# ---------------------------------------------------------------- standing rules (agent-written rule lines)
# Each source is (UTC key of a Billy message, fragment or None for the whole message).
RULES = [
    ('Billy leads the sessions he drives. Agents do not message, report on or interrupt them; they read another session only when he says so.',
     [('2026-11-07T22:44:15', None), ('2026-11-07T22:45:19', None), ('2026-11-07T22:46:38', None),
      ('2026-11-07T22:57:07', None), ('2026-11-08T21:22:13', None)],
     'His words. Exception: at 21:03 CST on 2026-11-08 he allowed an intervention, "Fine then intervene if you think my approach is wrong" (E-ref below), with no count or limit; the earlier record\'s "one message only" was an agent\'s reading.',
     [('2026-11-09T03:03:05', None)]),
    ('The model must be a provable formalization; what is imposed must be proven, not asserted.',
     [('2026-11-07T22:29:10', 'the model needs to be a provable formalization'), ('2026-11-07T22:52:21', None),
      ('2026-11-07T23:58:59', 'prove it. meaning, prove all that you\'re imposing here'),
      ('2026-11-08T00:12:38', 'we\'ll let the formally proven work do the talking eh? that\'s the bar here'),
      ('2026-11-09T03:00:25', 'I want you to work until you find robustness that generalizes and don’t come back to me with caveats or mistakes. And fucking prove it')],
     'His words.', []),
    ('Ask him in plain English, conceptually; settle meanings by showing the 3D model, not by asking about words.',
     [('2026-11-08T20:32:54', None), ('2026-11-08T22:15:21', None), ('2026-11-08T22:44:14', None)],
     'His words; the machine rule of 2026-11-05 (below) says the same.', []),
    ('Fitting a model to data goes through the ml-pipeline process.',
     [('2026-11-08T00:56:17', None)],
     'His words answer the box question "How should the fitting step proceed?". That they bind every later fit, or every scoring, is an agent\'s reading. Whether each later run had his words at each gate is itself open (OPEN-ITEMS.md D-3, D-23, D-24).', []),
    ('Delegated work runs on Opus 5.5 at medium effort, or Sonnet 5.5 at medium where that is enough.',
     [('2026-11-08T01:03:25', 'use opus 5.5 medium subagents to the extent you can for most work. or even sonnet 5.5 medium where ok'),
      ('2026-11-08T21:00:41', 'if you use subagents make them opus 5.5 med')],
     'His words.', []),
    ('Inputs to a fitted model are normalised or log-transformed by standard methods.',
     [('2026-11-09T02:57:22', None), ('2026-11-09T02:58:25', None)],
     'His words. "Every input on a declared scale before the first fit", as the earlier record put it, is an agent\'s generalisation of them.', []),
    ('This model is the absolute reference; the obelisk-theory zip is prior work to leverage with care; no wholesale approving or rejecting.',
     [('2026-11-09T02:31:45', "i know your instinct will be to go buck wild and approve this and reject that. this isn't what you should do. you should treat our model here as the absolute reference."),
      ('2026-11-09T02:31:45', "you should be wise about what does or doesn't travel across the two models")], 'His words.', []),
    ('No fitting to one case; test other cases across moments and contexts.',
     [('2026-11-09T02:21:08', None), ('2026-11-09T02:22:13', 'this is why we need to test other cases across different moments and contexts')],
     'His words.', []),
    ('The space\'s coordinates, colours and waves must map to the ontology of the space.',
     [('2026-11-08T21:04:43', None), ('2026-11-08T22:31:30', 'expressionspace must map cleanly to the ontological coordinates'),
      ('2026-11-08T22:35:41', 'what is not open for discussion is a mapping of the space that does not actually jive with the model')],
     'His words.', []),
    ('Connect all the dots; leave nothing to chance that can be determined. Whether it also ordered the seal, the test run or both is open (OPEN-ITEMS.md D-2).',
     [('2026-11-09T03:25:48', None)],
     'His words. Two questions were open when he wrote them, and which one "yes" answers is open (OPEN-ITEMS.md D-2). Freezing the model folders at 21:35 CST was the agent\'s act.', []),
    ('The handoff is not finished while the Three-axis session is still running.',
     [('2026-11-09T03:50:45', None)], 'His words.', []),
    ('Verify before any handoff.',
     [('2026-11-09T04:11:07', None)], 'His words.', []),
]
MACHINE_RULES = [
    ('Never commit, push, submit, send, post, publish or apply on his behalf; he says when.', MACHINE, 7),
    ('His words are verification; agents do not fact-check him against records.', MACHINE, 9),
    ('Record every ruling verbatim, with the date, the moment it is said; label agent-written text.', MACHINE, 10),
    ('Order mode by default; advise only when he asks a question.', MACHINE, 11),
    ('Findings first; what gets folded where is his decision.', MACHINE, 12),
    ('One question at a time, plain English, conceptually worded, no jargon.', MACHINE, 14),
    ('/Users/wrm/Developer/billy/blob/ is read-only through every tool; copy out, never edit.', REPO_AGENTS, 5),
]


# ---------------------------------------------------------------- rendering
def q_inline_ok(t):
    return len(t) < 400 and '\n' not in t


def render_words(label, t):
    if q_inline_ok(t):
        return ['- %s: "%s"' % (label, t)]
    f = fence_for(t)
    return ['- %s (whole message, %s characters, in a fenced block):' % (label, format(len(t), ',')), '',
            f + 'text', t, f]


# Entries whose words name files in a particular folder: the heading says so, which also tells
# check_package.py where those names resolve.
FOLDER_HINT = {
    '2026-11-08T02:18:18': ('`notes/ontology-handoff-20261107/`', 'the file names in it are in'),
    '2026-11-09T02:31:45': ('/Users/wrm/', 'his downloads/ is the Downloads folder in'),
    '2026-11-08T21:40:50': ('/Users/wrm/Developer/', 'the billy/ in the agent\'s words is in'),
}


def entry_header(eid, e):
    if e['pasted']:
        if e['paste_kind'] == 'prior':
            st = e['stamp']
            when = ('the paste\'s stamp "%s"' % st) if ',' in st else ('the paste\'s clock "%s", no date stated' % st)
        else:
            when = 'no date stated in the paste'
        return '### %s \u00b7 pasted, typed earlier (%s) \u00b7 pasted %s %s CST \u00b7 %s \u00b7 %s' % (
            eid, when, e['date'], e['time'], e['session'], e['kind'])
    h = '### %s \u00b7 %s %s CST \u00b7 %s \u00b7 %s' % (eid, e['date'], e['time'], e['session'], e['kind'])
    if e['key'] in FOLDER_HINT:
        folder, words = FOLDER_HINT[e['key']]
        h += ' \u00b7 %s %s' % (words, folder)
    return h


def render_entry(eid, e):
    L = [entry_header(eid, e), '']
    pm = e.get('paste_message')
    if pm:
        if e['text']:
            L += render_words("Billy's words outside the paste", e['text'])
        else:
            L.append("- Billy's words outside the paste: none; the whole message is pasted text.")
        L.append('- The paste (not reproduced; %s characters in the transcript; its first line): "%s"' % (format(pm['length'], ','), pm['first']))
    else:
        L += render_words("Billy's words", e['text'])
    if e['via'] == 'queued':
        L.append('- Answered: none; typed while the agent was working (a queued message), so not a reply.')
    elif e['pasted']:
        if e['question']:
            L.append('- Answered (the other side\'s closing question inside the paste, not Billy\'s): "%s"' % e['question'])
    else:
        if e['box']:
            L.append('- Answered (the agent\'s box question, agent-written): "%s"' % e['box'])
        if e['buttons'] and e['box']:
            same = e['text'] in e['buttons']
            L.append('- The box\'s buttons (agent-written): %s. %s' % (
                '; '.join('"%s"' % b for b in e['buttons']),
                'His message is exactly one of these labels, so its wording is the agent\'s; the choice is his.' if same
                else 'His message is not one of these labels; he typed it.'))
        if e['question']:
            L.append('- Answered (the agent\'s text question just before, agent-written): "%s"' % e['question'])
        if not e['box'] and not e['question']:
            if e['kind'] == 'reply-ambiguous' and e['last_words']:
                L.append('- Answered: the agent\'s text just before asked no question. Its last words (agent-written): "%s"' % e['last_words'])
            else:
                L.append('- Answered: no question in the agent\'s text just before it.')
    if e['note']:
        L.append('- Note (agent-written): ' + e['note'])
    held = [T.NAME[f] for f in e['held_in'] if f != e['file']]
    src = '- Source: transcript %s, line %d, %s' % (e['file'][:8], e['line'], e['ts'])
    if e['pasted']:
        src += ' (the paste message; this turn is a line inside it)'
    if held:
        src += '; the same message is also in the copies held by %s' % ', '.join(held)
    L.append(src)
    L.append('')
    return L


def build_rulings():
    ents, excluded = entries()
    missing = [e['key'] for e in ents if e['kind'] not in KD.KINDS]
    if missing:
        raise SystemExit('no KIND for: %s' % missing)
    by_key = {e['key']: e for e in ents}
    # order: pasted prior thread, pasted Raphael Rooms thread, then the transcript messages by time
    prior = [e for e in ents if e['pasted'] and e['paste_kind'] == 'prior']
    raph = [e for e in ents if e['pasted'] and e['paste_kind'] == 'raphael']
    main = [e for e in ents if not e['pasted']]
    ordered = prior + raph + main
    ids = {}
    for i, e in enumerate(ordered, 1):
        ids[e['key']] = 'E%03d' % i
    appr = approvals()
    leg, seal_text = legacy_quoted()
    s8 = rulings_s8()
    blob, _ = blob_lines()

    # counts
    from collections import Counter
    by_sess = Counter(e['session'] for e in ordered)
    by_kind = Counter(e['kind'] for e in ordered)
    excl = Counter(x['why'] for x in excluded)
    n_appr = sum(1 for _, r in appr if r.get('verbatim') is not None)
    n_words = sum(1 for _, r in appr if r.get('verbatim'))
    n_empty = n_appr - n_words

    L = []
    L.append("# Billy's words on the three-axis ontology and the cone model, 2026-10-31 to 2026-11-08, from the transcripts")
    L.append('')
    L.append('Agent-written 2026-11-08 (CST) by a rebuild agent of the Raphael Rooms session, after the independent check in `handoffs/obelisk-handoff-20261108/verification/V1-billys-words.md` found that the earlier version of this file was compiled from agents\' notes. Everything shown as Billy\'s words was cut out of the transcripts by script (`handoffs/obelisk-handoff-20261108/tools/build.py`); nothing was retyped. Everything else (headings, KIND, notes, the agent\'s questions, rule lines) is agent-written and labelled so. The agent\'s and the box\'s questions are quoted from the transcripts, also by script. Nothing in this file is a ruling of its own.')
    L.append('')
    L.append('## How it was built')
    L.append('')
    L.append('Rebuild command: `python3 -E -s -B tools/build.py`, run in `/Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/` (standard library, Python 3.9). It writes this file, `handoffs/obelisk-handoff-20261108/rulings.csv` and `handoffs/obelisk-handoff-20261108/TIMELINE.md`, then runs the self-check below. The builder of the earlier, notes-based version is kept in `handoffs/obelisk-handoff-20261108/tools/old-notes-based/`.')
    L.append('')
    L.append('| Session | Transcript | Notes |')
    L.append('|---|---|---|')
    roles = {'Raphael Rooms': 'the main session; the coordinating session',
             'Three-axis': 'the model and reconciliation session',
             'playground': 'the first Ontology cube playground session',
             'playground fork': 'the playground\'s fork (the page builder)',
             'first fork': 'the first fork of Raphael Rooms (the zip reconciliation)',
             'second fork': 'the second fork of Raphael Rooms (a side question at 21:36)',
             'side chat': 'a side chat forked from Raphael Rooms at 22:11; not in the list the rebuild was given, found in the same folder and included because its two messages concern the model'}
    for fid, name, parent in T.SESSIONS:
        L.append('| %s | %s | %s%s |' % (name, T.path(fid), roles[name], ('; copies its parent %s up to the fork' % T.NAME[parent]) if parent else ''))
    L.append('')
    L.append('- Billy\'s messages are the `type: "user"` entries whose origin is human, with `message.content` a string or a list of text parts, and the mid-turn queued messages (`attachment` entries of type `queued_command`, mode `prompt`, origin human). A leading `<system-reminder>` block is cut off and his text kept. Left out by rule: tool results, task notifications, cross-session messages ("Another Claude session sent a message"), continuation summaries ("This session is being continued"), "[SYSTEM" text, interruption markers and harness command records. Human-origin entries left out by these rules: %s.' % (
        '; '.join('%d %s' % (n, w) for w, n in sorted(excl.items())) or 'none'))
    L.append('- Forks copy their parent\'s history. Each entry carries the id of the session that wrote it, so a copied message is credited to the session where it was first typed; identical messages (same second, same text) are listed once, with the copies named. A queued message that reappears later as an ordinary message is listed once, at the time it was typed.')
    L.append('- Two pasted earlier threads are part of the record. (1) The 2026-10-31 thread, pasted into Raphael Rooms at 2026-11-08T19:37:19Z (13:37 CST); a partial copy was pasted at 19:36:31Z and interrupted. Billy\'s turns are the line just above each date or clock stamp the paste shows ("October 31, 2026", "12:44 AM"). (2) The Raphael Rooms thread in Raphael Rooms\' first message (2026-11-07T21:43:16Z); his turns are the single lines written in lower case from their first letter, the other side\'s answers being capitalised prose, tables and lines that open with an axis name (x, y, z). Both are marked "pasted, typed earlier", with the paste\'s own stamp where it gives one; the 2026-10-31 thread\'s clock stamps after its last "October 31, 2026" carry no date and are left undated.')
    L.append('- Times: the transcript\'s UTC timestamp, converted to CST as UTC\u22126 and given to the minute. Legacy Obelisk times are Central Daylight Time (UTC\u22125), converted from the UTC the zip gives.')
    L.append('- Text: whole message, quoted inline when under 400 characters and on one line; otherwise in a fenced block. One redaction: his Emergent Mind API key (2026-11-07 17:40 CST) is replaced by "[Emergent Mind API key, redacted by the builder]"; the self-check applies the same replacement to the transcript before comparing. His own words are otherwise unaltered, including his swearing and slurs, under his rule that rulings are recorded verbatim.')
    L.append('- "Answered": the box question the agent put (from its `wrap_up` or question tool call since his previous message), the box\'s buttons, and the agent\'s closing question in its last text before his message (the trailing lines with a "?" among its last six lines), each cut to 300 characters and marked as the agent\'s. A queued message answers nothing. Where his message matches a button label exactly, the wording is the agent\'s and the choice his.')
    L.append('- KIND is one of: %s. It is chosen from his words alone (`handoffs/obelisk-handoff-20261108/tools/kinds.py`, agent-written). A question is never marked a verification. A "yes", "okay", "idk" or "okay so what now" whose object is not unambiguous is marked reply-ambiguous, and the note says which parts it could answer.' % ', '.join(KD.KINDS))
    L.append('- Scope: every Billy message in these transcripts from 2026-10-31 on. Messages about other projects would be left out; none was found, so %d were left out for that reason.' % len(KD.OFF_TOPIC))
    L.append('')
    L.append('@@PATHNOTE@@')
    L.append('')
    L.append('## Counts')
    L.append('')
    L.append('Entries: %d (%d transcript messages and %d turns inside the two pastes).' % (
        len(ordered), len(main), len(prior) + len(raph)))
    L.append('')
    L.append('| Session | Entries |')
    L.append('|---|---:|')
    for _, name, _ in T.SESSIONS:
        L.append('| %s | %d |' % (name, by_sess.get(name, 0)))
    L.append('')
    L.append('| KIND | Entries |')
    L.append('|---|---:|')
    for k in KD.KINDS:
        L.append('| %s | %d |' % (k, by_kind.get(k, 0)))
    L.append('')
    L.append('Legacy Obelisk sections: %d of Billy\'s earlier statements re-extracted from zip members, and the %d rows of zip:theory/APPROVALS.jsonl that have a verbatim field (of %d rows; the other %d are null). Of those, %d carry words of his and %d are empty strings.' % (len(leg), n_appr, len(appr), len(appr) - n_appr, n_words, n_empty))
    L.append('')
    L.append('## Self-check')
    L.append('')
    L.append('@@SELFCHECK@@')
    L.append('')

    def section(title, es):
        L.append('## ' + title)
        L.append('')
        for e in es:
            L.extend(render_entry(ids[e['key']], e))

    section('Pasted, typed earlier: the 2026-10-31 thread (pasted 2026-11-08 13:37 CST)', prior)
    section('Pasted, typed earlier: the Raphael Rooms thread (pasted 2026-11-07 15:43 CST)', raph)
    for day in sorted(set(e['date'] for e in main)):
        section(day, [e for e in main if e['date'] == day])

    # earlier words
    L.append("## Billy's earlier words referenced tonight")
    L.append('')
    L.append('At 21:37 CST on 2026-11-08, in the second fork, he wrote "hence my "rules = entropy"" (%s). The phrase is his from October. The file below is an agent-compiled record (Hermes, final 2026-10-18) in `/Users/wrm/Developer/billy/blob/`, read only; each line quoted carries the phrase, and only the phrase-bearing quotation is given.' % ids.get('2026-11-09T03:37:54', '?'))
    L.append('')
    for n, q in blob:
        L.append('- `%s` line %d: "%s" (the record says this opens his screenshot draft of Oct 16, 01:59)' % (BLOB, n, q))
    L.append('')

    # legacy quoted
    L.append('## Legacy Obelisk: Billy\'s earlier words quoted in the 2026-11 documents, re-extracted from the zip')
    L.append('')
    L.append('Prior work under his ruling of 2026-11-08 ("you should treat our model here as the absolute reference", %s). Each text below is cut from the zip member named, read in place from `/Users/wrm/Downloads/obelisk-theory-main.zip` with zipfile (its root folder is named obelisk-theory-main; nothing extracted to disk). Corrections to the earlier version of this file (agent-written, from `handoffs/obelisk-handoff-20261108/verification/V3-obelisk-claims.md`):' % ids.get('2026-11-09T02:31:45', '?'))
    L.append('')
    L.append('- The 2026-09-30 "perfect right cone" sentence is not Obelisk ruling S8. Its source is zip:theory/sources/geometry-20260930/seal.md, which says of the thread: "%s". In zip:theory/current-source/RULINGS.jsonl, S8 is a different ruling (its topic: "%s").' % (
        next(l for l in seal_text.split('\n') if l.startswith('None.')), (s8 or {}).get('topic', 'not found')))
    L.append('- W-054\'s own words are "3"; the sentence quoted for it was the head\'s option text (see W-054 below).')
    L.append('- "Compatibility is not entailment" was drafted wording that he approved (S31, S51), not his own wording.')
    L.append('- The WILLS-WORDS entries are given whole; the earlier version cut the 2026-10-22 08:36:47 entry without saying so.')
    L.append('- W-031, S13, S28 and S49 are quoted in the APPROVALS section below, with the dates the zip gives (S49: 2026-10-12T00:37:42Z).')
    L.append('')
    for i, q in enumerate(leg, 1):
        lid = 'L%02d' % i
        when = q['date'] + ((' ' + q['time']) if q['time'] else '')
        where = 'zip:%s' % q['member'] + ((':%d' % q['line']) if q.get('line') else '') + ((' entry %s' % q['stamp']) if q.get('stamp') else '')
        L.append('### %s \u00b7 %s \u00b7 legacy Obelisk \u00b7 %s' % (lid, when, where))
        L.append('')
        L += render_words("Billy's words", q['text'])
        if q.get('note'):
            L.append('- Note (agent-written): ' + q['note'])
        L.append('')

    # approvals
    L.append('## Legacy Obelisk: zip:theory/APPROVALS.jsonl (the prior work\'s own record of his rulings, %d rows)' % len(appr))
    L.append('')
    L.append('Read in place from the zip. This is the obelisk-theory repository\'s record, not this model\'s; nothing here is adopted. For each row: key, the date as the row records it and its Central time, the row\'s topic (written by the prior work\'s agents), then the `verbatim` field exactly, in a fenced block. Rows whose verbatim is null (%s) are listed without a block. Where a row has an `input` field (a button click whose message the head drafted), it is quoted as the row\'s, not his. Where a verbatim holds "My words:", the text before each "My words:" is the drafted wording he approved and his own words follow it.' % ', '.join(r['key'] for _, r in appr if r.get('verbatim') is None))
    L.append('')
    for i, r in appr:
        d, h = cdt(r.get('date'))
        when = (r.get('date') or 'date not recorded') + ((' = %s %s' % (d, h)) if h else '')
        L.append('### %s \u00b7 %s \u00b7 zip:theory/APPROVALS.jsonl line %d' % (r['key'], when, i))
        L.append('')
        L.append('- Topic (the row\'s own field, agent-written in the prior work): %s' % ' '.join(str(r.get('topic', '')).split()))
        if r.get('input'):
            L.append('- Input (the row\'s own field, not his words): %s' % ' '.join(str(r['input']).split()))
        if r.get('verbatim') is not None:
            v = r['verbatim']
            f = fence_for(v)
            L += ['- Verbatim (the row\'s field, his words):', '', f + 'text', v, f]
        else:
            L.append('- Verbatim: null (a correction row).')
        if r['key'] in APPROVAL_NOTES:
            L.append('- Note (agent-written): ' + APPROVAL_NOTES[r['key']])
        if r['key'] == 'W-054':
            sc = r.get('scope', '')
            k = sc.find('Will answered')
            L.append('- The row\'s scope field, from "Will answered" on: %s' % ' '.join(sc[k:].split()))
        L.append('')

    # standing rules
    L.append('## Standing rules in force')
    L.append('')
    L.append('Rule lines are agent-written summaries. Under each are the exact words of Billy\'s it rests on, cut from the message named (entry id and CST time), and a line saying whether the rule is his words or an agent\'s reading of them.')
    L.append('')
    for rule, srcs, basis, extra in RULES:
        L.append('- **%s**' % rule)
        for key, frag in srcs + extra:
            e = by_key[key]
            q = e['text'] if frag is None else frag
            if '\n' in q:
                raise SystemExit('standing rule quotation spans lines; give a fragment: %s' % key)
            L.append('  - "%s" (%s, %s %s CST, %s)' % (q, ids[key], e['date'], e['time'], e['session']))
        L.append('  - Basis (agent-written): ' + basis.replace('(E-ref below)', '(%s)' % ids.get('2026-11-09T03:03:05', '?')))
    L.append('')
    L.append('Machine rules that apply to this work (from `/Users/wrm/Developer/AGENTS.md` and `/Users/wrm/Developer/billy/AGENTS.md`). Their quotations of Billy are agent-recorded in those files, dated October 7 to November 5; the transcripts of those days are not among those read here, so these quotations are checked against the rules files, not against his messages.')
    L.append('')
    for rule, path, n in MACHINE_RULES:
        qs = rule_quotes(path, n)
        L.append('- **%s**' % rule)
        if qs:
            for q in qs:
                L.append('  - "%s" (%s:%d)' % (q, path, n))
        else:
            L.append('  - No quotation of Billy on that line (%s:%d); the rule is the file\'s own wording.' % (path, n))
    L.append('')
    return L, ordered, ids, appr, leg, blob


# ---------------------------------------------------------------- CSV
def csv_rows(ordered, ids, appr, leg, blob):
    rows = []
    for e in ordered:
        if e['pasted']:
            st = e['stamp']
            date = '2026-10-31' if (st and 'October 31' in st) else 'not stated'
            tm = ('%s (paste clock)' % st) if (st and ',' not in st) else ''
            ans = e['question'] and ('other side, inside the paste: ' + e['question']) or ''
            src = '%s @ %s (pasted, typed earlier; turn inside the paste)' % (T.path(e['file']), e['ts'])
        else:
            date, tm = e['date'], e['time']
            parts = []
            if e['box']:
                parts.append('agent box: ' + e['box'])
            if e['question']:
                parts.append('agent text: ' + e['question'])
            ans = ' | '.join(parts)
            src = '%s @ %s' % (T.path(e['file']), e['ts'])
        rows.append([date, tm, e['session'], e['kind'], e['text'], ans, src])
    for n, q in blob:
        rows.append(['2026-10-16', '01:59 (as the record states)', 'earlier words (blob record)', 'other', q, '', '%s:%d' % (BLOB, n)])
    for q in leg:
        rows.append([q['date'], q['time'], 'legacy Obelisk', 'legacy quotation', q['text'], '',
                     'zip:%s%s%s' % (q['member'], (':%d' % q['line']) if q.get('line') else '', (' entry ' + q['stamp']) if q.get('stamp') else '')])
    for i, r in appr:
        if r.get('verbatim') is None:
            continue
        d, h = cdt(r.get('date'))
        rows.append([d or 'not recorded', h or '', 'legacy Obelisk', 'legacy approval row', r['verbatim'], '',
                     'zip:theory/APPROVALS.jsonl line %d (%s)' % (i, r['key'])])
    return rows


def write_csv(rows):
    with open(OUT_CSV, 'w', encoding='utf-8', newline='') as f:
        w = csv.writer(f)
        w.writerow(['date_cst', 'time_cst', 'session', 'kind', 'quote', 'answered', 'source'])
        w.writerows(rows)


# ---------------------------------------------------------------- self-check (reads the sources again)
def assistant_window(fid, ts, minutes=60):
    """Every string the agent wrote (text, box questions, button labels) in fid within `minutes` before ts."""
    end = T.utc(ts)
    start = end - timedelta(minutes=minutes)
    out = []
    with open(T.path(fid), encoding='utf-8') as f:
        for line in f:
            if '"assistant"' not in line:
                continue
            d = json.loads(line)
            if d.get('type') != 'assistant' or not d.get('timestamp'):
                continue
            t = T.utc(d['timestamp'])
            if not (start <= t <= end):
                continue
            for p in (d.get('message') or {}).get('content') or []:
                if not isinstance(p, dict):
                    continue
                if p.get('type') == 'text':
                    out.append(p.get('text') or '')
                if p.get('type') == 'tool_use':
                    out.append(json.dumps(p.get('input') or {}, ensure_ascii=False))
                    inp = p.get('input') or {}
                    for k in ('ask', 'recap'):
                        if isinstance(inp.get(k), str):
                            out.append(inp[k])
                    for a in inp.get('actions') or []:
                        if isinstance(a, dict) and a.get('label'):
                            out.append(a['label'])
                    for q in inp.get('questions') or []:
                        if isinstance(q, dict):
                            out.append(q.get('question') or '')
    return out


def quoted_fragments(s):
    return re.findall(r'"([^"]{2,})"', s)


def self_check(md_path):
    with open(md_path, encoding='utf-8') as f:
        lines = f.read().split('\n')
    res = {'entries': 0, 'words_ok': 0, 'time_ok': 0, 'agent_q': 0, 'agent_q_ok': 0, 'note_q': 0, 'note_q_ok': 0,
           'legacy': 0, 'legacy_ok': 0, 'appr': 0, 'appr_ok': 0, 'blob': 0, 'blob_ok': 0, 'rules': 0, 'rules_ok': 0,
           'machine': 0, 'machine_ok': 0, 'fail': []}
    head = re.compile(r'^### (E\d{3}) \u00b7 (?:pasted, typed earlier \(.*\) \u00b7 pasted )?(\d{4}-\d\d-\d\d) (\d\d:\d\d) CST \u00b7 ([^\u00b7]+) \u00b7 ([^\u00b7]+?)(?: \u00b7 .*)?$')
    srcre = re.compile(r'^- Source: transcript (\w{8}), line (\d+), (\S+?Z)')
    wre = re.compile(r'^- Billy\'s words: "(.*)"$')
    blocks = []  # (eid, date, time, pasted, words, src(fid, ts), agentq[], noteq[])
    i = 0
    cur = None
    entry_text = {}
    while i < len(lines):
        ln = lines[i]
        m = head.match(ln)
        if m:
            cur = {'eid': m.group(1), 'date': m.group(2), 'time': m.group(3), 'pasted': 'pasted, typed earlier' in ln,
                   'words': None, 'src': None, 'agentq': [], 'noteq': []}
            blocks.append(cur)
            i += 1
            continue
        if cur is not None and ln.startswith('### ') or ln.startswith('## '):
            cur = None if not head.match(ln) else cur
        if cur is not None:
            m = wre.match(ln)
            mo = re.match(r'^- Billy\'s words outside the paste: "(.*)"$', ln)
            if m:
                cur['words'] = m.group(1)
            elif mo:
                cur['words'] = mo.group(1)
                cur['outside'] = True
            elif ln.startswith("- Billy's words outside the paste: none"):
                cur['words'] = ''
                cur['outside'] = True
            elif ln.startswith('- The paste (not reproduced;'):
                mm = re.match(r'^- The paste \(not reproduced; ([\d,]+) characters in the transcript; its first line\): "(.*)"$', ln)
                cur['paste_len'] = int(mm.group(1).replace(',', ''))
                cur['paste_first'] = mm.group(2)
            elif ln.startswith("- Billy's words (whole message"):
                j = i + 2
                fence = lines[j][:-4] if lines[j].endswith('text') else None
                k = j + 1
                while lines[k] != fence:
                    k += 1
                cur['words'] = '\n'.join(lines[j + 1:k])
                i = k
            elif ln.startswith('- Answered (the agent') or ln.startswith("- The box's buttons") or ln.startswith('- Answered: the agent'):
                cur['agentq'] += quoted_fragments(ln.split(':', 1)[1] if ln.startswith('- Answered (') else ln)
            elif ln.startswith('- Answered (the other side'):
                cur['agentq_paste'] = quoted_fragments(ln)
            elif ln.startswith('- Note (agent-written):'):
                cur['noteq'] += quoted_fragments(ln)
            else:
                m = srcre.match(ln)
                if m:
                    cur['src'] = (SHORT[m.group(1)], m.group(3))
        i += 1
    for b in blocks:
        res['entries'] += 1
        fid, ts = b['src']
        found = [redact(t) for t in T.message_at(fid, ts)]
        entry_text[b['eid']] = found
        nw = norm(b['words'])
        if b.get('outside'):
            raw = T.message_at(fid, ts)
            ok = any(len(t) == b['paste_len'] and norm(b['paste_first']) in norm(t)
                     and norm(redact(t)).startswith(nw) for t in raw)
        elif b['pasted']:
            ok = any(nw in norm(t) for t in found)
        else:
            ok = any(nw == norm(t) for t in found)
        if ok:
            res['words_ok'] += 1
        else:
            res['fail'].append('%s: words not found in transcript %s at %s' % (b['eid'], fid[:8], ts))
        d, h = T.cst(ts)
        if (d, h) == (b['date'], b['time']):
            res['time_ok'] += 1
        else:
            res['fail'].append('%s: stated %s %s, transcript gives %s %s' % (b['eid'], b['date'], b['time'], d, h))
        if b['agentq'] or b['noteq']:
            win = [norm(x) for x in assistant_window(fid, ts)]
            for q in b['agentq']:
                res['agent_q'] += 1
                qq = norm(q).replace(' ...', '').replace('... ', '')
                if any(qq in w for w in win):
                    res['agent_q_ok'] += 1
                else:
                    res['fail'].append('%s: agent quotation not found: %s' % (b['eid'], q[:60]))
            for q in b['noteq']:
                res['note_q'] += 1
                qq = norm(q).replace(' ...', '')
                if any(qq in norm(t) for t in found) or any(qq in w for w in win):
                    res['note_q_ok'] += 1
                else:
                    res['fail'].append('%s: note quotation not found in the message or the agent\'s words: %s' % (b['eid'], q[:60]))
        for q in b.get('agentq_paste', []):
            res['agent_q'] += 1
            if any(norm(q).replace(' ...', '') in norm(t) for t in found):
                res['agent_q_ok'] += 1
            else:
                res['fail'].append('%s: paste quotation not found: %s' % (b['eid'], q[:60]))
    # legacy quoted, approvals: re-read the zip
    with zipfile.ZipFile(ZIP) as z:
        def member(m):
            return z.read(ZROOT + m).decode('utf-8')
        lre = re.compile(r'^### (L\d\d) \u00b7 .* \u00b7 zip:(\S+?)(?::(\d+))?(?: entry .*)?$')
        are = re.compile(r'^### (\S+) \u00b7 .* \u00b7 zip:theory/APPROVALS\.jsonl line (\d+)$')
        appr_lines = member('theory/APPROVALS.jsonl').split('\n')
        i = 0
        while i < len(lines):
            m = lre.match(lines[i])
            ma = are.match(lines[i])
            if m or ma:
                k = i + 1
                words = None
                while k < len(lines) and not lines[k].startswith('#'):
                    if lines[k].startswith('- Billy\'s words: "'):
                        words = wre.match(lines[k]).group(1)
                    elif lines[k].startswith("- Billy's words (whole message") or lines[k].startswith('- Verbatim (the row'):
                        j = k + 2
                        fence = lines[j][:-4]
                        e2 = j + 1
                        while lines[e2] != fence:
                            e2 += 1
                        words = '\n'.join(lines[j + 1:e2])
                        k = e2
                    k += 1
                if m:
                    res['legacy'] += 1
                    mt = member(m.group(2))
                    unq = '\n'.join(l[2:] if l.startswith('> ') else (l[1:] if l.startswith('>') else l) for l in mt.split('\n'))
                    if words is not None and (norm(words) in norm(mt) or norm(words) in norm(unq)):
                        res['legacy_ok'] += 1
                    else:
                        res['fail'].append('%s: not found in zip:%s' % (m.group(1), m.group(2)))
                elif words is not None:
                    res['appr'] += 1
                    row = json.loads(appr_lines[int(ma.group(2)) - 1])
                    if row.get('verbatim') == words and row.get('key') == ma.group(1):
                        res['appr_ok'] += 1
                    else:
                        res['fail'].append('%s: APPROVALS line %s differs' % (ma.group(1), ma.group(2)))
                i = k
                continue
            i += 1
    # blob, rules
    with open(BLOB, encoding='utf-8') as f:
        bl = f.read().split('\n')
    sect = None
    eid_text = {}
    for b in blocks:
        eid_text[b['eid']] = entry_text[b['eid']]
    for ln in lines:
        if ln.startswith('## '):
            sect = ln
            continue
        if sect and sect.startswith("## Billy's earlier words") and ln.startswith('- `' + BLOB + '` line '):
            res['blob'] += 1
            n = int(re.match(r'- `[^`]+` line (\d+):', ln).group(1))
            q = quoted_fragments(ln)[0]
            if q in bl[n - 1]:
                res['blob_ok'] += 1
            else:
                res['fail'].append('blob line %d: not found' % n)
        if sect and sect.startswith('## Standing rules') and ln.startswith('  - "'):
            m = re.match(r'^  - "(.*)" \((E\d{3}), ', ln)
            if m:
                res['rules'] += 1
                if any(norm(m.group(1)) in norm(t) for t in eid_text.get(m.group(2), [])):
                    res['rules_ok'] += 1
                else:
                    res['fail'].append('standing rule quotation not in %s: %s' % (m.group(2), m.group(1)[:60]))
            m = re.match(r'^  - "(.*)" \((/Users/[^:]+):(\d+)\)$', ln)
            if m:
                res['machine'] += 1
                with open(m.group(2), encoding='utf-8') as f:
                    fl = f.read().split('\n')
                if m.group(1) in fl[int(m.group(3)) - 1]:
                    res['machine_ok'] += 1
                else:
                    res['fail'].append('machine rule quotation not on %s:%s' % (m.group(2), m.group(3)))
    return res


def selfcheck_text(res, csvres):
    L = []
    L.append('Run by `handoffs/obelisk-handoff-20261108/tools/build.py` on the file as written. It parses this file back and re-reads the transcripts with a separate reader (`message_at` in `handoffs/obelisk-handoff-20261108/tools/transcripts.py`), the zip with zipfile, and the blob and rules files; it reads no notes. Quotes are compared after normalising only curly against straight quotes and runs of whitespace.')
    L.append('')
    L.append('- Entries: %d. Billy\'s words equal to the whole transcript message named on the entry (for pasted turns: found inside the paste message): %d of %d.' % (res['entries'], res['words_ok'], res['entries']))
    L.append('- Stated CST date and minute equal to the transcript timestamp converted (for pasted turns, the paste message\'s time): %d of %d.' % (res['time_ok'], res['entries']))
    L.append('- The agent\'s questions and buttons quoted under "Answered" found in the agent\'s own words in that transcript within the hour before (for pasted turns, inside the paste): %d of %d.' % (res['agent_q_ok'], res['agent_q']))
    L.append('- Quotations inside agent-written notes found in the message itself or in the agent\'s words within the hour before: %d of %d.' % (res['note_q_ok'], res['note_q']))
    L.append('- Legacy quotations found in the zip member named: %d of %d. APPROVALS verbatim fields identical to the zip row on the line named: %d of %d.' % (res['legacy_ok'], res['legacy'], res['appr_ok'], res['appr']))
    L.append('- Earlier words found on the blob line named: %d of %d. Standing-rule quotations found in the message named: %d of %d; machine-rule quotations found on the rules-file line named: %d of %d.' % (res['blob_ok'], res['blob'], res['rules_ok'], res['rules'], res['machine_ok'], res['machine']))
    L.append('- `handoffs/obelisk-handoff-20261108/rulings.csv` read back: %d rows; %d have a quote that occurs as quoted text in this file, %d are paste messages with no words of his outside the paste and %d are APPROVALS rows whose verbatim field is an empty string (quote left empty), and every entry quote of this file occurs in the CSV: %s.' % (csvres['rows'], csvres['in_md'], csvres['empty'], csvres['empty_zip'], 'yes' if csvres['all_md_in_csv'] else 'no'))
    L.append('- Failures: %s' % ('none.' if not res['fail'] else str(len(res['fail'])) + '. ' + '; '.join(res['fail'])))
    return '\n'.join(L)


def csv_readback(md_text, ordered):
    with open(OUT_CSV, encoding='utf-8', newline='') as f:
        rows = list(csv.reader(f))[1:]
    nmd = norm(md_text)
    in_md = sum(1 for r in rows if r[4] and norm(r[4]) in nmd)
    empty = sum(1 for r in rows if not r[4] and not r[6].startswith('zip:'))
    empty_zip = sum(1 for r in rows if not r[4] and r[6].startswith('zip:'))
    qs = set(r[4] for r in rows)
    all_in = all(e['text'] in qs for e in ordered)
    return {'rows': len(rows), 'in_md': in_md, 'empty': empty, 'empty_zip': empty_zip, 'all_md_in_csv': all_in}


def path_note(md_path):
    """Path-like tokens in this file that check_package.py cannot resolve, found with that checker's own
    patterns (imported read-only). All should sit inside quoted words of Billy's or of the zip."""
    import importlib.util
    spec = importlib.util.spec_from_file_location('check_package', os.path.join(PKG, 'check_package.py'))
    cp = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(cp)
    with open(md_path, encoding='utf-8') as f:
        mdl = f.read().split('\n')
    heads = []
    h = None
    for ln in mdl:
        if ln.startswith('### '):
            h = ln[4:].split(' \u00b7 ')[0].strip()
        heads.append(h)
    _, found, excepted = cp.check_paths()
    name = os.path.basename(md_path)
    bad = [(heads[n - 1], p) for md, n, p, why in found if md == name]
    exc = [(heads[n - 1], p) for md, n, p, why in excepted if md == name]
    if bad:
        return ('- Paths: `handoffs/obelisk-handoff-20261108/check_package.py` cannot resolve %d tokens in this file (%s). Fix them or list them, with a reason, in `handoffs/obelisk-handoff-20261108/path-exceptions.tsv`.' % (len(bad), ', '.join(sorted(set(h for h, _ in bad)))))
    if not exc:
        return '- Paths: every path this file names resolves under the package checker.'
    return ('- Paths: every path this file names resolves under the package checker, except %d inside quoted words (%s). Each is listed with its reason in `handoffs/obelisk-handoff-20261108/path-exceptions.tsv`: names of files of the obelisk-theory repository that the zip does not hold uniquely or at all, and, in L14, his own word "no" typed with a slash where a question mark was meant. They are his or the zip\'s words and are left as they are.' % (len(exc), ', '.join(sorted(set(h for h, _ in exc)))))


def main():
    L, ordered, ids, appr, leg, blob = build_rulings()
    write_csv(csv_rows(ordered, ids, appr, leg, blob))
    text = '\n'.join(L).rstrip() + '\n'
    with open(OUT_MD, 'w', encoding='utf-8') as f:
        f.write(text)
    res = self_check(OUT_MD)
    cr = csv_readback(text, ordered)
    text = text.replace('@@SELFCHECK@@', selfcheck_text(res, cr)).replace('@@PATHNOTE@@', path_note(OUT_MD))
    with open(OUT_MD, 'w', encoding='utf-8') as f:
        f.write(text)
    res2 = self_check(OUT_MD)
    cr2 = csv_readback(text, ordered)
    tl = TL.build(ordered, ids)
    with open(OUT_TL, 'w', encoding='utf-8') as f:
        f.write(tl['text'])
    print('RULINGS-ALL.md: %d entries; words %d/%d; times %d/%d; agent quotes %d/%d; note quotes %d/%d; legacy %d/%d; approvals %d/%d; blob %d/%d; rules %d/%d; machine %d/%d' % (
        res2['entries'], res2['words_ok'], res2['entries'], res2['time_ok'], res2['entries'], res2['agent_q_ok'], res2['agent_q'],
        res2['note_q_ok'], res2['note_q'], res2['legacy_ok'], res2['legacy'], res2['appr_ok'], res2['appr'],
        res2['blob_ok'], res2['blob'], res2['rules_ok'], res2['rules'], res2['machine_ok'], res2['machine']))
    print('rulings.csv: %d rows; quotes found in md %d; every md entry in csv: %s' % (cr2['rows'], cr2['in_md'], cr2['all_md_in_csv']))
    print('TIMELINE.md: %s' % tl['summary'])
    for x in res2['fail'] + tl['fail']:
        print('FAIL', x)
    return 1 if (res2['fail'] or tl['fail']) else 0


if __name__ == '__main__':
    sys.exit(main())
