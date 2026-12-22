"""tracker #92: the blinding script (reader protocol v3.7 §7.2 steps 2-5; #91 PROTOCOL.md §4.1), one deterministic
function for essays and gate items alike, plus the §3 tokeniser, word count and quotation share (condition 3).

Steps, in the protocol's order:
  2. Typography: every dash form ("--", en dash, em dash, spaced or not) -> " — "; curly quotes and apostrophes
     -> straight; collapse whitespace; drop footnote asterisks and markers.
  3. Editorial and identity cues: remove bracketed insertions (any [...]); remove the listed salutations; remove
     pen names and signatures; replace series cross-references with "[reference removed]".
  4. Case: sentence case (lower-case every word except the first word of a sentence and "I").
  5. Orthography: the fixed map of §7.2 step 5, then the spelling map built by the pool scan (spelling_map.json),
     applied to whole words, case kept at a sentence start.

Declared builder readings (RESULTS.md §5; for #91's owner to confirm or replace):
  B1 footnote markers = "(1)", "(E1)" style parenthesised markers and digits glued to a closing quote or stop
     ('&c."1'); "*" anywhere.
  B2 the editorial '["]' is read as a quotation mark for the quotation share (reader protocol §5.3) and is then
     removed with the other bracketed insertions (so b14-p001's quotation stays unclosed, as the protocol notes).
  B3 pen names: the single names (Publius, Brutus, Cato, Farmer, Centinel) are matched capitalised only, so the
     common noun "farmer" stays; "Federal Farmer" and "the Federalist" in any case.
  B4 series cross-references, the NARROW reading: "No. <n>", and "number(s)/letter(s)/paper(s)/essay(s)" only in
     a cross-reference phrase ("my last number", "the three last numbers", "a former paper", "these papers",
     "this paper", "my last", ...). The literal reading (every "number", "letter", "essay") would replace content
     words ("the number of representatives"); its count is reported beside, never applied.
  B9 quotation share (condition 3) on the tool text, as v1.7 §4.1 and the reader protocol §5.3 take it; the
     curly double quotes (four in the 992 units) are read as double quotation marks, like the straight ones.
  B5 sentence boundary = start of text, or after ".", "!" or "?" followed by spaces (and any opening quote or
     parenthesis); "&c." and "etc." do not end a sentence when a lower-case word follows in the source.
tracker #92
"""
import hashlib
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
SPELLING_MAP = os.path.join(HERE, 'spelling_map.json')

FIXED_MAP = {                                   # reader protocol §7.2 step 5, verbatim list
    'controul': 'control', 'chuse': 'choose', 'compleat': 'complete', 'alledge': 'allege',
    'shew': 'show', 'shewn': 'shown', 'shewed': 'showed', 'shewing': 'showing', 'encrease': 'increase',
    'acqainted': 'acquainted', 'chemerical': 'chimerical', 'merchantile': 'mercantile', 'usuage': 'usage',
}
SALUTATIONS = ['To the People of the State of New York', 'To the Citizens of the State of New-York',
               'My Fellow Citizens', 'Fellow Citizens', 'Dear Sir']
EDITORIAL_QUOTE = '\u0001'                      # sentinel for '["]' while the quotation share is measured


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def tokens(text):
    """§3 tokeniser (frozen v3.4): lower-case, split at every character that is not a letter or digit."""
    return [t for t in re.split(r'[^0-9a-z]+', text.lower()) if t]


def quote_share(text):
    """Words inside paired double quotation marks over all words (§5.3); quotes paired in order of appearance.
    Taken on the TOOL TEXT (the raw text as fetched; #91 PROTOCOL.md v1.7 §4.1, reader protocol §5.3), with the
    editorial '["]' read as a quotation mark and (B9) the curly double quotes as double quotation marks."""
    t = text.replace('["]', '"').replace(EDITORIAL_QUOTE, '"').replace('\u201c', '"').replace('\u201d', '"')
    allw = len(tokens(t.replace('"', ' ')))
    if not allw:
        return 0.0
    parts = t.split('"')
    inside = sum(len(tokens(p)) for i, p in enumerate(parts) if i % 2 == 1 and i < len(parts) - 1)
    return inside / allw


def step2_typography(t):
    t = t.replace('["]', EDITORIAL_QUOTE)
    t = re.sub(r'\s*(?:--|–|—)\s*', ' — ', t)
    t = t.replace('“', '"').replace('”', '"').replace('‘', "'").replace('’', "'")
    t = t.replace('*', '')
    t = re.sub(r'\((?:E?\d{1,2})\)', '', t)                    # B1 parenthesised markers
    t = re.sub(r'(?<=["\.;,\u0001])\d{1,2}(?=\s|$)', '', t)     # B1 glued digits
    return re.sub(r'\s+', ' ', t).strip()


def step2_fix(t):
    """Blinding-check fix F1 (reader protocol §7.3: on failure fix the normalisation and rerun), logged in
    blinding_check.md: the first check failed on the dash (" — ", side rate ratio 0.09) and the colon (0.21);
    every dash becomes a comma and every colon a semicolon. Applied after steps 2-5, so the frozen steps run as
    written and the fix is visible as one separate step."""
    t = re.sub(r'\s*\u2014\s*', ', ', t)
    t = t.replace(':', ';')
    t = re.sub(r',\s*,', ',', t)
    t = re.sub(r'([;.!?])\s*,', r'\1', t)
    t = re.sub(r',\s*([;.!?])', r'\1', t)
    t = re.sub(r'^\s*,\s*', '', t)
    return re.sub(r'\s+', ' ', t).strip()


