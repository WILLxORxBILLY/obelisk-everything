import csv, glob, io, json, os, sys
from datetime import datetime, timezone
from zoneinfo import ZoneInfo
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import entries as EN

BASE = '/Users/wrm/Developer/billy'
OUT = BASE + '/handoffs/obelisk-handoff-20261108'
APPR = '/private/tmp/claude-501/-Users-wrm-Developer-billy/bf9d51e7-0e61-4722-b261-3a945917b8a5/scratchpad/obelisk-theory/obelisk-theory-main/theory/APPROVALS.jsonl'
ZIP = '/Users/wrm/Downloads/obelisk-theory-main.zip'
CHI = ZoneInfo('America/Chicago')

def absp(p): return os.path.normpath(os.path.join(BASE, p))
def disp(p):
    a = absp(p)
    return a[len(BASE)+1:] if a.startswith(BASE + '/') else a

_cache = {}
def text(p):
    a = absp(p)
    if a not in _cache:
        with open(a, encoding='utf-8') as f: _cache[a] = f.read()
    return _cache[a]

def windows(q, n=40):
    if len(q) <= n: return [q]
    return [q[i:i+n] for i in range(0, len(q) - n + 1)]

def locate(p, quote, anchor=None):
    """Return (line, status). status: exact-on-line | exact-in-file | 40-char-substring | FAIL"""
    t = text(p); lines = t.split('\n')
    if anchor is not None:
        for i, ln in enumerate(lines):
            if anchor in ln:
                win = '\n'.join(lines[i:i+3])
                if quote in win: return i+1, 'exact-on-line'
                if quote in t: return i+1, 'exact-in-file'
                if any(wd in win for wd in windows(quote)): return i+1, '40-char-substring'
                return i+1, 'FAIL'
        return None, 'FAIL'
    for i, ln in enumerate(lines):
        if quote in ln: return i+1, 'exact-on-line'
    if quote in t:
        pos = t.index(quote); return t[:pos].count('\n')+1, 'exact-in-file'
    for w in windows(quote):
        if w in t:
            pos = t.index(w); return t[:pos].count('\n')+1, '40-char-substring'
    return None, 'FAIL'

# candidate files for "also carried by" (long quotes only)
CANDS = []
for pat in ['notes/ontology-handoff-20261107/*.md', 'notes/ontology-handoff-20261107/obelisk-theory-reconciliation/*.md',
            'notes/ontology-handoff-20261107/playground-handover-notes/*.md', 'notes/ontology-cube/*.md', 'notes/ontology-cube/layouts/*.md',
            'notes/reconciliation-20261107/*.md', 'notes/cone-model/*.md', 'notes/cone-model/model/SPEC.md',
            'notes/cone-model/ml_pipeline/*.md', 'notes/cone-model/*/ml_pipeline/PIPELINE.md',
            'notes/cone-model/survey-20261108/BRIEF.md', 'notes/cone-model/survey-20261108/SYNTHESIS.md',
            'notes/cone-model/survey-20261108/*/BRIEF.md', 'notes/cone-model/survey-20261108/*/SYNTHESIS.md']:
    for f in sorted(glob.glob(os.path.join(BASE, pat))):
        r = f[len(BASE)+1:]
        if r not in CANDS: CANDS.append(r)

checks = []   # (quote, source, status)
def resolve(entry):
    q = entry['quote']; out = []; seen = set()
    for s in entry['sources']:
        p, anc = (s if isinstance(s, tuple) else (s, None))
        ln, st = locate(p, q, anc)
        checks.append((q, disp(p), ln, st))
        out.append((disp(p), ln, st)); seen.add(disp(p))
    if len(q) >= 25:
        for c in CANDS:
            if c in seen: continue
            if q in text(c):
                ln, st = locate(c, q)
                checks.append((q, c, ln, st)); out.append((c, ln, st)); seen.add(c)
    entry['resolved'] = out
    return entry

for x in EN.E: resolve(x)
for x in EN.L: resolve(x)
rule_checks = []
for rule, qs in EN.RULES:
    for (q, s, dn) in qs:
        p, anc = (s if isinstance(s, tuple) else (s, None))
        ln, st = locate(p, q, anc)
        rule_checks.append((q, disp(p), ln, st)); checks.append((q, disp(p), ln, st))

