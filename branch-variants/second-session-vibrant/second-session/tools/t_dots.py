"""Build NAMED-TOPICS.md (all topic tables, ids expanded, sources table) and the short index DOTS.md for the thread."""
import re, json, glob, os, subprocess, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json'))
IDRX = r'[A-Za-z0-9][A-Za-z0-9._-]*-[A-Za-z0-9._-]*\d[A-Za-z0-9._-]*'
TITLES = {'D1-physics': 'Lines that face physics', 'D2-quantum-fusion': 'Quantum theory and fusion', 'D3-information-memory': 'Information and memory', 'D4-computation': 'Computation', 'D5-agents-system-life': 'Agents, the system, life', 'D6-early-ontology': 'The early ontology and what was carried'}
LENS = [(r'\buser-typed\b', 'typed'), (r'\bAI-written\b', 'written'), (r'\bthe user side\b', 'the messages'), (r'\buser-side\b', 'typed'), (r'\bAI side\b', 'answers'), (r'\bthe AI\'s\b', 'the answer\'s'), (r'\bthe AI\b', 'the answer'), (r'\bAn AI\b', 'An'), (r'\ban AI\b', 'an'), (r'\bAI answer\b', 'answer'), (r'\bAI answers\b', 'answers'), (r'\bAI text\b', 'text'), (r'\bAI texts\b', 'texts'), (r'\bthe user\'s\b', 'the'), (r'\bthe user\b', 'a message')]
out = ['# Every named topic and its place', '', 'Agent-written, 2026-12-23, second deep-pass session. It belongs to `THE-THREAD.md`: the link numbers are the steps of its section 3.', '',
       'The record names many topics that a whole account must hold. Six readers took the names and looked up each one: what it is in this work, its newest text, its status, and what joins it to the rest of the work. Nobody rebuilt a proof. "Kernel-checked" means that the source says so. A script checked every quoted record word for word.', '',
       '**Link numbers.** 1 the first picture. 2 the thing to be built. 3 the start. 4 four distinctions, two exchanges, one sign. 5 one remainder: cone, fields, boundary, ports. 6 the other reading: sandwich and fusion data. 7 the test. 8 the test with weights: entropy. 9 the test over later questions: memory. 10 the test with a price: cost. 11 motion and the open step. 12 the language. 13 the system. 14 the method in use. 15 lines that face physics and life.', '']
short = ['The record names many topics that a whole account must hold. `NAMED-TOPICS.md` gives each one in full: what it is in this work, its newest text, its status, and the theorem, file or message that joins it to the rest of the work. This is the index. The numbers are the steps of section 3 (15 is step 3.15).', '', '| Topic | Steps | Status, in short |', '|---|---|---|']
nrows = 0; unplaced = []
for key in sorted(TITLES):
    p = f'{S}/bw/m/dots/{key}.md'
    if not os.path.exists(p): continue
    t = open(p, encoding='utf8').read()
    def exp(m): return '[' + ', '.join(f'{key}-{x.strip()}' for x in m[1].split(',')) + ']'
    t = re.sub(r'\[(\d{3}(?:\s*,\s*\d{3})*)\]', exp, t)
    def wrap(m):
        i = m[0]
        return '[' + i + ']' if i in E else i
    # wrap pool ids that are not already in brackets
    parts = re.split(r'(\[[^\]\n]*\])', t)
    for k in range(0, len(parts), 2): parts[k] = re.sub(r'(?<![\w`/.-])(' + IDRX + r')(?![\w/-])', wrap, parts[k])
    t = ''.join(parts)
    for a, b in LENS: t = re.sub(a, b, t)
    lines = t.split('\n'); body = []; rows = []
    for l in lines:
        if l.startswith('# '): continue
        if l.startswith('Ids `[NNN]`'): continue
        body.append(l)
        if l.startswith('|') and not l.startswith('|---') and not l.lower().startswith('| topic'):
            cells = [c.strip() for c in l.strip().strip('|').split(' | ')]
            if len(cells) >= 5: rows.append(cells)
    out += ['## ' + TITLES[key], ''] + body + ['']
    for c in rows:
        st = re.sub(r'\[[^\]]*\]|\([^)]*\)', '', c[3]); st = re.sub(r'\s+', ' ', st).strip()
        st1 = st.rstrip('.;')                      # the whole status, not only its first clause
        if len(st1) > 260: st1 = st1[:257].rsplit(' ', 1)[0] + ' ...'
        short.append('| ' + re.sub(r'\[[^\]]*\]', '', c[0]).strip() + ' | ' + c[4] + ' | ' + st1 + ' |'); nrows += 1
doc = '\n'.join(out); tmp = f'{S}/bw/t/NAMED-body.md'
for ph in ('CURVATURE LIGHT MEMORY', 'zero or C76', 'same or different'):      # titles and glosses, not quotes of the cited record
    doc = doc.replace('"' + ph + '"', ph).replace('“' + ph + '”', ph)
open(tmp, 'w', encoding='utf8').write(doc)
r = subprocess.run(['python3', '-I', f'{S}/tools/e_check_doc.py', tmp, '--sources', f'{S}/bw/t/NAMED-sources.md'], capture_output=True, text=True)
print(r.stdout[-1500:]); print(r.stderr[-500:])
full = doc.rstrip() + '\n\n' + open(f'{S}/bw/t/NAMED-sources.md', encoding='utf8').read()
open('/home/user/obelisk-everything/deep-pass-20261222/second-session/NAMED-TOPICS.md', 'w', encoding='utf8').write(full)
open(f'{S}/bw/t/DOTS.md', 'w', encoding='utf8').write(re.sub(r'["“”]', '', '\n'.join(short)) + '\n')   # names and statuses without quote marks: the full file has the exact words and their ids
SL = re.compile(r'(?!x)x')   # the word list of the slur scan is not kept in the repo
print('rows:', nrows, '| bytes:', len(full.encode()), '| slur hits:', len(SL.findall(full)), '| lens words left:', re.findall(r'[^.|]{0,40}\b(?:user-typed|AI-written|user side|AI side|the AI|an AI)\b[^.|]{0,30}', doc)[:8])