XREF = [r'\bNo\.\s*\d+',
        r'\b(?:my|our|the|a|his|one)\s+(?:(?:two|three|four|five|six|several)\s+)?'
        r'(?:last|former|preceding|foregoing|next|present|following|subsequent|future|first|second|third|fourth|fifth|sixth|seventh)'
        r'\s+(?:numbers?|letters?|papers?|essays?)\b',
        r'\b(?:(?:two|three|four|five|six)\s+)?(?:last|preceding|former|foregoing)\s+(?:numbers?|letters?|papers?|essays?)\b',
        r'\b(?:this|these|that|another|some future|a future|a former|in a former)\s+(?:numbers?|letters?|papers?|essays?)\b',
        r'\bformer\s+(?:letters?|papers?)\b',
        r'\bmy\s+last\b']


def step3_editorial(t, counts=None):
    t = re.sub(r'\[[^\]]*\]', '', t)                             # any bracketed insertion
    for s in SALUTATIONS:
        t = re.sub(r'\b' + re.escape(s) + r'\b,?', '', t, flags=re.I)
    t = re.sub(r'\b(?:Federal\s+Farmer|the\s+Federalist)\b', '', t, flags=re.I)
    t = re.sub(r'\b(?:Publius|Brutus|Cato|Farmer|Centinel)\b', '', t)    # B3 capitalised only
    for p in XREF:
        t = re.sub(p, '[reference removed]', t, flags=re.I)
    if counts is not None:                                     # B4: the literal reading, counted only
        counts['literal_only'] = counts.get('literal_only', 0) + len(re.findall(r'\b(?:number|letter|essay)\b', t, flags=re.I))
    return re.sub(r'\s+', ' ', t).strip()


SENT_END = re.compile(r'([.!?])(\s+)(["\'(\u0001]*)([a-z])')


def step4_case(t):
    t = t.lower()
    t = re.sub(r'\bi\b', 'I', t)
    out = list(t)
    m = re.match(r'["\'(\u0001\s—]*([a-z])', t)
    if m:
        out[m.start(1)] = out[m.start(1)].upper()
    for m in SENT_END.finditer(t):
        before = t[max(0, m.start() - 4):m.start() + 1]
        if before.endswith('&c.') or before.endswith('etc.'):
            continue
        out[m.start(4)] = out[m.start(4)].upper()
    t = ''.join(out)
    return t.replace('[reference removed]', '[reference removed]')


def load_spelling_map():
    if not os.path.exists(SPELLING_MAP):
        return {}
    return json.load(open(SPELLING_MAP, encoding='utf-8'))['map']


def _apply_map(t, mp):
    def rep(m):
        w = m.group(0)
        lw = w.lower()
        if lw not in mp:
            return w
        new = mp[lw]
        return new[0].upper() + new[1:] if w[0].isupper() else new
    return re.sub(r'[A-Za-z]+', rep, t)


def step5_orthography(t, spelling=None):
    t = t.replace('&c.', 'etc.').replace('&', 'and')
    t = re.sub(r'\bnew-york\b', 'new york', t, flags=re.I)
    t = re.sub(r'\b(New)-(York)\b', r'\1 \2', t)
    t = _apply_map(t, FIXED_MAP)
    if spelling:
        t = _apply_map(t, spelling)
    return t


def blind(raw, spelling=None, counts=None, fix=False):
    """Return (blinded text, quote share on the tool text, word count of the blinded text).
    fix=True applies the one normalisation fix F1 (step2_fix) after steps 2-5; fix=False runs the frozen steps
    alone (#91 PROTOCOL.md v1.7 §4.1: the first check runs without any fix, at most one fix follows)."""
    t = step2_typography(raw)
    t = step3_editorial(t.replace(EDITORIAL_QUOTE, '[' + EDITORIAL_QUOTE + ']'), counts)
    t = step5_orthography(step4_case(t), spelling)
    t = re.sub(r'\s+', ' ', t).strip()
    if fix:
        t = step2_fix(t)
    return t, quote_share(raw), len(tokens(t))


def condition3(words, qshare):
    """Reader protocol §3 item 3: 60-350 words after blinding; not more than half inside quotation marks."""
    return 60 <= words <= 350 and qshare <= 0.5


# ------------------------------------------------------------------------------------------- the pool scan
DICT = '/usr/share/dict/words'


def scan(texts):
    """§7.2 step 5 scan over the pooled text (no side labels): (a) tokens absent from the dictionary occurring 3+
    times; (b) word pairs differing only by our/or, ence/ense, ise/ize or a doubled consonant, both present."""
    words = set(w.strip().lower() for w in open(DICT, encoding='utf-8'))
    freq = {}
    for t in texts:
        for w in tokens(t):
            if w.isalpha():
                freq[w] = freq.get(w, 0) + 1
    a = sorted((w, n) for w, n in freq.items() if n >= 3 and w not in words)
    present = set(freq)
    b = set()
    for w in present:
        for x, y in (('our', 'or'), ('ence', 'ense'), ('ise', 'ize')):
            if x in w:
                for i in [m.start() for m in re.finditer(x, w)]:
                    v = w[:i] + y + w[i + len(x):]
                    if v in present:
                        b.add((w, v))
        for i in range(len(w) - 1):
            if w[i] == w[i + 1] and w[i].isalpha() and w[i] not in 'aeiou':
                v = w[:i] + w[i + 1:]
                if v in present:
                    b.add((w, v))
    return a, sorted(b), freq