def srcstr(res):
    parts = []
    for i, (p, ln, st) in enumerate(res):
        parts.append(f'{p}:{ln}' if ln else f'{p}')
    return '; '.join(parts)

def stamp(x, legacy=False):
    if x['date'] is None: return '**date not given**'
    if x['time']:
        if x['session'] == EN.PT: return f"**{x['date']} {x['time']}** (local clock, zone not stated)"
        if legacy: return f"**{x['date']} {x['time']} CDT**"
        return f"**{x['date']} {x['time']} CST**"
    return f"**{x['date']}**"

def bullet(x, legacy=False):
    ctx = x['context']
    if x['tnote'] and x['session'] != EN.PT:
        ctx = ctx + f" Time: {x['tnote']}."
    return f"- {stamp(x, legacy)} (session: {x['session']}) — \"{x['quote']}\" — context (agent-written): {ctx} — source: {srcstr(x['resolved'])}"

# ---- APPROVALS ----
appr_rows = []; appr_ok = 0; appr_fail = []; appr_null = 0
appr_present = os.path.exists(APPR)
if appr_present:
    raw = open(APPR, encoding='utf-8').read().split('\n')
    for n, line in enumerate(raw, 1):
        if not line.strip(): continue
        r = json.loads(line)
        v = r.get('verbatim')
        ds = r.get('date') or 'date not recorded'
        st = (r.get('source') or {}).get('time') if isinstance(r.get('source'), dict) else None
        if st: ds = ds + f' (source time as recorded: {st})'
        if 'T' in ds and r.get('date'):
            dt = datetime.fromisoformat(r['date']).astimezone(CHI)
            cdate, ctime, tz = dt.strftime('%Y-%m-%d'), dt.strftime('%H:%M'), dt.tzname()
        else:
            cdate, ctime, tz = (r.get('date') or ''), '', ''
        appr_rows.append(dict(key=r['key'], date=ds, cdate=cdate, ctime=ctime, tz=tz, verbatim=v, line=n))
        if v is None: appr_null += 1; continue
        # determinable check: the row's text re-parsed equals itself and its JSON encoding occurs on that raw line
        enc = json.dumps(v, ensure_ascii=False)[1:-1]; enc2 = json.dumps(v)[1:-1]
        if (enc in line or enc2 in line): appr_ok += 1
        else: appr_fail.append(r['key'])

# ---- counts ----
nq = len(EN.E) + len(EN.L) + sum(len(q) for _, q in EN.RULES)
fails = [c for c in checks if c[3] == 'FAIL']
from collections import Counter
cnt = Counter(c[3] for c in checks)
quote_fail = set(c[0] for c in fails)

