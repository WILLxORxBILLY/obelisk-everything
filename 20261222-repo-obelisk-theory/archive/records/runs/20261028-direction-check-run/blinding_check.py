"""tracker #92: the blinding check (reader protocol v3.7 §7.3; #91 PROTOCOL.md §4.1), on the blinded CHOSEN
paragraphs, by side (defenders against opponents). Standard library only. Writes blinding_check.md.

Table: rates per 1,000 words of every non-alphanumeric character type, of every form in the spelling map and the
fixed map (the old, variant forms; the American forms are ordinary words and their rates are content), and of capitalised words. Pass: (1) no character type occurs on
one side only; (2) every type with 20 or more occurrences has a side rate ratio within 0.5-2; (3) no mapped
(old) form remains; (4) a format-only Gaussian naive Bayes on the per-paragraph rates (no words), 5-fold by
document, gives a side AUC <= 0.60.
Declared builder readings (B8): folds = documents sorted by id, fold = index mod 5; the AUC is computed on the
pooled out-of-fold scores (Mann-Whitney, ties half); a feature with zero variance in a training fold gets a
variance floor of 1e-6; class priors from the training fold.
Run: called by step0.py (python3 -I step0.py)
tracker #92
"""
import json
import math
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import blind as B  # noqa: E402


def features(text, forms):
    w = max(1, len(B.tokens(text)))
    f = {}
    for ch in text:
        if not ch.isalnum() and not ch.isspace():
            f['char:' + ch] = f.get('char:' + ch, 0) + 1
    toks = B.tokens(text)
    for x in forms:
        n = toks.count(x)
        if n:
            f['form:' + x] = n
    f['capitalised'] = len(re.findall(r'\b[A-Z][a-z]', text))
    return {k: v for k, v in f.items()}, w


def auc(scores, labels):
    pos = [s for s, l in zip(scores, labels) if l]
    neg = [s for s, l in zip(scores, labels) if not l]
    if not pos or not neg:
        return None
    tot = 0.0
    for p in pos:
        for n in neg:
            tot += 1.0 if p > n else 0.5 if p == n else 0.0
    return tot / (len(pos) * len(neg))


def gnb_scores(train, test, keys):
    out = []
    cls = {0: [x for x, y in train if y == 0], 1: [x for x, y in train if y == 1]}
    stats = {}
    for c, xs in cls.items():
        stats[c] = {}
        for k in keys:
            v = [x.get(k, 0.0) for x in xs]
            m = sum(v) / len(v)
            var = max(1e-6, sum((a - m) ** 2 for a in v) / len(v))
            stats[c][k] = (m, var)
    prior = {c: len(xs) / len(train) for c, xs in cls.items()}
    for x in test:
        ll = {}
        for c in (0, 1):
            s = math.log(prior[c])
            for k in keys:
                m, var = stats[c][k]
                s += -0.5 * math.log(2 * math.pi * var) - (x.get(k, 0.0) - m) ** 2 / (2 * var)
            ll[c] = s
        out.append(ll[1] - ll[0])
    return out


def univariate_auc(rows, keys):
    """Diagnostic only (never a pass criterion): each feature's own side AUC on the per-paragraph rates."""
    labels = [1 if r[1] == 'opponent' else 0 for r in rows]
    return {k: auc([r[2].get(k, 0.0) for r in rows], labels) for k in keys}


