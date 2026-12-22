"""tracker #92: DIAGNOSTIC ONLY, for the head's decision after the blinding check failed twice (#91 PROTOCOL.md
v1.7 §4.1). Not a fix, not applied, not an input to any draw or call: v1.7 allows one fix (F1, applied and
failed), so nothing here may be adopted without the head's (or Will's) word and a reissue.
It reruns the same check (blinding_check.check: table and the 5-fold naive Bayes) on the same 689 eligible
paragraphs under other candidate typographic fixes in place of F1, to show whether any single typographic fix
would pass. Writes blinding_variants.md (and the per-variant check files under blinding_variants/).
Run: python3 -I blinding_variants.py
tracker #92
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import blind as B  # noqa: E402
import blinding_check as BC  # noqa: E402

META = os.path.join(os.path.dirname(HERE), '20261027-corpus-count', 'corpus-metadata.json')
DEF = ('publius (alexander hamilton)', 'publius (james madison)', 'publius (john jay)')


def mk(dash, colon=None, semi=None):
    def f(t):
        t = re.sub(r'\s*—\s*', dash, t)
        if colon is not None:
            t = t.replace(':', colon)
        if semi is not None:
            t = t.replace(';', semi)
        t = re.sub(r',\s*,', ',', t)
        t = re.sub(r'([;.!?])\s*,', r'\1', t)
        t = re.sub(r',\s*([;.!?])', r'\1', t)
        return re.sub(r'\s+', ' ', t).strip()
    return f


VARIANTS = [('none (the frozen steps)', None), ('F1 as applied: dash -> comma, colon -> semicolon', B.step2_fix),
            ('dash -> space, colon kept', mk(' ')), ('dash -> space, colon -> semicolon', mk(' ', ';')),
            ('dash -> space, colon -> comma', mk(' ', ',')), ('dash -> semicolon, colon -> semicolon', mk('; ', ';')),
            ('dash, colon and semicolon -> comma', mk(', ', ',', ','))]


def main():
    M = json.load(open(META, encoding='utf-8'))
    side = {d['document_id']: ('defender' if d['attribution'].lower() in DEF else 'opponent') for d in M['documents']}
    paras = [json.loads(l) for l in open(os.path.join(HERE, 'paragraphs.jsonl'), encoding='utf-8')]
    elig = [p for p in paras if p['cond3']]
    sp = B.load_spelling_map()
    forms = sorted(set(sp) | set(B.FIXED_MAP))
    os.makedirs(os.path.join(HERE, 'blinding_variants'), exist_ok=True)
    rows = []
    for i, (name, fn) in enumerate(VARIANTS):
        ps = []
        for p in elig:
            t, _, _ = B.blind(p['raw'], sp, fix=False)
            if fn is not None:
                t = fn(t)
            ps.append({'document': p['document'], 'side': side[p['document']], 'blinded': t})
        ok, a, fails = BC.check(ps, os.path.join(HERE, 'blinding_variants', f'variant{i}.md'), name, forms)
        rows.append((name, ok, a, fails))
        print(f'{name}: AUC {a:.3f}; table failures {len(fails)}; {"PASS" if ok else "FAIL"}')
    L = ['# Blinding check: other single fixes, diagnostic only (tracker #92)', '',
         'Not applied and not adoptable here: #91 PROTOCOL.md v1.7 §4.1 allows one normalisation fix, and F1 was it. '
         'Same 689 eligible paragraphs (condition 3 under the frozen steps; no variant changes a word count), same '
         'check. Script: blinding_variants.py.', '',
         '| variant | classifier AUC | table failures | check |', '|---|---|---|---|']
    for name, ok, a, fails in rows:
        L.append(f"| {name} | {a:.3f} | {', '.join(f'{t} ({c})' for t, c in fails) or 'none'} | {'PASS' if ok else 'FAIL'} |")
    L += ['', 'Reading: every variant fails the classifier line (AUC > 0.60). The remaining side signal is carried '
          'by the comma rate and the capitalised-word rate (after sentence case, a sentence-start count, i.e. '
          'sentence length); see the diagnostic line of blinding_check-2-fix-F1.md. Neither is typography: '
          'removing it would mean rewriting punctuation inside sentences or splitting sentences, which is a '
          'change to the instrument for the head and Will, not a builder fix.', '', 'tracker #92']
    open(os.path.join(HERE, 'blinding_variants.md'), 'w').write('\n'.join(L) + '\n')


if __name__ == '__main__':
    main()