# ---- write md ----
md = io.StringIO(); w = md.write
w('# Every ruling of Billy\'s on the three-axis ontology and the cone model, 2026-10-31 to 2026-11-08, verbatim\n\n')
w('Agent-written 2026-11-08 by a delegated agent of the Raphael Rooms session, for the Obelisk-proper handoff package, after the seal of 21:35 CST. Everything in quotation marks is Billy\'s, exactly as the cited source carries it; everything else (headings, dates written as stamps, contexts, notes) is agent-written. Where a source had already shortened or paraphrased his words, the source\'s quotation is quoted as it stands (ellipses, "[key]" and similar are the source\'s). Nothing in this file is a ruling of its own.\n\n')
w('## How it was built\n\n')
w('- Sources read: the rulings files (`notes/ontology-handoff-20261107/RULINGS-20261107-this-thread.md`, `notes/ontology-cube/RULINGS-cone-20261107.md`, `notes/reconciliation-20261107/DECISIONS.md`), the prior-thread source and note, the playground files and the playground handover notes (copies in `notes/ontology-handoff-20261107/playground-handover-notes/`), every ml-pipeline PIPELINE and CONTRACT file, `model/SPEC.md`, `FORMAL-MODEL.md`, `THE-SPACE.md`, both PROOF files, the survey BRIEF and SYNTHESIS files, the fork\'s `obelisk-theory-reconciliation/` files, and the handoff capsule (used for times and for three quotes with no other source; cross-checked, not primary where a primary exists). The model folders were read only; they are frozen as of 2026-11-08 21:35 CST.\n')
w('- Paths are relative to `/Users/wrm/Developer/billy/` unless absolute. `:N` is the line where the quote (or, for short quotes, its anchor question) sits, found by script.\n')
w('- "source" lists the primary first, then every other file among those read that carries the same exact words (searched by script for quotes of 25 characters or more; short quotes such as "Yes" or "Approve Gate A" are cited only where the anchor question ties them to the gate).\n')
w('- Times. CST is UTC−6 (US Central after 2026-11-01). Transcript times quoted in the capsule and rulings files without a zone are UTC; they are converted here and the conversion is stated on the entry. Times written "CST" in a source are kept. The prior thread\'s clock times (2026-11-01, 00:44 to 01:08) are as the pasted thread shows them, zone not stated. October times in the legacy sections are Central Daylight Time (UTC−5), converted from the UTC the sources give. Where no time is determinable the date stands alone and the entry says what bounds it.\n')
w('- Order. Chronological within each day where times or the sources\' own sequence fix it. Untimed entries of different sessions on the same day are placed by the sources\' bounds (capsule read times) and are otherwise in source order; their order across sessions is not determinable from the record.\n')
w('- Sessions: Raphael Rooms (the coordinating session, local transcript cf9ac02c), playground (the two Ontology cube playground sessions, local_09d6a57c and its fork local_5a73fd01), Three-axis (the reconciliation/model session, local_6eaa0a79), fork (Raphael Rooms ontology (fork), local_bf9d51e7), prior thread (Billy\'s thread with another model, pasted 2026-11-08), legacy Obelisk (his September to October model, quoted as prior work).\n\n')
w('## Determinable checks\n\n')
w(f'- Quotes in this file outside the APPROVALS listing: {nq} ({len(EN.E)} dated rulings in the day sections, {len(EN.L)} legacy quotations carried by the 2026-11 documents, {sum(len(q) for _, q in EN.RULES)} in "Standing rules in force").\n')
w(f'- Quote-to-source checks run: {len(checks)} (every cited source of every quote). Results: {cnt.get("exact-on-line",0)} exact on the cited line, {cnt.get("exact-in-file",0)} exact elsewhere in the cited file, {cnt.get("40-char-substring",0)} matched by a 40-character substring (the source shortens or splits the quote), {cnt.get("FAIL",0)} failed.\n')
subs = [c for c in checks if c[3] == '40-char-substring']
if subs:
    w('- The substring matches (the source carries a shortened, re-punctuated or partial form): ' + '; '.join(f'"{c[0][:50]}..." in {c[1]}:{c[2]}' for c in subs) + '\n')
if fails:
    w('- Failures: ' + '; '.join(f'"{c[0][:60]}" in {c[1]}' for c in fails) + '\n')
else:
    w('- Failures: none.\n')
w(f'- Quotes failing in every cited source: {len([q for q in quote_fail if all(c[3]=="FAIL" for c in checks if c[0]==q)])}.\n')
if appr_present:
    w(f'- APPROVALS.jsonl: {len(appr_rows)} rows read; {len(appr_rows)-appr_null} carry verbatim text and {appr_null} are correction rows with verbatim null; {appr_ok} of {len(appr_rows)-appr_null} texts checked by re-encoding each and finding it on its own raw line; {len(appr_fail)} failed{(": " + ", ".join(appr_fail)) if appr_fail else ""}.\n')
w('- The same strings are written to `rulings.csv` from one list, and the CSV is read back and compared with this file by script (result at the end of this section).\n\n')
w('@@CSVCHECK@@\n\n')

days = ['2026-10-31', '2026-11-01', '2026-11-07', '2026-11-08']
for dday in days:
    w(f'## {dday}\n\n')
    items = [x for x in EN.E if x['date'] == dday]
    if dday == '2026-10-31':
        w('No ruling on the model is dated this day in the sources. The prior thread\'s turns of 31 October are about Latin terms and examples; its nine statements on the framework, extracted by `notes/ontology-handoff-20261107/NOTE-on-prior-thread.md`, carry clock times after midnight that follow the thread\'s last "October 31, 2026" label, and are dated 2026-11-01 here (agent reading).\n\n')
        continue
    if dday == '2026-11-01':
        w('The prior thread (Billy with another model), pasted into the Raphael Rooms session on 2026-11-08 without comment. The other model\'s words carry no authority and are not listed.\n\n')
    for x in items: w(bullet(x) + '\n')
    w('\n')