def check(paras, out_path, label, forms):
    """paras: [{'document', 'side', 'blinded'}] = the blinded ELIGIBLE paragraphs (condition 3 passed, before any
    draw; #91 PROTOCOL.md v1.7 §4.1). Writes out_path; returns (passed, auc, fails)."""
    old = set(forms)
    tot = {'defender': {}, 'opponent': {}}
    words = {'defender': 0, 'opponent': 0}
    rows = []
    for p in paras:
        side = p['side']
        f, w = features(p['blinded'], forms)
        words[side] += w
        for k, v in f.items():
            tot[side][k] = tot[side].get(k, 0) + v
        rows.append((p['document'], side, {k: 1000.0 * v / w for k, v in f.items()}))
    types = sorted(set(tot['defender']) | set(tot['opponent']))
    L = [f'# Blinding check: {label} (tracker #92)', '',
         'Reader protocol v3.7 §7.3 on the blinded ELIGIBLE paragraphs (condition 3 passed, before any draw; #91 '
         'PROTOCOL.md v1.7 §4.1), by side (defenders: Publius; opponents: Brutus, Cato, the Federal Farmer). No '
         'words enter the classifier; rates per 1,000 words. Script: blinding_check.py, called by step0.py.', '',
         f"Paragraphs: {sum(1 for r in rows if r[1] == 'defender')} defender, {sum(1 for r in rows if r[1] == 'opponent')} "
         f"opponent; words {words['defender']} / {words['opponent']}.", '',
         '| type | defender n | opponent n | defender /1k | opponent /1k | ratio | check |', '|---|---|---|---|---|---|---|']
    fails = []
    for t in types:
        a, b = tot['defender'].get(t, 0), tot['opponent'].get(t, 0)
        ra, rb = 1000 * a / words['defender'], 1000 * b / words['opponent']
        ratio = (ra / rb) if rb else float('inf')
        chk = 'ok'
        if t.startswith('char:') and (a == 0) != (b == 0):
            chk = 'FAIL one side only'
        elif a + b >= 20 and not (0.5 <= ratio <= 2):
            chk = 'FAIL ratio'
        if t.startswith('form:') and t[5:] in old and a + b > 0:
            chk = 'FAIL mapped form remains'
        if chk != 'ok':
            fails.append((t, chk))
        name = t.replace('|', '\\|')
        L.append(f"| `{name}` | {a} | {b} | {ra:.2f} | {rb:.2f} | {'inf' if ratio == float('inf') else f'{ratio:.2f}'} | {chk} |")
    docs = sorted({r[0] for r in rows})
    fold = {d: i % 5 for i, d in enumerate(docs)}
    keys = sorted({k for _, _, f in rows for k in f})
    scores, labels = [None] * len(rows), [1 if r[1] == 'opponent' else 0 for r in rows]
    for k in range(5):
        tr = [(r[2], 1 if r[1] == 'opponent' else 0) for r in rows if fold[r[0]] != k]
        te_idx = [i for i, r in enumerate(rows) if fold[r[0]] == k]
        s = gnb_scores(tr, [rows[i][2] for i in te_idx], keys)
        for i, v in zip(te_idx, s):
            scores[i] = v
    a = auc(scores, labels)
    ok_clf = a is not None and a <= 0.60
    L += ['', f'Format-only Gaussian naive Bayes, 5-fold by document ({len(docs)} documents, {len(keys)} features): '
          f'side AUC = {a:.3f} (pass needs <= 0.60): {"PASS" if ok_clf else "FAIL"}.', '']
    uni = univariate_auc(rows, keys)
    top = sorted(((abs(v - 0.5), k, v) for k, v in uni.items() if v is not None), reverse=True)[:8]
    L += ['Diagnostic, not a criterion: the features whose own side AUC is farthest from 0.5 (above 0.5 = higher '
          'rate on the opponents\' side): ' + '; '.join(f'`{k}` {v:.3f}' for _, k, v in top) + '.', '']
    passed = not fails and ok_clf
    L += [f"**Blinding check ({label}): {'PASS' if passed else 'FAIL'}.**" + ('' if passed else ' Failures: ' + '; '.join([f'{t} ({c})' for t, c in fails] + ([] if ok_clf else [f'classifier AUC {a:.3f} > 0.60']))), '',
          'On failure only the normalisation (reader protocol §7.2 steps 2-5) may be fixed, once, committed before '
          'any draw; then blinding, condition 3 and the check are rerun once; a second failure stops before any '
          'draw (#91 PROTOCOL.md v1.7 §4.1). No paragraph may be dropped to pass. Limit: the check is by side; it '
          'does not test whether a text gives away its date.', '', 'tracker #92']
    open(out_path, 'w').write('\n'.join(L) + '\n')
    return passed, a, fails


if __name__ == '__main__':
    sys.exit('run step0.py: the check is called from step 0, on the eligible set, before any draw')