w('## Legacy Obelisk: Billy\'s earlier words quoted in the 2026-11 documents (prior work)\n\n')
w('These predate the period and are prior work under Billy\'s ruling of 2026-11-08 ("you should treat our model here as the absolute reference"). They are listed because the model documents of 2026-11-07 and 11-08 quote them as grounds. Keys (S8, S13, S28, S49, W-016, W-031, C-036, C-038) are Obelisk\'s.\n\n')
for x in EN.L: w(bullet(x, legacy=True) + '\n')
w('\n')

w('## Legacy Obelisk: theory/APPROVALS.jsonl (the prior work\'s own record, 130 rows)\n\n')
if appr_present:
    w(f'Source: `{APPR}` (the fork\'s read-only extraction of `{ZIP}`, {os.path.getsize(ZIP):,} bytes; the extraction is in a session scratchpad and is temporary). This is the obelisk-theory repository\'s record of Billy\'s rulings, not this model\'s; nothing here is adopted. Each row: key, date as the file records it (UTC unless date only), the Central time it converts to, then the `verbatim` field exactly, in a fenced block so line breaks are kept.\n\n')
    for r in appr_rows:
        ct = f" = {r['cdate']} {r['ctime']} {r['tz']}" if r['ctime'] else ''
        w(f"### {r['key']} — {r['date']}{ct} (APPROVALS.jsonl line {r['line']})\n\n")
        if r['verbatim'] is None:
            w('verbatim: null (correction row; it changes another row\'s field and carries no words of Billy\'s)\n\n')
        else:
            w('~~~~text\n' + r['verbatim'] + '\n~~~~\n\n')
else:
    w(f'The extracted folder is gone. The repository is at `{ZIP}` ({os.path.getsize(ZIP):,} bytes); it was not extracted for this file. Its `theory/APPROVALS.jsonl` holds 130 rows (per the fork\'s inventory).\n\n')

w('## Standing rules in force\n\n')
w('Rules every agent on this model must follow. The rule lines are agent-written summaries; the quotations under each are Billy\'s words or, where marked, the agent-written record of the rule, with sources.\n\n')
for rule, qs in EN.RULES:
    w(f'- **{rule}**\n')
    for (q, s, dn) in qs:
        p, anc = (s if isinstance(s, tuple) else (s, None))
        ln, st = locate(p, q, anc)
        w(f'  - "{q}" — {dn} — source: {disp(p)}:{ln}\n')
w('\n')
mdtext = md.getvalue()

# ---- csv ----
cbuf = io.StringIO(); cw = csv.writer(cbuf, lineterminator='\n')
cw.writerow(['date', 'time_cst', 'session', 'quote', 'source'])
rows_written = []
for x in EN.E + EN.L:
    row = [x['date'] or '', x['time'] or '', x['session'], x['quote'], srcstr(x['resolved'])]
    cw.writerow(row); rows_written.append(row)
if appr_present:
    for r in appr_rows:
        if r['verbatim'] is None: continue
        row = [r['cdate'], r['ctime'], EN.LO, r['verbatim'], f"{APPR} key {r['key']} (line {r['line']})"]
        cw.writerow(row); rows_written.append(row)
ctext = cbuf.getvalue()

# read back and compare
back = list(csv.reader(io.StringIO(ctext)))[1:]
mism = sum(1 for a, b in zip(back, rows_written) if a != b) + abs(len(back) - len(rows_written))
inmd = sum(1 for row in back if row[3] in mdtext)
csvnote = f'- CSV read-back: {len(back)} rows ({len(EN.E)+len(EN.L)} day-section and legacy-document quotes, {len(back)-len(EN.E)-len(EN.L)} APPROVALS texts); {mism} differ from the list they were written from; {inmd} of {len(back)} quotes occur verbatim in this file. The date and time columns of the APPROVALS rows are Central time (CDT in October), as stated above.'
mdtext = mdtext.replace('@@CSVCHECK@@', csvnote)

open(OUT + '/RULINGS-ALL.md', 'w', encoding='utf-8').write(mdtext)
open(OUT + '/rulings.csv', 'w', encoding='utf-8').write(ctext)
print('quotes', nq, 'checks', len(checks), dict(cnt), 'fails', fails)
print('appr', len(appr_rows), appr_ok, appr_null, appr_fail)
print(csvnote)
